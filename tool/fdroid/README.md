# Community Android catalogue candidate

Use a disposable checkout with both submodules initialized. The recipe
targets Android SDK 37, NDK r28c, JDK 21, Flutter 3.50.2 and Rust 1.100.1.
It rewrites the working pubspec. Run `bash tool/fdroid/build.sh` from the
repository root. The stable UnifiedPush APK is unsigned.

The catalogue recipe pins the reviewed source commit. Its Debian build
worker installs `build-essential`, `cmake`, `ninja-build`, `pkg-config`,
`protobuf-compiler` and `xz-utils` before building. For a local build,
install those packages first. Set `ANDROID_NDK_HOME` to the r28c directory
if it is outside `$ANDROID_HOME/ndk/28.2.13676358`.

Check the cleanup list on the pinned public checkout before building.
F-Droid requires every `rm` pattern to match. The checkout already
excludes Windows binary libraries. The gateway directory comes from
the submodule and must exist before source preparation.

### Memory on build workers

The catalogue recipe runs Flutter assembly with `--resource-pool-size=1`
in the disposable Flutter 3.50.2 checkout. This serializes the Android
architecture compilers. It also sets a single Gradle worker, compiles
Kotlin in process and limits Cargo to two jobs. A universal APK built
with a 9 GiB container limit. A single Gradle worker alone still allowed
three concurrent `gen_snapshot` processes and exhausted that limit.
The recipe checks the patched invocation. Review the Gradle helper
when upgrading Flutter. Running `build.sh` alone skips these settings.

### Native dependencies

The SQLite hook compiles SQLite 3.54.0 for each target with the Android NDK.
The source archive is pinned by SHA-256. For an offline build, cache the same
archive at `.dart_tool/fdroid-sqlite/sqlite-amalgamation-3540000.zip` before
running the build. When updating it, verify the SHA3-256 of sqlite3.c against
the [SQLite release log](https://www.sqlite.org/releaselog/3_54_0.html).

The Dart binding for LiveKit FFI 0.16.0 uses the pinned Rust SDK with
`core-modules` and the SDK's protocol submodule. The build requires Python
3, Git, Protobuf's protoc and the Android NDK on a Linux x86-64 host.
The Android hook packages a separate shared library for each architecture.
It fails if the local build is missing. To change versions, update the SDK
commit, tag and Dart package check together. Compare exported symbols and
test a voice call before shipping.

The experimental catalogue recipe uses Android 7.1 (API 25) for
`dev.edde746:mpv-android:0.1.0` from Maven Central. This replaces the
MediaKit plugin's GitHub JAR downloader in an isolated copy. The regular
Android build keeps its original minimum. Confirm device compatibility,
in-app playback and distribution terms before a release.

Before proposing a release, run `python3 tool/check_support.py` and
`python3 tool/check_android_distributor.py <apk>`. Check the F-Droid source
and APK scans separately. Review media playback dependencies before tagging. A clean APK scan cannot establish their provenance.

### Android playback checks

The catalogue build copies `tool/fdroid/android-libmpv.txt` into the
Android license screen in the disposable checkout. Check the component
versions against the AAR and the packaged libraries when updating mpv.
Keep its original notices in the APK. Run
`python3 tool/check_support.py --apk <apk>` to check compiled documentation
labels and support links for every architecture.


The Maven mpv package does not provide MediaKit's JNI bridge. The
`media-helper.sh` step compiles that bridge from the pinned
[MediaKit Android helper source](https://github.com/media-kit/media-kit-android-helper/tree/42054e5d479f39ccbb0ae604862e2bcaf59b74c2)
for ARM, ARM64 and x86-64. The build verifies SHA-256 for the C++ file and
MIT license and packages the license as `assets/MediaKitAndroidHelper.LICENSE`.
For offline use, cache `native-lib.cpp` and `LICENSE` in
`.dart_tool/fdroid-media-helper/`. A failed checksum stops the build.

The recipe runs `python3 tool/fdroid/check-media.py <apk>` to check the
libraries for every packaged Flutter architecture. Test a real attachment
through the Flutter player as well. If the bridge is missing, mpv can still
decode on its own while MediaKit fails to resolve its Android files directory.

## Catalogue updates

Publish the source archive, all three signed APKs and SHA256SUMS together
on the same release. Use a tag such as `fdroid-community-v2027.1.3` after verifying the
Android version name and code against the finished APK. Keep the listing,
screenshots and versioned release notes under `fastlane/metadata/android/en-US`.
Run `flutter test test/build/fdroid_dart_defines_test.dart test/build/sync_android_release_version_test.dart` to check the Flutter pin, release versions and localized notes.
Submit only `metadata/org.openpak.community.yml` to fdroiddata.
Run `fdroid checkupdates --auto org.openpak.community` in a clean catalogue
checkout and inspect the resulting recipe before requesting inclusion.

### Architecture-specific downloads

The F-Droid template builds one package per architecture. The ordinary
local build still produces a universal APK. For base version code 3217,
the catalogue uses the following mapping.

| Flutter target | Android ABI | Version code |
| --- | --- | --- |
| android-arm | armeabi-v7a | 32171 |
| android-arm64 | arm64-v8a | 32172 |
| android-x64 | x86_64 | 32173 |

Keep the targets in that order. Each code is ten times the base plus
the row number, so every new group sorts above the preceding one.
Keep the highest code in CurrentVersionCode. Copy release notes to each
derived code's file in fastlane/metadata/android/en-US/changelogs.
A universal APK with an unscaled code cannot update a split installation
with a larger code. Keep the same signing identity across catalogue
updates and verify upgrades on each supported architecture.

Use the Git commit time for the build timestamp on all architectures.
The source template uses the release tag. In fdroiddata, replace all three
commit fields with the full Git SHA resolved from that tag. Keep the tag
pattern for update discovery. Check each resulting APK with aapt and
verify its native libraries, release notes and UnifiedPush receiver.

## Interface and listing translations

Edit the ARB resources in `lib/l10n`. The English template defines
the placeholders for player totals, dates and links. Keep technical
identifiers and player-provided text unchanged. Run `flutter gen-l10n`
and `dart format lib/l10n/generated`, then run
`flutter test test/features/forum/openpak_language_test.dart` and
the community board and event detail tests. Run `python3 tool/check_support.py`
to check support links. The language test also verifies that the channel settings
path and app name survive translation in all eleven catalogue locales.

Keep the short description, full description and release notes for each
architecture under `fastlane/metadata/android/<locale>`. The catalogue
uses en-US, de-DE, es-ES, fr-FR, it-IT, ja-JP, ko-KR, nl-NL, pl-PL, pt-PT
and ru-RU. The app also retains its existing regional language choices.
