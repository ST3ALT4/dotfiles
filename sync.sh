#!/bin/sh
# copy dotfiles into ~/.config (live configs are copies, not symlinks)

d=$(dirname "$(readlink -f "$0")"); c=${XDG_CONFIG_HOME:-$HOME/.config}
for x in hypr waybar mako kitty btop starship nvim fuzzel wisp dotd flint; do
  [ -d "$d/$x" ] && mkdir -p "$c/$x" && { cp -r "$d/$x/." "$c/$x/" || echo "FAILED (permissions?): $x" >&2; }
done
