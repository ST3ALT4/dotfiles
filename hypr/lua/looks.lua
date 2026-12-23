-- Ink & Paper: hard edges, 1px rules, no blur/shadow/gradient (see ../PALETTE.md)

hl.config({
    general = {
        gaps_in  = 8,
        gaps_out = 8,
        border_size = 1,
        col = {
            active_border   = "rgb(f1e2c6)",

            inactive_border = "rgb(2a2926)",
        },
        layout = "dwindle",
        allow_tearing = false,
    },

    decoration = {
        rounding = 0,
        dim_inactive = true,
        dim_strength = 0.15,
        blur = { enabled = false },
        shadow = { enabled = false },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
        force_split = 2,
    },

    misc = {
        disable_hyprland_logo = true,
        disable_splash_rendering = true,
    },
})

-- One curve, short durations (speed is in 100ms units)
hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })

hl.animation({ leaf = "windowsIn",   enabled = true, speed = 2, bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "windowsOut",  enabled = true, speed = 2, bezier = "easeOutQuint", style = "slide" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 2, bezier = "easeOutQuint" })
hl.animation({ leaf = "border",      enabled = true, speed = 2, bezier = "easeOutQuint" })
hl.animation({ leaf = "fade",        enabled = true, speed = 2, bezier = "easeOutQuint" })
hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 2, bezier = "easeOutQuint", style = "slidevert" })
hl.animation({ leaf = "workspaces",  enabled = true, speed = 2, bezier = "easeOutQuint", style = "slide" })
