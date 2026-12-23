#!/bin/sh
# Switch desktop effects when the charger is plugged in or out (see lua/effects.lua).
# Sleeps until the kernel reports a power event; no polling.
online=${AC_ONLINE:-/sys/class/power_supply/AC0/online}

exec 9>"${XDG_RUNTIME_DIR:-/tmp}/power-effects.$HYPRLAND_INSTANCE_SIGNATURE.lock"
flock -n 9 || exit 0   # one per Hyprland session

last=$(cat "$online")
stdbuf -oL udevadm monitor --udev --subsystem-match=power_supply | while read -r _; do
    now=$(cat "$online")
    [ "$now" = "$last" ] && continue
    last=$now
    [ "$now" = 0 ] && ac=false || ac=true
    hyprctl eval "desk_effects($ac)" >/dev/null \
        || hyprctl version >/dev/null 2>&1 || exit   # Hyprland is gone
done
