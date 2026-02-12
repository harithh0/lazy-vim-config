-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- Font settings
config.font = wezterm.font("JetBrainsMono Nerd Font")
config.font_size = 11

-- Color scheme
--
-- config.color_scheme = "Gruvbox Dark (Gogh)"
config.color_scheme = "Dracula (Official)"

-- Window appearance
config.window_background_opacity = 0.98
config.enable_tab_bar = true

-- Initial window size
config.initial_cols = 120
config.initial_rows = 28

-- Padding
config.window_padding = {
	left = 5,
	right = 5,
	top = 5,
	bottom = 5,
}

-- Keybindings (Vim-style pane movement)
config.keys = {
	{
		key = "w",
		mods = "CTRL",
		action = wezterm.action.SendKey({ key = "w", mods = "CTRL" }),
	},
}

-- Shows time TR
wezterm.on("update-right-status", function(window, pane)
	local time = wezterm.strftime("%H:%M") -- or '%I:%M %p' for 12-hour format with AM/PM
	window:set_right_status(wezterm.format({
		{ Text = "   " .. time .. "  " }, -- uses Nerd Font clock icon
	}))
end)

-- config.window_background_image = "/home/harith/Pictures/1279882.jpg"
--
-- config.window_background_image_hsb = {
-- 	brightness = 0.12, -- lower = darker = easier to read
-- 	hue = 1.0,
-- 	saturation = 1.0,
-- }

-- Finally, return the configuration to wezterm:
return config
