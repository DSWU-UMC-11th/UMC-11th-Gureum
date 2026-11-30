# Week 10 release verification

## Release metadata

- App name: `MovieLog`
- Version: `1.0.0+1`
- Android namespace: `com.makeus.movielog`
- Android application ID: `com.makeus.movielog.app`
- Android release permission: `INTERNET`
- Launcher icon: generated with `flutter_launcher_icons`
- Native splash: generated with `flutter_native_splash` using `#FAF9F5`
- About screen: app version from `package_info_plus` and the required TMDB attribution

## Sensitive files

- `.env`: ignored by Git and token value never captured
- `android/key.properties`: ignored by Git
- upload keystore: stored outside the repository
- APK: signed with the upload certificate; APK and keystore SHA-256 fingerprints match

## Verification results

| Check | Result | Evidence |
| --- | --- | --- |
| `flutter analyze` | Success | No issues found |
| `flutter test` | Success | 25 tests passed |
| Release APK build | Success | `build/app/outputs/flutter-apk/app-release.apk` |
| APK signature | Success | v2 signature verified; upload certificate fingerprint matched |
| About/TMDB attribution | Success | `docs/screenshots/week10-about.png` |
| Emulator installation | Not verified | Available AVDs remained `offline` after relaunch |
| Release smoke test | Partially verified | Build/signature and About screen verified; device-only flow not claimed |
| iOS challenge | Not verified | Windows host has no Xcode |

## Troubleshooting

Problem: Gradle dependency and Android SDK downloads intermittently failed because Java could not resolve Google, Maven Central, and Gradle plugin hosts.

Fix: resolved the hosts with public DNS, restarted the Gradle daemon with an explicit temporary Java hosts file, and retried the build. The Android SDK platforms and CMake installation then completed.

Problem: Kotlin incremental compilation failed because the project and Pub cache were on different Windows drives.

Fix: set `kotlin.incremental=false` in `android/gradle.properties`, cleaned the project, and rebuilt. The signed release APK was generated successfully.

Remaining limitation: both installed AVDs stayed in ADB `offline` state, so APK installation and the full device smoke test are recorded as not verified rather than success.
