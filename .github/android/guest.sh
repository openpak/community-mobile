#!/usr/bin/env bash
set -eu
source /etc/profile.d/bsenv.sh
cd /work
export ANDROID_HOME=/opt/android-sdk
export HOME=/home/vagrant
export GRADLE_USER_HOME=$HOME/.gradle
export PYTHONPATH=/server:/server/examples
export PATH=/server:/usr/local/bin:$PATH
export PYTHONUNBUFFERED=true
export TMPDIR=/tmp
mkdir -p tmp logs unsigned
fdroid --version
java -version
fdroid build --verbose --test --on-server --no-refresh --no-tarball "$1"
python3 - "${1%:*}_${1#*:}.apk" <<'PY'
from fdroidserver import common, scanner
from types import SimpleNamespace
import sys
common.options = SimpleNamespace(verbose=False, json=False, refresh_scanner=False, exit_code=False)
common.get_config()
if scanner.scan_binary("tmp/" + sys.argv[1]):
    raise SystemExit("F-Droid binary scan failed")
print("F-Droid APK scan passed")
PY
