-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()

-- Config choices
config.color_scheme = 'Bamboo'
config.font = wezterm.font("JetbrainsMono Nerd Font")
config.font_size = 16 

config.enable_tab_bar = false
config.window_decorations = "RESIZE"
config.window_background_opacity = 0.90 

-- return the configuration to wezterm
return config
