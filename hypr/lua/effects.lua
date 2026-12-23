-- Adaptive effects: richer motion on AC, none on battery.
-- Applied on every config load; scripts/power-effects.sh calls it when the cable changes.

hl.curve("settle", { type = "spring", mass = 1, stiffness = 240, damping = 26 })

function desk_effects(on_ac)
    hl.config({
        animations = { enabled = on_ac },
        decoration = { dim_inactive = on_ac },
    })
    if not on_ac then return end

    hl.animation({ leaf = "windowsIn",        enabled = true, speed = 3,   spring = "settle", style = "popin 92%" })
    hl.animation({ leaf = "windowsMove",      enabled = true, speed = 3,   spring = "settle" })
    hl.animation({ leaf = "windowsOut",       enabled = true, speed = 1.5, bezier = "easeOutQuint", style = "popin 92%" })
    hl.animation({ leaf = "border",           enabled = true, speed = 2,   bezier = "easeOutQuint" })
    hl.animation({ leaf = "fade",             enabled = true, speed = 2,   bezier = "easeOutQuint" })
    hl.animation({ leaf = "workspaces",       enabled = true, speed = 3,   bezier = "easeOutQuint", style = "slide" })
    hl.animation({ leaf = "specialWorkspace", enabled = true, speed = 3,   bezier = "easeOutQuint", style = "slidevert" })
end

local f = io.open("/sys/class/power_supply/AC0/online")
local online = f and f:read("*l") or "1"
if f then f:close() end
desk_effects(online ~= "0")
