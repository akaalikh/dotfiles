#!/usr/bin/env bash
set -e

THEME_DIR="$HOME/.config/themes"
THEME_NAME="${1%.env}"

if [[ -z "$THEME_NAME" ]]; then
    echo "Usage: $(basename "$0") <theme-name>"
    echo "Available themes:"
    for f in "$THEME_DIR"/*.env; do
        [[ -e "$f" ]] && basename "$f" .env
    done
    exit 1
fi

THEME_FILE="$THEME_DIR/$THEME_NAME.env"

if [[ ! -f "$THEME_FILE" ]]; then
    echo "Theme not found: $THEME_FILE"
    exit 1
fi

source "$THEME_FILE"

# fuzzel uses rrggbbaa without a leading '#'
BG_HEX="${BG#\#}"
FG_HEX="${FG#\#}"

cat > ~/.config/wezterm/colors.lua <<EOF
return {
	background = "$BG",
	foreground = "$FG", 
		
	cursor_bg = "$FG",
	cursor_fg = "$BG",
	cursor_border = "$FG",

	ansi = {
		"#181818", -- black
		"#ac4242", -- red
		"#90a959", -- green
		"#f4bf75", -- yellow
		"#6a9fb5", -- blue
		"#aa759f", -- magenta
		"#75b5aa", -- cyan
		"#d8d8d8", -- white
	},
	brights = {
		"#6b6b6b", -- bright black
		"#c55555", -- bright red
		"#aac474", -- bright green
		"#feca88", -- bright yellow
		"#82b8c8", -- bright blue
		"#c28cb8", -- bright magenta
		"#93d3c3", -- bright cyan
		"#f8f8f8", -- bright white
	},
}
EOF

cat > ~/.config/fuzzel/colors.ini <<EOF
[colors]
background=${BG_HEX}ff
text=${FG_HEX}ff
selection=${FG_HEX}ff
selection-text=${BG_HEX}ff
selection-match=${BG_HEX}ff
border=${FG_HEX}ff
prompt=${FG_HEX}ff
input=${FG_HEX}ff
EOF

cat > ~/.config/waybar/colors.css <<EOF
@define-color bg $BG;
@define-color fg $FG;
@define-color fgDimmed $FG_DIMMED;
EOF

cat > ~/.config/mako/colors <<EOF
background-color=$BG
text-color=$FG
border-color=$FG
EOF

cat > ~/.config/niri/colors.kdl <<EOF
layout {
	focus-ring {
		active-color "$FG"
		inactive-color "$FG_DIMMED"
	}
}
EOF

cat > ~/.vim/colors/palette.vim <<EOF
let g:theme_bg		= '$BG'
let g:theme_main	= '$FG'
let g:theme_accent	= '$ACCENT'
let g:theme_main_mute	= '$FG_DIMMED'
EOF

makoctl reload
pkill -SIGUSR2 waybar || true
