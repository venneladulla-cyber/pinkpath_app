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

  /// Creates the Firestore record for a brand-new account, tagged with
  /// whichever mode card the person tapped ("User" or "Volunteer").
  static Future<void> createUserRecord({
    required String uid,
    required String email,
    required UserType type,
  }) async {
    await _firestore.collection('users').doc(uid).set({
      'email': email,
      'userType': type == UserType.volunteer ? 'volunteer' : 'user',
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  /// Signs in with email/password — or, if no account exists yet for
  /// this email, creates one. This single method covers both login
  /// and signup so the UI doesn't need a separate toggle between them
  /// (mirroring how Google Sign-In already unifies the two).
  ///
  /// Throws the underlying [FirebaseAuthException] for genuine
  /// failures (wrong password on an existing account, malformed
  /// email, a new password that's too weak, etc.) — callers should
  /// catch it and map `e.code` to a user-facing message.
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
      // which emails are registered) — 'user-not-found' alone isn't a
      // reliable signal anymore. Try creating the account on either
      // code; if the account genuinely already exists, creation
      // itself fails with 'email-already-in-use', which is re-mapped
      // to a wrong-password-style failure below rather than surfacing
      // a confusing "email already in use" message for what was, from
      // the person's point of view, just a login attempt.
      if (e.code != 'user-not-found' && e.code != 'invalid-credential') {
        rethrow;
      }
      try {
        final credential = await _auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
        return credential.user;
      } on FirebaseAuthException catch (createError) {
        if (createError.code == 'email-already-in-use') {
          throw FirebaseAuthException(
            code: 'wrong-password',
            message: 'Wrong password for an existing account.',
          );
        }
        rethrow;
      }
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
