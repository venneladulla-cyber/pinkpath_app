import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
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

  /// Signs in with email/password — or, if no account exists yet for
  /// this email, creates one. This single method covers both signing in
  /// and signing up, so the UI doesn't need a separate sign-up screen.
  ///
  /// Throws the underlying [FirebaseAuthException] for genuine failures
  /// (malformed email, a new password that's too weak, the email being
  /// registered with a different password, etc.) — callers should catch
  /// it and map `e.code` to a user-facing message.
  static Future<User?> signInOrSignUpWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      // Newer Firebase Auth versions return 'invalid-credential' for
      // BOTH "no such account" and "wrong password" (to avoid leaking
      // which emails are registered), so 'user-not-found' alone isn't a
      // reliable signal. Try creating the account on either code; if the
      // account genuinely exists, creation fails with
      // 'email-already-in-use', which propagates up as-is.
      if (e.code != 'user-not-found' && e.code != 'invalid-credential') {
        rethrow;
      }
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    }
  }

  /// Signs in through Google's web sign-in page (shown in a browser
  /// sheet) instead of the device's account picker. Unlike
  /// [signInWithGoogle], that page offers "Create account" — and once
  /// the new account exists, the flow carries straight on and signs in
  /// with it, so a brand-new account lands in the app without being
  /// picked from a list afterwards.
  ///
  /// Returns the signed-in [User], or null if the person closed the
  /// sheet before finishing (not an error).
  static Future<User?> signInWithGoogleWeb() async {
    // 'select_account' makes Google show its account chooser (with "Use
    // another account" → "Create account") even if a Google session is
    // already open in the browser.
    final provider = GoogleAuthProvider()
      ..setCustomParameters({'prompt': 'select_account'});
    try {
      final credential = await _auth.signInWithProvider(provider);
      return credential.user;
    } on FirebaseAuthException catch (e) {
      if (e.code == 'web-context-canceled' || e.code == 'canceled') {
        return null;
      }
      rethrow;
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
