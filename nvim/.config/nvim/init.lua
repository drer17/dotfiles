-- Compiled theme, one copy per Neovim so that instances can't overwrite each
-- other's on a light/dark switch. Neovim deletes it on exit.
vim.g.base46_cache = vim.fn.tempname() .. "/"
vim.g.mapleader = " "

-- before plugins, as compiling a theme changes 'background'
require "configs.appearance"

-- bootstrap lazy and all plugins
local lazypath = vim.fn.stdpath "data" .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  local repo = "https://github.com/folke/lazy.nvim.git"
  vim.fn.system { "git", "clone", "--filter=blob:none", repo, "--branch=stable", lazypath }
end

vim.opt.rtp:prepend(lazypath)

local lazy_config = require "configs.lazy"

-- load plugins
require("lazy").setup({
  {
    "NvChad/NvChad",
    lazy = false,
    branch = "v2.5",
    import = "nvchad.plugins",
  },

  -- compile the theme before other plugins read it
  {
    "nvchad/base46",
    lazy = false,
    priority = 1000,
    config = function()
      require("base46").compile()
    end,
  },

  { import = "plugins" },
}, lazy_config)

-- load theme
dofile(vim.g.base46_cache .. "defaults")
dofile(vim.g.base46_cache .. "statusline")

require "options"
require "nvchad.autocmds"

vim.schedule(function()
  require "mappings"
end)

-- vim.opt.spell = true
-- vim.opt.spelllang = "en_us"
