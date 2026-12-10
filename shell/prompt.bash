# prompt.bash: a two-pill prompt for bash
#
#   ( logo user ) ( home path ) >
#
# Source it at the end of ~/.bashrc. The colors are numbers from the terminal
# palette, so the prompt follows the wallpaper colors too. Code 7 swaps
# foreground and background, which gives the pill its fill.
#
# Needs a Nerd Font, Maple Mono NF CN has all the glyphs.

PROMPT_DIRTRIM=3 # show only the last three directories

_pill1=34 # user pill: terminal color 4
_pill2=32 # path pill: terminal color 2

_left=$'\ue0b6'  # rounded left end
_right=$'\ue0b4' # rounded right end
_home=$'\uf015'  # house
_logo=$'\uf303'  # [ARCH] Arch logo. Others: \uf31b Ubuntu, \uf306 Debian,
                 # \uf30a Fedora, \uf313 NixOS, \uf17c Tux

PS1="\[\e[${_pill1}m\]${_left}\[\e[${_pill1};7m\] ${_logo} \u \[\e[0;${_pill1}m\]${_right} "
PS1+="\[\e[${_pill2}m\]${_left}\[\e[${_pill2};7m\] ${_home} \w \[\e[0;${_pill2}m\]${_right} "
PS1+="\[\e[${_pill2}m\]>\[\e[0m\] "

unset _pill1 _pill2 _left _right _home _logo
