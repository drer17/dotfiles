-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

local dark, light = "material-deep-ocean", "espresso-light"

-- configs/appearance.lua sets vim.g.appearance to match the terminal. The theme
-- picker saves by replacing the name of the current theme in this file, so while
-- it saves, name the one of the same type as the new theme. A light theme then
-- always replaces the light one, whatever the mode.
local mode = vim.g.appearance
local picker = package.loaded["nvchad.themes.state"]
if picker and picker.confirmed then
  mode = require("base46.themes." .. picker.themes_shown[picker.index]).type
end

M.base46 = {
  theme = mode == "light" and light or dark,
  theme_toggle = { dark, light },

  -- hl_override = {
  -- 	Comment = { italic = true },
  -- 	["@comment"] = { italic = true },
  -- },
}

return M
