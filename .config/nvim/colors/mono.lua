-- mono: black and white colorscheme
-- Syntax is told apart by shade, bold and italic instead of hue.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
  vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.g.colors_name = "mono"

local c = {
  none = "NONE",
  black = "#000000",
  bg1 = "#111111",
  bg2 = "#1c1c1c",
  bg3 = "#2a2a2a",
  gray1 = "#444444",
  gray2 = "#666666",
  gray3 = "#888888",
  gray4 = "#aaaaaa",
  fg = "#d0d0d0",
  white = "#ffffff",
  -- only colors: diagnostics and git diff
  red = "#e06c75",
  yellow = "#e5c07b",
  blue = "#61afef",
  green = "#98c379",
  diff_add = "#1e2b1e",
  diff_change = "#1f2433",
  diff_delete = "#2d1b1e",
  diff_text = "#2f3b55",
}

local hl = function(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- Editor UI (transparent background)
hl("Normal", { fg = c.fg, bg = c.none })
hl("NormalNC", { fg = c.fg, bg = c.none })
hl("NormalFloat", { fg = c.fg, bg = c.bg1 })
hl("FloatBorder", { fg = c.gray3, bg = c.bg1 })
hl("FloatTitle", { fg = c.white, bg = c.bg1, bold = true })
hl("SignColumn", { bg = c.none })
hl("FoldColumn", { fg = c.gray1, bg = c.none })
hl("Folded", { fg = c.gray3, bg = c.bg2 })
hl("LineNr", { fg = c.gray1 })
hl("CursorLineNr", { fg = c.white, bold = true })
hl("CursorLine", { bg = c.none })
hl("CursorColumn", { bg = c.bg2 })
hl("ColorColumn", { bg = c.bg2 })
hl("Cursor", { fg = c.black, bg = c.white })
hl("WinSeparator", { fg = c.white, bold = true })
hl("VertSplit", { link = "WinSeparator" })
hl("EndOfBuffer", { fg = c.bg3 })
hl("NonText", { fg = c.gray1 })
hl("Whitespace", { fg = c.bg3 })
hl("SpecialKey", { fg = c.gray1 })
hl("Conceal", { fg = c.gray2 })

hl("StatusLine", { fg = c.fg, bg = c.bg2 })
hl("StatusLineNC", { fg = c.gray2, bg = c.bg1 })
hl("TabLine", { fg = c.gray3, bg = c.bg1 })
hl("TabLineFill", { bg = c.none })
hl("TabLineSel", { fg = c.black, bg = c.white, bold = true })
hl("WinBar", { fg = c.fg, bold = true })
hl("WinBarNC", { fg = c.gray2 })

hl("Pmenu", { fg = c.fg, bg = c.bg1 })
hl("PmenuSel", { fg = c.black, bg = c.white, bold = true })
hl("PmenuSbar", { bg = c.bg2 })
hl("PmenuThumb", { bg = c.gray2 })
hl("PmenuKind", { fg = c.gray4, bg = c.bg1 })
hl("PmenuExtra", { fg = c.gray3, bg = c.bg1 })

hl("Visual", { fg = c.black, bg = c.gray4 })
hl("VisualNOS", { link = "Visual" })
hl("Search", { fg = c.black, bg = c.gray4 })
hl("IncSearch", { fg = c.black, bg = c.white, bold = true })
hl("CurSearch", { link = "IncSearch" })
hl("Substitute", { link = "IncSearch" })
hl("MatchParen", { fg = c.white, bold = true, underline = true })

hl("ModeMsg", { fg = c.white, bold = true })
hl("MoreMsg", { fg = c.white })
hl("Question", { fg = c.white })
hl("ErrorMsg", { fg = c.white, bold = true, underline = true })
hl("WarningMsg", { fg = c.gray4, bold = true })
hl("Title", { fg = c.white, bold = true })
hl("Directory", { fg = c.white, bold = true })
hl("WildMenu", { link = "PmenuSel" })
hl("QuickFixLine", { bg = c.bg3 })

hl("SpellBad", { undercurl = true, sp = c.white })
hl("SpellCap", { undercurl = true, sp = c.gray3 })
hl("SpellRare", { undercurl = true, sp = c.gray3 })
hl("SpellLocal", { undercurl = true, sp = c.gray3 })

-- Syntax
hl("Comment", { fg = c.gray2, italic = true })
hl("Constant", { fg = c.gray4 })
hl("String", { fg = c.gray4, italic = true })
hl("Character", { link = "String" })
hl("Number", { fg = c.white })
hl("Boolean", { fg = c.white, bold = true })
hl("Float", { link = "Number" })
hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.white, bold = true })
hl("Statement", { fg = c.white, bold = true })
hl("Keyword", { fg = c.white, bold = true })
hl("Conditional", { link = "Keyword" })
hl("Repeat", { link = "Keyword" })
hl("Label", { link = "Keyword" })
hl("Exception", { link = "Keyword" })
hl("Operator", { fg = c.gray4 })
hl("PreProc", { fg = c.gray4, bold = true })
hl("Include", { link = "PreProc" })
hl("Define", { link = "PreProc" })
hl("Macro", { link = "PreProc" })
hl("Type", { fg = c.fg, bold = true })
hl("StorageClass", { link = "Keyword" })
hl("Structure", { link = "Type" })
hl("Typedef", { link = "Type" })
hl("Special", { fg = c.gray4 })
hl("SpecialChar", { link = "Special" })
hl("Delimiter", { fg = c.gray3 })
hl("SpecialComment", { fg = c.gray3, italic = true })
hl("Underlined", { underline = true })
hl("Error", { fg = c.white, bold = true, underline = true })
hl("Todo", { fg = c.black, bg = c.gray4, bold = true })

-- Treesitter
hl("@variable", { fg = c.fg })
hl("@variable.builtin", { fg = c.gray4, italic = true })
hl("@variable.parameter", { fg = c.fg, italic = true })
hl("@variable.member", { fg = c.fg })
hl("@property", { fg = c.fg })
hl("@constant", { link = "Constant" })
hl("@constant.builtin", { fg = c.white, bold = true })
hl("@module", { fg = c.gray4 })
hl("@string", { link = "String" })
hl("@string.escape", { fg = c.white })
hl("@string.special", { link = "Special" })
hl("@number", { link = "Number" })
hl("@boolean", { link = "Boolean" })
hl("@function", { link = "Function" })
hl("@function.builtin", { fg = c.white, bold = true, italic = true })
hl("@function.call", { fg = c.white })
hl("@function.method.call", { fg = c.white })
hl("@constructor", { fg = c.white, bold = true })
hl("@keyword", { link = "Keyword" })
hl("@keyword.return", { fg = c.white, bold = true, italic = true })
hl("@operator", { link = "Operator" })
hl("@punctuation", { link = "Delimiter" })
hl("@punctuation.bracket", { fg = c.gray3 })
hl("@punctuation.delimiter", { fg = c.gray3 })
hl("@type", { link = "Type" })
hl("@type.builtin", { fg = c.gray4, bold = true })
hl("@tag", { fg = c.white, bold = true })
hl("@tag.attribute", { fg = c.gray4, italic = true })
hl("@tag.delimiter", { fg = c.gray3 })
hl("@comment", { link = "Comment" })

-- Markup (markdown, latex)
hl("@markup.heading", { fg = c.white, bold = true })
hl("@markup.strong", { bold = true })
hl("@markup.italic", { italic = true })
hl("@markup.strikethrough", { strikethrough = true })
hl("@markup.underline", { underline = true })
hl("@markup.link", { fg = c.gray4, underline = true })
hl("@markup.link.url", { fg = c.gray3, underline = true })
hl("@markup.raw", { fg = c.gray4 })
hl("@markup.list", { fg = c.white })
hl("@markup.quote", { fg = c.gray3, italic = true })
hl("@markup.math", { fg = c.gray4 })

-- LSP diagnostics
hl("DiagnosticError", { fg = c.red, bold = true })
hl("DiagnosticWarn", { fg = c.yellow })
hl("DiagnosticInfo", { fg = c.blue })
hl("DiagnosticHint", { fg = c.blue })
hl("DiagnosticOk", { fg = c.gray4 })
hl("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.yellow })
hl("DiagnosticUnderlineInfo", { underline = true, sp = c.blue })
hl("DiagnosticUnderlineHint", { underline = true, sp = c.blue })
hl("DiagnosticUnnecessary", { fg = c.gray2 })
hl("LspReferenceText", { bg = c.bg3 })
hl("LspReferenceRead", { bg = c.bg3 })
hl("LspReferenceWrite", { bg = c.bg3, underline = true })
hl("LspInlayHint", { fg = c.gray1, italic = true })

-- Diff / gitsigns
hl("DiffAdd", { bg = c.diff_add })
hl("DiffChange", { bg = c.diff_change })
hl("DiffDelete", { fg = c.red, bg = c.diff_delete })
hl("DiffText", { bg = c.diff_text, bold = true })
hl("Added", { fg = c.green })
hl("Changed", { fg = c.yellow })
hl("Removed", { fg = c.red })
hl("GitSignsAdd", { link = "Added" })
hl("GitSignsChange", { link = "Changed" })
hl("GitSignsDelete", { link = "Removed" })

-- indent-blankline
hl("IblIndent", { fg = c.bg3 })
hl("IblScope", { fg = c.gray2 })

-- blink.cmp
hl("BlinkCmpMenu", { link = "Pmenu" })
hl("BlinkCmpMenuBorder", { link = "FloatBorder" })
hl("BlinkCmpMenuSelection", { link = "PmenuSel" })
hl("BlinkCmpLabelMatch", { fg = c.white, bold = true })
hl("BlinkCmpKind", { fg = c.gray3 })
hl("BlinkCmpDoc", { link = "NormalFloat" })
hl("BlinkCmpDocBorder", { link = "FloatBorder" })

-- oil
hl("OilDir", { fg = c.white, bold = true })
hl("OilFile", { fg = c.fg })

-- smear-cursor follows the Cursor group
hl("SmearCursor", { fg = c.white })
