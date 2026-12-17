#!/usr/bin/env bash
# Needs: IMPL (java, cpp, ...), VERSION, EXE (path of the executable inside dist/MJLLauncher)
set -euo pipefail
: "${IMPL:?}" "${VERSION:?}" "${EXE:?}"
ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
APPDIR="$ROOT/AppDir"

rm -rf "$APPDIR"
mkdir -p "$APPDIR/usr/lib/mjl" "$ROOT/out"
cp -a "$ROOT/dist/MJLLauncher/." "$APPDIR/usr/lib/mjl/"
chmod +x "$APPDIR/usr/lib/mjl/$EXE"

cat > "$APPDIR/AppRun" <<RUN
#!/bin/sh
HERE="\$(dirname "\$(readlink -f "\$0")")"
exec "\$HERE/usr/lib/mjl/$EXE" "\$@"
RUN
chmod +x "$APPDIR/AppRun"

cp "$ROOT/packaging/appimage/mjl.desktop" "$APPDIR/mjl.desktop"
cp "$ROOT/assets/mjl.png" "$APPDIR/mjl.png"

curl -fsSL -o "$ROOT/appimagetool" \
  https://github.com/AppImage/appimagetool/releases/download/continuous/appimagetool-x86_64.AppImage
chmod +x "$ROOT/appimagetool"

APPIMAGE_EXTRACT_AND_RUN=1 ARCH=x86_64 "$ROOT/appimagetool" \
  "$APPDIR" "$ROOT/out/MJL-Launcher-$IMPL-$VERSION-x86_64.AppImage"
