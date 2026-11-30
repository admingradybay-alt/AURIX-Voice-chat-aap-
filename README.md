# AURIX

AURIX is a Flutter-based Android community and voice-chat app.

## Android application ID

`com.aurix.app`

The Android Gradle namespace and application ID are both configured as `com.aurix.app`.

## Requirements

- Flutter SDK (stable)
- Android Studio or Android SDK command-line tools
- Android SDK and an Android emulator or device

## Run locally

1. Install Flutter and the Android SDK.
2. From the repository root, run:

   ```bash
   flutter create --platforms=android --org com.aurix .
   flutter pub get
   flutter run
   ```

3. Confirm the Android application ID in `android/app/build.gradle` remains `com.aurix.app`.

## Current status

This repository contains the initial Flutter app scaffold and Android package configuration. Authentication, voice rooms, messaging, wallet, moderation, and admin features are not implemented yet.
