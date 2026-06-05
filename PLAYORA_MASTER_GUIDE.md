# Playora: Complete Master Documentation Guide

This document provides a complete, end-to-end guide for the Playora Flutter project, from setting up your machine from scratch to advanced configurations and running the app.

---

## 📋 Table of Contents
1. [Flutter Complete Setup (Scratch to End)](#1-flutter-complete-setup)
2. [How to Run Playora](#2-how-to-run-playora)
3. [How to Change Server URL](#3-how-to-change-server-url)
4. [How to Change App Name (Android & iOS)](#4-how-to-change-app-name)
5. [How to Change App Icon](#5-how-to-change-app-icon)
6. [Stripe Setup & Key Guidelines](#6-stripe-setup--key-guidelines)

---

## 1. Flutter Complete Setup
This section covers the absolute beginning to a fully working environment on **macOS** for **iOS** and **Android**.

### Phase I: System Preparation
1.  **Check Terminal**: Open your terminal (Spotlight search "Terminal").
2.  **Install Homebrew** (Recommended for package management):
    ```bash
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    ```
3.  **Install Git**:
    ```bash
    brew install git
    ```

### Phase II: Install Flutter SDK
1.  **Download SDK**: Visit [Flutter macOS Install](https://docs.flutter.dev/get-started/install/macos) and download the latest stable Silicon (M1/M2/M3) or Intel zip.
2.  **Create Development Folder**:
    ```bash
    mkdir ~/development
    cd ~/development
    unzip ~/Downloads/flutter_macos_arm64_x.x.x-stable.zip
    ```
3.  **Setup PATH**:
    Open your shell profile (`nano ~/.zshrc` or `nano ~/.bash_profile`) and add:
    ```bash
    export PATH="$PATH:$HOME/development/flutter/bin"
    ```
    Save and exit (Ctrl+O, Enter, Ctrl+X). Then run:
    ```bash
    source ~/.zshrc
    ```
4.  **Verify**: Run `flutter --version`.

### Phase III: iOS Setup (Xcode)
1.  **Install Xcode**: Download from the Mac App Store.
2.  **Configure Tools**:
    ```bash
    sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
    sudo xcodebuild -runFirstLaunch
    ```
3.  **Install CocoaPods**:
    ```bash
    sudo gem install cocoapods
    ```
4.  **Accept License**: `sudo xcodebuild -license` (Press 'q' then type 'agree').

### Phase IV: Android Setup (Android Studio)
1.  **Install Android Studio**: [Download here](https://developer.android.com/studio).
2.  **SDK Manager**: Open Android Studio -> Settings -> Languages & Frameworks -> Android SDK -> SDK Tools. Ensure "Android SDK Command-line Tools (latest)" is checked.
3.  **Accept Android Licenses**:
    ```bash
    flutter doctor --android-licenses
    ```

---

## 2. How to Run Playora
Once your environment is ready:

1.  **Get Dependencies**:
    ```bash
    flutter pub get
    ```
2.  **Install iOS Pods**:
    ```bash
    cd ios && pod install && cd ..
    ```
3.  **Run Dev**:
    ```bash
    flutter run
    ```
4.  **Build Release**:
    - **Android (APK)**: `flutter build apk --release`
    - **iOS (IPA)**: `flutter build ios --release`

### 🔧 Running on macOS 13 (Ventura) & Emulator Troubleshooting

If you are running on macOS 13 (Ventura) or experience build/runtime failures on the Android emulator:

#### 1. Pinning Flutter SDK
Due to minimum deployment target restrictions on newer Dart releases, pin your local version to **Flutter `3.32.8`** (with Dart `3.8.1`). Create a `.fvmrc` in your project root:
```json
{
  "flutter": "3.32.8"
}
```
Run `fvm flutter pub get` to resolve dependencies.

#### 2. Stripe & Android SDK Configuration
Modern Stripe plugins require high compilation SDK levels. In `android/app/build.gradle.kts`:
- Set `compileSdk = 36`
- Set `minSdk = 23` (Android 6.0)
- Set `ndkVersion = "28.2.13676358"` (or your current stable local NDK version to prevent corrupted download attempts).

#### 3. Kotlin Gradle Plugin Mismatches
If you receive metadata compilation conflicts (e.g. metadata version 2.3.0 expected 2.1.0):
- Upgrade the Kotlin Gradle Plugin version in `android/settings.gradle.kts` to `"2.3.10"`.
- Migrate deprecated `kotlinOptions { jvmTarget = ... }` in `android/app/build.gradle.kts` to the new compiler options DSL:
```kotlin
kotlin {
    compilerOptions {
        jvmTarget.set(JvmTarget.JVM_11)
    }
}
```

#### 4. Emulator Getting Killed (Low Memory Killer)
If your app launches and immediately exits with `Lost connection to device` (specifically killed by `lowmemorykiller`):
- Shut down the emulator: `adb emu kill`
- Open `~/.android/avd/<your_device>.avd/config.ini`
- Update settings to allocate more RAM and heap size:
  ```ini
  hw.ramSize=4096
  vm.heapSize=512
  ```
- Restart the emulator and run the app again.

---

## 3. How to Change Server URL
The API base URL is located in the constants file.

- **File**: `lib/utils/app_constants.dart`
- **Line**: `static const String serverUrl = 'YOUR_NEW_URL';`

---

## 4. How to Change App Name
To change the visible name of the app on the phone's home screen:

### Android
- **File**: `android/app/src/main/AndroidManifest.xml`
- **Location**: Change `android:label="Playora"` under the `<application>` tag.

### iOS
- **File**: `ios/Runner/Info.plist`
- **Location**: Change `<string>Playora</string>` under the `<key>CFBundleDisplayName</key>`.

---

## 5. How to Change App Icon
Playora uses the `flutter_launcher_icons` automation.

1.  **Prepare Icon**: Place your new icon at `assets/images/app_icon.png`.
2.  **Check Config**: Ensure `pubspec.yaml` has the `flutter_launcher_icons` section pointing to this path.
3.  **Execute Generator**:
    ```bash
    flutter pub run flutter_launcher_icons
    ```

---

## 6. Stripe Setup & Key Guidelines
Configure payment integration securely.

### Update Keys
- **File**: `lib/utils/app_constants.dart`
- **Variable**: `stripePublishableKey`

### Guideline
1.  **Use Test Keys**: Always start with `pk_test_...` for development.
2.  **iOS Requirement**: Stripe requires iOS 13.0 or higher. Ensure `ios/Podfile` has `platform :ios, '13.0'`.
3.  **Security**: NEVER include your **Secret Key** (`sk_...`) in the Flutter codebase. It must ONLY reside on your backend server.

---

> [!NOTE]
> For any issues during installation, run `flutter doctor -v` and follow the suggestions provided by the tool.
