-- Keybindings & Modal Submaps (Vim Navigation & Terminal Workflow)

local vars = require("lua.variables")
local mainMod = vars.mainMod
local terminal = vars.terminal
local menu = vars.menu

-- Core Session & Applications
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal), { description = "Terminal" })
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close(), { description = "Close window" })
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu), { description = "Apps" })
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprctl reload"), { description = "Reload Hyprland" })

-- Menus (scripts/menu.py)
local scripts = os.getenv("HOME") .. "/.config/hypr/scripts"
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd(scripts .. "/menu.py"), { description = "Command menu" })
hl.bind(mainMod .. " + slash", hl.dsp.exec_cmd(scripts .. "/menu.py keys"), { description = "Keybinds" })
hl.bind(mainMod .. " + Tab",   hl.dsp.exec_cmd(scripts .. "/menu.py windows"), { description = "Switch window" })

-- Scratchpad terminal & focus mode
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("scratch"), { description = "Scratchpad terminal" })
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd(scripts .. "/focus.sh"), { description = "Focus mode" })

-- Vim-Style Window Focus
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }), { description = "Focus left" })
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }), { description = "Focus down" })
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }), { description = "Focus up" })
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }), { description = "Focus right" })

-- Vim-Style Window Movement
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }), { description = "Move window left" })
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }), { description = "Move window down" })
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }), { description = "Move window up" })
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }), { description = "Move window right" })

-- Splits & Layout
hl.bind(mainMod .. " + E", hl.dsp.layout("togglesplit"), { description = "Toggle split direction" })
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo(), { description = "Pseudo-tile window" })
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen(), { description = "Fullscreen" })
hl.bind(mainMod .. " + SHIFT + Space", hl.dsp.window.float({ action = "toggle" }), { description = "Toggle floating" })

-- Workspaces 1 - 10
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }), { description = "Workspace " .. i })
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }), { description = "Move window to workspace " .. i })
end

-- Volume Controls (Fn keys + Mod fallbacks)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5 && notify-send -h int:value:$(pamixer --get-volume) ' Volume' -t 1000"), { repeating = true, description = "Volume up" })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5 && notify-send -h int:value:$(pamixer --get-volume) ' Volume' -t 1000"), { repeating = true, description = "Volume down" })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pamixer -t && notify-send \" $(pamixer --get-mute && echo Muted || echo Unmuted)\" -t 1000"), { description = "Mute" })
hl.bind(mainMod .. " + bracketright", hl.dsp.exec_cmd("pamixer -i 5"), { repeating = true, description = "Volume up" })
hl.bind(mainMod .. " + bracketleft", hl.dsp.exec_cmd("pamixer -d 5"), { repeating = true, description = "Volume down" })
hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd("pamixer -t"), { description = "Mute" })

-- Brightness Controls (Fn keys + Mod fallbacks)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set +5% && notify-send -h int:value:$(brightnessctl -m | awk -F, '{print substr($4,1,length($4)-1)}') '󰃠 Brightness' -t 1000"), { repeating = true, description = "Brightness up" })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%- && notify-send -h int:value:$(brightnessctl -m | awk -F, '{print substr($4,1,length($4)-1)}') '󰃠 Brightness' -t 1000"), { repeating = true, description = "Brightness down" })
hl.bind(mainMod .. " + apostrophe", hl.dsp.exec_cmd("brightnessctl set +5%"), { repeating = true, description = "Brightness up" })
hl.bind(mainMod .. " + semicolon", hl.dsp.exec_cmd("brightnessctl set 5%-"), { repeating = true, description = "Brightness down" })

-- Media Playback
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { description = "Play / pause" })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { description = "Play / pause" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { description = "Next track" })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { description = "Previous track" })

-- Screenshots (grim + slurp)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy && notify-send '󰹑 Screenshot' 'Region copied to clipboard' -t 2000"), { description = "Screenshot region to clipboard" })
hl.bind("Print", hl.dsp.exec_cmd("mkdir -p ~/Pictures && grim ~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png && notify-send '󰹑 Screenshot' 'Saved to ~/Pictures' -t 2000"), { description = "Screenshot screen to file" })

-- Clipboard History
hl.bind(mainMod .. " + CTRL + V", hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"), { description = "Clipboard history" })

-- TUI Menus & Hardware Toggles (Kitty terminal workflow)
local bt = os.getenv("HOME") .. "/.config/hypr/scripts/bluetooth.sh"
hl.bind(mainMod .. " + CTRL + W", hl.dsp.exec_cmd("[ \"$(nmcli radio wifi)\" = enabled ] && nmcli radio wifi off || nmcli radio wifi on"), { description = "Toggle wifi" })
hl.bind(mainMod .. " + CTRL + B", hl.dsp.exec_cmd(bt .. " toggle"), { description = "Toggle bluetooth" })  -- rfkill hard toggle
hl.bind(mainMod .. " + CTRL + N", hl.dsp.exec_cmd(terminal .. " -e nmtui"), { description = "Network settings" })
hl.bind(mainMod .. " + CTRL + SHIFT + B", hl.dsp.exec_cmd(bt .. " on; " .. terminal .. " -e bluetui"), { description = "Bluetooth devices" })
hl.bind(mainMod .. " + CTRL + A", hl.dsp.exec_cmd(terminal .. " -e pulsemixer"), { description = "Audio mixer" })

-- Lockscreen
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd("hyprlock"), { description = "Lock screen" })

-- Power Menu Submap (Option B: Native submap)
hl.bind(mainMod .. " + X", function()
    hl.exec_cmd("notify-send -t 3000 '󰐥 Power Menu' '[L]ock | [E]xit | [S]uspend | [R]eboot | [P]oweroff | [Esc] Cancel'")
    hl.dispatch(hl.dsp.submap("POWER"))
end, { description = "Power mode" })

hl.define_submap("POWER", function()
    hl.bind("L", function()
        hl.exec_cmd("hyprlock")
        hl.dispatch(hl.dsp.submap("reset"))
    end, { description = "Lock" })
    hl.bind("E", hl.dsp.exit(), { description = "Log out" })
    hl.bind("S", function()
        hl.exec_cmd("systemctl suspend")
        hl.dispatch(hl.dsp.submap("reset"))
    end, { description = "Suspend" })
    hl.bind("R", function()
        hl.exec_cmd("systemctl reboot")
        hl.dispatch(hl.dsp.submap("reset"))
    end, { description = "Reboot" })
    hl.bind("P", function()
        hl.exec_cmd("systemctl poweroff")
        hl.dispatch(hl.dsp.submap("reset"))
    end, { description = "Power off" })
    hl.bind("escape", hl.dsp.submap("reset"), { description = "Cancel" })
end)

-- Window Resize Submap (Mod + R)
hl.bind(mainMod .. " + R", hl.dsp.submap("RESIZE"), { description = "Resize mode" })

hl.define_submap("RESIZE", function()
    hl.bind("H", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true, description = "Narrower" })
    hl.bind("L", hl.dsp.window.resize({ x = 10, y = 0, relative = true }),  { repeating = true, description = "Wider" })
    hl.bind("K", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true, description = "Shorter" })
    hl.bind("J", hl.dsp.window.resize({ x = 0, y = 10, relative = true }),  { repeating = true, description = "Taller" })
    hl.bind("Return", hl.dsp.submap("reset"), { description = "Done" })
    hl.bind("escape", hl.dsp.submap("reset"), { description = "Done" })
end)
