#!/bin/sh
# Focus mode: toggle bar, gaps and notifications. mako's mode is the state.
if makoctl mode | grep -qx focus; then
    makoctl mode -r focus
    gaps=8
else
    makoctl mode -a focus
    gaps=0
fi >/dev/null
hyprctl eval "hl.config({ general = { gaps_in = $gaps, gaps_out = $gaps } })" >/dev/null
pkill -SIGUSR1 -x waybar
