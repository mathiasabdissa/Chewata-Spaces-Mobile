# Flutter Setup Guide (Mac & iOS)

This guide provides a step-by-step process to set up your development environment for Playora on macOS to target iOS and Android.

## Prerequisites

-   **macOS**: Latest stable version is recommended.
-   **Disk Space**: At least 10 GB (SSD recommended).
-   **Tools**: `git`, `curl`, `unzip`.

---

## 1. Install Flutter SDK

1.  Download the latest stable Flutter SDK from the [official website](https://docs.flutter.dev/get-started/install/macos).
2.  Extract the file in your preferred location (e.g., `~/development`).
3.  Add Flutter to your PATH:
    ```bash
    export PATH="$PATH:`pwd`/flutter/bin"
    ```
    *Add this to your `~/.zshrc` or `~/.bash_profile` to make it permanent.*
4.  Run `flutter doctor` to check for any missing dependencies.

## 2. iOS Setup (Xcode)

1.  **Install Xcode**: Download from the Mac App Store.
2.  **Configure Command Line Tools**:
    ```bash
    sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
    sudo xcodebuild -runFirstLaunch
    ```
3.  **Install CocoaPods**:
    ```bash
    sudo gem install cocoapods
    ```
4.  **Accept Xcode License**:
    ```bash
    sudo xcodebuild -license
    ```

## 3. Android Setup (Android Studio)

1.  **Download Android Studio**: Install from the [official site](https://developer.android.com/studio).
2.  **Install Flutter & Dart Plugins**: Go to Settings -> Plugins and search for "Flutter".
3.  **Configure Android SDK**: Ensure "Android SDK Command-line Tools" is installed in SDK Manager -> SDK Tools.
4.  **Accept Licenses**:
    ```bash
    flutter doctor --android-licenses
    ```

## 4. Final Verification

Run `flutter doctor` again. Everything should have a green checkmark (except maybe Chrome/Web if you don't need it).

```bash
flutter doctor
```

> [!TIP]
> Use an IDE like **VS Code** or **Android Studio** with the Flutter extension for the best development experience.
