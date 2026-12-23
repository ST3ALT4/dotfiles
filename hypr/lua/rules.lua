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

hl.window_rule({
    name  = "pavucontrol",
    match = { class = "org.pulseaudio.pavucontrol" },
    float = true,
})

hl.window_rule({
    name  = "pavucontrol-alt",
    match = { class = "pavucontrol" },
    float = true,
})

-- Scratchpad terminal (Super+S); started the first time it is opened
hl.workspace_rule({ workspace = "special:scratch", on_created_empty = "kitty --config ~/.config/kitty/float.conf --class scratch" })
hl.window_rule({
    name   = "scratch",
    match  = { class = "scratch" },
    float  = true,
    size   = "monitor_w*0.7 monitor_h*0.6",
    center = true,
})

-- AI panel (Super+A); same idea
hl.workspace_rule({ workspace = "special:ai", on_created_empty = "kitty --config ~/.config/kitty/float.conf --class ai -e ~/.config/hypr/scripts/ai.py" })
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
