local function gh(repo) return 'https://github.com/' .. repo end
-- [[ Snippet Engine ]]

-- NOTE: You can also specify plugin using a version range for its git tag.
--
-- see ':h vim.version.range()' for more info
vim.pack.add { { src = gh 'L3MON4D3/LuaSnip', version = vim.version.range '2.*' } }
require('luasnip').setup {}

-- 'friendly-snippets' contains a varity of premade snippets.
--  see the README about individual language/framework/plugin snippets:
vim.pack.add { gh 'rafamadriz/friendly-snippets' }
require('luasnip.loaders.from_vscode').lazy_load()

-- [[ blink.cmp ]] --
vim.pack.add { { src = gh 'saghen/blink.cmp', version = vim.version.range '1.*' } }

-- blink.cmp config
local BlinkCmp = require('blink.cmp')
BlinkCmp.setup({
  keymap = { preset = 'super-tab' },
  completion = {
    keyword = { range = "prefix" },
    accept = { auto_brackets = { enabled = false }, },
    list = { selection = { preselect = false, auto_insert = true } },
    menu = {
      auto_show = false,
      draw = {
        columns = {
          { "label", "label_description", gap = 1 },
          { "kind_icon", "kind" },
        },
      },
    },
    documentation = { auto_show = false },
    ghost_text = { enabled = true },
  },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },
  snippets = { preset = "luasnip" },
  signature = { enabled = true },
})

-- require('blink.cmp').setup {
--   keymap = { preset = 'super-tab', },
--   appearance = { nerd_font_variant = 'mono' },
--   completion = {
--     documentation = { auto_show = false },
--     keyword = { range = "prefix" },
--     accept = { auto_brackets = { enabled = true } },
--   },
--   sources = {
--     default = { 'lsp', 'path', 'snippets', 'buffer' },
--   },
--   snippets = { preset = 'luasnip' },
--   fuzzy = { implementation = 'prefer_rust_with_warning' },
--   signature = { enabled = true },
-- }
