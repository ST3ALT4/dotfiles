-- Keybindings & Modal Submaps (Vim Navigation & Terminal Workflow)

local vars = require("lua.variables")
local mainMod = vars.mainMod
local terminal = vars.terminal
local menu = vars.menu

-- Core Session & Applications
hl.bind(mainMod .. " + Return",    hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + D",         hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd("hyprctl reload"))

-- Vim-Style Window Focus
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + J", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))

-- Vim-Style Window Movement
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))

-- Splits & Layout
hl.bind(mainMod .. " + E",           hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + P",           hl.dsp.window.pseudo())
hl.bind(mainMod .. " + F",           hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + SHIFT + Space", hl.dsp.window.float({ action = "toggle" }))

-- Workspaces 1 - 10
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Volume Controls (Fn keys + Mod fallbacks)
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5 && notify-send -h int:value:$(pamixer --get-volume) ' Volume' -t 1000"), { repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5 && notify-send -h int:value:$(pamixer --get-volume) ' Volume' -t 1000"), { repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("pamixer -t && notify-send \" $(pamixer --get-mute && echo Muted || echo Unmuted)\" -t 1000"))
hl.bind(mainMod .. " + bracketright", hl.dsp.exec_cmd("pamixer -i 5"), { repeating = true })
hl.bind(mainMod .. " + bracketleft",  hl.dsp.exec_cmd("pamixer -d 5"), { repeating = true })
hl.bind(mainMod .. " + SHIFT + V",    hl.dsp.exec_cmd("pamixer -t"))

-- Brightness Controls (Fn keys + Mod fallbacks)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl set +5% && notify-send -h int:value:$(brightnessctl -m | awk -F, '{print substr($4,1,length($4)-1)}') '󰃠 Brightness' -t 1000"), { repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%- && notify-send -h int:value:$(brightnessctl -m | awk -F, '{print substr($4,1,length($4)-1)}') '󰃠 Brightness' -t 1000"), { repeating = true })
hl.bind(mainMod .. " + apostrophe", hl.dsp.exec_cmd("brightnessctl set +5%"), { repeating = true })
hl.bind(mainMod .. " + semicolon",  hl.dsp.exec_cmd("brightnessctl set 5%-"), { repeating = true })

-- Media Playback
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"))
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"))

-- Screenshots (grim + slurp)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy && notify-send '󰹑 Screenshot' 'Region copied to clipboard' -t 2000"))
hl.bind("Print",                   hl.dsp.exec_cmd("grim ~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png && notify-send '󰹑 Screenshot' 'Saved to ~/Pictures' -t 2000"))

-- Clipboard History
hl.bind(mainMod .. " + CTRL + V", hl.dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"))

-- TUI Menus & Hardware Toggles (Kitty terminal workflow)
local bt = os.getenv("HOME") .. "/.config/hypr/scripts/bluetooth.sh"
hl.bind(mainMod .. " + CTRL + W",         hl.dsp.exec_cmd("[ \"$(nmcli radio wifi)\" = enabled ] && nmcli radio wifi off || nmcli radio wifi on"))
hl.bind(mainMod .. " + CTRL + B",         hl.dsp.exec_cmd(bt .. " toggle"))  -- rfkill hard toggle
hl.bind(mainMod .. " + CTRL + N",         hl.dsp.exec_cmd(terminal .. " -e nmtui"))
hl.bind(mainMod .. " + CTRL + SHIFT + B", hl.dsp.exec_cmd(bt .. " on; " .. terminal .. " -e bluetui"))
hl.bind(mainMod .. " + CTRL + A",         hl.dsp.exec_cmd(terminal .. " -e pulsemixer"))

-- Lockscreen
hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd("hyprlock"))

-- Power Menu Submap (Option B: Native submap)
hl.bind(mainMod .. " + X", function()
    hl.exec_cmd("notify-send -t 3000 '󰐥 Power Menu' '[L]ock | [E]xit | [S]uspend | [R]eboot | [P]oweroff | [Esc] Cancel'")
    hl.dispatch(hl.dsp.submap("power"))
end)

hl.define_submap("power", function()
    hl.bind("L", function()
        hl.exec_cmd("hyprlock")
        hl.dispatch(hl.dsp.submap("reset"))
    end)
    hl.bind("E", hl.dsp.exit())
    hl.bind("S", function()
        hl.exec_cmd("systemctl suspend")
        hl.dispatch(hl.dsp.submap("reset"))
    end)
    hl.bind("R", function()
        hl.exec_cmd("systemctl reboot")
        hl.dispatch(hl.dsp.submap("reset"))
    end)
    hl.bind("P", function()
        hl.exec_cmd("systemctl poweroff")
        hl.dispatch(hl.dsp.submap("reset"))
    end)
    hl.bind("escape", hl.dsp.submap("reset"))
end)

-- Window Resize Submap (Mod + R)
hl.bind(mainMod .. " + R", hl.dsp.submap("resize"))

hl.define_submap("resize", function()
    hl.bind("H", hl.dsp.window.resize({ x = -10, y = 0, relative = true }), { repeating = true })
    hl.bind("L", hl.dsp.window.resize({ x = 10, y = 0, relative = true }),  { repeating = true })
    hl.bind("K", hl.dsp.window.resize({ x = 0, y = -10, relative = true }), { repeating = true })
    hl.bind("J", hl.dsp.window.resize({ x = 0, y = 10, relative = true }),  { repeating = true })
    hl.bind("Return", hl.dsp.submap("reset"))
    hl.bind("escape", hl.dsp.submap("reset"))
end)
