-- rice/rules.lua: per-app transparency
-- https://wiki.hypr.land/configuring/core/rules/

-- Dolphin may be more transparent than the global 0.9 from look.lua. With a
-- dark theme on a dark wallpaper the blur would be almost invisible otherwise,
-- and file names stay readable.
hl.window_rule({
    name  = "dolphin-glass",
    match = { class = "^(org.kde.dolphin)$" },

    opacity = "0.82 0.72", -- active, inactive
})
