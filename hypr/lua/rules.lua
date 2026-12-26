-- Window Rules & Workspaces

-- Ignore maximize requests from all apps (allows proper tiling)
hl.window_rule({
    name           = "suppress-maximize-events",
    match          = { class = ".*" },
    suppress_event = "maximize",
})

-- Common utility dialogs
hl.window_rule({
    name  = "blueman",
    match = { class = "blueman-manager" },
    float = true,
})

-- Terminals that start the first time their special workspace is opened
local float_term = "kitty --config ~/.config/kitty/float.conf"
local on_open = {
    ["special:scratch"] = float_term .. " --class scratch",                               -- Super+S
    ["special:ai"]      = float_term .. " --class ai -e ~/.config/hypr/scripts/ai.py",    -- Super+A
}
hl.on("workspace.created", function(ws)
    local cmd = ws and on_open[ws.name]
    if cmd and ws.is_empty then hl.exec_cmd(cmd) end
end)

-- Scratchpad terminal
hl.window_rule({
    name   = "scratch",
    match  = { class = "scratch" },
    float  = true,
    size   = "monitor_w*0.7 monitor_h*0.6",
    center = true,
})

-- AI panel
hl.window_rule({
    name   = "ai",
    match  = { class = "ai" },
    float  = true,
    size   = "monitor_w*0.5 monitor_h*0.6",
    center = true,
})

-- Terminal tools opened from the menus
hl.window_rule({
    name   = "tui",
    match  = { class = "tui" },
    float  = true,
    size   = "monitor_w*0.6 monitor_h*0.65",
    center = true,
})
