#!/usr/bin/env bash
# Verify the built stable APK itself, regardless of its filename.
set -euo pipefail
apk=${1:?Pass the stable Community APK}
tools=${ANDROID_BUILD_TOOLS:-${ANDROID_HOME:?Set ANDROID_HOME}/build-tools/36.0.0}
"$tools/apksigner" verify "$apk"
badging=$("$tools/aapt" dump badging "$apk")
if ! grep -Fq "package: name='org.openpak.community' " <<<"$badging" ||
   ! grep -Fxq "application-label:'OpenPak Community'" <<<"$badging"; then
    echo "Expected the standalone OpenPak Community package and label" >&2
    exit 1
fi
python3 "$(dirname "$0")/build_notification_icon.py" --apk "$apk" --aapt2 "$tools/aapt2"
python3 - "$apk" <<'PY'
import sys
from zipfile import ZipFile

with ZipFile(sys.argv[1]) as apk:
    files = set(apk.namelist())
abis = {name.split('/')[1] for name in files
        if name.startswith('lib/') and name.endswith('.so') and name.count('/') == 2}
if not abis:
    sys.exit('No Android native libraries')
for abi in sorted(abis):
    for lib in ('libflutter.so', 'libfluxer_markdown_parser.so', 'libfluxer_altcha.so'):
        if f'lib/{abi}/{lib}' not in files:
            sys.exit(f'Incomplete Android package for {abi}: missing {lib}')
print('Verified Android runtime libraries for ' + ', '.join(sorted(abis)))
PY
echo "Verified signed OpenPak Community APK (org.openpak.community)"
