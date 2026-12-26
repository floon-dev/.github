#!/usr/bin/env bash
# Draws banner.html into profile/banner.webp. Needs google-chrome and Pillow.
set -euo pipefail
cd "$(dirname "$0")"
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
google-chrome --headless=new --disable-gpu --hide-scrollbars --no-first-run --user-data-dir="$work" \
  --window-size=1200,420 --force-device-scale-factor=2 --default-background-color=00000000 \
  --virtual-time-budget=4000 --screenshot="$work/banner.png" "file://$PWD/banner.html" 2>/dev/null
python3 -c "import sys; from PIL import Image; Image.open(sys.argv[1]).save('profile/banner.webp', quality=90, method=6)" "$work/banner.png"
