-- Pull in the wezterm API
local wezterm = require 'wezterm'

-- This will hold the configuration.
local config = wezterm.config_builder()


-- or, changing the font size and color scheme.
config.font_size = 10
config.color_scheme = 'Gruvbox Dark (Gogh)'
config.audible_bell = "Disabled"
config.front_end = "Software"

-- Finally, return the configuration to wezterm:
return config
