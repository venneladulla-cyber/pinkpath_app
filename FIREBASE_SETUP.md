# Firebase + Google Sign-In setup

I wrote all the Dart code (`AuthService`, the new onboarding screen,
wired-up sign-out), but I have no way to create or configure your
actual Firebase project — that requires the Firebase Console (tied to
your Google account) and generates files with your project's real API
keys. Here's everything you need to do, in order.

## 1. Add the packages

```bash
flutter pub add firebase_core firebase_auth cloud_firestore google_sign_in
```

Using `flutter pub add` (rather than hand-typing versions into
`pubspec.yaml`) makes it resolve the latest versions that are actually
compatible with each other and your Flutter SDK — guessing version
numbers myself risks giving you a combination that doesn't compile.

## 2. Create the Firebase project

1. Go to https://console.firebase.google.com and create a new project
   (or use an existing one).
2. In the project, add an **Android app** — package name must exactly
   match what's in `android/app/build.gradle` (`applicationId`), which
   from earlier logs is `com.example.pinkpath`.
3. If you're also targeting iOS, add an **iOS app** with the matching
   bundle ID.

## 3. Install the FlutterFire CLI and generate `firebase_options.dart`

This is the file `main.dart` now imports — it holds your project's
real API keys and doesn't exist yet:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

Follow the prompts (select your Firebase project, select
Android/iOS). This generates `lib/firebase_options.dart` automatically
and correctly — don't hand-write this file.

## 4. Enable Google as a sign-in provider

In the Firebase Console: **Authentication → Sign-in method → Google
→ Enable**. Without this step, `AuthService.signInWithGoogle()` will
fail at the `signInWithCredential` step even if the Google account
picker itself works.

## 5. Add your SHA-1 (and SHA-256) fingerprint — Android only

Google Sign-In on Android requires this even in debug builds. Get
your debug fingerprint:

```bash
cd android
./gradlew signingReport
```

Copy the `SHA1` value under the `debug` variant, then add it in
**Firebase Console → Project settings → your Android app → Add
fingerprint**. You'll need to repeat this with your **release**
keystore's fingerprint before publishing — a debug-only fingerprint
means Google Sign-In works for you locally but fails for anyone using
a release build.

## 6. Enable Firestore

**Firebase Console → Firestore Database → Create database.** Start in
test mode while developing; the `users` collection itself doesn't
need to be created manually — `AuthService.createUserRecord()` creates
it automatically on first write.

Before shipping, replace the test-mode rules with something that
actually restricts access — test mode allows anyone to read/write
anything, which you don't want live. A reasonable starting point:

```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /users/{uid} {
      allow read, write: if request.auth != null && request.auth.uid == uid;
    }
  }
}
```

## 7. What I couldn't finish

- **`assets/images/google_logo.png`** — the real Google "G" logo asset
  doesn't exist in the project. `onboarding_page.dart` currently uses
  a plain Material icon (`Icons.g_mobiledata`) as a placeholder. Swap
  it for `Image.asset('assets/images/google_logo.png')` once you add
  the real asset (Google's brand guidelines have official logo
  downloads).
- **The mode-card icons** — the reference design's custom illustrations
  (a woman icon for User, hands-holding-a-heart for Volunteer) are
  standing in as generic Material icons (`Icons.favorite`,
  `Icons.volunteer_activism`) for the same reason.
- **Terms of Service / Privacy Policy pages** — tapping either link
  currently just shows a "Coming soon." snackbar, since no such pages
  exist yet.

## Once all of the above is done

`flutter pub get`, then a full `flutter run` (not hot reload — a
brand-new `firebase_options.dart` and new dependencies need a fresh
build). If Google Sign-In fails specifically on Android with an error
mentioning `ApiException: 10`, that's almost always the SHA-1
fingerprint step (§5) — it's the single most common setup mistake.
