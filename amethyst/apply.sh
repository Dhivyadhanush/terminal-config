#!/usr/bin/env bash
#
# Amethyst (macOS tiling window manager) — window "throw to screen" shortcuts.
#
# Amethyst keeps its settings in NSUserDefaults, not a dotfile, so this script
# is the source of truth in the repo. Run it to (re)apply the shortcuts.
#
# Screen numbering: Amethyst sorts screens left-to-right by x position, so with
# an external display placed above/left of the built-in display:
#   screen-1 = leftmost = external display (above)
#   screen-2 = built-in display (below)
#
# Current bindings:
#   Ctrl+Opt+Up    -> throw focused window to the external display
#   Ctrl+Opt+Down  -> throw focused window to the built-in display
#
# Carbon modifiers: Ctrl=4096, Opt=2048  -> Ctrl+Opt = 6144
# macOS key codes:  Up=126, Down=125

set -euo pipefail

if [ "$(uname -s)" != "Darwin" ]; then
  echo "Amethyst is macOS-only; skipping."
  exit 0
fi

DOMAIN="com.amethyst.Amethyst"

if [ ! -d "/Applications/Amethyst.app" ] && ! command -v amethyst >/dev/null 2>&1; then
  echo "Amethyst not installed; skipping keybinds."
  exit 0
fi

BINDS=(
  "KeyboardShortcuts_throw-screen-1|{\"carbonModifiers\":6144,\"carbonKeyCode\":126}"  # Ctrl+Opt+Up   -> external
  "KeyboardShortcuts_throw-screen-2|{\"carbonModifiers\":6144,\"carbonKeyCode\":125}"  # Ctrl+Opt+Down -> built-in
)

# Quit first so the running app cannot overwrite our changes when it exits.
osascript -e 'quit app "Amethyst"' >/dev/null 2>&1 || true
sleep 1

for entry in "${BINDS[@]}"; do
  key="${entry%%|*}"
  value="${entry#*|}"
  defaults write "$DOMAIN" "$key" -string "$value"
  echo "  $key = $value"
done

open -a Amethyst >/dev/null 2>&1 || true
echo "Amethyst keybinds applied (Amethyst restarted)."
