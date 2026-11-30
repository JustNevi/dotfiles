#!/bin/sh
# Apply a theme: install.sh <theme_dir>
THEMES="$HOME/.local/share/themes"

cd "${1:?usage: install.sh <theme_dir>}" || exit 1

# Load (replaces the resource DB; each theme defines the full key set)
xrdb .Xresources || exit 1
ln -sfn "$PWD" "$THEMES/current"

# Reload — each step independent, so one failure doesn't block the rest
pkill -USR1 -x dwm || true                 # dwm (SIGUSR1 -> xresreload)
pkill -USR1 -x st || true                  # running st terminals
pkill -USR1 -x nvim || true                # running nvim (Signal autocmd)
rm -f "$HOME/.cache/nvim/xresources.lua"   # nvim cache, for the next start
"$HOME/.local/bin/wm/wallpaper" -l || true # remembered wallpaper for this theme
"$HOME/.local/bin/wm/dunst-update-colors" || true
