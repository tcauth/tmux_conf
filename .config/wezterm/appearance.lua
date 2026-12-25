-- Shared WezTerm settings.
-- Loaded by ~/.wezterm.lua and by Wezbox windows (e.g. Jarvis), which read
-- this file and call the returned function with their own config table.
return function(config, wezterm)
	config.font_size = 14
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

	-- Option+Left/Right: move back/forward one word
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

	config.color_scheme = "nord"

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

	-- Wezbox windows: the integrated title bar hides the window title ("WezBox [Name]"),
	-- so show the profile name as a colored badge at the left of the tab bar instead.
	-- Each Wezbox window runs with --config-file .../Wezbox/profiles/<Name>/..., which is
	-- how the name is found; plain local WezTerm windows get no badge.
	local profile = wezterm.config_file and wezterm.config_file:match("/Wezbox/profiles/([^/]+)/")
	if profile then
		local accents = { Jarvis = "#88C0D0", Vishanti = "#D08770" } -- nord8 cyan / nord12 orange
		local palette = { "#88C0D0", "#A3BE8C", "#EBCB8B", "#D08770", "#B48EAD" }
		local accent = accents[profile]
		if not accent then
			local sum = 0
			for i = 1, #profile do
				sum = sum + profile:byte(i)
			end
			accent = palette[sum % #palette + 1]
		end
		local badge = wezterm.format({
			-- The left status starts under the integrated macOS buttons; this blank run in the
			-- bar color clears them (6 spaces at the 13pt window_frame font; adjust with it).
			{ Background = { Color = "#2E3440" } }, -- nord0, same as the title bar
			{ Text = string.rep(" ", 6) },
			{ Background = { Color = accent } },
			{ Foreground = { Color = "#2E3440" } }, -- nord0
			{ Attribute = { Intensity = "Bold" } },
			{ Text = " " .. profile .. " " },
			{ Background = { Color = "#2E3440" } },
			{ Text = " " },
		})
		-- Wezbox uses the right status for connection warnings; the left status is free.
		wezterm.on("update-status", function(window)
			window:set_left_status(badge)
		end)
	end
end
