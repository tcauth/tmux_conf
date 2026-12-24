local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- All settings live in ~/.config/wezterm/appearance.lua so that Wezbox
-- windows (which load that file, not this one) look the same.
local appearance = wezterm.home_dir .. "/.config/wezterm/appearance.lua"
wezterm.add_to_config_reload_watch_list(appearance)
dofile(appearance)(config, wezterm)

return config
