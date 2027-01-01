#!/usr/bin/env bash
set -euo pipefail
abi=$1
release=$(bash .github/android/release.sh "$abi")
read -r version code <<< "$release"
test "${GITHUB_ACTIONS:-}" = true
pkg=org.openpak.community
rev=$(git rev-parse HEAD)
test "$rev" = "$GITHUB_SHA"
name=OpenPak-Community-$version
image=registry.gitlab.com/fdroid/fdroidserver@sha256:dee12d536b891127ee984a699ce6542486f652b740f9f8ed56a9fa5b9c8a2bf2
root=$(mktemp -d "$RUNNER_TEMP/catalogue.XXXXXXXX")
export TMPDIR=$root/tmp
work=$root/work
src=$work/build/$pkg
mkdir -p "$TMPDIR" "$root/guest" "$work"/{metadata,srclibs,build/srclib} candidate
# These directories are disposable tools on a hosted runner.
sudo rm -rf /usr/share/dotnet /opt/ghc /usr/local/lib/android/sdk/system-images /usr/local/share/boost /opt/hostedtoolcache/CodeQL
df -h "$RUNNER_TEMP"
sdk="$ANDROID_HOME"
ndk=$sdk/ndk/28.2.13676358
if [[ ! -x "$ndk/toolchains/llvm/prebuilt/linux-x86_64/bin/clang" ]]; then
  "$sdk/cmdline-tools/latest/bin/sdkmanager" --install 'ndk;28.2.13676358'
fi
fetch() {
  git init -q "$1"
  git -C "$1" remote add origin "$2"
  git -C "$1" fetch --no-tags --depth=1 origin "$3"
  git -C "$1" checkout --detach FETCH_HEAD
  test "$(git -C "$1" rev-parse HEAD)" = "$3"
}
url=https://github.com/openpak/community-mobile.git
fetch "$src" "$url" "$rev"
git -C "$src" submodule update --init --depth 1 --jobs 2
test -z "$(git -C "$src" status --porcelain)"
if [[ "$abi" = arm64-v8a ]]; then
  git -C "$src" archive --format=tar --prefix="$name/" HEAD > "$root/src.tar"
  for sub in dart_sdk fluxer;do
    ref=$(git -C "$src" rev-parse "HEAD:$sub")
    test "$(git -C "$src/$sub" rev-parse HEAD)" = "$ref"
    git -C "$src/$sub" archive --format=tar --prefix="$name/$sub/" "$ref" > "$root/sub.tar"
    tar --concatenate --file="$root/src.tar" "$root/sub.tar"
  done
  gzip -n -2c "$root/src.tar" > "candidate/$name-source.tar.gz"
  rm "$root/src.tar" "$root/sub.tar"
  python3 .github/android/source.py "$src" "$rev" "candidate/$name-source.tar.gz"
fi
fetch "$root/server" https://gitlab.com/fdroid/fdroidserver.git 08c94c9e0062da004b841727164a55301127d07b
git clone --quiet --depth=1 --branch 3.50.2 https://github.com/flutter/flutter.git "$work/build/srclib/flutter"
test "$(git -C "$work/build/srclib/flutter" rev-parse HEAD)" = 7ba05ddf9b7af365a5d690bd7c42718d74a17a75
printf 'git %s' "$url" > "$work/build/.fdroidvcs-$pkg"
printf 'RepoType: git\nRepo: https://github.com/flutter/flutter.git\n' > "$work/srclibs/flutter.yml"
sed "s/^    commit: fdroid-community-v.*/    commit: $rev/" "$src/tool/fdroid/$pkg.yml" > "$work/metadata/$pkg.yml"
sudo chown -R 1000:1000 "$work" "$root/server" "$root/guest"
sudo chmod 1777 "$root/guest"
docker run --rm --user 1000:1000 --cpus=3 --memory=10g \
  -v "$root/guest:/tmp" -v "$work:/work" -v "$root/server:/server:ro" \
  -v "$ndk:/opt/android-sdk/ndk/28.2.13676358:ro" \
  -v "$PWD/.github/android:/checks:ro" "$image" bash /checks/guest.sh "$pkg:$code"
apk="candidate/$name-$abi.apk"
sudo cp "$work/tmp/${pkg}_$code.apk" "$apk"
sudo chown "$(id -u):$(id -g)" "$apk"
"$sdk/build-tools/36.0.0/aapt" dump badging "$apk" > "$root/info"
grep -F "package: name='$pkg' versionCode='$code' versionName='$version'" "$root/info"
grep -Fx "sdkVersion:'25'" "$root/info"
grep -Fx "targetSdkVersion:'36'" "$root/info"
grep -Fx "native-code: '$abi'" "$root/info"
grep -F android.permission.POST_NOTIFICATIONS "$root/info"
if grep -q 'com.google.android.c2dm.permission.RECEIVE' "$root/info";then exit 1;fi
python3 tool/check_android_distributor.py "$apk"
python3 .github/android/manifest.py community "$apk"
python3 .github/android/locales.py "$apk" "$code"
sha256sum candidate/*
