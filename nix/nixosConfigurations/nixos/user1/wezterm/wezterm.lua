local wezterm = require("wezterm")
local config = wezterm.config_builder()

config.default_prog = { "fish" }
config.color_scheme = "Material Darker (base16)"
config.font = wezterm.font("JetBrains Mono Nerd Font")
config.font_size = 18

return config
