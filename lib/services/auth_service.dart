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

  /// How recently someone must have signed in before they can delete
  /// their account. Firebase itself refuses `user.delete()` for older
  /// sign-ins, so we check first — before deleting any Firestore data.
  static const Duration _recentLoginWindow = Duration(minutes: 5);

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
  /// New records always start with `isAdmin: false` (the Firestore
  /// rules reject anything else).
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
  /// sheet) instead of the device's account picker. Only used when
  /// `kShowCreateGoogleAccountLink` is true in onboarding_page.dart —
  /// which is now false. Kept here so it can be switched back on later
  /// once the Web client ID/secret is configured in Firebase.
  ///
  /// Returns the signed-in [User], or null if the person closed the
  /// sheet before finishing (not an error).
  static Future<User?> signInWithGoogleWeb() async {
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

  /// Permanently deletes the signed-in person's data and account.
  ///
  /// Order matters:
  ///  1. Check the sign-in is recent enough. If not, throw
  ///     'requires-recent-login' BEFORE touching any data, so we never
  ///     end up with the Firestore record gone but the account still there.
  ///  2. Delete their Firestore record(s).
  ///  3. Delete the Firebase Auth account.
  ///  4. Sign out of Google so the picker doesn't reuse the account.
  ///
  /// Callers should catch [FirebaseAuthException] with code
  /// 'requires-recent-login', sign the person out, and ask them to sign
  /// in again and delete straight away.
  static Future<void> deleteAccount() async {
    final user = _auth.currentUser;
    if (user == null) return;

    // 1. Recent-login check.
    final token = await user.getIdTokenResult();
    final authTime = token.authTime;
    if (authTime == null ||
        DateTime.now().difference(authTime) > _recentLoginWindow) {
      throw FirebaseAuthException(
        code: 'requires-recent-login',
        message: 'Please sign in again before deleting your account.',
      );
    }

    final uid = user.uid;

    // 2. Delete Firestore data.
    // TODO: if users/volunteers store data in OTHER collections
    // (posts, session records, etc.), delete those documents here too,
    // e.g.:
    //   final posts = await _firestore
    //       .collection('posts')
    //       .where('authorId', isEqualTo: uid)
    //       .get();
    //   for (final doc in posts.docs) {
    //     await doc.reference.delete();
    //   }
    await _firestore.collection('users').doc(uid).delete();

    // 3. Delete the Auth account.
    await user.delete();

    // 4. Clear the cached Google account.
    await _googleSignIn.signOut();
  }

  /// Signs out of both Firebase Auth and the Google account picker
  /// (signing out of only the former lets Google auto-reselect the
  /// same account on the next sign-in attempt, which is surprising).
  static Future<void> signOut() async {
    await _auth.signOut();
    await _googleSignIn.signOut();
  }
}
