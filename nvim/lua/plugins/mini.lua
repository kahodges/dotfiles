local function gh(repo) return 'https://github.com/' .. repo end

-- [[ mini.nvim ]]
local plugins = {
  gh 'nvim-mini/mini.nvim',
  gh 'nvim-tree/nvim-web-devicons',
}
-- A collection of various independant plugins/modules
vim.pack.add(plugins)

-- [[ mini.indentscope ]] --
require('mini.indentscope').setup()
