local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- Window decorations & tab bar (Alacritty has no tab bar by default)
config.window_decorations = "NONE"
config.enable_tab_bar = false

-- Window padding (x = 20, y = 20)
config.window_padding = {
	left = 20,
	right = 20,
	top = 20,
	bottom = 20,
}

-- Colors (Alacritty default palette + your custom primary & cursor colors)
config.colors = {
	background = "#001216",
	foreground = "#1295a1",

	-- Match Alacritty's cursor (foreground color background, background color text)
	cursor_bg = "#1295a1",
	cursor_fg = "#001216",
	cursor_border = "#1295a1",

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

-- Font (WezTerm automatically picks up Bold, Italic, and Bold Italic styles)
config.font = wezterm.font("Hack Nerd Font Mono", {weight = 'Bold'})
config.font_size = 10.0
config.font = wezterm.font_with_fallback({
	{ family = "Hack Nerd Font Mono", weight = "Bold" },
	{ family = "Noto Sans Arabic", weight = "Bold" },
})

config.bold_brightens_ansi_colors = "No"
config.freetype_load_target = "Light"

config.bidi_enabled = true
config.bidi_direction = "LeftToRight"

return config
