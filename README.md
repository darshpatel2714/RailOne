# RailOne Mock - Flutter Client + Admin

This repository contains a Flutter app scaffold inspired by RailOne (India) with both client and admin entrypoints. It uses static JSON files as mock APIs and includes Firebase stubs for Auth, Firestore, and Messaging.

## Features
- Client and Admin apps (two entrypoints)
- Mock data via JSON under `assets/data/`
- Service classes for JSON loading and Firebase (stubs)
- Boilerplate screens: Splash, Landing, Login, Signup, Profile, Dashboard, Admin Dashboard
- Routing via `go_router`

## Prerequisites
- Flutter SDK (3.22+)
- Android/iOS/Web tooling as needed

## First-time setup
1. Install Flutter: https://docs.flutter.dev/get-started/install
2. In this folder, generate platform scaffolding (android/ios/web) if missing:
   ```bash
   flutter create --platforms=android,ios,web .
   ```
3. Fetch dependencies:
   ```bash
   flutter pub get
   ```

## Running the Client app
```bash
flutter run -t lib/main.dart
```

## Running the Admin app
```bash
flutter run -t lib/admin_main.dart
```

## Firebase setup (Optional)
- Create a Firebase project and add Android/iOS/Web apps.
- Add `google-services.json` (Android) and `GoogleService-Info.plist` (iOS).
- For Web, add the Firebase config to `web/index.html` if you plan to deploy Flutter Web.
- Enable Auth providers: Email/Password, Google, Facebook. LinkedIn is not officially supported by Firebase; you can implement OAuth flow using WebView/deep-links.

The app will still run without Firebase; Firebase usage is guarded with a try/catch.

## Project Structure
```
assets/
  data/
    trains.json
    pnr.json
    food.json
    refunds.json
    grievances.json
lib/
  main.dart
  admin_main.dart
  models/
  services/
  screens/
    client/
    admin/
```

## Mock Data
Static JSON files act like mock APIs. Load them via `JSONDataService` from `assets/data/*`.

## Notes
- This is a scaffold to accelerate development. Extend models/services/screens per your needs.
- Modern UI/UX is a placeholder; update themes and widgets to match your brand.