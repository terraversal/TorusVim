--[[

 _____ ___  ____  _   _ ____  
|_   _/ _ \|  _ \| | | / ___| 
  | || | | | |_) | | | \___ \ 
  | || |_| |  _ <| |_| |___) |
  |_|_\___/|_|_\_\\___/|____/ 
     __    ________  ___      
     \ \  / /_ _|  \/  |      
      \ \/ / | || |\/| |      
       \  /  | || |  | |      
        \/  |___|_|  |_|    
        

STARTER TIPS:

There are three main modes you should know in Vim/Neovim:

- Normal mode
- Insert mode
- Visual mode

Normal mode lets you run commands like ":w" to save, or ":bd" to close a file. 
Insert mode is edit mode and lets you write and change the current file that's open.
Visual mode lets you select.

To enter normal mode, press `Esc`.
To enter insert mode, press `i` to insert after the cursor, `a` to insert before the cursor, `o` to insert a line below the cursor, and `Shift + O` to insert a line above the cursor.
To enter visual mode, press `v` while in normal mode.

Instead of Cmd/Ctrl C/V to copy and paste, Neovim uses yanking and pasting. 

]]

vim.env.PATH = vim.fn.expand("~/.local/bin") .. ":" .. vim.env.PATH

-- Sets leader key to be the space key
vim.g.mapleader = " " 


-- Sets global theme to be `terraversal-purple.lua`. Change this to another file in the `nvim/colors` folder, or customize the existing one.
vim.cmd.colorscheme("terraversal-purple")
-- Turns on relative numbering
vim.o.relativenumber = true
-- Turns on numbering
vim.o.number = true
-- Sets the visual width of tab indents to be 2 spaces
vim.o.tabstop = 2
-- Turns off swap files
vim.o.swapfile = false
-- Turns of the line and column display at the bottom right.
vim.o.ruler = false

-- Lets `Shift + L` and `Shift + H` change buffers
vim.keymap.set("n", "<S-l>", ":bnext<CR>", { silent = true, desc = "Next buffer" })
vim.keymap.set("n", "<S-h>", ":bprevious<CR>", { silent = true, desc = "Previous buffer" })

--[[ Sets a shorthand for GitHub URLs. Usage:
gh("username/repository")
]]
local gh = function(x)
	return "https://github.com/" .. x
end

-- Adds plugins
vim.pack.add({
  gh("nvim-tree/nvim-web-devicons"),
	gh("williamboman/mason.nvim"),
	gh("stevearc/conform.nvim"),
  gh("folke/snacks.nvim"),
  gh("nvim-tree/nvim-web-devicons"),
})

-- Telescope plugin

vim.api.nvim_create_autocmd('PackChanged', {
  desc = 'Build telescope-fzf-native on install or update',
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if name == 'telescope-fzf-native.nvim' and (kind == 'install' or kind == 'update') then
      vim.system({ 'make' }, { cwd = ev.data.path }):wait()
    end
  end,
})


vim.pack.add({
  gh("nvim-lua/plenary.nvim"),
  gh("nvim-telescope/telescope.nvim"),
  gh("nvim-telescope/telescope-fzf-native.nvim"),
})

local telescope = require('telescope')
telescope.setup({
  extensions = {
    fzf = {
      fuzzy = true,
      override_generic_sorter = true,
      override_file_sorter = true,
      case_mode = 'smart_case',
    },
  },
})
telescope.load_extension('fzf')


-- Initializes the mason.nvim plugin
require("mason").setup()
-- Initializes the conform.nvim setup
require("conform").setup({
  formatters_by_ft = {
    javascript = { "prettier" },
		typescript = { "prettier" },
		json = { "prettier" },
		lua = { "stylua" },
	},
	format_on_save = function(bufnr) -- Formats on save
		local target_filetypes = {
      javascript = true,
			typescript = true,
			json = true,
			lua = true,
		}
		if target_filetypes[vim.bo[bufnr].filetype] then
			return { timeout_ms = 500, lsp_format = "fallback" }
		end
	end,
})

-- Sets the text color for the main header group
vim.api.nvim_set_hl(0, "headerGroup", { fg = "#8800ff", bold = true })

-- Replace this path with actual image logo in `nvim/assets` as a .ans file.
local logo = vim.fn.stdpath("config") .. "/assets/unhandledpromise.ans" 

-- Replace with whatever ASCII header you want. Each line must begin with `[[` and end with `]],`.
local ascii_title = {
  [[ _____ ___  ____  _   _ ____  ]],
	[[|_   _/ _ \|  _ \| | | / ___| ]],
	[[  | || | | | |_) | | | \___ \ ]],
	[[  | || |_| |  _ <| |_| |___) |]],
	[[  |_|_\___/|_|_\_\\___/|____/ ]],
	[[     __    ________  ___      ]],
	[[     \ \  / /_ _|  \/  |      ]],
	[[      \ \/ / | || |\/| |      ]],
	[[       \  /  | || |  | |      ]],
	[[        \/  |___|_|  |_|      ]],
}

-- Configure snacks.nvim plugin
require("snacks").setup({
  dashboard = {
    preset = {
      keys = {
        { key = "p", desc = "View projects folder", cmd = ":e ~/projects"}
      }
    },
    enabled = true,
    width = 38,
    pane_gap = 2,
    sections = {
      {
        pane = 2,
        section = "terminal",
        cmd = "cat " .. vim.fn.shellescape(logo),
        height = 15,
        padding = 1,
        ttl = 0,
      },
      {
        pane = 1,
        align = "left",
        padding = 1,
        text = {
          { table.concat(ascii_title, "\n"), hl = "SnacksDashboardHeader" },
        },
      },
      { text = { { "|---------------------------------------|", hl = "SnacksDashboardFooter" } } },
      { section = "keys", gap = 1, padding = 1 },
      { text = { { "|---------------------------------------|", hl = "SnacksDashboardFooter" } } },
    },
  },
})
