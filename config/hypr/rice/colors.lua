-- rice/colors.lua: Catppuccin Mocha as the fallback palette
-- https://github.com/catppuccin/catppuccin
--
-- These colors are only visible until Noctalia has generated a palette from the
-- wallpaper. After that, ~/.config/hypr/noctalia.lua overrides the borders.

local M = {
    -- Accents
    mauve    = "cba6f7",
    blue     = "89b4fa",

    -- Surfaces, light to dark
    surface0 = "313244",
    crust    = "11111b",
}

--- Turns a palette name into Hyprland's rgba(RRGGBBAA) notation.
---@param name string   palette name, e.g. "mauve"
---@param alpha? number opacity from 0.0 to 1.0 (default 1.0)
---@return string
function M.rgba(name, alpha)
    local hex = M[name]
    assert(type(hex) == "string", "unknown color: " .. tostring(name))

    return string.format("rgba(%s%02x)", hex, math.floor((alpha or 1.0) * 255 + 0.5))
end

return M
