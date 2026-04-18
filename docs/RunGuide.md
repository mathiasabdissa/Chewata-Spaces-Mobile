# How to Run Playora

This guide explains how to get the Playora app running on your simulator/emulator or physical device.

## 1. Initial Setup

Before running the app for the first time, ensure dependencies are installed:

```bash
flutter pub get
```

For iOS, you also need to install the pods:

```bash
cd ios
pod install
cd ..
```

## 2. Running in Development Mode

To run the app on your connected device or simulator:

```bash
flutter run
```

If you have multiple devices connected, you can specify one:
```bash
flutter devices # List devices
flutter run -d <DEVICE_ID>
```

## 3. Building for Release

### Android (APK)
```bash
flutter build apk --release
```

### iOS (Build Archive)
```bash
flutter build ios --release
```

## 4. About Playora

Playora is a sports facility booking and management application. It allows users to:
- Browse nearby grounds.
- View ground details and categories.
- Book slots for various sports.
- Manage profiles and bookings.

> [!NOTE]
> Ensure you have your Google Services files (`google-services.json` for Android and `GoogleService-Info.plist` for iOS) correctly placed in their respective folders if you are setting up a new environment.
