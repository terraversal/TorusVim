vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "purple-custom"
vim.o.termguicolors = true

local c = {
  -- UI & Backgrounds
  bg            = "#180033", -- editor.background

  
  bg_dark       = "#160d1b", -- sideBar.background
  bg_darker     = "#09011f", -- panel.background
  bg_gutter     = "#17002a", -- editorGutter.background
  bg_widget     = "#252526", -- editorHoverWidget / SuggestWidget
  bg_highlight  = "#251447", -- subtle cursorline blend
  selection     = "#4f2678", -- editor.selectionBackground
  suggest_sel   = "#8000ff", -- editorSuggestWidget.selectedBackground
  status_bg     = "#330d52", -- statusBar.background
  border        = "#5d00ba", -- sideBar.border
  widget_border = "#454545", -- editorHoverWidget.border

  -- Foregrounds & Accents
  fg            = "#ffffff", -- editor.foreground / parameters / punctuation
  fg_dim        = "#efc2ff", -- foreground
  fg_sidebar    = "#b49eff", -- sideBar.foreground
  fg_widget     = "#cccccc", -- editorHoverWidget.foreground
  purple_cursor = "#8409ff", -- editorCursor.foreground
  line_num      = "#a68dff", -- editorLineNumber.foreground
  line_num_act  = "#6800ff", -- editorLineNumber.activeForeground

  -- Syntax (From your textMateRules)
  syn_lavender  = "#ab6ce0", -- functions, magic vars, language vars
  syn_orchid    = "#b375d5", -- storage types, operators
  syn_violet    = "#c678dd", -- generics, constants
  syn_magenta   = "#eb00ff", -- strings, diffs
  syn_coral     = "#ff5c5c", -- self, lifetimes, special keywords
  syn_comment   = "#cfcfcf", -- comment markup / muted text

  -- Diagnostics & Git
  error         = "#d171f4", -- editorMarkerNavigationError.background
  warning       = "#a245ff", -- editorWarning.foreground
  info          = "#d4b1ff", -- editorInfo.foreground
  git_add       = "#81b88b", -- gitDecoration.addedResourceForeground
  git_change    = "#e2c08d", -- gitDecoration.modifiedResourceForeground
  git_delete    = "#c74e39", -- gitDecoration.deletedResourceForeground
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
set(0, "MatchParen",   { fg = c.syn_magenta, bg = "#006400", bold = true })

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
set(0, "DiffAdd",         { fg = c.syn_magenta, bg = "#2a083d" })
set(0, "DiffChange",      { fg = c.syn_coral, bg = "#2d142c" })
set(0, "DiffDelete",      { fg = c.syn_lavender, bg = "#251038" })

-- 4. Standard Vim Syntax
set(0, "Comment",      { fg = "#8b7aa8", italic = true })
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
set(0, "@comment",             { fg = "#8b7aa8", italic = true })
