#!/usr/bin/env bash
# MediaKit's normal download bundles this JNI bridge alongside mpv.
set -euo pipefail
cd "$(dirname "$0")/../.."
work=.dart_tool/fdroid-media-helper
plugin=.dart_tool/fdroid-mpv/android/src/main
test -f "$plugin/java/com/alexmercerind/mediakitandroidhelper/MediaKitAndroidHelper.java"
mkdir -p "$work"
rev=42054e5d479f39ccbb0ae604862e2bcaf59b74c2
source_url="https://raw.githubusercontent.com/media-kit/media-kit-android-helper/$rev"
fetch() {
  local file="$work/${1##*/}"
  if [[ ! -f "$file" ]]; then
    curl -fsSL --retry 3 "$source_url/$1" -o "$file.part"
    mv "$file.part" "$file"
  fi
  echo "$2  $file" | sha256sum -c -
}
fetch app/src/main/cpp/native-lib.cpp 5116677cae597015cf0c7481fa6db2b071355f11663fb42840aeec04b528286b
fetch LICENSE 2e3000f38718f050869d57540c288c661a446f64df1ba4ea4764df552b04a331
mkdir -p "$plugin/assets"
cp "$work/LICENSE" "$plugin/assets/MediaKitAndroidHelper.LICENSE"
ndk="${ANDROID_NDK_HOME:-$ANDROID_HOME/ndk/28.2.13676358}/toolchains/llvm/prebuilt/linux-x86_64/bin"
build_helper() {
  local out="$plugin/jniLibs/$1" lib=libmediakitandroidhelper.so
  mkdir -p "$out"
  "$ndk/${2}25-clang++" -std=c++17 -O2 -fPIC -shared -static-libstdc++ \
    -Wl,--exclude-libs,ALL,-z,defs,-z,max-page-size=16384,-soname,"$lib" \
    "$work/native-lib.cpp" -landroid -llog -o "$out/$lib"
  "$ndk/llvm-strip" --strip-unneeded "$out/$lib"
}
build_helper armeabi-v7a armv7a-linux-androideabi
build_helper arm64-v8a aarch64-linux-android
build_helper x86_64 x86_64-linux-android
