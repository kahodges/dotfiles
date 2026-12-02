local function gh(repo) return "https://github.com/" .. repo end

-- [[ Colorscheme ]]

-- catppuccin.nvim
-- vim.pack.add({ gh "catppuccin/nvim" })
-- local catppuccin = require("catppuccin")
-- catppuccin.setup({
--   flavour = "auto",
--   background = {
--     light = "latte",
--     dark = "macchiato",
--   },
-- })

-- cyberpunk.nvim
vim.pack.add({ gh "pablobfonseca/cyberpunk-theme" })
local Cyberpunk = require("cyberpunk")
Cyberpunk.setup({
  style = "neon",  -- storm, night, neon
  transparent = true,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { bold = true },
    functions = { bold = true },
    variables = {},
    sidebars = "transparent",
    floats = "transparent",
  },
  plugins = {
    treesitter = true,
    lsp = true,
    telescope = true,
    nvim_tree = true,
    lualine = true,
    which_key = true,
    blink_cmp = true,
    toggleterm = true,
  },
})

-- Load the colorscheme here
-- vim.cmd("colorscheme catppuccin")
vim.cmd("colorscheme cyberpunk")
