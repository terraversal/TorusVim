vim.env.PATH = vim.fn.expand("~/.local/bin") .. ":" .. vim.env.PATH

vim.g.mapleader = " "

vim.cmd.colorscheme("terraversal-purple")
vim.o.relativenumber = true
vim.o.number = true
vim.o.tabstop = 2
vim.o.swapfile = false

vim.api.nvim_create_user_command("", "edit $MYVIMRC", {})

vim.keymap.set("n", "<S-l>", ":bnext<CR>", { silent = true, desc = "Next buffer" })

vim.keymap.set("n", "<S-h>", ":bprevious<CR>", { silent = true, desc = "Previous buffer" })

local gh = function(x)
	return "https://github.com/" .. x
end

vim.pack.add({
	gh("nvim-tree/nvim-web-devicons"),
	gh("goolord/alpha-nvim"),
	gh("williamboman/mason.nvim"),
	gh("stevearc/conform.nvim"),
})

require("mason").setup()

require("conform").setup({
	formatters_by_ft = {
		javascript = { "prettier" },
		typescript = { "prettier" },
		json = { "prettier" },
		lua = { "stylua" },
	},
	format_on_save = function(bufnr)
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

local alpha = require("alpha")
local dashboard = require("alpha.themes.dashboard")

vim.api.nvim_set_hl(0, "headerGroup", { fg = "#ae00ff", bold = true })

dashboard.section.header.val = {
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

dashboard.section.buttons.val = {
	dashboard.button("f", "config files", ":Telescope find_files cwd=~/.config/nvim"),
	dashboard.button("s", "search projects", ":Telescope find_files cwd=~/projects"),
	dashboard.button("c", "config", ":e $MYVIMRC <CR>"),
}

dashboard.section.footer.val = "torusvim"

dashboard.section.header.opts.hl = "headerGroup"

alpha.setup(dashboard.opts)
