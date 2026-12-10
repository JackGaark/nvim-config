return
{
  'dmtrKovalenko/fff.nvim',
  build = function()
    -- downloads a prebuilt binary or falls back to cargo build
    require("fff.download").download_or_build_binary()
  end,
  -- for nixos:
  -- build = "nix run .#release",
  opts = {
    debug = {
      enabled = true,
      show_scores = true,
    },
  },
  lazy = false, -- the plugin lazy-initialises itself
  config = function()
    local fff = require('fff')
    vim.keymap.set('n', '<leader>ff', function() fff.find_files() end, { noremap = true, desc = 'FFF Find files' })
    vim.keymap.set('n', '<leader>fg', function() fff.live_grep() end, { noremap = true, desc = 'FFF Live grep' })
    vim.keymap.set('n', '<leader>fz', function() fff.live_grep({ grep = { modes = { 'fuzzy', 'plain' } } }) end, { noremap = true, desc = 'FFF Fuzzy grep' })
    vim.keymap.set('n', '<leader>fc', function() fff.live_grep({ query = vim.fn.expand("<cword>") }) end, { noremap = true, desc = 'FFF Search word' })
  end,
}