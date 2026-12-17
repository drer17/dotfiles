-- Pull in the wezterm API
local wezterm = require("wezterm")

-- This will hold the configuration.
local config = wezterm.config_builder()

-- This is where you actually apply your config choices

local dark = wezterm.gui.get_appearance():find("Dark")

-- my coolnight colorscheme
config.colors = {
	foreground = dark and "#CBE0F0" or "#1c1917",
	background = dark and "#030712" or "#e7e5e4",
	cursor_bg = "#7dd3fc",
	cursor_border = "#7dd3fc",
	cursor_fg = "#011423",
	selection_bg = "#033259",
	selection_fg = "#CBE0F0",
	ansi = { "#214969", "#E52E2E", "#4ade80", "#FFE073", "#38bdf8", "#a277ff", "#24EAF7", "#24EAF7" },
	brights = { "#214969", "#E52E2E", "#4ade80", "#FFE073", "#A277FF", "#a277ff", "#24EAF7", "#24EAF7" },
}

config.font = wezterm.font("JetBrainsMono Nerd Font")
config.font_size = 16

config.enable_tab_bar = false

config.window_decorations = "RESIZE"
config.window_background_opacity = 1
config.macos_window_background_blur = 50

config.window_close_confirmation = "NeverPrompt"

-- tmux and Neovim only ask for the background colour when they start, so they
-- miss a light/dark switch. WezTerm reloads this config on a switch, so answer
-- that question (OSC 11) again. Only they get it; a shell would print it.
wezterm.on("window-config-reloaded", function(window)
	-- The colour in use: WezTerm can run this file with the wrong appearance first.
	local background = window:effective_config().colors.background
	local rgb = background:gsub("#(%x%x)(%x%x)(%x%x)", "rgb:%1/%2/%3")
	for _, tab in ipairs(window:mux_window():tabs()) do
		for _, pane in ipairs(tab:panes()) do
			local program = (pane:get_foreground_process_name() or ""):match("[^/]+$")
			if program == "tmux" or program == "nvim" then
				pane:send_text("\x1b]11;" .. rgb .. "\x1b\\")
			end
		end
	end
end)

-- and finally, return the configuration to wezterm
return config
