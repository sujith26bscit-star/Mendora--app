# Mendora

Mendora helps users access repair recommendations, follow topic-specific guidance, and track completed work.

## Features
- Animated splash screen with reusable Mendora logo
- Three-page onboarding flow
- Firebase Authentication (Login, Registration, Forgot Password with email verification)
- Modern blue & white Material 3 UI dashboard
- Five repair categories: **Mobile**, **Laptop**, **Electrical**, **Plumbing**, **Vehicle**
- Location-based local repair recommendations (Cloud Firestore with local fallback)
- User-submitted repair recommendations
- Live search and category filters
- Favourites / Saved recommendations
- Comments, replies, and likes
- 5-star rating system
- Repair tutorials & learning guidance with completion tracking
- Real-time notifications (Firebase Cloud Messaging)
- Secure Admin Login (role-based access) & Admin Dashboard
- Editable user profile with profile picture support

## Building the Release APK

1. Install the [Flutter SDK](https://docs.flutter.dev/get-started/install) and Android SDK.
2. Place your Firebase `google-services.json` inside `android/app/`.
3. Run:
   ```bash
   flutter pub get
   flutter test
   flutter build apk --release
   ```
4. The generated APK will be located at:
   `build/app/outputs/flutter-apk/app-release.apk`
5. Verify installation on a connected Android device or emulator:
   ```bash
   adb install -r build/app/outputs/flutter-apk/app-release.apk
   ```
