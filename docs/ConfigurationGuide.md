# Configuration Guide

This guide covers common customization tasks for the Playora app.

---

## 1. How to Change Server URL

The server URL is centrally managed in the `app_constants.dart` file.

1.  Open [app_constants.dart](file:///Users/sufyan/Documents/OfficeProjects/play_ora_flutter/lib/utils/app_constants.dart).
2.  Locate the `serverUrl` constant:
    ```dart
    static const String serverUrl = 'https://playora.businessholics.com';
    ```
3.  Replace the URL with your new server endpoint.
4.  Restart the application for changes to take effect.

---

## 2. How to Change App Name

### Android
1.  Open [AndroidManifest.xml](file:///Users/sufyan/Documents/OfficeProjects/play_ora_flutter/android/app/src/main/AndroidManifest.xml).
2.  Locate the `android:label` attribute in the `<application>` tag:
    ```xml
    <application
        android:label="Playora"
        ...
    ```
3.  Change `"Playora"` to your desired name.

### iOS
1.  Open [Info.plist](file:///Users/sufyan/Documents/OfficeProjects/play_ora_flutter/ios/Runner/Info.plist).
2.  Locate the `CFBundleDisplayName` key:
    ```xml
    <key>CFBundleDisplayName</key>
    <string>Playora</string>
    ```
3.  Change `<string>Playora</string>` to your desired name.

---

## 3. How to Change App Icon

Playora uses the `flutter_launcher_icons` package for easy icon management.

1.  Place your new icon image in `assets/images/app_icon.png` (overwrite the existing one or update the path in `pubspec.yaml`).
2.  Open [pubspec.yaml](file:///Users/sufyan/Documents/OfficeProjects/play_ora_flutter/pubspec.yaml).
3.  Ensure the configuration is correct:
    ```yaml
    flutter_launcher_icons:
      android: true
      ios: true
      image_path: "assets/images/app_icon.png"
    ```
4.  Run the following command in your terminal:
    ```bash
    flutter pub run flutter_launcher_icons
    ```

---

## 4. Stripe Setup & Key Guideline

The Stripe publishable key is stored in `app_constants.dart`.

1.  Get your **Publishable Key** from the [Stripe Dashboard](https://dashboard.stripe.com/apikeys).
2.  Open [app_constants.dart](file:///Users/sufyan/Documents/OfficeProjects/play_ora_flutter/lib/utils/app_constants.dart).
3.  Update the `stripePublishableKey` constant:
    ```dart
    static const String stripePublishableKey = 'pk_test_...';
    ```

> [!WARNING]
> Never hardcode your **Secret Key** in the Flutter app. Secret keys should only be used on your backend server.

### iOS Stripe Configuration
Ensure you have the following in your `Podfile` (if not already present):
```ruby
platform :ios, '13.0'
```
Stripe requires at least iOS 13.0.
