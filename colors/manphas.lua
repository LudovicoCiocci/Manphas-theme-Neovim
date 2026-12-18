-- Manphas: a warm Dark Academia colorscheme for Neovim
-- Transparent background, pastel syntax, umber UI chrome.
--
-- Install: save as ~/.config/nvim/colors/manphas.lua, then :colorscheme manphas
--
-- Options (set before loading the colorscheme):
--   vim.g.manphas_transparent = true      -- false paints a solid background instead
--   vim.g.manphas_base_bg     = "#0f1115" -- the color your terminal shows behind Neovim.
--                                         -- Neovim cannot alpha-blend highlights, so the
--                                         -- tinted UI overlays (cursorline, selection, ...)
--                                         -- are pre-mixed against this color.

vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end
vim.o.termguicolors = true
vim.o.background = "dark"
vim.g.colors_name = "manphas"

local transparent = vim.g.manphas_transparent ~= false
local base = vim.g.manphas_base_bg or "#0f1115"

---------------------------------------------------------------------------
-- Palette
---------------------------------------------------------------------------
local c = {
	fg = "#c8c4b8", -- text
	red = "#fb4934", -- keywords, tags, errors
	gold = "#dbbc7f", -- functions, warnings
	orange = "#e09a62", -- types
	blush = "#e6a392", -- standard-library / built-in types
	rose = "#e67e80", -- numbers, booleans, constants
	pine = "#55ae96", -- strings
	steel = "#7aa5ae", -- operators
	leather = "#b3825f", -- properties, attributes
	punct = "#b0ac9f", -- punctuation
	comment = "#928374", -- comments
	dark = "#14110f", -- text on bright fills
}

---------------------------------------------------------------------------
-- Helpers
---------------------------------------------------------------------------
local function rgb(hex)
	hex = hex:gsub("#", "")
	return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
end

-- Mix `color` over the base background with the given opacity (0..1).
local function mix(color, alpha)
	local r1, g1, b1 = rgb(color)
	local r2, g2, b2 = rgb(base)
	local function ch(a, b)
		return math.floor(b + (a - b) * alpha + 0.5)
	end
	return string.format("#%02x%02x%02x", ch(r1, r2), ch(g1, g2), ch(b1, b2))
end

local function hl(name, opts)
	vim.api.nvim_set_hl(0, name, opts)
end

local bg = transparent and "NONE" or base

local ui = {
	cursorline = mix(c.leather, 0.12),
	visual = mix(c.leather, 0.30),
	match = mix(c.leather, 0.40),
	search = mix(c.gold, 0.30),
	border = mix(c.leather, 0.35),
	indent = mix(c.leather, 0.22),
	indent_scope = mix(c.leather, 0.45),
	pum_bg = "#14110f",
	pum_sel = "#0c3632",
}
local float_bg = transparent and "NONE" or ui.pum_bg

---------------------------------------------------------------------------
-- Editor UI
---------------------------------------------------------------------------
hl("Normal", { fg = c.fg, bg = bg })
hl("NormalNC", { fg = c.fg, bg = bg })
hl("NormalFloat", { fg = c.fg, bg = float_bg })
hl("FloatBorder", { fg = ui.border, bg = float_bg })
hl("FloatTitle", { fg = c.gold, bg = float_bg, bold = true })
hl("Cursor", { fg = c.dark, bg = c.fg })
hl("lCursor", { link = "Cursor" })
hl("CursorIM", { link = "Cursor" })
hl("TermCursor", { link = "Cursor" })
hl("CursorLine", { bg = ui.cursorline })
hl("CursorColumn", { bg = ui.cursorline })
hl("ColorColumn", { bg = ui.cursorline })
hl("LineNr", { fg = c.comment, bg = bg })
hl("CursorLineNr", { fg = c.gold, bg = bg, bold = true })
hl("SignColumn", { fg = c.comment, bg = bg })
hl("FoldColumn", { fg = c.comment, bg = bg })
hl("Folded", { fg = c.comment, bg = ui.cursorline })
hl("EndOfBuffer", { fg = base, bg = bg })
hl("NonText", { fg = ui.border })
hl("Whitespace", { fg = ui.indent })
hl("SpecialKey", { fg = ui.indent })
hl("Conceal", { fg = c.comment })
hl("Visual", { bg = ui.visual })
hl("VisualNOS", { bg = ui.visual })
hl("Search", { fg = c.fg, bg = ui.search })
hl("IncSearch", { fg = c.dark, bg = c.gold })
hl("CurSearch", { fg = c.dark, bg = c.gold })
hl("Substitute", { fg = c.dark, bg = c.rose })
hl("MatchParen", { fg = c.fg, bg = ui.match, bold = true })
hl("WinSeparator", { fg = ui.border, bg = bg })
hl("VertSplit", { link = "WinSeparator" })
hl("StatusLine", { fg = c.punct, bg = bg })
hl("StatusLineNC", { fg = c.comment, bg = bg })
hl("WinBar", { fg = c.punct, bg = bg })
hl("WinBarNC", { fg = c.comment, bg = bg })
hl("TabLine", { fg = c.comment, bg = bg })
hl("TabLineFill", { bg = bg })
hl("TabLineSel", { fg = c.fg, bg = ui.cursorline, bold = true })
hl("Pmenu", { fg = c.fg, bg = ui.pum_bg })
hl("PmenuSel", { bg = ui.pum_sel, bold = true })
hl("PmenuSbar", { bg = ui.pum_bg })
hl("PmenuThumb", { bg = ui.border })
hl("PmenuKind", { fg = c.leather, bg = ui.pum_bg })
hl("PmenuKindSel", { fg = c.leather, bg = ui.pum_sel })
hl("PmenuExtra", { fg = c.comment, bg = ui.pum_bg })
hl("PmenuExtraSel", { fg = c.comment, bg = ui.pum_sel })
hl("PmenuMatch", { fg = c.gold, bg = ui.pum_bg, bold = true })
hl("PmenuMatchSel", { fg = c.gold, bg = ui.pum_sel, bold = true })
hl("WildMenu", { link = "PmenuSel" })
hl("Title", { fg = c.gold, bold = true })
hl("Directory", { fg = c.steel })
hl("Question", { fg = c.pine })
hl("MoreMsg", { fg = c.pine })
hl("ModeMsg", { fg = c.fg, bold = true })
hl("ErrorMsg", { fg = c.red })
hl("WarningMsg", { fg = c.gold })
hl("MsgArea", { fg = c.fg })
hl("QuickFixLine", { bg = ui.cursorline, bold = true })
hl("SpellBad", { undercurl = true, sp = c.red })
hl("SpellCap", { undercurl = true, sp = c.gold })
hl("SpellLocal", { undercurl = true, sp = c.steel })
hl("SpellRare", { undercurl = true, sp = c.rose })
hl("SnacksPickerListCursorLine", { bg = ui.pum_sel })

-- Diff
hl("DiffAdd", { bg = mix(c.pine, 0.18) })
hl("DiffChange", { bg = mix(c.gold, 0.12) })
hl("DiffDelete", { fg = c.red, bg = mix(c.red, 0.15) })
hl("DiffText", { bg = mix(c.gold, 0.28) })
hl("Added", { fg = c.pine })
hl("Changed", { fg = c.gold })
hl("Removed", { fg = c.red })

-- Diagnostics
hl("DiagnosticError", { fg = c.red })
hl("DiagnosticWarn", { fg = c.gold })
hl("DiagnosticInfo", { fg = c.steel })
hl("DiagnosticHint", { fg = c.pine })
hl("DiagnosticOk", { fg = c.pine })
hl("DiagnosticVirtualTextError", { fg = c.red, bg = mix(c.red, 0.14) })
hl("DiagnosticVirtualTextWarn", { fg = c.gold, bg = mix(c.gold, 0.12) })
hl("DiagnosticVirtualTextInfo", { fg = c.steel, bg = mix(c.steel, 0.12) })
hl("DiagnosticVirtualTextHint", { fg = c.pine, bg = mix(c.pine, 0.12) })
hl("DiagnosticUnderlineError", { undercurl = true, sp = c.red })
hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.gold })
hl("DiagnosticUnderlineInfo", { undercurl = true, sp = c.steel })
hl("DiagnosticUnderlineHint", { undercurl = true, sp = c.pine })
hl("DiagnosticUnnecessary", { fg = c.comment })
hl("DiagnosticDeprecated", { strikethrough = true, fg = c.comment })

-- LSP
hl("LspReferenceText", { bg = ui.cursorline })
hl("LspReferenceRead", { bg = ui.cursorline })
hl("LspReferenceWrite", { bg = ui.visual })
hl("LspInlayHint", { fg = c.comment })
hl("LspCodeLens", { fg = c.comment })
hl("LspSignatureActiveParameter", { fg = c.gold, bold = true })

---------------------------------------------------------------------------
-- Classic Vim syntax groups
---------------------------------------------------------------------------
hl("Comment", { fg = c.comment })
hl("Constant", { fg = c.rose })
hl("String", { fg = c.pine })
hl("Character", { fg = c.rose })
hl("Number", { fg = c.rose })
hl("Boolean", { fg = c.rose })
hl("Float", { fg = c.rose })
hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.gold })
hl("Statement", { fg = c.red })
hl("Conditional", { fg = c.red })
hl("Repeat", { fg = c.red })
hl("Label", { fg = c.blush })
hl("Operator", { fg = c.steel })
hl("Keyword", { fg = c.red })
hl("Exception", { fg = c.red })
hl("PreProc", { fg = c.red })
hl("Include", { fg = c.red })
hl("Define", { fg = c.red })
hl("Macro", { fg = c.gold })
hl("PreCondit", { fg = c.red })
hl("Type", { fg = c.orange })
hl("StorageClass", { fg = c.red })
hl("Structure", { fg = c.orange })
hl("Typedef", { fg = c.orange })
hl("Special", { fg = c.steel })
hl("SpecialChar", { fg = c.rose })
hl("Tag", { fg = c.red })
hl("Delimiter", { fg = c.punct })
hl("SpecialComment", { fg = c.comment })
hl("Debug", { fg = c.rose })
hl("Underlined", { fg = c.steel, underline = true })
hl("Error", { fg = c.red })
hl("Todo", { fg = c.dark, bg = c.gold, bold = true })

---------------------------------------------------------------------------
-- Treesitter
---------------------------------------------------------------------------
-- Variables and properties
hl("@variable", { fg = c.fg })
hl("@variable.builtin", { fg = c.blush })
hl("@variable.parameter", { fg = c.fg })
hl("@variable.member", { fg = c.leather })
hl("@property", { fg = c.leather })
hl("@field", { fg = c.leather })
hl("@module", { fg = c.fg })
hl("@label", { fg = c.blush }) -- Rust lifetimes

-- Constants, numbers, strings
hl("@constant", { fg = c.rose })
hl("@constant.builtin", { fg = c.rose })
hl("@constant.macro", { fg = c.rose })
hl("@number", { fg = c.rose })
hl("@number.float", { fg = c.rose })
hl("@boolean", { fg = c.rose })
hl("@character", { fg = c.rose })
hl("@string", { fg = c.pine })
hl("@string.escape", { fg = c.rose })
hl("@string.regexp", { fg = c.rose })
hl("@string.special", { fg = c.steel })
hl("@string.special.url", { fg = c.steel, underline = true })

-- Functions
hl("@function", { fg = c.gold })
hl("@function.call", { fg = c.gold })
hl("@function.builtin", { fg = c.gold })
hl("@function.method", { fg = c.gold })
hl("@function.method.call", { fg = c.gold })
hl("@function.macro", { fg = c.gold })
hl("@constructor", { fg = c.orange })

-- Keywords
for _, name in ipairs({
	"@keyword",
	"@keyword.function",
	"@keyword.operator",
	"@keyword.import",
	"@keyword.return",
	"@keyword.conditional",
	"@keyword.repeat",
	"@keyword.exception",
	"@keyword.directive",
	"@keyword.directive.define",
	"@keyword.modifier",
	"@keyword.type",
	"@keyword.coroutine",
	"@keyword.storage",
}) do
	hl(name, { fg = c.red })
end

-- Operators and punctuation
hl("@operator", { fg = c.steel })
hl("@punctuation", { fg = c.punct })
hl("@punctuation.delimiter", { fg = c.punct })
hl("@punctuation.bracket", { fg = c.punct })
hl("@punctuation.special", { fg = c.steel })

-- Types
hl("@type", { fg = c.orange })
hl("@type.builtin", { fg = c.blush })
hl("@type.definition", { fg = c.orange })
hl("@type.qualifier", { fg = c.red })
hl("@attribute", { fg = c.steel })
hl("@attribute.builtin", { fg = c.steel })

-- Markup languages
hl("@tag", { fg = c.red })
hl("@tag.builtin", { fg = c.red })
hl("@tag.attribute", { fg = c.leather })
hl("@tag.delimiter", { fg = c.red })
hl("@comment", { fg = c.comment })
hl("@comment.todo", { fg = c.dark, bg = c.gold, bold = true })
hl("@comment.note", { fg = c.dark, bg = c.steel, bold = true })
hl("@comment.warning", { fg = c.dark, bg = c.orange, bold = true })
hl("@comment.error", { fg = c.dark, bg = c.red, bold = true })
hl("@markup.heading", { fg = c.gold, bold = true })
hl("@markup.strong", { bold = true })
hl("@markup.italic", { italic = true })
hl("@markup.strikethrough", { strikethrough = true })
hl("@markup.underline", { underline = true })
hl("@markup.link", { fg = c.steel, underline = true })
hl("@markup.link.label", { fg = c.steel })
hl("@markup.link.url", { fg = c.steel, underline = true })
hl("@markup.raw", { fg = c.pine })
hl("@markup.list", { fg = c.red })
hl("@markup.quote", { fg = c.comment })
hl("@diff.plus", { fg = c.pine })
hl("@diff.minus", { fg = c.red })
hl("@diff.delta", { fg = c.gold })

---------------------------------------------------------------------------
-- LSP semantic tokens (rust-analyzer, tsserver, ...)
-- Items from the standard library carry the "defaultLibrary" modifier and
-- get the blush color, so Option<Order> shows std types apart from your own.
---------------------------------------------------------------------------
for _, name in ipairs({ "class", "struct", "enum", "interface", "type", "typeParameter", "union" }) do
	hl("@lsp.type." .. name, { fg = c.orange })
	hl("@lsp.typemod." .. name .. ".defaultLibrary", { fg = c.blush })
end
hl("@lsp.type.builtinType", { fg = c.blush })
hl("@lsp.type.lifetime", { fg = c.blush })
hl("@lsp.type.selfKeyword", { fg = c.red })
hl("@lsp.type.selfTypeKeyword", { fg = c.orange })
hl("@lsp.type.namespace", { fg = c.fg })
hl("@lsp.type.function", { fg = c.gold })
hl("@lsp.type.method", { fg = c.gold })
hl("@lsp.type.macro", { fg = c.gold })
hl("@lsp.type.property", { fg = c.leather })
hl("@lsp.type.variable", {})
hl("@lsp.type.parameter", { fg = c.fg })
hl("@lsp.type.enumMember", { fg = c.rose })
hl("@lsp.typemod.enumMember.defaultLibrary", { fg = c.blush })
hl("@lsp.typemod.variable.defaultLibrary", { fg = c.blush })
hl("@lsp.type.keyword", { fg = c.red })
hl("@lsp.type.operator", { fg = c.steel })
hl("@lsp.type.number", { fg = c.rose })
hl("@lsp.type.boolean", { fg = c.rose })
hl("@lsp.type.decorator", { fg = c.steel })
hl("@lsp.type.derive", { fg = c.steel })
hl("@lsp.type.unresolvedReference", { undercurl = true, sp = c.red })
hl("@lsp.mod.deprecated", { strikethrough = true })

---------------------------------------------------------------------------
-- Plugins
---------------------------------------------------------------------------
-- gitsigns
hl("GitSignsAdd", { fg = c.pine })
hl("GitSignsChange", { fg = c.gold })
hl("GitSignsDelete", { fg = c.red })

-- indent guides (snacks.nvim, indent-blankline)
hl("SnacksIndent", { fg = ui.indent })
hl("SnacksIndentScope", { fg = ui.indent_scope })
hl("IblIndent", { fg = ui.indent })
hl("IblScope", { fg = ui.indent_scope })
hl("IndentBlanklineChar", { fg = ui.indent })

-- completion (blink.cmp, nvim-cmp)
hl("BlinkCmpMenu", { fg = c.fg, bg = ui.pum_bg })
hl("BlinkCmpMenuBorder", { fg = ui.border, bg = ui.pum_bg })
hl("BlinkCmpMenuSelection", { bg = ui.pum_sel, bold = true })
hl("BlinkCmpLabelMatch", { fg = c.gold, bold = true })
hl("BlinkCmpLabelDeprecated", { fg = c.comment, strikethrough = true })
hl("BlinkCmpKind", { fg = c.leather })
hl("BlinkCmpDoc", { fg = c.fg, bg = ui.pum_bg })
hl("BlinkCmpDocBorder", { fg = ui.border, bg = ui.pum_bg })
hl("CmpItemAbbrMatch", { fg = c.gold, bold = true })
hl("CmpItemAbbrMatchFuzzy", { fg = c.gold, bold = true })
hl("CmpItemAbbrDeprecated", { fg = c.comment, strikethrough = true })
hl("CmpItemKind", { fg = c.leather })

-- which-key
hl("WhichKey", { fg = c.gold })
hl("WhichKeyGroup", { fg = c.steel })
hl("WhichKeyDesc", { fg = c.fg })
hl("WhichKeySeparator", { fg = c.comment })

-- telescope
hl("TelescopeBorder", { fg = ui.border })
hl("TelescopeSelection", { bg = ui.pum_sel, bold = true })
hl("TelescopeMatching", { fg = c.gold, bold = true })
hl("TelescopePromptPrefix", { fg = c.gold })

-- neo-tree
hl("NeoTreeNormal", { fg = c.fg, bg = bg })
hl("NeoTreeNormalNC", { fg = c.fg, bg = bg })
hl("NeoTreeEndOfBuffer", { fg = base, bg = bg })
hl("NeoTreeDirectoryName", { fg = c.steel })
hl("NeoTreeDirectoryIcon", { fg = c.leather })
hl("NeoTreeGitAdded", { fg = c.pine })
hl("NeoTreeGitModified", { fg = c.gold })
hl("NeoTreeGitDeleted", { fg = c.red })

---------------------------------------------------------------------------
-- Terminal colors (:terminal inside Neovim)
---------------------------------------------------------------------------
local term = {
	c.dark,
	c.red,
	c.pine,
	c.gold,
	c.steel,
	c.rose,
	"#6f9f93",
	c.fg,
	c.comment,
	"#f0614f",
	"#6fc4a8",
	"#e6c98f",
	"#8fbcc5",
	"#ee9a9c",
	"#86b3a7",
	"#e8e4d8",
}
for i, color in ipairs(term) do
	vim.g["terminal_color_" .. (i - 1)] = color
end
