-- ============================================================================
--  HackTerm Colorscheme — CRT Green Phosphor
--  Simula monitor CRT fósforo verde dos anos 80/90 (486, Hercules, VT100).
--  Fundo preto puro + texto verde em várias intensidades.
-- ============================================================================

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end

vim.g.colors_name = "hackterm"
vim.o.termguicolors = true
vim.o.background = "dark"

-- Paleta CRT Green Phosphor
local c = {
  -- Fundo (preto puro — CRT desligado)
  bg           = "#000000",
  bg_dark      = "#000000",
  bg_highlight = "#071207",
  bg_visual    = "#0d3b0d",
  bg_cursor    = "#0a1f0a",

  -- Fósforo verde (P1/P39) — do mais brilhante ao mais apagado
  phosphor     = "#00ff41",   -- brilho máximo (texto principal)
  bright       = "#39ff14",   -- neon (ênfase, cursor)
  green        = "#00dd33",   -- alto brilho
  mid          = "#00bb2a",   -- médio-alto
  std          = "#009922",   -- médio
  dim          = "#007718",   -- baixo
  dark         = "#005510",   -- muito baixo (comentários)
  ghost        = "#003308",   -- ghosting/persistência
  glow         = "#001a04",   -- brilho residual

  -- Diagnósticos mínimos (únicas cores não-verdes)
  amber        = "#ff9900",   -- warnings (monitor âmbar — era da mesma época)
  red          = "#ff3333",   -- errors

  none         = "NONE",
}

local function hi(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- ── Editor ──────────────────────────────────────────────────────────────────
hi("Normal",       { fg = c.phosphor, bg = c.bg })
hi("NormalFloat",  { fg = c.phosphor, bg = c.bg_dark })
hi("FloatBorder",  { fg = c.dim, bg = c.bg_dark })
hi("FloatTitle",   { fg = c.bright, bg = c.bg_dark, bold = true })
hi("Cursor",       { fg = c.bg, bg = c.bright })
hi("CursorLine",   { bg = c.bg_cursor })
hi("CursorColumn", { bg = c.bg_cursor })
hi("ColorColumn",  { bg = c.bg_highlight })
hi("LineNr",       { fg = c.dim })
hi("CursorLineNr", { fg = c.bright, bold = true })
hi("SignColumn",   { fg = c.dim, bg = c.bg })
hi("VertSplit",    { fg = c.ghost })
hi("WinSeparator", { fg = c.ghost })
hi("Visual",       { bg = c.bg_visual })
hi("VisualNOS",    { bg = c.bg_visual })
hi("Search",       { fg = c.bg, bg = c.green })
hi("IncSearch",    { fg = c.bg, bg = c.bright })
hi("CurSearch",    { fg = c.bg, bg = c.bright, bold = true })
hi("Substitute",   { fg = c.bg, bg = c.mid })
hi("MatchParen",   { fg = c.bright, bg = c.bg_visual, bold = true })
hi("Folded",       { fg = c.dim, bg = c.bg_highlight })
hi("FoldColumn",   { fg = c.dim, bg = c.bg })
hi("NonText",      { fg = c.ghost })
hi("SpecialKey",   { fg = c.ghost })
hi("Whitespace",   { fg = c.ghost })
hi("EndOfBuffer",  { fg = c.bg })

-- ── Popup Menu ──────────────────────────────────────────────────────────────
hi("Pmenu",        { fg = c.phosphor, bg = c.bg_dark })
hi("PmenuSel",     { fg = c.bg, bg = c.green })
hi("PmenuSbar",    { bg = c.bg_highlight })
hi("PmenuThumb",   { bg = c.dim })

-- ── Statusline / Tabline ────────────────────────────────────────────────────
hi("StatusLine",   { fg = c.phosphor, bg = c.bg_highlight })
hi("StatusLineNC", { fg = c.dim, bg = c.bg_dark })
hi("TabLine",      { fg = c.dim, bg = c.bg_dark })
hi("TabLineFill",  { bg = c.bg_dark })
hi("TabLineSel",   { fg = c.bright, bg = c.bg, bold = true })
hi("WinBar",       { fg = c.phosphor, bg = c.bg, bold = true })
hi("WinBarNC",     { fg = c.dim, bg = c.bg })

-- ── Mensagens ───────────────────────────────────────────────────────────────
hi("MsgArea",      { fg = c.phosphor })
hi("ModeMsg",      { fg = c.bright, bold = true })
hi("MoreMsg",      { fg = c.green })
hi("Question",     { fg = c.green })
hi("ErrorMsg",     { fg = c.red })
hi("WarningMsg",   { fg = c.amber })
hi("Title",        { fg = c.bright, bold = true })
hi("Directory",    { fg = c.bright })

-- ── Diff ────────────────────────────────────────────────────────────────────
hi("DiffAdd",      { bg = "#0a2a0a" })
hi("DiffChange",   { bg = "#0a200a" })
hi("DiffDelete",   { fg = c.dark, bg = "#1a0a0a" })
hi("DiffText",     { bg = "#0d3b0d" })

-- ── Spelling ────────────────────────────────────────────────────────────────
hi("SpellBad",     { sp = c.red, undercurl = true })
hi("SpellCap",     { sp = c.amber, undercurl = true })
hi("SpellLocal",   { sp = c.mid, undercurl = true })
hi("SpellRare",    { sp = c.std, undercurl = true })

-- ── Diagnósticos ────────────────────────────────────────────────────────────
hi("DiagnosticError",          { fg = c.red })
hi("DiagnosticWarn",           { fg = c.amber })
hi("DiagnosticInfo",           { fg = c.green })
hi("DiagnosticHint",           { fg = c.std })
hi("DiagnosticUnderlineError", { sp = c.red, undercurl = true })
hi("DiagnosticUnderlineWarn",  { sp = c.amber, undercurl = true })
hi("DiagnosticUnderlineInfo",  { sp = c.green, undercurl = true })
hi("DiagnosticUnderlineHint",  { sp = c.std, undercurl = true })
hi("DiagnosticVirtualTextError", { fg = c.red, bg = "#1a0505" })
hi("DiagnosticVirtualTextWarn",  { fg = c.amber, bg = "#1a1005" })
hi("DiagnosticVirtualTextInfo",  { fg = c.green, bg = "#051a05" })
hi("DiagnosticVirtualTextHint",  { fg = c.std, bg = "#051005" })

-- ── Sintaxe Base ────────────────────────────────────────────────────────────
hi("Comment",      { fg = c.dark, italic = true })
hi("Constant",     { fg = c.bright })
hi("String",       { fg = c.mid })
hi("Character",    { fg = c.mid })
hi("Number",       { fg = c.bright })
hi("Boolean",      { fg = c.bright })
hi("Float",        { fg = c.bright })
hi("Identifier",   { fg = c.phosphor })
hi("Function",     { fg = c.green })
hi("Statement",    { fg = c.bright, bold = true })
hi("Conditional",  { fg = c.bright, bold = true })
hi("Repeat",       { fg = c.bright, bold = true })
hi("Label",        { fg = c.bright })
hi("Operator",     { fg = c.phosphor })
hi("Keyword",      { fg = c.bright, bold = true })
hi("Exception",    { fg = c.bright, bold = true })
hi("PreProc",      { fg = c.green })
hi("Include",      { fg = c.green })
hi("Define",       { fg = c.green })
hi("Macro",        { fg = c.green })
hi("PreCondit",    { fg = c.green })
hi("Type",         { fg = c.green })
hi("StorageClass", { fg = c.bright })
hi("Structure",    { fg = c.green })
hi("Typedef",      { fg = c.green })
hi("Special",      { fg = c.mid })
hi("SpecialChar",  { fg = c.mid })
hi("Tag",          { fg = c.green })
hi("Delimiter",    { fg = c.std })
hi("SpecialComment", { fg = c.dim, bold = true })
hi("Debug",        { fg = c.amber })
hi("Underlined",   { fg = c.green, underline = true })
hi("Error",        { fg = c.red })
hi("Todo",         { fg = c.bg, bg = c.green, bold = true })

-- ── Treesitter ──────────────────────────────────────────────────────────────
hi("@variable",            { fg = c.phosphor })
hi("@variable.builtin",    { fg = c.mid })
hi("@variable.parameter",  { fg = c.mid })
hi("@variable.member",     { fg = c.phosphor })
hi("@constant",            { fg = c.bright })
hi("@constant.builtin",    { fg = c.bright })
hi("@constant.macro",      { fg = c.green })
hi("@module",              { fg = c.green })
hi("@string",              { fg = c.mid })
hi("@string.escape",       { fg = c.std })
hi("@string.regex",        { fg = c.std })
hi("@character",           { fg = c.mid })
hi("@number",              { fg = c.bright })
hi("@boolean",             { fg = c.bright })
hi("@float",               { fg = c.bright })
hi("@function",            { fg = c.green })
hi("@function.builtin",    { fg = c.green, italic = true })
hi("@function.call",       { fg = c.green })
hi("@function.macro",      { fg = c.green })
hi("@function.method",     { fg = c.green })
hi("@function.method.call", { fg = c.green })
hi("@constructor",         { fg = c.green })
hi("@operator",            { fg = c.phosphor })
hi("@keyword",             { fg = c.bright, bold = true })
hi("@keyword.function",    { fg = c.bright, bold = true })
hi("@keyword.operator",    { fg = c.bright })
hi("@keyword.return",      { fg = c.bright, bold = true })
hi("@keyword.import",      { fg = c.bright })
hi("@keyword.conditional", { fg = c.bright, bold = true })
hi("@keyword.repeat",      { fg = c.bright, bold = true })
hi("@keyword.exception",   { fg = c.bright, bold = true })
hi("@type",                { fg = c.green })
hi("@type.builtin",        { fg = c.green, italic = true })
hi("@type.qualifier",      { fg = c.bright })
hi("@attribute",           { fg = c.std })
hi("@property",            { fg = c.phosphor })
hi("@comment",             { fg = c.dark, italic = true })
hi("@comment.todo",        { fg = c.bg, bg = c.green, bold = true })
hi("@comment.warning",     { fg = c.bg, bg = c.amber, bold = true })
hi("@comment.error",       { fg = c.bg, bg = c.red, bold = true })
hi("@comment.note",        { fg = c.bg, bg = c.std, bold = true })
hi("@punctuation.bracket",   { fg = c.std })
hi("@punctuation.delimiter", { fg = c.std })
hi("@punctuation.special",  { fg = c.mid })
hi("@tag",                 { fg = c.green })
hi("@tag.attribute",       { fg = c.mid })
hi("@tag.delimiter",       { fg = c.dim })
hi("@markup.heading",      { fg = c.bright, bold = true })
hi("@markup.bold",         { bold = true })
hi("@markup.italic",       { italic = true })
hi("@markup.strikethrough", { strikethrough = true })
hi("@markup.underline",    { underline = true })
hi("@markup.link",         { fg = c.green, underline = true })
hi("@markup.link.url",     { fg = c.mid, underline = true })
hi("@markup.raw",          { fg = c.mid })
hi("@markup.list",         { fg = c.bright })

-- ── LSP Semantic Tokens ─────────────────────────────────────────────────────
hi("@lsp.type.class",         { fg = c.green })
hi("@lsp.type.decorator",     { fg = c.std })
hi("@lsp.type.enum",          { fg = c.green })
hi("@lsp.type.enumMember",    { fg = c.bright })
hi("@lsp.type.function",      { fg = c.green })
hi("@lsp.type.interface",     { fg = c.green })
hi("@lsp.type.macro",         { fg = c.green })
hi("@lsp.type.method",        { fg = c.green })
hi("@lsp.type.namespace",     { fg = c.green })
hi("@lsp.type.parameter",     { fg = c.mid })
hi("@lsp.type.property",      { fg = c.phosphor })
hi("@lsp.type.struct",        { fg = c.green })
hi("@lsp.type.type",          { fg = c.green })
hi("@lsp.type.typeParameter", { fg = c.green })
hi("@lsp.type.variable",      { fg = c.phosphor })

-- ── Git Signs ───────────────────────────────────────────────────────────────
hi("GitSignsAdd",    { fg = c.green })
hi("GitSignsChange", { fg = c.mid })
hi("GitSignsDelete", { fg = c.dim })

-- ── Indent Guides ───────────────────────────────────────────────────────────
hi("IndentBlanklineChar",        { fg = c.ghost, nocombine = true })
hi("IndentBlanklineContextChar", { fg = c.dim, nocombine = true })
hi("IblIndent",                  { fg = c.ghost, nocombine = true })
hi("IblScope",                   { fg = c.dim, nocombine = true })

-- ── Telescope ───────────────────────────────────────────────────────────────
hi("TelescopeNormal",       { fg = c.phosphor, bg = c.bg })
hi("TelescopeBorder",       { fg = c.dim, bg = c.bg })
hi("TelescopeTitle",        { fg = c.bright, bold = true })
hi("TelescopePromptNormal", { fg = c.phosphor, bg = c.bg_highlight })
hi("TelescopePromptBorder", { fg = c.dim, bg = c.bg_highlight })
hi("TelescopePromptTitle",  { fg = c.bright, bg = c.bg_highlight, bold = true })
hi("TelescopePreviewTitle", { fg = c.bright, bold = true })
hi("TelescopeResultsTitle", { fg = c.bright, bold = true })
hi("TelescopeSelection",    { bg = c.bg_visual })
hi("TelescopeMatching",     { fg = c.bright, bold = true })

-- ── Neo-tree ────────────────────────────────────────────────────────────────
hi("NeoTreeNormal",       { fg = c.bright, bg = c.bg })
hi("NeoTreeNormalNC",     { fg = c.bright, bg = c.bg })
hi("NeoTreeDimText",      { fg = c.std })
hi("NeoTreeFileName",     { fg = c.bright })
hi("NeoTreeDirectoryName", { fg = c.bright, bold = true })
hi("NeoTreeDirectoryIcon", { fg = c.bright })
hi("NeoTreeRootName",     { fg = c.bright, bold = true })
hi("NeoTreeGitAdded",     { fg = c.green })
hi("NeoTreeGitModified",  { fg = c.mid })
hi("NeoTreeGitDeleted",   { fg = c.dim })
hi("NeoTreeGitConflict",  { fg = c.amber })
hi("NeoTreeGitUntracked", { fg = c.std })
hi("NeoTreeIndentMarker", { fg = c.ghost })
hi("NeoTreeWinSeparator", { fg = c.ghost, bg = c.bg })

-- ── Notify ──────────────────────────────────────────────────────────────────
hi("NotifyERRORBorder", { fg = c.red })
hi("NotifyWARNBorder",  { fg = c.amber })
hi("NotifyINFOBorder",  { fg = c.green })
hi("NotifyDEBUGBorder", { fg = c.dim })
hi("NotifyTRACEBorder", { fg = c.std })
hi("NotifyERRORIcon",   { fg = c.red })
hi("NotifyWARNIcon",    { fg = c.amber })
hi("NotifyINFOIcon",    { fg = c.green })
hi("NotifyDEBUGIcon",   { fg = c.dim })
hi("NotifyTRACEIcon",   { fg = c.std })
hi("NotifyERRORTitle",  { fg = c.red })
hi("NotifyWARNTitle",   { fg = c.amber })
hi("NotifyINFOTitle",   { fg = c.green })
hi("NotifyDEBUGTitle",  { fg = c.dim })
hi("NotifyTRACETitle",  { fg = c.std })

-- ── Dashboard / Alpha ───────────────────────────────────────────────────────
hi("DashboardHeader",   { fg = c.green })
hi("DashboardCenter",   { fg = c.phosphor })
hi("DashboardShortcut", { fg = c.bright })
hi("DashboardFooter",   { fg = c.dark, italic = true })
hi("AlphaHeader",       { fg = c.green })
hi("AlphaButtons",      { fg = c.phosphor })
hi("AlphaShortcut",     { fg = c.bright })
hi("AlphaFooter",       { fg = c.dark, italic = true })

-- ── Snacks (dashboard do LazyVim) ───────────────────────────────────────────
hi("SnacksDashboardHeader", { fg = c.green })
hi("SnacksDashboardIcon",   { fg = c.green })
hi("SnacksDashboardKey",    { fg = c.bright, bold = true })
hi("SnacksDashboardDesc",   { fg = c.phosphor })
hi("SnacksDashboardFooter", { fg = c.dark, italic = true })

-- ── Which-Key ───────────────────────────────────────────────────────────────
hi("WhichKey",          { fg = c.bright })
hi("WhichKeyGroup",     { fg = c.green })
hi("WhichKeyDesc",      { fg = c.phosphor })
hi("WhichKeySeparator", { fg = c.dim })
hi("WhichKeyFloat",     { bg = c.bg })
hi("WhichKeyValue",     { fg = c.dim })

-- ── Bufferline ──────────────────────────────────────────────────────────────
hi("BufferLineBackground",        { fg = c.dim, bg = c.bg_dark })
hi("BufferLineBuffer",            { fg = c.dim, bg = c.bg_dark })
hi("BufferLineBufferSelected",    { fg = c.bright, bg = c.bg, bold = true })
hi("BufferLineBufferVisible",     { fg = c.std, bg = c.bg_dark })
hi("BufferLineFill",              { bg = c.bg_dark })
hi("BufferLineIndicatorSelected", { fg = c.green, bg = c.bg })
hi("BufferLineModified",          { fg = c.amber })
hi("BufferLineModifiedSelected",  { fg = c.amber, bg = c.bg })
hi("BufferLineSeparator",         { fg = c.bg_dark, bg = c.bg_dark })
hi("BufferLineTab",               { fg = c.dim, bg = c.bg_dark })
hi("BufferLineTabSelected",       { fg = c.bright, bg = c.bg, bold = true })

-- ── Lualine ─────────────────────────────────────────────────────────────────
vim.g.hackterm_lualine = {
  normal = {
    a = { fg = c.bg, bg = c.green, gui = "bold" },
    b = { fg = c.phosphor, bg = c.bg_highlight },
    c = { fg = c.dim, bg = c.bg_dark },
  },
  insert = {
    a = { fg = c.bg, bg = c.bright, gui = "bold" },
  },
  visual = {
    a = { fg = c.bg, bg = c.mid, gui = "bold" },
  },
  replace = {
    a = { fg = c.bg, bg = c.amber, gui = "bold" },
  },
  command = {
    a = { fg = c.bg, bg = c.phosphor, gui = "bold" },
  },
  inactive = {
    a = { fg = c.dim, bg = c.bg_dark },
    b = { fg = c.dim, bg = c.bg_dark },
    c = { fg = c.dim, bg = c.bg_dark },
  },
}

-- ── Mini plugins ────────────────────────────────────────────────────────────
hi("MiniCursorword",        { underline = true })
hi("MiniCursorwordCurrent", { underline = true })
hi("MiniIndentscopeSymbol", { fg = c.dim })
hi("MiniStatuslineFilename", { fg = c.phosphor, bg = c.bg_highlight })
hi("MiniStatuslineDevinfo",  { fg = c.phosphor, bg = c.bg_highlight })
hi("MiniSurround",          { fg = c.bg, bg = c.green })

-- ── Lazy.nvim UI ────────────────────────────────────────────────────────────
hi("LazyButton",       { fg = c.phosphor, bg = c.bg_highlight })
hi("LazyButtonActive",  { fg = c.bg, bg = c.green, bold = true })
hi("LazyH1",           { fg = c.bg, bg = c.green, bold = true })
hi("LazyNormal",       { fg = c.phosphor, bg = c.bg })
hi("LazySpecial",      { fg = c.mid })
hi("LazyProgressDone", { fg = c.green })
hi("LazyProgressTodo", { fg = c.ghost })

-- ── Mason ───────────────────────────────────────────────────────────────────
hi("MasonNormal",            { fg = c.phosphor, bg = c.bg })
hi("MasonHeader",            { fg = c.bg, bg = c.green, bold = true })
hi("MasonHighlight",         { fg = c.green })
hi("MasonHighlightBlock",    { fg = c.bg, bg = c.green })
hi("MasonHighlightBlockBold", { fg = c.bg, bg = c.green, bold = true })
hi("MasonMutedBlock",        { fg = c.phosphor, bg = c.bg_highlight })

-- ── Cmp ─────────────────────────────────────────────────────────────────────
hi("CmpItemAbbrMatch",           { fg = c.bright, bold = true })
hi("CmpItemAbbrMatchFuzzy",      { fg = c.bright, bold = true })
hi("CmpItemAbbrDeprecated",      { fg = c.dim, strikethrough = true })
hi("CmpItemKindFunction",        { fg = c.green })
hi("CmpItemKindMethod",          { fg = c.green })
hi("CmpItemKindVariable",        { fg = c.phosphor })
hi("CmpItemKindKeyword",         { fg = c.bright })
hi("CmpItemKindText",            { fg = c.phosphor })
hi("CmpItemKindClass",           { fg = c.green })
hi("CmpItemKindInterface",       { fg = c.green })
hi("CmpItemKindModule",          { fg = c.green })
hi("CmpItemKindProperty",        { fg = c.phosphor })
hi("CmpItemKindField",           { fg = c.phosphor })
hi("CmpItemKindConstant",        { fg = c.bright })
hi("CmpItemKindEnum",            { fg = c.green })
hi("CmpItemKindEnumMember",      { fg = c.bright })
hi("CmpItemKindSnippet",         { fg = c.mid })
hi("CmpItemKindStruct",          { fg = c.green })
hi("CmpItemKindTypeParameter",   { fg = c.green })
hi("CmpItemKindValue",           { fg = c.bright })
hi("CmpItemKindOperator",        { fg = c.phosphor })

-- ── Noice ───────────────────────────────────────────────────────────────────
hi("NoiceCmdline",          { fg = c.phosphor, bg = c.bg })
hi("NoiceCmdlineIcon",      { fg = c.green })
hi("NoiceCmdlinePopup",     { fg = c.phosphor, bg = c.bg })
hi("NoiceCmdlinePopupBorder", { fg = c.dim })
hi("NoiceConfirm",          { fg = c.phosphor, bg = c.bg })
hi("NoiceConfirmBorder",    { fg = c.dim })
hi("NoiceMini",             { fg = c.phosphor, bg = c.bg })
hi("NoiceFormatProgressDone", { fg = c.bg, bg = c.green })
hi("NoiceFormatProgressTodo", { fg = c.phosphor, bg = c.bg_highlight })
hi("NoiceLspProgressTitle", { fg = c.green })
hi("NoiceLspProgressClient", { fg = c.dim })

-- ── Flash ───────────────────────────────────────────────────────────────────
hi("FlashLabel",   { fg = c.bg, bg = c.bright, bold = true })
hi("FlashMatch",   { fg = c.green, bg = c.bg_visual })
hi("FlashCurrent", { fg = c.bright, bg = c.bg_visual, bold = true })

-- ── Trouble ─────────────────────────────────────────────────────────────────
hi("TroubleNormal",  { fg = c.phosphor, bg = c.bg })
hi("TroubleText",    { fg = c.phosphor })
hi("TroubleCount",   { fg = c.bright, bold = true })
hi("TroublePreview", { bg = c.bg_highlight })
