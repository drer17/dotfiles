-- Match the NvChad theme to the terminal's light or dark background. chadrc
-- picks the theme from vim.g.appearance.

-- Neovim asks the terminal for its background before it reads this config, so
-- 'background' holds the answer until a theme overwrites it.
vim.g.appearance = vim.o.background

-- A slow answer, or one sent after a light/dark switch, arrives here instead.
vim.api.nvim_create_autocmd("TermResponse", {
  group = vim.api.nvim_create_augroup("FollowTerminalAppearance", {}),
  callback = function(ev)
    local r, g, b = ev.data.sequence:match "^\027%]11;rgba?:(%x%x)%x*/(%x%x)%x*/(%x%x)"
    if not r then
      return
    end
    local luminance = 0.299 * tonumber(r, 16) + 0.587 * tonumber(g, 16) + 0.114 * tonumber(b, 16)
    local mode = luminance < 128 and "dark" or "light"
    if mode ~= vim.g.appearance then
      vim.g.appearance = mode
      -- Read chadrc again, as the theme picker may have changed it.
      package.loaded.chadrc = nil
      require("nvconfig").base46.theme = require("chadrc").base46.theme
      require("base46").load_all_highlights()
    end
  end,
})
