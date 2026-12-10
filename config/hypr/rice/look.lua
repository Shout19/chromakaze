-- rice/look.lua: gaps, borders, rounding, transparency, shadow, blur
-- https://wiki.hypr.land/configuring/core/config-options/

local c = require("rice.colors")

hl.config({
    general = {
        gaps_in  = 6,  -- between windows
        gaps_out = 12, -- between windows and the screen edge

        border_size = 2,

        col = {
            -- Fallback gradient, replaced by Noctalia's wallpaper colors.
            active_border   = { colors = { c.rgba("mauve"), c.rgba("blue") }, angle = 45 },
            inactive_border = c.rgba("surface0", 0.8),
        },
    },

    decoration = {
        rounding       = 8,
        rounding_power = 2,

        -- Works together with blur.xray below: the wallpaper shines through,
        -- not the window underneath. Stacked windows stay readable that way.
        active_opacity   = 0.9,
        inactive_opacity = 0.9,

        shadow = {
            enabled      = true,
            range        = 20,
            render_power = 3,
            offset       = { 0, 4 },
            color        = c.rgba("crust", 0.93),
        },

        blur = {
            enabled = true,

            -- Strength is size x passes. Each extra pass costs GPU time.
            size   = 6,
            passes = 2,

            -- Plural. The singular "new_optimization" does not exist.
            new_optimizations = true,

            -- Blur the wallpaper instead of the windows below.
            xray = true,

            -- Color saturation of the blur. Strong, but not louder than the
            -- wallpaper itself.
            vibrancy = 0.6,
        },
    },
})
