# chromakaze

The dotfiles behind the look of my Arch Linux desktop: Hyprland with the Noctalia shell. Every color comes from the current wallpaper, from the window borders to the terminal and the file manager.

The name combines *chroma* (color) and *kaze* (風, Japanese for wind): a new wallpaper blows through and everything changes color.

[![Animated wallpaper with a meadow and clouds, then five terminal windows with blurred glass on top of it](assets/live-wallpaper.webp)](assets/live-wallpaper.mp4)

Video wallpapers work too. Click the preview for the [full video](assets/live-wallpaper.mp4) in 1080p.

One key opens the wallpaper picker, the arrow keys move through it:

![Wallpaper picker as a row of slanted image slices, the selected one large in the middle](assets/wallpaper-picker.jpg)

Change the wallpaper and the whole desktop changes with it:

![Desktop with a blue wallpaper, blue accent colors and Suicune as the logo](assets/desktop-blue.jpg)

![The same desktop with a green forest wallpaper, green accent colors and Sceptile](assets/desktop-green.jpg)

![Terminal with Gengar next to a file manager, all in purple](assets/windows-purple.jpg)

The Pokemon does not change by itself. `pokefetch` switches it with one command, see [Extras](#5-extras).

The matching boot menu, login screen and animated lock screen have their own repository: [bunnie-fever](https://github.com/Shout19/bunnie-fever).

[![Blue login screen with two cartoon bunnies, chrome stars and the password box in the middle](assets/login-screen.jpg)](https://github.com/Shout19/bunnie-fever)

That is my login screen, click it to get there. The bunnies belong to NewJeans and their label, this is a fan project.

## What is in here

This repository only contains what you can see. Keybinds, monitor setup, input settings and autostart are personal, so they are not included. The Hyprland part is loaded with one line and leaves the rest of your own config as it is.

| Part | Tool | What it sets |
| --- | --- | --- |
| Windows | [Hyprland](https://hypr.land) | Gaps, borders, rounding, shadow, blur, animations |
| Bar and panels | [Noctalia](https://github.com/noctalia-dev/noctalia) v5 | Floating bar, glass panels, launcher, color generation |
| Wallpaper | [skwd-wall](https://github.com/liixini/skwd-wall) v2 | Picker without bars and labels, one profile for images and one for videos |
| Terminal | [kitty](https://sw.kovidgoyal.net/kitty/) | Font, transparency, tabs, fallback colors |
| System info | [fastfetch](https://github.com/fastfetch-cli/fastfetch) | Layout, logo from a Pokemon sprite |
| Prompt | bash | Two pills with user and path |
| Terminal art | `hypr-deco` | Clock, lava lamp, matrix rain and cherry tree as decoration |

## Structure

```text
chromakaze
├── config/                     goes to ~/.config
│   ├── hypr/
│   │   ├── rice.lua            entry point, loads the files below
│   │   └── rice/
│   │       ├── look.lua        gaps, borders, rounding, shadow, blur
│   │       ├── animations.lua  curves and animations
│   │       ├── rules.lua       transparency per app
│   │       ├── deco.lua        positions of the terminal art windows
│   │       ├── colors.lua      fallback palette
│   │       └── env.lua         cursor size, Qt theming
│   ├── noctalia/config.toml    bar, panels, color generation
│   ├── skwd-wall-v2/
│   │   └── config.json         wallpaper folders, picker
│   ├── kitty/
│   │   ├── kitty.conf          font, transparency, tabs
│   │   └── colors.conf         fallback palette
│   └── fastfetch/config.jsonc  system info layout
├── bin/                        goes to ~/.local/bin
│   ├── hypr-deco               starts and stops the terminal art
│   ├── hypr-deco-matrix-colors colors for the matrix rain
│   ├── pokefetch               changes the fastfetch logo
│   └── wallpaper-picker        opens the picker with images or videos
├── shell/prompt.bash           bash prompt
└── assets/                     screenshots and video
```

## Distro-specific parts

I use Arch, and most of this works on any distro with a recent Hyprland. The exceptions are marked with `[ARCH]` in the files, so you can find them all at once:

```bash
grep -rn "\[ARCH\]" config shell
```

| What | Where | On another distro |
| --- | --- | --- |
| Package names | Step 1 below | Look up the names in your package manager |
| Arch logo in the bar | `config/noctalia/config.toml` | Change `custom_image` or remove `distro-logo` from the bar |
| Arch icon in the prompt | `shell/prompt.bash` | Use one of the icons listed in the comment |
| Qt theming for Dolphin | `config/hypr/rice/env.lua` | Install `plasma-integration` and `breeze`, the names can differ |

## Requirements

Hyprland has to use its Lua config (`hyprland.lua`). An old `hyprland.conf` cannot load these files.

Tested with Hyprland 0.57.2, Noctalia 5.6.0, skwd-wall 1.0.0-beta.29, kitty 0.51.1 and fastfetch 2.72.0.

skwd-wall v2 is still a beta. It runs well here, but option names can change with an update.

## Install

### 1. Packages

**Arch Linux**, with `yay` as the AUR helper:

```bash
sudo pacman -S --needed hyprland kitty fastfetch git python jq
yay -S --needed noctalia-git skwd-wall-v2-bin maple-mono-nf-cn ttf-lexend-fonts-git
```

**Other distros:** install Hyprland, kitty, fastfetch, git, jq and Python 3 from your package manager, then follow the [Noctalia install guide](https://docs.noctalia.dev/noctalia/getting-started/installation/) and the [skwd-wall install guide](https://github.com/liixini/skwd-wall#installation). The fonts are [Maple Mono NF CN](https://github.com/subframe7536/maple-font) for the terminal and [Lexend](https://www.lexend.com) for the bar.

Optional, everything else works without them:

| For | Arch packages |
| --- | --- |
| Terminal art | `neo-matrix`, `csakura`, `lavat`, `tty-clock` (all AUR) |
| Dolphin in wallpaper colors | `dolphin`, `plasma-integration`, `breeze` |

### 2. Copy the files

```bash
git clone https://github.com/Shout19/chromakaze.git
cd chromakaze
mkdir -p ~/.config ~/.local/bin
cp -r --backup=numbered config/. ~/.config/
cp --backup=numbered bin/* ~/.local/bin/
```

If you already have a file with the same name, for example your own `kitty.conf`, it is kept next to the new one as `kitty.conf.~1~`.

### 3. Load it in Hyprland

Add this to your `~/.config/hypr/hyprland.lua`:

```lua
require("rice")

hl.on("hyprland.start", function()
    hl.exec_cmd("noctalia -d")

    -- Optional: terminal art on workspace 3
    hl.exec_cmd(os.getenv("HOME") .. "/.local/bin/hypr-deco start")
end)

-- Wallpaper: images, videos, random image
local picker = os.getenv("HOME") .. "/.local/bin/wallpaper-picker "
hl.bind("SUPER + W",         hl.dsp.exec_cmd(picker .. "images"))
hl.bind("SUPER + ALT + W",   hl.dsp.exec_cmd(picker .. "videos"))
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("skwd-helm random --type static"))
```

The keys are only a suggestion, use whatever is free in your config.

Create the two wallpaper folders and start the wallpaper service. It also brings your wallpaper back after a reboot:

```bash
mkdir -p ~/Pictures/wallpapers ~/Pictures/Live-Wallpapers
systemctl --user enable --now skwd-walld.service
```

Noctalia replaces your bar and notification daemon, skwd-wall your wallpaper tool. If you start something like waybar, mako, hyprpaper or mpvpaper, remove it from your autostart.

Log out and back in.

### 4. Choose a wallpaper

Put images into `~/Pictures/wallpapers` and videos into `~/Pictures/Live-Wallpapers`. Wallpapers are not part of this repository, because they belong to their artists.

| Key | What it does |
| --- | --- |
| `SUPER + W` | Pick an image. The same key closes the picker |
| `SUPER + ALT + W` | Pick a video |
| `SUPER + SHIFT + W` | Random image |

The `>_` icon in the bar does the same: left click for images, right click for videos.

The filter bar of skwd-wall is hidden. `Shift + Up` inside the picker shows it, with search, color filters and all settings. If the picker only says "loading", run `systemctl --user restart skwd-walld`.

On its first start, Noctalia greets you with a short setup dialog and downloads its plugins. It also adds two lines to the end of your `hyprland.lua`. They load the generated border colors, so leave them there.

### 5. Extras

For the bash prompt, run this in the cloned folder:

```bash
mkdir -p ~/.config/bash
cp shell/prompt.bash ~/.config/bash/
echo 'source ~/.config/bash/prompt.bash' >> ~/.bashrc
```

Without a Pokemon, fastfetch shows the logo of your distro. To change that:

```bash
git clone https://gitlab.com/phoneybadger/pokemon-colorscripts.git ~/.local/share/pokemon-colorscripts
~/.local/bin/pokefetch rayquaza
```

`pokefetch --help` shows the other options, like shiny variants or a random one.

## How the colors work

```text
skwd-wall ──> Noctalia ──> palette ──┬──> Hyprland borders
                                     ├──> kitty, btop, GTK and Qt apps
                                     ├──> Discord, Neovim, Steam, rofi
                                     └──> hypr-deco (matrix rain)
```

skwd-wall sets the wallpaper and asks Noctalia for a palette. Noctalia writes it into the config of each program. Until that has happened, Hyprland and kitty use [Catppuccin Mocha](https://github.com/catppuccin/catppuccin). With video wallpapers, the palette comes from a still frame of the video.

Which programs are colored is set under `[theme.templates]` in `config/noctalia/config.toml`.

## Change it

| I want to | File |
| --- | --- |
| Make windows less transparent | `active_opacity` in `hypr/rice/look.lua` |
| Make the terminal less transparent | `background_opacity` in `kitty/kitty.conf` |
| Use smaller gaps or square corners | `gaps_in`, `gaps_out`, `rounding` in `hypr/rice/look.lua` |
| Reduce the GPU load | `passes` or `enabled` under `blur` in `hypr/rice/look.lua` |
| Use other wallpaper folders | `paths` and `profiles` in `skwd-wall-v2/config.json` |
| Show the picker's filter bar all the time | `filterBarVisibility` in `skwd-wall-v2/config.json`, set it to `always` |
| Move or remove widgets in the bar | `start`, `center`, `end` in `noctalia/config.toml` |
| Put the terminal art on another workspace | `workspace` in `hypr/rice/deco.lua` |

A change in the Noctalia config does nothing? Settings from the GUI are stored in `~/.local/state/noctalia/settings.toml` and win over the config file.

## Remove it

Stop the wallpaper service with `systemctl --user disable --now skwd-walld.service`. Delete `require("rice")`, the autostart lines and the wallpaper keys from your `hyprland.lua`, then rename your backups back, for example `kitty.conf.~1~` to `kitty.conf`.

## Credits

- [noclueatthis](https://github.com/noclueatthis/niri-noctalia-dotfiles) for the idea of the floating bar with pills, the choice of fonts and the glass look, which I rebuilt for Hyprland
- [skwd-wall](https://github.com/liixini/skwd-wall) by liixini for the wallpaper picker
- [Hyprland](https://github.com/hyprwm/Hyprland) for the animation curves from the example config
- [Catppuccin](https://github.com/catppuccin/catppuccin) for the fallback palette
- [pokemon-colorscripts](https://gitlab.com/phoneybadger/pokemon-colorscripts) for the sprites, [neo](https://github.com/st3w/neo), [csakura](https://github.com/realstrawhat/csakura), [lavat](https://github.com/AngelJumbo/lavat) and [tty-clock](https://github.com/xorg62/tty-clock) for the terminal art

## License

[MIT](LICENSE)
