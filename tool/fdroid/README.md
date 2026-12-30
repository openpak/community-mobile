# Community Android catalogue candidate

Use a disposable checkout with both submodules initialized. The recipe
targets Android SDK 37, NDK r28c, JDK 21, Flutter 3.50.2 and Rust 1.100.1.
It rewrites the working pubspec. Run `bash tool/fdroid/build.sh` from the
repository root. The stable UnifiedPush APK is unsigned.

The SQLite hook compiles SQLite 3.54.0 for each target with the Android NDK.
The source archive is pinned by SHA-256. For an offline build, cache the same
archive at `.dart_tool/fdroid-sqlite/sqlite-amalgamation-3540000.zip` before
running the build. When updating it, verify the SHA3-256 of sqlite3.c against
the [SQLite release log](https://www.sqlite.org/releaselog/3_54_0.html).

Before proposing a release, run `python3 tool/check_support.py` and
`python3 tool/check_android_distributor.py <apk>`. Check the F-Droid source
and APK scans separately. Review the LiveKit FFI and media playback native
dependencies before tagging. A clean APK scan cannot establish their provenance.
