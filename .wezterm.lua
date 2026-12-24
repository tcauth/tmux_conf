local wezterm = require("wezterm")
local config = wezterm.config_builder()

config.font_size = 16
config.font = wezterm.font("FiraCode Nerd Font")
config.automatically_reload_config = true
config.enable_tab_bar = true
-- Traffic-light buttons live in the tab bar (one combined title/tab row)
config.window_decorations = "INTEGRATED_BUTTONS|RESIZE"
config.adjust_window_size_when_changing_font_size = false
config.harfbuzz_features = { "calt=0" }
config.max_fps = 120
config.enable_kitty_graphics = true
config.window_close_confirmation = "NeverPrompt"
config.window_background_opacity = 0.90
config.macos_window_background_blur = 12
config.audible_bell = "Disabled"

config.window_padding = {
	left = 3,
	right = 3,
	top = 3,
	bottom = 3,
}

-- Key bindings for zoom and delete word
config.keys = {
	{
		key = "LeftArrow",
		mods = "OPT",
		action = wezterm.action({ SendString = "\x1bb" }),
	},
	{
		key = "RightArrow",
		mods = "OPT",
		action = wezterm.action({ SendString = "\x1bf" }),
	},
}

-- Configs
-- Add Custom Color Scheme
config.color_scheme = "nord"
-- config.colors = {
-- 	-- background = "#12151B", -- lighter gray
-- 	-- background = "#0D0D0D", -- darker gray
-- 	background = "#000", -- pure black
-- 	cursor_bg = "#9B96B5",
-- 	cursor_fg = "#1a1a1e",
-- 	cursor_border = "#9B96B5",
-- }

-- Nord-colored title/tab bar
config.window_frame = {
	font = wezterm.font("FiraCode Nerd Font", { weight = "Bold" }),
	font_size = 13,
	active_titlebar_bg = "#2E3440", -- nord0
	inactive_titlebar_bg = "#2E3440", -- nord0
}
config.colors = {
	tab_bar = {
		inactive_tab_edge = "#3B4252", -- nord1
		active_tab = { bg_color = "#4C566A", fg_color = "#ECEFF4" }, -- nord3 / nord6
		inactive_tab = { bg_color = "#3B4252", fg_color = "#D8DEE9" }, -- nord1 / nord4
		inactive_tab_hover = { bg_color = "#434C5E", fg_color = "#ECEFF4" }, -- nord2 / nord6
		new_tab = { bg_color = "#2E3440", fg_color = "#D8DEE9" }, -- nord0 / nord4
		new_tab_hover = { bg_color = "#434C5E", fg_color = "#ECEFF4" }, -- nord2 / nord6
	},
}

return config
