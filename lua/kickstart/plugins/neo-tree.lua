local gh = 'https://' .. 'https://github.com'

vim.pack.add({
  gh .. 'nvim-neo-tree/neo-tree.nvim',
  gh .. 'nvim-lua/plenary.nvim',
  gh .. 'nvim-tree/nvim-web-devicons',
  gh .. 'MunifTanjim/nui.nvim',
})

vim.keymap.set('n', '\\', '<cmd>Neotree reveal<CR>', { desc = 'NeoTree reveal', silent = true })

require('neo-tree').setup({
  window = {
    mappings = {
      ['Z'] = 'expand_all_nodes',    -- Expand all folders in the tree
      ['e'] = 'expand_all_subnodes', -- Expand all subfolders under cursor
      ['E'] = 'close_all_subnodes',  -- Collapse all subfolders under cursor
    },
  },
  filesystem = {
    window = {
      mappings = {
        ['\\'] = 'close_window',
      },
    },
  },
})

