#!/bin/sh

# ==============================================================================
# dwm Patch Application Script (Local Directory)
# ==============================================================================

set -e

PATCH_DIR="patches"

if [ ! -d "$PATCH_DIR" ]; then
    echo "Error: Directory '$PATCH_DIR' not found!"
    echo "Please create a '$PATCH_DIR' folder and place your patch files (.diff / .patch) inside it."
    exit 1
fi

echo "==> Searching for patch files in '$PATCH_DIR/'..."

# Find all .diff and .patch files in the patches/ folder
PATCHES=$(find "$PATCH_DIR" -maxdepth 1 \( -name "*.diff" -o -name "*.patch" \) | sort)

if [ -z "$PATCHES" ]; then
    echo "No .diff or .patch files found inside '$PATCH_DIR/'."
    exit 0
fi

echo "==> Applying patches from '$PATCH_DIR/'..."
echo "--------------------------------------------------"

for patch_file in $PATCHES; do
    echo "Applying $patch_file..."
    if patch -p1 --dry-run < "$patch_file" >/dev/null 2>&1; then
        patch -p1 < "$patch_file"
        echo "Successfully applied $patch_file"
    else
        echo "Warning: Dry-run failed for $patch_file. Attempting standard patch apply..."
        patch -p1 < "$patch_file" || true
    fi
    echo "--------------------------------------------------"
done

echo ""
echo "==> Patching process finished!"
echo "If any .rej files were generated, resolve remaining merge conflicts before building."
echo "Build dwm using: sudo make clean install"
