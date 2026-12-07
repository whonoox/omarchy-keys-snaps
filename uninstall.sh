#!/bin/bash
# Remove the keybinds and screenshot notification installed by install.sh.
set -euo pipefail
HYPR=$HOME/.config/hypr
sed -i '/^-- App shortcuts and screenshot keys (github.com\/whonoox\/omarchy-keys-snaps)$/d; /^require("hypr.noox-keys")$/d; /^require("hypr.nuux-keys")$/d' "$HYPR/bindings.lua"
rm -f "$HYPR/noox-keys.lua" "$HYPR/nuux-keys.lua" "$HOME/.local/bin/screenshot-notify"
rm -rf "$HOME/.local/share/screenshot-notify"
hyprctl reload >/dev/null 2>&1 || true
echo "Removed. Omarchy's default keys are back."
