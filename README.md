## Hisper Assessment – Video Collaboration Demo

A Flutter demo that mimics an Amazon Chime–style 1:1 meeting experience with:

- Clean architecture (core/data/bloc/presentation layers)
- BLoC for state management + GetIt DI
- Mock REST API with Dio + Hive caching
- Android platform channel for local and remote (mock) video surfaces built with `SurfaceView`
- Manual meeting-code joins so multiple devices can use the same meeting ID

> **Note**: The “remote participant” view plays a looped sample video/audio stream via the custom platform view. Replace this mock layer with the real Amazon Chime SDK when wiring up production infrastructure.

---

### Project Structure

```
lib/
 ├── main.dart                // Hive + DI + app
 ├── app.dart                 // global providers + router
 ├── core/                    // constants, errors, services, utils
 ├── data/                    // models, repositories, local/remote sources
 ├── bloc/                    // auth, users, video call BLoCs
 └── presentation/            // splash, login, users, video-call, shared widgets
android/app/src/main/kotlin/  // Platform channel + platform views
```

---

### Getting Started

1. **Install dependencies**
   ```bash
   flutter pub get
   ```
2. **Generate native splash (optional)**
   ```bash
   flutter pub run flutter_native_splash:create
   ```
3. **Run the app**
   ```bash
   flutter run
   ```
   Prefer a physical Android device to exercise the camera preview.

---

### Mock API & Data

All network calls are simulated locally inside `MockApiService`:

| Endpoint          | Path            | Response                                                        |
|-------------------|-----------------|------------------------------------------------------------------|
| Login             | `POST /login`   | Token for `test@demo.com / 123456`                               |
| Users             | `GET /users`    | Static list of two mock users from `https://i.pravatar.cc`       |
| Start meeting     | `POST /start`   | `{ meetingId: "MEET123456", attendeeId: "ATTENDEE001" }`         |

The repositories add artificial delays to emulate network latency and write-through cache the results to Hive for offline scenarios.

---

### Platform Channel

File: `android/app/src/main/kotlin/com/example/hisper_assesment/MainActivity.kt`

- Registers two `SurfaceView`-based platform views:
  - `local-video-view`: opens the device’s front camera
  - `remote-video-view`: plays a looped MP4 + audio sample to mimic the remote participant
- Exposes a `MethodChannel` (`com.example.hisper_assesment/video`) with:
  - `startLocalVideo`, `stopLocalVideo`
  - `startRemoteVideo`, `stopRemoteVideo`
  - `toggleMute`, `toggleCamera`
  - `connectRemoteUser`, `disconnectRemoteUser`
- BLoC calls these methods through `VideoPlatformService`, so when two devices join with the same meeting ID they both see synchronized mock streams based on that ID.

To replace with the real Amazon Chime SDK:
1. Add the Chime SDK dependency to `build.gradle` / `Podfile`.
2. Swap the `RemoteMockPlatformView` with Chime’s video tile bindings.
3. Implement a backend endpoint that provisions Chime meetings/attendees and pass those credentials through the existing repository/channel pipeline.

---

### Permissions & Platform Setup

| Platform | File                                      | Notes                                                             |
|----------|-------------------------------------------|-------------------------------------------------------------------|
| Android  | `AndroidManifest.xml`                     | Camera, microphone, internet, wake lock, orientation safe configs |
| iOS      | `ios/Runner/Info.plist`                   | `NSCameraUsageDescription`, `NSMicrophoneUsageDescription`        |

At runtime the app requests camera/mic access using `permission_handler`. Users must accept to enter a meeting.

---

### Build / Release

```bash
# Analyze / format
flutter analyze
flutter test

# Android release
flutter build apk --release

# iOS release
flutter build ipa --release
```

---
### CI/CD Pipeline

This project includes GitHub Actions workflows for automated testing and builds:

#### Continuous Integration (`.github/workflows/ci.yml`)

Runs on every push and pull request to `main`, `master`, or `develop`:

- **Analyze & Test**: Code formatting, static analysis, and unit tests
- **Build Android**: Generates APK and App Bundle artifacts
- **Build iOS**: Generates iOS build (macOS runners only)
- **Android Lint**: Runs Gradle lint checks

#### Continuous Deployment (`.github/workflows/cd.yml`)

Runs on tag pushes (e.g., `v1.0.0`) or manual workflow dispatch:

- **Release Build**: Creates release artifacts
- **GitHub Release**: Automatically uploads APK/App Bundle to GitHub Releases

**To create a release:**
```bash
git tag v1.0.0
git push origin v1.0.0
```

Or use the GitHub Actions UI to manually trigger a build with custom options.

**Workflow Features:**
- ✅ Flutter version caching for faster builds
- ✅ Parallel job execution
- ✅ Artifact retention (7 days for CI, permanent for releases)
- ✅ Automatic version extraction from `pubspec.yaml`

---

### Feature Highlights

- **Splash screen**: checks Hive for an existing auth token
- **Login**: form validation, password visibility toggle, improved UI, stores token locally
- **User list**: loads from mock API, caches to Hive, allows manual meeting ID entry
- **Video call**: native platform views, mute/camera/share controls, meeting metadata display
- **Share screen (mock)**: toggles state to overlay the remote tile

---

### Next Steps (if converting to production)

1. Replace mock API with secure backend services.
2. Integrate Amazon Chime SDK (or another RTC stack) for real media transport.
3. Add encrypted token storage and robust error monitoring.
4. Support iOS platform views with a matching native implementation.


A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
