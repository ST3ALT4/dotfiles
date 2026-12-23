#!/bin/sh
# Change volume or brightness and show it in one popup that updates in place.
#   osd.sh volume up|down|mute
#   osd.sh brightness up|down
show() {
    notify-send -a osd -t 1000 -h string:x-canonical-private-synchronous:osd -h "int:value:$2" "$1"
}

case "$1 $2" in
    "volume up")       pamixer -i 5 ;;
    "volume down")     pamixer -d 5 ;;
    "volume mute")     pamixer -t ;;
    "brightness up")   brightnessctl -q set +5% ;;
    "brightness down") brightnessctl -q set 5%- ;;
    *) echo "usage: $0 volume up|down|mute, $0 brightness up|down" >&2; exit 1 ;;
esac

if [ "$1" = volume ]; then
    if [ "$(pamixer --get-mute)" = true ]; then
        show "VOL MUTE" 0
    else
        v=$(pamixer --get-volume)
        show "VOL $v" "$v"
    fi
else
    b=$(brightnessctl -m | cut -d, -f4 | tr -d %)
    show "BRI $b" "$b"
fi
