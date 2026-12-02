local function gh(repo) return "https://github.com/" .. repo end

-- [[ lualine ]] --
---@type (string|vim.pack.Spec)[]
local plugins = {
  gh "nvim-tree/nvim-web-devicons",
  gh "nvim-lualine/lualine.nvim"
}

-- add the plugins
vim.pack.add(plugins)

-- setup the configs
local Lualine = require('lualine')
Lualine.setup {
  options = {
    icons_enabled = true,
    theme = 'auto',
    disabled_filetypes = {
      statusline = {},
      winbar = {},
    },
  },
}
