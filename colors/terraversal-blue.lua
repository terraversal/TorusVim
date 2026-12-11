vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "blue-custom"
vim.o.termguicolors = true

local c = {
  -- UI & Backgrounds
  bg            = "#030033", -- editor.background
  bg_dark       = "#0d0d1b", -- sideBar.background
  bg_darker     = "#01041f", -- panel.background
  bg_gutter     = "#00042a", -- editorGutter.background
  bg_widget     = "#252526", -- editorHoverWidget / SuggestWidget
  bg_highlight  = "#141c47", -- subtle cursorline blend
  selection     = "#292678", -- editor.selectionBackground
  suggest_sel   = "#0026ff", -- editorSuggestWidget.selectedBackground
  status_bg     = "#140d52", -- statusBar.background
  border        = "#000fba", -- sideBar.border
  widget_border = "#454545", -- editorHoverWidget.border

  -- Foregrounds & Accents
  fg            = "#ffffff", -- editor.foreground / parameters / punctuation
  fg_dim        = "#c2ceff", -- foreground
  fg_sidebar    = "#9ec0ff", -- sideBar.foreground
  fg_widget     = "#cccccc", -- editorHoverWidget.foreground
  purple_cursor = "#091dff", -- editorCursor.foreground
  line_num      = "#8d9aff", -- editorLineNumber.foreground
  line_num_act  = "#000dff", -- editorLineNumber.activeForeground

  -- Syntax (From your textMateRules)
  syn_lavender  = "#6c78e0", -- functions, magic vars, language vars
  syn_orchid    = "#7578d5", -- storage types, operators
  syn_violet    = "#a900f1", -- generics, constants
  syn_magenta   = "#000dff", -- strings, diffs
  syn_coral     = "#5f5cff", -- self, lifetimes, special keywords
  syn_comment   = "#635f7e", -- comment markup / muted text

  -- Diagnostics & Git
  error         = "#f47171", -- editorMarkerNavigationError.background
  warning       = "#ff4545", -- editorWarning.foreground
  info          = "#b7b1ff", -- editorInfo.foreground
  git_add       = "#818fb8", -- gitDecoration.addedResourceForeground
  git_change    = "#938de2", -- gitDecoration.modifiedResourceForeground
  git_delete    = "#3951c7", -- gitDecoration.deletedResourceForeground
}

local set = vim.api.nvim_set_hl

-- 1. Core Editor UI
set(0, "Normal",       { fg = c.fg, bg = c.bg })
set(0, "NormalNC",     { fg = c.fg, bg = c.bg })
set(0, "NormalFloat",  { fg = c.fg_widget, bg = c.bg_widget })
set(0, "FloatBorder",  { fg = c.widget_border, bg = c.bg_widget })
set(0, "Cursor",       { fg = c.fg, bg = c.purple_cursor })
set(0, "CursorLine",   { bg = c.bg_highlight })
set(0, "Visual",       { bg = c.selection })
set(0, "LineNr",       { fg = c.line_num, bg = c.bg_gutter })
set(0, "CursorLineNr", { fg = c.line_num_act, bold = true })
set(0, "SignColumn",   { bg = c.bg_gutter })
set(0, "VertSplit",    { fg = c.border })
set(0, "WinSeparator", { fg = c.border })
set(0, "StatusLine",   { fg = c.fg_dim, bg = c.status_bg })
set(0, "StatusLineNC", { fg = c.fg_sidebar, bg = c.bg_darker })
set(0, "Search",       { fg = c.fg, bg = "#58516a" })
set(0, "IncSearch",    { fg = c.fg, bg = c.suggest_sel })
set(0, "MatchParen",   { fg = c.syn_magenta, bg = "#000564", bold = true })

-- 2. Autocomplete & Popups (SuggestWidget)
set(0, "Pmenu",        { fg = "#d4d4d4", bg = c.bg_widget })
set(0, "PmenuSel",     { fg = c.fg, bg = c.suggest_sel, bold = true })
set(0, "PmenuSbar",    { bg = c.bg_widget })
set(0, "PmenuThumb",   { bg = "#797979" })

-- 3. Diagnostics & Git
set(0, "DiagnosticError", { fg = c.error })
set(0, "DiagnosticWarn",  { fg = c.warning })
set(0, "DiagnosticInfo",  { fg = c.info })
set(0, "GitSignsAdd",     { fg = c.git_add })
set(0, "GitSignsChange",  { fg = c.git_change })
set(0, "GitSignsDelete",  { fg = c.git_delete })
set(0, "DiffAdd",         { fg = c.syn_magenta, bg = "#0c083d" })
set(0, "DiffChange",      { fg = c.syn_coral, bg = "#16142d" })
set(0, "DiffDelete",      { fg = c.syn_lavender, bg = "#101738" })

-- 4. Standard Vim Syntax
set(0, "Comment",      { fg = "#7e7aa8", italic = true })
set(0, "String",       { fg = c.syn_magenta })
set(0, "Character",    { fg = c.syn_magenta })
set(0, "Number",       { fg = c.syn_violet })
set(0, "Boolean",      { fg = c.syn_violet })
set(0, "Constant",     { fg = c.syn_violet })
set(0, "Identifier",   { fg = c.fg })
set(0, "Function",     { fg = c.syn_lavender })
set(0, "Statement",    { fg = c.syn_orchid })
set(0, "Keyword",      { fg = c.syn_orchid })
set(0, "Operator",     { fg = c.syn_orchid })
set(0, "Type",         { fg = c.syn_orchid })
set(0, "StorageClass", { fg = c.syn_orchid })
set(0, "Special",      { fg = c.syn_coral })
set(0, "Delimiter",    { fg = c.fg })

-- 5. Treesitter Highlights (Modern Neovim)
set(0, "@variable",            { fg = c.fg })
set(0, "@variable.parameter",  { fg = c.fg })
set(0, "@variable.builtin",    { fg = c.syn_coral })   -- self, this, cls
set(0, "@function",            { fg = c.syn_lavender })
set(0, "@function.builtin",    { fg = c.fg })          -- std functions
set(0, "@function.method",     { fg = c.syn_lavender })
set(0, "@keyword",             { fg = c.syn_orchid })
set(0, "@keyword.operator",    { fg = c.syn_orchid })
set(0, "@type",                { fg = c.syn_orchid })
set(0, "@type.builtin",        { fg = c.syn_violet })
set(0, "@string",              { fg = c.syn_magenta })
set(0, "@string.regexp",       { fg = c.syn_lavender })
set(0, "@constant",            { fg = c.syn_violet })
set(0, "@punctuation.bracket", { fg = c.fg })
set(0, "@punctuation.delimiter",{ fg = c.fg })
set(0, "@comment",             { fg = "#7e7aa8", italic = true })
