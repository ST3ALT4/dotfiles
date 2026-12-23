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
        dim_strength = 0.15,
        blur = { enabled = false },
        shadow = { enabled = false },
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

-- Shared curve; the animations themselves live in effects.lua
hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
