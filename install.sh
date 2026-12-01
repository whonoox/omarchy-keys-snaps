#!/bin/bash
# Install the app keybinds and the screenshot notification on an Omarchy machine.
#
#   curl -fsSL https://raw.githubusercontent.com/whonoox/omarchy-keys-snaps/main/install.sh | bash
#
# or from a clone: ./install.sh   Safe to re-run; it updates in place.
set -euo pipefail

REPO_URL=https://github.com/whonoox/omarchy-keys-snaps
HYPR=$HOME/.config/hypr
BINDINGS=$HYPR/bindings.lua
REQUIRE_LINE='require("hypr.nuux-keys")'

# Running through curl | bash: fetch the rest of the repo first.
src=$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")" 2>/dev/null && pwd || true)
if [[ -z $src || ! -f $src/hypr/nuux-keys.lua ]]; then
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' EXIT
  git clone --quiet --depth 1 "$REPO_URL" "$tmp/omarchy-keys-snaps"
  src=$tmp/omarchy-keys-snaps
fi

echo "==> Packages for screenshots (omasnap, tensaku, libnotify, wl-clipboard)"
if command -v omarchy >/dev/null; then
  omarchy pkg add omasnap tensaku libnotify wl-clipboard
else
  sudo pacman -S --needed --noconfirm omasnap tensaku libnotify wl-clipboard
fi

echo "==> Screenshot script"
install -Dm755 "$src/bin/screenshot-notify" "$HOME/.local/bin/screenshot-notify"
install -Dm755 "$src/shim/omarchy-notification-send" \
  "$HOME/.local/share/screenshot-notify/shim/omarchy-notification-send"

echo "==> Keybinds"
if [[ ! -f $BINDINGS ]]; then
  echo "No $BINDINGS found. Is this an Omarchy (Lua config) machine?" >&2
  exit 1
fi
if [[ -f $HYPR/nuux-keys.lua ]] && ! cmp -s "$src/hypr/nuux-keys.lua" "$HYPR/nuux-keys.lua"; then
  cp "$HYPR/nuux-keys.lua" "$HYPR/nuux-keys.lua.bak.$(date +%s)"
fi
install -Dm644 "$src/hypr/nuux-keys.lua" "$HYPR/nuux-keys.lua"
if ! grep -qxF "$REQUIRE_LINE" "$BINDINGS"; then
  cp "$BINDINGS" "$BINDINGS.bak.$(date +%s)"
  printf '\n-- App shortcuts and screenshot keys (github.com/whonoox/omarchy-keys-snaps)\n%s\n' "$REQUIRE_LINE" >>"$BINDINGS"
fi

if command -v hyprctl >/dev/null && hyprctl version >/dev/null 2>&1; then
  hyprctl reload >/dev/null
  sleep 1
  errors=$(hyprctl configerrors)
  if [[ -n ${errors//[[:space:]]/} ]]; then
    echo "Hyprland reported config errors:" >&2
    echo "$errors" >&2
    exit 1
  fi
fi

echo
echo "Done. Apps the keybinds expect that aren't installed here:"
missing=0
for app in zen:"$HOME/.local/opt/zen-browser/zen" antigravity-ide claude-desktop t3code Telegram \
  libreoffice figma-linux-next obs monologue kdenlive localsend authenticator; do
  name=${app%%:*}
  path=${app#*:}
  if [[ $path == /* ]]; then [[ -x $path ]] && continue; else command -v "$path" >/dev/null && continue; fi
  echo "  - $name"
  missing=1
done
((missing)) || echo "  (none)"
