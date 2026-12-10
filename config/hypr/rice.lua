-- ~/.config/hypr/rice.lua
--
-- Entry point for everything that changes how Hyprland looks.
-- Load it from your own hyprland.lua with a single line:
--
--     require("rice")
--
-- Keybinds, monitors, input and autostart are not part of it, so it can sit
-- next to an existing config. When two modules set the same option, the one
-- loaded last wins.

require("rice.env")        -- cursor size, Qt theming
require("rice.look")       -- gaps, borders, rounding, shadow, blur
require("rice.animations") -- curves and animations
require("rice.rules")      -- per-app transparency
require("rice.deco")       -- placement of the terminal art windows
