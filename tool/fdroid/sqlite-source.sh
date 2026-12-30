#!/usr/bin/env bash
# Run after configure_build.dart, in a disposable F-Droid build directory.
set -euo pipefail
cd "$(dirname "$0")/../.."
source_dir=.dart_tool/fdroid-sqlite
mkdir -p "$source_dir"
archive="$source_dir/sqlite-amalgamation-3540000.zip"
if [[ ! -f "$archive" ]]; then
  curl -fsSL --retry 3 https://www.sqlite.org/2026/sqlite-amalgamation-3540000.zip -o "$archive.part"
  mv "$archive.part" "$archive"
fi
echo "68e913b0fe8ec6b4e5f391c594a28872884e80d6cd042a1e50c957be46b5aa4d  $archive" | sha256sum -c -
unzip -p "$archive" sqlite-amalgamation-3540000/sqlite3.c > "$source_dir/sqlite3.c"
# Keep the package's default SQLite compiler flags and compile with the target NDK.
if grep -q '^hooks:' pubspec.yaml; then
  echo 'Unexpected native hook configuration. Start with a clean export.' >&2
  exit 1
fi
cat >> pubspec.yaml <<EOF

hooks:
  user_defines:
    sqlite3:
      source: source
      path: $source_dir/sqlite3.c
EOF
