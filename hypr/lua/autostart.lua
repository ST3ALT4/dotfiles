-- Autostart Daemons & Background Services

hl.on("hyprland.start", function()
    -- Sync systemd/dbus environment
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")

    -- Wallpaper (palneThroughCloud.jpg)
    hl.exec_cmd("swaybg -i ~/wallpaper/palneThroughCloud.jpg -m fill")

    -- Dedicated Waybar Profile & Notifications
    hl.exec_cmd("waybar")
    hl.exec_cmd("mako")

    -- Polkit agent
    hl.exec_cmd("/usr/lib/polkit-kde-authentication-agent-1")

    -- Bluetooth: rfkill-block radio after 10 min with nothing connected
    hl.exec_cmd("~/.config/hypr/scripts/bluetooth.sh watch")

    -- Clipboard history
    hl.exec_cmd("wl-paste --watch cliphist store")

    -- Night light (wlsunset)
    hl.exec_cmd("wlsunset -l 20.0 -L 77.0 -t 3500 -T 6500")

    -- Native Hyprland idle daemon
    hl.exec_cmd("hypridle")
end)
