#!/usr/bin/env bash
# Sets Cutefish's hidden mouse scroll speed (not shown in Settings).
# Usage: ./set-scroll-speed.sh [value]    default 0.3; lower is smaller steps
set -euo pipefail

VALUE="${1:-0.3}"
CONF="$HOME/.config/cutefish/compositor.conf"

if [ ! -f "$CONF" ]; then
    echo "$CONF not found. Log in to Cutefish once first." >&2
    exit 1
fi

cp "$CONF" "$CONF.bak"

if grep -q '^scrollSpeed=' "$CONF"; then
    sed -i "s/^scrollSpeed=.*/scrollSpeed=$VALUE/" "$CONF"
elif grep -q '^\[Mouse\]' "$CONF"; then
    sed -i "/^\[Mouse\]/a scrollSpeed=$VALUE" "$CONF"
else
    printf '\n[Mouse]\nscrollSpeed=%s\n' "$VALUE" >> "$CONF"
fi

grep -A4 '^\[Mouse\]' "$CONF"
echo
echo "Backup saved as $CONF.bak. Scroll to test; if nothing changes, log out and back in."
