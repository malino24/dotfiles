local wezterm = require("wezterm")
local config = wezterm.config_builder()

config.default_prog = { "fish" }
config.color_scheme = "Material Darker (base16)"
config.font = wezterm.font("JetBrains Mono Nerd Font")
config.font_size = 18
config.enable_tab_bar = false
-- config.skip_close_confirmation_for_processes_named = {}

wezterm.on("format-window-title", function(tab, pane, tabs, panes, config)
  return "WezTerm"
end)

-- Source: https://gist.github.com/madushan1000/8d912e9aaaaf76bacdc399a4ac833db4
config.key_tables = {
    tmux_bindings = {
        { key = "b", mods = "CTRL", action=wezterm.action{SendString="\x01"}},

        { key = "\"", mods = "SHIFT", action=wezterm.action{SplitVertical={domain="CurrentPaneDomain"}}},
        { key = "%",mods = "SHIFT", action=wezterm.action{SplitHorizontal={domain="CurrentPaneDomain"}}},

        {
            key = "z",
            action=wezterm.action.Multiple {
                "TogglePaneZoomState",
                "PopKeyTable",
            },
        },

        { key = "x", action=wezterm.action.CloseCurrentPane { confirm = true }, },
        { key = "q", action=wezterm.action{PaneSelect={alphabet = '0123456789'}}},

        { key = "o", mods = 'CTRL', action = wezterm.action.RotatePanes 'Clockwise' },
        { key = "o", action=wezterm.action{ActivatePaneDirection="Next"}},
        { key = "n", action=wezterm.action{ActivatePaneDirection="Next"}},
        { key = "p", action=wezterm.action{ActivatePaneDirection="Prev"}},

        { key = "RightArrow", action=wezterm.action{ActivatePaneDirection="Right"}},
        { key = "LeftArrow", action=wezterm.action{ActivatePaneDirection="Left"}},
        { key = "UpArrow", action=wezterm.action{ActivatePaneDirection="Up"}},
        { key = "DownArrow", action=wezterm.action{ActivatePaneDirection="Down"}},

        { key = "RightArrow", mods = "CTRL", action=wezterm.action{AdjustPaneSize={"Right", 2}}},
        { key = "LeftArrow", mods = "CTRL", action=wezterm.action{AdjustPaneSize={"Left", 2}}},
        { key = "UpArrow", mods = "CTRL", action=wezterm.action{AdjustPaneSize={"Up", 2}}},
        { key = "DownArrow", mods = "CTRL", action=wezterm.action{AdjustPaneSize={"Down", 2}}},

        { key = "!", mods = "SHIFT", action=wezterm.action_callback(function(win, pane) local tab, window = pane:move_to_new_window() end)},

        { key = "k", action=wezterm.action.ClearScrollback 'ScrollbackAndViewport'},
        { key = "l", action=wezterm.action.ClearScrollback 'ScrollbackOnly' },
    }
}

config.keys = {
    {
        key = "b",
        mods = 'CTRL',
        action = wezterm.action.ActivateKeyTable {
            name = 'tmux_bindings',
            timeout_milliseconds = 500,
            one_shot = false,
        },
    },

    {
        key = "Backspace",
        mods = "CTRL",
        action = wezterm.action.SendString("\x1b\x7f"), -- Alt+Backspace
    },
}

return config
