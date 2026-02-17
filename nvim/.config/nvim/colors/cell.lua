local M = {}

local palette = {
  bg        = "#05070A", -- deep space
  bg_dark   = "#030406",
  bg_light  = "#0B1117",

  fg        = "#E6F2EF",
  fg_dark   = "#9AA7A3",
  fg_light  = "#FFFFFF",

  green     = "#39FF14", -- neon aura
  lime      = "#7CFC00",
  emerald   = "#00C853",

  purple    = "#7A3FFF",
  violet    = "#9D4EDD",

  cyan      = "#00F5FF",
  blue      = "#00B4FF",

  yellow    = "#FFD60A",
  gold      = "#FFB703",

  red       = "#FF1744",
  orange    = "#FF6D00",

  comment   = "#3C4A44",
  gutter    = "#0F1A17",
}

local function hl(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

function M.load()
  vim.cmd("highlight clear")
  vim.o.termguicolors = true
  vim.g.colors_name = "cell"

  -- === UI ===
  hl("Normal",       { fg = palette.fg, bg = palette.bg })
  hl("NormalFloat",  { fg = palette.fg, bg = palette.bg_dark })
  hl("CursorLine",   { bg = palette.bg_light })
  hl("LineNr",       { fg = palette.comment })
  hl("CursorLineNr", { fg = palette.green, bold = true })
  hl("VertSplit",    { fg = palette.gutter })
  hl("Visual",       { bg = palette.purple, fg = palette.fg_light })
  hl("Search",       { bg = palette.yellow, fg = palette.bg })
  hl("IncSearch",    { bg = palette.green, fg = palette.bg })

  -- === Syntax ===
  hl("Comment",      { fg = palette.comment, italic = true })
  hl("String",       { fg = palette.lime })
  hl("Character",    { fg = palette.lime })
  hl("Number",       { fg = palette.gold })
  hl("Boolean",      { fg = palette.gold })
  hl("Float",        { fg = palette.gold })

  hl("Identifier",   { fg = palette.fg })
  hl("Function",     { fg = palette.cyan, bold = true })
  hl("Statement",    { fg = palette.purple })
  hl("Conditional",  { fg = palette.purple })
  hl("Repeat",       { fg = palette.purple })
  hl("Operator",     { fg = palette.emerald })
  hl("Keyword",      { fg = palette.violet, bold = true })
  hl("Exception",    { fg = palette.red })

  hl("Type",         { fg = palette.green })
  hl("StorageClass", { fg = palette.green })
  hl("Structure",    { fg = palette.green })
  hl("Typedef",      { fg = palette.green })

  hl("Special",      { fg = palette.blue })
  hl("PreProc",      { fg = palette.orange })
  hl("Include",      { fg = palette.orange })

  hl("Error",        { fg = palette.red, bold = true })
  hl("Todo",         { fg = palette.bg, bg = palette.yellow, bold = true })

  -- === Treesitter ===
  hl("@comment",        { link = "Comment" })
  hl("@string",         { link = "String" })
  hl("@string.escape",  { fg = palette.orange })
  hl("@number",         { link = "Number" })
  hl("@boolean",        { link = "Boolean" })

  hl("@function",       { link = "Function" })
  hl("@function.call",  { fg = palette.cyan })
  hl("@method",         { fg = palette.cyan })
  hl("@constructor",    { fg = palette.green })

  hl("@keyword",        { link = "Keyword" })
  hl("@keyword.return", { fg = palette.purple, bold = true })

  hl("@variable",       { fg = palette.fg })
  hl("@variable.builtin",{ fg = palette.red })
  hl("@field",          { fg = palette.emerald })
  hl("@property",       { fg = palette.emerald })
  hl("@parameter",      { fg = palette.lime })

  hl("@type",           { link = "Type" })
  hl("@type.builtin",   { fg = palette.green, bold = true })

  -- hl("@operator",       { link = "Operator" })

  -- === LSP ===
  hl("DiagnosticError", { fg = palette.red })
  hl("DiagnosticWarn",  { fg = palette.orange })
  hl("DiagnosticInfo",  { fg = palette.cyan })
  hl("DiagnosticHint",  { fg = palette.green })

  -- === Pmenu ===
  hl("Pmenu",        { bg = palette.bg_dark })
  hl("PmenuSel",     { bg = palette.green, fg = palette.bg })
  hl("PmenuSbar",    { bg = palette.bg_light })
  hl("PmenuThumb",   { bg = palette.green })

  -- === Terminal ===
  vim.g.terminal_color_0  = palette.bg
  vim.g.terminal_color_1  = palette.red
  vim.g.terminal_color_2  = palette.green
  vim.g.terminal_color_3  = palette.yellow
  vim.g.terminal_color_4  = palette.blue
  vim.g.terminal_color_5  = palette.purple
  vim.g.terminal_color_6  = palette.cyan
  vim.g.terminal_color_7  = palette.fg
end

M.load()
return M

