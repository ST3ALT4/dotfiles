#!/usr/bin/env bash
# Bluetooth control with a real (rfkill) off.
#   bluetooth.sh toggle   - block <-> unblock + power on
#   bluetooth.sh on|off
#   bluetooth.sh watch    - daemon: rfkill-block after $BT_IDLE_MIN minutes with no device connected
set -u

IDLE_MIN=${BT_IDLE_MIN:-10}
BTCTL="timeout 3 bluetoothctl"

blocked() { rfkill list bluetooth | grep -q 'Soft blocked: yes'; }
connected() { [ -n "$($BTCTL devices Connected 2>/dev/null)" ]; }
notify() { notify-send -t 1500 "󰂯 Bluetooth" "$1"; }

bt_off() {
    $BTCTL power off >/dev/null 2>&1
    rfkill block bluetooth
    notify "Off (radio blocked)"
}

bt_on() {
    rfkill unblock bluetooth
    # adapter needs a moment to come back after unblock
    for _ in 1 2 3 4 5 6 7 8 9 10; do
        $BTCTL power on >/dev/null 2>&1 && { notify "On"; return 0; }
        sleep 0.3
    done
    notify "Failed to power on"
    return 1
}

watch_idle() {
    exec 9>"${XDG_RUNTIME_DIR:-/tmp}/bt-watch.lock"
    flock -n 9 || exit 0   # single instance
    idle=0
    while sleep 60; do
        if blocked || connected; then
            idle=0
        else
            idle=$((idle + 1))
            [ "$idle" -ge "$IDLE_MIN" ] && { bt_off; idle=0; }
        fi
    done
}

case "${1:-toggle}" in
    toggle) if blocked; then bt_on; else bt_off; fi ;;
    on)     bt_on ;;
    off)    bt_off ;;
    watch)  watch_idle ;;
    *)      echo "usage: $0 {toggle|on|off|watch}" >&2; exit 1 ;;
esac
