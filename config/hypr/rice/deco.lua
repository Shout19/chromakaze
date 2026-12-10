-- rice/deco.lua: placement of the five terminal art windows
--
-- The windows are started by bin/hypr-deco. Each one runs in its own kitty
-- instance with its own --class, and that class is what these rules match.
--
-- They float at fixed positions instead of being tiled, for two reasons:
--   1. Dwindle places windows in the order they open, so the arrangement would
--      be different on every start.
--   2. tty-clock draws its digits once at startup and does not cope with being
--      resized later. A floating window has its final size from the beginning.

local workspace = 3

-- Position and size as fractions of the monitor.
--
--   ┌───────────┬─────────────────┐
--   │   clock   │      lava       │
--   ├───────────┼─────────────────┤
--   │           │     matrix      │
--   │   fetch   ├─────────────────┤
--   │           │     sakura      │
--   └───────────┴─────────────────┘
local windows = {
    { class = "deco-clock",  x = 0.02, y = 0.07, w = 0.38, h = 0.24 },
    { class = "deco-fetch",  x = 0.02, y = 0.33, w = 0.38, h = 0.60 },
    { class = "deco-lava",   x = 0.41, y = 0.07, w = 0.57, h = 0.32 },
    { class = "deco-matrix", x = 0.41, y = 0.41, w = 0.57, h = 0.16 },
    { class = "deco-sakura", x = 0.41, y = 0.59, w = 0.57, h = 0.34 },
}

for _, win in ipairs(windows) do
    hl.window_rule({
        name  = win.class,
        match = { class = "^" .. win.class .. "$" },

        -- "silent" keeps the screen on the current workspace.
        workspace = workspace .. " silent",

        -- Percentages are ignored here, expressions are not.
        float = true,
        move  = string.format("monitor_w*%.2f monitor_h*%.2f", win.x, win.y),
        size  = string.format("monitor_w*%.2f monitor_h*%.2f", win.w, win.h),

        -- kitty sometimes asks to start maximized, which would cover the rest.
        suppress_event = "maximize",

        -- Do not steal the keyboard focus on start.
        no_initial_focus = true,
        no_anim          = true,
    })
end
