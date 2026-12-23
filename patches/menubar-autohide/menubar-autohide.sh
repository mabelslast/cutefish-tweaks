#!/usr/bin/env bash
# Turns the patched compositor's menu bar auto-hide on or off.
# Usage: ./menubar-autohide.sh on|off
# The compositor follows the change straight away; no need to log out.
set -euo pipefail

case "${1:-}" in
    on) VALUE=true ;;
    off) VALUE=false ;;
    *) echo "Usage: $0 on|off" >&2; exit 1 ;;
esac

CONF="$HOME/.config/cutefish/shell.conf"
mkdir -p "$(dirname "$CONF")"
touch "$CONF"

if grep -q '^\[MenuBar\]' "$CONF"; then
    awk -v value="$VALUE" '
        /^\[/ { in_bar = ($0 == "[MenuBar]") }
        in_bar && /^AutoHide=/ { print "AutoHide=" value; done = 1; next }
        { print }
    ' "$CONF" > "$CONF.tmp"
    if ! awk '/^\[/ { in_bar = ($0 == "[MenuBar]") } in_bar && /^AutoHide=/ { found = 1 } END { exit !found }' "$CONF.tmp"; then
        awk -v value="$VALUE" '{ print } $0 == "[MenuBar]" { print "AutoHide=" value }' "$CONF.tmp" > "$CONF.tmp2"
        mv "$CONF.tmp2" "$CONF.tmp"
    fi
    mv "$CONF.tmp" "$CONF"
else
    printf '\n[MenuBar]\nAutoHide=%s\n' "$VALUE" >> "$CONF"
fi

grep -A3 '^\[MenuBar\]' "$CONF"
