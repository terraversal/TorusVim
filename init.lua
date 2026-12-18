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

]]

vim.env.PATH = vim.fn.expand("~/.local/bin") .. ":" .. vim.env.PATH

-- Sets leader key to be the space key
vim.g.mapleader = " "

vim.g.loaded_netrw = nil
vim.g.loaded_netrwPlugin = nil

-- Nerd font. Set to false if you do not have one.
vim.g.have_nerd_font = true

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

-- Live server
vim.keymap.set("n", "<leader>ls", ":split | lcd %:p:h | term npx live-server<CR>", { desc = "Start live server" })

--[[ Sets a shorthand for GitHub URLs. Usage:
gh("username/repository")
]]
local gh = function(x)
	return "https://github.com/" .. x
end

-- You should probably comment this out, or change it to another path if you do have a daily notes folder.

vim.api.nvim_create_user_command("Odn", function()
	local dir = vim.fn.expand("~/projects/torus-space")
	vim.cmd.cd(dir)
	vim.fn.system({ "node", dir .. "/config.js" })
	vim.cmd.edit(dir)
end, {})

-- Get current time
local full_datetime = os.date("%B %A %Y"):gsub(" 0", " ")

--[[ Or use one of these: 

MM:DD:YYYY: local full_datetime = os.date("%m/%d/%Y")
YYYY:MM:DD: local full_datetime = os.date("%Y-%m-%d")

]]

local day = os.date("%A")
local month = os.date("%B")
local year = os.date("%Y")
local day = os.date("%d")

-- Adds plugins
vim.pack.add({
	gh("nvim-tree/nvim-web-devicons"),
	gh("williamboman/mason.nvim"),
	gh("stevearc/conform.nvim"),
	gh("folke/snacks.nvim"),
})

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

-- Replace with whatever ASCII header you want. Each line must begin with `[[` and end with `]],`. You can also pick a variant of this at assets/torusvim.txt
local ascii_title = {
	[[████████╗ ██████╗ ██████╗ ██╗   ██╗███████╗]],
	[[╚══██╔══╝██╔═══██╗██╔══██╗██║   ██║██╔════╝]],
	[[   ██║   ██║   ██║██████╔╝██║   ██║███████╗]],
	[[   ██║   ██║   ██║██╔══██╗██║   ██║╚════██║]],
	[[   ██║   ╚██████╔╝██║  ██║╚██████╔╝███████║]],
	[[   ╚═╝    ╚═════╝ ╚═╝  ╚═╝ ╚═════╝ ╚══════╝]],
	[[                                           ]],
	[[          ██╗   ██╗██╗███╗   ███╗          ]],
	[[          ██║   ██║██║████╗ ████║          ]],
	[[          ██║   ██║██║██╔████╔██║          ]],
	[[          ╚██╗ ██╔╝██║██║╚██╔╝██║          ]],
	[[           ╚████╔╝ ██║██║ ╚═╝ ██║          ]],
	[[            ╚═══╝  ╚═╝╚═╝     ╚═╝          ]],
}

-- Initializes color
local function set_dashboard_hl()
	vim.api.nvim_set_hl(0, "SnacksDashboardHeader", { fg = "#a200ff", bold = true })
	vim.api.nvim_set_hl(0, "SnacksDashboardFooter", { fg = "#6600ff", bold = true })
	vim.api.nvim_set_hl(0, "SnacksDashboardMainText", { fg = "#b300ff", bold = true })
	vim.api.nvim_set_hl(0, "SnacksDashboardIcon", { fg = "#b300ff" })
	vim.api.nvim_set_hl(0, "SnacksDashboardDesc", { fg = "#b300ff" })
	vim.api.nvim_set_hl(0, "SnacksDashboardKey", { fg = "#b300ff" })
end

set_dashboard_hl()

-- Sets up the snacks.nvim plugin

require("snacks").setup({
	dashboard = {
		preset = {
			-- Homescreen quick actions
			keys = {
				{ key = "d", desc = "Daily note", action = ":Odn" }, -- You should probably comment this out, or change the path if you do have a "daily note" configuration setup.
				{ key = "p", desc = "View projects folder", action = ":e ~/projects" },
				{ key = "c", desc = "Config", action = ":e $MYVIMRC" },
				{ key = "f", desc = "Config files", action = ":e ~/.config/nvim" },
				{ key = "q", desc = "Quit", action = ":wa | qa" },
			},
		},
		enabled = true,
		width = 38,
		pane_gap = 2,
		sections = {
			{
				pane = 2,
				section = "terminal",
				cmd = 'awk \'NR != 6 && NR != 12 { printf "%s%s", (c++ ? "\\n" : ""), $0 }\' '
					.. vim.fn.shellescape(logo),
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
			{
				text = {
					{
						"╭───────────────────────────────────────╮",
						hl = "SnacksDashboardFooter",
					},
				},
			},
			{ section = "keys", hl = "SnacksDashboardMainText", gap = 1, padding = 1 },
			{
				text = {
					{
						"╰───────────────────────────────────────╯",
						hl = "SnacksDashboardFooter",
					},
				},
			},
			{
				pane = 2,
				align = "center",
				padding = 1,
				text = {
					{ full_datetime, hl = "SnacksDashboardFooter" },
				},
			},
		},
	},
})
