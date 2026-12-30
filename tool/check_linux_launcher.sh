#!/usr/bin/env bash
# Validate the stable bundle's callback registration without opening a browser.
set -euo pipefail
export LC_ALL=C
entry=$(realpath "${1:?pass the generated org.openpak.community.desktop file}")
[[ $(basename "$entry") == org.openpak.community.desktop ]]
desktop-file-validate "$entry"
grep -Fxq 'Name=OpenPak Community' "$entry"
grep -Fxq 'Icon=org.openpak.community' "$entry"
grep -Fxq 'Exec=openpak_community %u' "$entry"
grep -Fxq 'MimeType=x-scheme-handler/org.openpak.community;' "$entry"
sandbox=$(mktemp -d "${TMPDIR:?set TMPDIR to a scratch directory}/community-xdg.XXXXXXXX")
trap 'rm -rf -- "$sandbox"' EXIT
export HOME="$sandbox" XDG_CONFIG_HOME="$sandbox/config" XDG_DATA_HOME="$sandbox/data"
export XDG_DATA_DIRS="$sandbox/system" XDG_CONFIG_DIRS="$sandbox/etc" XDG_CACHE_HOME="$sandbox/cache"
export PATH="$sandbox/bin:$PATH"
apps="$XDG_DATA_HOME/applications"
mkdir -p "$apps" "$sandbox/bin" "$XDG_CONFIG_HOME"
ln -s /usr/bin/true "$sandbox/bin/openpak_community"
cat > "$apps/com.fluxer.oxygen.desktop" <<'STOCK'
[Desktop Entry]
Type=Application
Name=Fluxer
Exec=/usr/bin/true %u
MimeType=x-scheme-handler/fluxer;
STOCK
printf '[Default Applications]\nx-scheme-handler/fluxer=com.fluxer.oxygen.desktop\n' > "$XDG_CONFIG_HOME/mimeapps.list"
cp "$entry" "$apps/"
update-desktop-database "$apps"
for pair in org.openpak.community=org.openpak.community fluxer=com.fluxer.oxygen; do
  mime="x-scheme-handler/${pair%=*}"
  expected="${pair#*=}.desktop"
  result=$(gio mime "$mime")
  [[ ${result%%$'\n'*} == *": $expected" ]]
  echo "$mime -> $expected"
done
