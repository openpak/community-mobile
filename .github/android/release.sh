#!/usr/bin/env bash
# Validate the package metadata before downloading any build dependencies.
set -euo pipefail
properties=tool/release/android_release_version.properties
version=$(sed -n 's/^versionName=//p' "$properties")
base=$(sed -n 's/^versionCode=//p' "$properties")
[[ $version =~ ^20[0-9]{2}\.([1-9]|1[0-2])\.[1-9][0-9]*$ && $base =~ ^[1-9][0-9]*$ ]]
tag="fdroid-community-v$version"
[[ ${GITHUB_REF:-} == "refs/tags/$tag" ]]
case "$1" in
  armeabi-v7a) code=${base}1;;
  arm64-v8a) code=${base}2;;
  x86_64) code=${base}3;;
  *) exit 2;;
esac
recipe=tool/fdroid/org.openpak.community.yml
test "$(grep -Fxc "    commit: $tag" "$recipe")" = 3
grep -Fxq "    versionCode: $code" "$recipe"
printf '%s %s\n' "$version" "$code"
