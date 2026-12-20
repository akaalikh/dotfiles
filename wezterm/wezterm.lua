local wezterm = require("wezterm")
local config = wezterm.config_builder()

config.enable_tab_bar = false

config.window_padding = {
	left = 20,
	right = 20,
	top = 20,
	bottom = 20,
}

config.adjust_window_size_when_changing_font_size = false

config.colors = require("colors") 

config.font_size = 12.0

config.font = wezterm.font_with_fallback({
	{ family = "Iosevka", stretch = "Expanded", weight = "Regular" },
	{ family = "Noto Sans Arabic", weight = "Regular" },
})

config.font_rules = {
	{
		intensity = "Bold",
		italic = false,
		font = wezterm.font_with_fallback({
			{ family = "Iosevka", stretch = "Expanded", weight = "ExtraBold" },
			{ family = "Noto Sans Arabic", weight = "Bold" },
		}),
	},
	{
		intensity = "Bold",
		italic = true,
		font = wezterm.font_with_fallback({
			{ family = "Iosevka", stretch = "Expanded", weight = "ExtraBold", style = "Italic" },
			{ family = "Noto Sans Arabic", weight = "Bold" },
		}),
	},
}

config.bold_brightens_ansi_colors = "No"
config.freetype_load_target = "Light"

config.harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' }

config.bidi_enabled = true
config.bidi_direction = "LeftToRight"

return config
