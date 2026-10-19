#!/bin/sh

==============================================================================

dwm Patch Application Script

==============================================================================

set -e

PATCH_DIR="patches"
mkdir -p "$PATCH_DIR"

echo "==> Fetching patches..."

1. Autostart Patch

AUTOSTART_PATCH="dwm-autostart-20200610-f04ebab.diff"
AUTOSTART_URL="https://dwm.suckless.org/patches/autostart/$AUTOSTART_PATCH"

2. Systray Patch

SYSTRAY_PATCH="dwm-systray-6.4.diff"
SYSTRAY_URL="https://dwm.suckless.org/patches/systray/$SYSTRAY_PATCH"

3. Toggle Fullscreen Patch

FULLSCREEN_PATCH="dwm-togglefullscreen-6.2.diff"
FULLSCREEN_URL="https://dwm.suckless.org/patches/togglefullscreen/$FULLSCREEN_PATCH"

download_patch() {
  url="$1"
  file="$2"
  if [ ! -f "$PATCH_DIR/$file" ]; then
    echo "Downloading $file..."
    curl -sL "$url" -o "$PATCH_DIR/$file" \vert{}\vert{} wget -q "$url" -O "$PATCH_DIR/$file"
  else
    echo "Patch $file already downloaded."
  fi
}

download_patch "$AUTOSTART_URL" "$AUTOSTART_PATCH"
download_patch "$SYSTRAY_URL" "$SYSTRAY_PATCH"
download_patch "$FULLSCREEN_URL" "$FULLSCREEN_PATCH"

echo ""
echo "==> Applying patches..."

apply_patch() {
  patch_file="$1"
  echo "Applying $patch_file..."
  if patch -p1 --dry-run <"$PATCH_DIR/$patch_file" >/dev/null 2>&1; then
    patch -p1 <"$PATCH_DIR/$patch_file"
    echo "Successfully applied $patch_file"
  else
    echo "Warning: $patch_file could not be automatically applied cleanly."
    echo "Attempting standard patch apply..."
    patch -p1 <"$PATCH_DIR/$patch_file" || true
  fi
  echo "--------------------------------------------------"
}

apply_patch "$AUTOSTART_PATCH"
apply_patch "$SYSTRAY_PATCH"
apply_patch "$FULLSCREEN_PATCH"

echo ""
echo "==> Patch sequence finished!"
echo "If any .rej files were created, resolve remaining conflicts manually before building."
echo "Build dwm using: sudo make clean install"
