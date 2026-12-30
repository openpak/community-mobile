#!/usr/bin/env bash
# Fetch only the SDK source tree and protocol submodule needed for Dart.
set -euo pipefail
cd "$(dirname "$0")/../.."
work="$PWD/.dart_tool/fdroid-livekit"
sdk="$work/sdk"
repodir="$work/sdk.git"
sha=d3946c222a6fa9e87912f3fd6264fd9d8c2f19da
mkdir -p "$sdk"
if [[ ! -d "$repodir" ]]; then
  git clone --bare --depth=1 --single-branch --branch livekit-ffi/v0.16.0 \
    --filter=blob:limit=800k https://github.com/livekit/rust-sdks.git "$repodir"
fi
sdk_git() { git --git-dir="$repodir" --work-tree="$sdk" "$@"; }
test "$(sdk_git rev-parse HEAD)" = "$sha"
sdk_git ls-tree -r --name-only HEAD | grep -Ev '\.(onnx|mp4|wav|gif|png|jpg|mov|webp|zip|webm|bin|tflite|aar|so)$' >"$work/paths"
sdk_git checkout HEAD --pathspec-from-file="$work/paths"
protocol=$(sdk_git rev-parse HEAD:livekit-protocol/protocol)
mkdir -p "$sdk/livekit-protocol/protocol"
if [[ ! -d "$work/protocol.git" ]]; then
  git init --bare "$work/protocol.git"
fi
git --git-dir="$work/protocol.git" fetch --depth 1 https://github.com/livekit/protocol.git "$protocol"
git --git-dir="$work/protocol.git" archive "$protocol" | tar -xf - -C "$sdk/livekit-protocol/protocol"
cd "$sdk"
export CARGO_PROFILE_RELEASE_LTO=off CARGO_PROFILE_RELEASE_CODEGEN_UNITS=8
export CARGO_BUILD_JOBS=2
export RUSTUP_TOOLCHAIN=1.100.1
ndk="${ANDROID_NDK_HOME:-$ANDROID_HOME/ndk/28.2.13676358}/toolchains/llvm/prebuilt/linux-x86_64/bin"
for target in aarch64-linux-android armv7-linux-androideabi x86_64-linux-android;do
  cc=${target/armv7-/armv7a-}
  suffix=${target//-/_}
  export "CC_$suffix=$ndk/${cc}24-clang" "CXX_$suffix=$ndk/${cc}24-clang++" "AR_$suffix=$ndk/llvm-ar"
  export "CARGO_TARGET_${suffix^^}_LINKER=$ndk/${cc}24-clang"
  export "CARGO_TARGET_${suffix^^}_RUSTFLAGS=-C link-arg=-Wl,-z,max-page-size=16384"
  cargo rustc --release --locked --target "$target" -p livekit-ffi --lib --crate-type cdylib --no-default-features --features core-modules
  "$ndk/llvm-strip" --strip-unneeded "target/$target/release/liblivekit_ffi.so"
done
