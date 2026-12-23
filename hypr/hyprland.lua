-- ==============================================================================
-- Hyprland Main Configuration (Lua)
-- ==============================================================================

local config_dir = os.getenv("HOME") .. "/.config/hypr"
package.path = config_dir .. "/?.lua;" .. config_dir .. "/?/init.lua;" .. package.path

require("lua.variables")
require("lua.monitors")
require("lua.looks")
require("lua.effects")
require("lua.input")
require("lua.autostart")
require("lua.rules")
require("lua.bindings")
