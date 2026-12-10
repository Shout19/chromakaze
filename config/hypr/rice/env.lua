-- rice/env.lua: environment variables that affect the look
-- https://wiki.hypr.land/configuring/core/environment-variables/
--
-- Programs inherit these when Hyprland starts them. Anything that is already
-- running has to be restarted to pick up a change.

hl.env("XCURSOR_SIZE",    "24")
hl.env("HYPRCURSOR_SIZE", "24")

-- Without a platform theme, KDE apps such as Dolphin have no palette outside of
-- Plasma and turn white. "kde" loads plasma-integration, which reads
-- ~/.config/kdeglobals. Noctalia writes that file with its kcolorscheme
-- template, so Dolphin follows the wallpaper colors like everything else.
--
-- qt6ct is not a replacement here: KDE apps ignore its palette.
--
-- [ARCH] needs the packages plasma-integration and breeze. Other distros ship
-- them too, but the package names can differ.
hl.env("QT_QPA_PLATFORMTHEME", "kde")
