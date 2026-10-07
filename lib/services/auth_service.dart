import 'package:android_intent_plus/android_intent.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show defaultTargetPlatform, TargetPlatform;
import 'package:google_sign_in/google_sign_in.dart';

import '../models/user_mode.dart';

/// Wraps Google Sign-In + Firebase Auth + the Firestore "users"
/// collection. This is the only place in the app that talks to
/// Firebase directly — screens call these static methods instead of
/// touching FirebaseAuth/Firestore/GoogleSignIn themselves.
///
/// Firestore document shape, collection `users`, doc ID = Firebase
/// Auth UID:
/// ```
/// {
///   "email": "someone@example.com",
///   "userType": "user" | "volunteer",
///   "createdAt": <server timestamp>,
///   "isAdmin": false,   // new records only; older records may lack it
/// }
/// ```
class AuthService {
  static final GoogleSignIn _googleSignIn = GoogleSignIn();
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  /// Runs the Google sign-in flow and exchanges it for a Firebase Auth
  /// session. Returns the signed-in [User], or null if the person
  /// cancelled the Google account picker (not an error — just no
  /// selection made).
  static Future<User?> signInWithGoogle() async {
    // Google Sign-In caches the last-picked account and silently
    // reuses it on the next call, skipping the picker entirely — that
    // makes it impossible to switch accounts (or retry after a failed
    // attempt) without fully restarting the app. Signing out first
    // clears that cache so the picker always appears.
    await _googleSignIn.signOut();

    final googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null;

    final googleAuth = await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await _auth.signInWithCredential(credential);
    return userCredential.user;
  }

  /// Looks up this UID's stored account type. Returns null if no
  /// record exists yet — i.e. this is a brand-new sign-in and the
  /// caller should create one via [createUserRecord].
  static Future<UserType?> lookUpUserType(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    final typeString = doc.data()?['userType'] as String?;
    return typeString == 'volunteer' ? UserType.volunteer : UserType.user;
  }

  /// Live `isAdmin` flag for the signed-in user — emits again if it's
  /// changed in Firestore while the app is open. Emits false when
  /// nobody is signed in or the record has no `isAdmin` field (older
  /// accounts). This only decides what the UI shows; Firestore security
  /// rules are what actually stop non-admins from writing.
  static Stream<bool> watchIsAdmin() {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return Stream.value(false);
    return _firestore
        .collection('users')
        .doc(uid)
        .snapshots()
        .map((doc) => doc.data()?['isAdmin'] == true);
  }

  /// Creates the Firestore record for a brand-new account, tagged with
  /// whichever mode card the person tapped ("User" or "Volunteer").
  /// New records always start with `isAdmin: false`.
  static Future<void> createUserRecord({
    required String uid,
    required String email,
    required UserType type,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'email': email,
      'userType': type == UserType.volunteer ? 'volunteer' : 'user',
      'createdAt': FieldValue.serverTimestamp(),
      'isAdmin': false,
    });
  }

  /// Opens Android's own "add account" screen (preselected to Google
  /// where the system honors it) so a person can create or add a Google
  /// account on the device. This has to happen at the OS level: with
  /// only ONE Google account on the device, Android's sign-in skips
  /// the account picker and silently reuses that account, so a newly
  /// created account must be added to the device before the picker can
  /// offer it. Android-only — returns false anywhere else, or if the
  /// screen couldn't be launched.
  static Future<bool> openAddGoogleAccountScreen() async {
    if (defaultTargetPlatform != TargetPlatform.android) return false;
    try {
      const intent = AndroidIntent(
        action: 'android.settings.ADD_ACCOUNT_SETTINGS',
        arguments: <String, dynamic>{
          'account_types': <String>['com.google'],
        },
      );
      await intent.launch();
      return true;
    } catch (_) {
      return false;
    }
  }

  /// Signs out of both Firebase Auth and the Google account picker
  /// (signing out of only the former lets Google auto-reselect the
  /// same account on the next sign-in attempt, which is surprising).
  static Future<void> signOut() async {
    await _auth.signOut();
    await _googleSignIn.signOut();
  }
}
