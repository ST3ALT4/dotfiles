-- Autostart Daemons & Background Services

hl.on("hyprland.start", function()
    -- Sync systemd/dbus environment
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    -- (the polkit agent is a user service that needs that environment first)
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP && systemctl --user start hyprpolkitagent")

    -- Wallpaper (palneThroughCloud.jpg)
    hl.exec_cmd("swaybg -i ~/wallpaper/palneThroughCloud.jpg -m fill")

    -- Dedicated Waybar Profile & Notifications
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")

    -- Bluetooth: rfkill-block radio after 10 min with nothing connected
    hl.exec_cmd("~/.config/hypr/scripts/bluetooth.sh watch")

    -- Richer effects on AC, minimal on battery
    hl.exec_cmd("~/.config/hypr/scripts/power-effects.sh")

    -- Clipboard history
    hl.exec_cmd("wl-paste --watch cliphist store")

    -- Native Hyprland idle daemon
    hl.exec_cmd("hypridle")
end)
