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
