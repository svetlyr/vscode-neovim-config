local M = {}

---@param color string A hex color
---@param percent number a negative number darkens and a positive one brightens
---@return string
local function tint(color, percent)
  assert(color and percent, 'cannot alter a color without specifying a color and percentage')
  local r = tonumber(color:sub(2, 3), 16)
  local g = tonumber(color:sub(4, 5), 16)
  local b = tonumber(color:sub(6), 16)
  if not r or not g or not b then return 'NONE' end
  local blend = function(component)
    component = math.floor(component * (1 + percent))
    return math.min(math.max(component, 0), 255)
  end
  return string.format('#%02x%02x%02x', blend(r), blend(g), blend(b))
end

-- These colours represent values not directly taken from the
-- original theme, but are similar to/inspired by the original.
-- they are largely used to plug in the gaps where there is no
-- color specified for something that needs to be highlighted
-- in the neovim context
---@param data CustomPalette
---@return CustomPalette
local function get_custom_highlights(data)
  local d = data ---@module 'horizon.palette-dark'
  local t, p = d.theme, d.palette
  return {
    hint = p.syntax.lavender,
    info = p.syntax.turquoise,
    warn = p.syntax.apricot,
    error = t.error,
    error_bg = tint(t.error, -0.8), -- #33222c,
    warn_bg = tint(p.syntax.apricot, -0.8), -- #332e31,
    info_bg = tint(p.syntax.turquoise, -0.7), -- #1e3132,
    hint_bg = tint(p.syntax.lavender, -0.7), -- #252732,
    purple1 = tint(p.syntax.lavender, -0.2), -- #B180D7,
    gray = '#4B4C53',
    gold = '#C09553',
    blue = '#042E48',
    diff_change = '#273842',
    diff_text = '#314753',
    diff_comment = '#6E7078',
    ok = p.ui.positive,
  }
end

---@param theme horizon.HighlightDef
---@param palette {[string]: {[string]: string}}
local function get_lsp_kind_highlights(theme, palette)
  return {
    -- LSP Kind Items
    ['module'] = { fg = palette.syntax.rosebud },
    ['snippet'] = { fg = palette.syntax.lavender },
    ['folder'] = { fg = theme.fg },
    ['color'] = { fg = theme.fg },
    ['file'] = { link = 'Directory' },
    ['text'] = { link = 'String' },
    ['method'] = { link = 'Function' },
    ['function'] = { link = 'Function' },
    ['constructor'] = { link = 'Type' },
    ['field'] = { link = 'Identifier' },
    ['variable'] = { link = 'Identifier' },
    ['property'] = { link = 'Identifier' },
    ['unit'] = { link = 'Constant' },
    ['value'] = { link = 'Identifier' },
    ['enum'] = { link = 'Type' },
    ['keyword'] = { link = 'Keyword' },
    ['reference'] = { link = 'Identifier' },
    ['constant'] = { link = 'Constant' },
    ['struct'] = { link = 'Type' },
    ['event'] = { link = 'Identifier' },
    ['operator'] = { link = 'Operator' },
    ['namespace'] = { link = 'Type' },
    ['package'] = { link = 'Keyword' },
    ['string'] = { link = 'String' },
    ['number'] = { link = 'Constant' },
    ['boolean'] = { link = 'Constant' },
    ['array'] = { link = 'Keyword' },
    ['object'] = { link = 'Type' },
    ['key'] = { link = 'Identifier' },
    ['null'] = { fg = theme.fg },
    ['enumMember'] = { link = 'Identifier' },
    ['class'] = { link = 'Type' },
    ['interface'] = { link = 'Type' },
    ['typeParameter'] = { link = 'Type' },
  }
end

---@param data ThemeData
---@param custom CustomPalette
---@return horizon.HighlightDef
local function get_highlights(data, custom)
  local d = data ---@module 'horizon.palette-dark'
  local t, p = d.theme, d.palette
  return {
    -- Editor
    ['Normal'] = { fg = t.fg, bg = t.bg },
    ['NormalNC'] = { fg = t.fg, bg = t.bg },
    ['SignColumn'] = {},
    ['MsgArea'] = { fg = t.fg, bg = t.bg },
    ['ModeMsg'] = { fg = t.fg, bg = p.ui.background },
    ['MsgSeparator'] = { fg = t.winseparator_fg, bg = t.bg },
    ['SpellBad'] = { sp = p.syntax.cranberry, undercurl = true },
    ['SpellCap'] = { sp = p.syntax.tacao, undercurl = true },
    ['SpellLocal'] = { sp = p.syntax.rosebud, underline = true },
    ['SpellRare'] = { sp = p.syntax.lavender, underline = true },
    ['Pmenu'] = { fg = t.fg, bg = t.pmenu_bg },
    ['PmenuSel'] = { bg = custom.blue },
    ['PmenuSbar'] = { bg = t.pmenu_thumb_bg },
    ['PmenuThumb'] = { bg = t.pmenu_thumb_fg },
    ['WildMenu'] = { fg = t.fg, bg = custom.blue },
    ['Folded'] = { fg = custom.gray, bg = p.ui.background },
    ['FoldColumn'] = { fg = custom.gray, bg = p.ui.background },
    ['LineNr'] = { fg = t.inactive_line_number_fg },
    ['NormalFloat'] = { bg = t.float_bg },
    ['FloatBorder'] = { fg = t.float_border, bg = t.float_bg },
    ['Whitespace'] = { fg = p.ui.backgroundAlt },
    ['VertSplit'] = { fg = t.winseparator_fg, bg = t.bg },
    ['CursorLine'] = { bg = t.cursorline_bg },
    ['CursorColumn'] = { bg = p.ui.background },
    ['CursorLineNr'] = { fg = t.active_line_number_fg, bg = t.cursorline_bg, bold = true },
    ['CursorLineSign'] = { link = 'CursorLine' },
    ['CursorLineFold'] = { link = 'CursorLine' },
    ['CurSearch'] = { bg = t.string.fg, fg = 'white', bold = true },
    ['ColorColumn'] = { fg = t.color_column_fg },
    ['Visual'] = { bg = t.visual },
    ['VisualNOS'] = { bg = p.ui.background },
    ['WarningMsg'] = { fg = custom.warn, bg = t.bg },
    ['DiffAdd'] = { bg = t.diff_added_bg },
    ['DiffDelete'] = { bg = t.diff_deleted_bg },
    ['DiffChange'] = { bg = custom.diff_change },
    ['DiffText'] = { bg = custom.diff_text },
    ['DiffComment'] = { fg = custom.diff_comment, italic = true },
    ['QuickFixLine'] = { bg = custom.blue },
    ['MatchParen'] = { fg = t.match_paren, underline = true },
    ['Cursor'] = { fg = t.cursor_fg, bg = t.cursor_bg },
    ['lCursor'] = { fg = t.cursor_fg, bg = t.cursor_bg },
    ['CursorIM'] = { fg = t.cursor_fg, bg = t.cursor_bg },
    ['TermCursor'] = { fg = t.term_cursor_fg, bg = t.term_cursor_bg },
    ['TermCursorNC'] = { fg = t.term_cursor_fg, bg = t.term_cursor_bg },
    ['Conceal'] = { fg = custom.gray },
    ['Directory'] = { fg = t.keyword.fg, bold = true },
    ['SpecialKey'] = { fg = p.syntax.cranberry, bold = true },
    ['ErrorMsg'] = { fg = p.ui.negative, bold = true },
    ['Search'] = { bg = custom.blue },
    ['IncSearch'] = { bg = custom.blue },
    ['Substitute'] = { bg = custom.blue },
    ['MoreMsg'] = { fg = p.syntax.apricot },
    ['Question'] = { fg = p.syntax.apricot },
    ['EndOfBuffer'] = { fg = t.bg },
    ['NonText'] = { fg = p.ui.backgroundAlt },
    ['TabLine'] = { fg = p.ui.lightText, bg = p.ui.background },
    ['TabLineSel'] = { fg = t.fg, bg = p.ui.background },
    ['TabLineFill'] = { fg = p.ui.background, bg = p.ui.background },
    ['Winbar'] = { bg = t.bg, fg = t.fg },
    ['WinbarNC'] = { bg = t.bg, fg = t.fg },

    -- Code
    -- Each colour is the one the VS Code Horizon theme draws for the TextMate scope at the end of its line.
    ['Comment'] = t.comment, -- comment
    ['Identifier'] = t.variable, -- variable, support.variable
    ['String'] = t.string, -- string
    ['Character'] = { link = 'String' },
    ['Constant'] = t.constant, -- constant
    ['Number'] = { link = 'Constant' },
    ['Float'] = { link = 'Constant' },
    ['Boolean'] = { link = 'Constant' },
    ['Type'] = t.type, -- entity.name, entity.name.type, support
    ['Typedef'] = { link = 'Type' },
    ['Function'] = t.func, -- entity.name.function, support.function
    ['Macro'] = { link = 'Function' },
    ['Keyword'] = { fg = t.keyword.fg, italic = true }, -- keyword, storage
    ['Statement'] = { link = 'Keyword' },
    ['Conditional'] = { link = 'Keyword' },
    ['Repeat'] = { link = 'Keyword' },
    ['Exception'] = { link = 'Keyword' },
    ['Include'] = { link = 'Keyword' },
    ['PreProc'] = { link = 'Keyword' },
    ['PreCondit'] = { link = 'Keyword' },
    ['Define'] = { link = 'Keyword' },
    ['StorageClass'] = { link = 'Keyword' },
    ['Structure'] = { link = 'Keyword' },
    -- An operator keeps the italic of its parent keyword scope.
    ['Operator'] = { fg = t.fg, italic = true }, -- keyword.operator
    -- No rule covers punctuation, so it takes the editor foreground.
    ['Delimiter'] = { fg = t.fg },
    ['SpecialChar'] = t.func, -- constant.character.escape
    ['Tag'] = { fg = t.variable.fg }, -- entity.name.tag
    ['Debug'] = { fg = p.syntax.cranberry },
    ['Title'] = { fg = p.syntax.tacao, bold = true },
    ['Label'] = { fg = p.syntax.cranberry },
    ['SpecialComment'] = { fg = t.fg },
    ['Bold'] = { bold = true },
    ['Italic'] = { italic = true },
    ['Underlined'] = { underline = true },
    ['Ignore'] = { fg = p.ui.accentAlt, bold = true },
    ['Todo'] = { fg = p.ui.warning, bold = true },
    ['Error'] = { fg = p.ui.negative, bold = true },
    ['Special'] = { fg = p.syntax.apricot },

    -- Treesitter
    -- A capture with no entry here takes the entry of its parent: @function.method.call uses @function.
    ['@comment'] = { link = 'Comment' },
    ['@variable'] = { link = 'Identifier' },
    ['@variable.parameter'] = { fg = t.variable.fg, italic = true }, -- variable.parameter
    ['@variable.builtin'] = { fg = t.type.fg, italic = true }, -- variable.language
    -- VS Code colours a constant name as a variable, and only literals as constants.
    ['@constant'] = { link = 'Identifier' }, -- variable.other.constant
    ['@constant.builtin'] = { link = 'Constant' }, -- constant.language
    ['@module'] = { link = 'Type' }, -- entity.name.type.module
    ['@string'] = { link = 'String' },
    ['@string.escape'] = { link = 'SpecialChar' },
    ['@string.regexp'] = { link = 'Constant' }, -- string.regexp
    ['@character'] = { link = 'String' },
    ['@character.special'] = { link = 'Constant' }, -- constant.language.import-export-all
    ['@number'] = { link = 'Constant' },
    ['@boolean'] = { link = 'Constant' },
    ['@type'] = { link = 'Type' },
    ['@constructor'] = { link = 'Type' },
    ['@attribute'] = { link = 'Function' },
    ['@function'] = { link = 'Function' },
    ['@keyword'] = { link = 'Keyword' },
    ['@keyword.conditional.ternary'] = { link = 'Operator' }, -- keyword.operator.ternary
    -- Neovim links these builtins to Special by default, so they need their own entries.
    ['@type.builtin'] = { link = 'Type' }, -- support.type.primitive
    ['@function.builtin'] = { link = 'Function' }, -- support.function
    ['@module.builtin'] = { link = 'Type' },
    ['@attribute.builtin'] = { link = 'Function' },
    ['@tag.builtin'] = { link = 'Tag' },
    ['@variable.parameter.builtin'] = { link = '@variable.builtin' },
    ['@operator'] = { link = 'Operator' },
    ['@punctuation'] = { link = 'Delimiter' },
    ['@punctuation.special'] = { link = 'Operator' }, -- keyword.operator.optional
    ['@punctuation.special.template'] = { fg = t.keyword.fg }, -- punctuation.definition.template-expression
    ['@tag'] = { link = 'Tag' },
    ['@tag.attribute'] = { fg = t.constant.fg, italic = true }, -- entity.other.attribute-name
    ['@tag.delimiter'] = { fg = '#AC455F' }, -- punctuation.definition.tag, red at 70 % opacity
    ['@label'] = { link = 'Label' },
    ['@markup.heading'] = { fg = t.variable.fg }, -- markup.heading
    ['@markup.strong'] = { fg = t.keyword.fg, bold = true }, -- markup.bold
    ['@markup.italic'] = { fg = t.func.fg, italic = true }, -- markup.italic
    ['@markup.strikethrough'] = { strikethrough = true },
    ['@markup.underline'] = { underline = true },
    ['@markup.raw'] = { link = 'Constant' }, -- markup.inline.raw
    ['@markup.link'] = { link = 'Constant' }, -- string.other.link
    ['@markup.link.url'] = { link = 'String' }, -- markup.underline.link
    ['@markup.quote'] = { fg = '#B88974', italic = true }, -- markup.quote, rosebud at 70 % opacity
    ['@markup.list'] = { link = 'Constant' }, -- punctuation.definition.list

    -- LspSemanticTokens
    -- VS Code turns each token into a TextMate scope, then colours it as above.
    ['@lsp.type.class'] = { link = 'Type' },
    ['@lsp.type.enum'] = { link = 'Type' },
    ['@lsp.type.interface'] = { link = 'Type' },
    ['@lsp.type.namespace'] = { link = 'Type' },
    ['@lsp.type.struct'] = { link = 'Type' },
    ['@lsp.type.type'] = { link = 'Type' },
    ['@lsp.type.typeParameter'] = { link = 'Type' },
    ['@lsp.type.function'] = { link = 'Function' },
    ['@lsp.type.method'] = { link = 'Function' },
    ['@lsp.type.member'] = { link = 'Function' },
    ['@lsp.type.macro'] = { link = 'Function' },
    ['@lsp.type.decorator'] = { link = 'Function' },
    ['@lsp.type.variable'] = { link = 'Identifier' },
    ['@lsp.type.property'] = { link = 'Identifier' },
    ['@lsp.type.enumMember'] = { link = 'Identifier' },
    ['@lsp.type.event'] = { link = 'Identifier' },
    ['@lsp.type.parameter'] = { link = '@variable.parameter' },
    ['@lsp.type.keyword'] = { link = 'Keyword' },
    ['@lsp.type.comment'] = { link = 'Comment' },
    ['@lsp.type.string'] = { link = 'String' },
    ['@lsp.type.number'] = { link = 'Constant' },
    ['@lsp.type.regexp'] = { link = 'Constant' },
    ['@lsp.type.operator'] = { link = 'Operator' },
    -- Treesitter makes console a builtin, but VS Code draws it as a plain variable without italic.
    ['@lsp.typemod.variable.defaultLibrary'] = { fg = t.variable.fg, nocombine = true }, -- support.variable
    ['@lsp.mod.deprecated'] = { strikethrough = true },

    -- LSP
    ['DiagnosticOk'] = { fg = custom.ok },
    ['DiagnosticHint'] = { fg = custom.hint },
    ['DiagnosticInfo'] = { fg = custom.info },
    ['DiagnosticWarn'] = { fg = custom.warn },
    ['DiagnosticError'] = { fg = custom.error },
    ['DiagnosticOther'] = { fg = custom.purple1 },
    ['DiagnosticSignHint'] = { link = 'DiagnosticHint' },
    ['DiagnosticSignInfo'] = { link = 'DiagnosticInfo' },
    ['DiagnosticSignWarn'] = { link = 'DiagnosticWarn' },
    ['DiagnosticSignError'] = { link = 'DiagnosticError' },
    ['DiagnosticSignOther'] = { link = 'DiagnosticOther' },
    ['DiagnosticSignWarning'] = { link = 'DiagnosticWarn' },
    ['DiagnosticFloatingHint'] = { link = 'DiagnosticHint' },
    ['DiagnosticFloatingInfo'] = { link = 'DiagnosticInfo' },
    ['DiagnosticFloatingWarn'] = { link = 'DiagnosticWarn' },
    ['DiagnosticFloatingError'] = { link = 'DiagnosticError' },
    ['DiagnosticUnderlineHint'] = { sp = custom.hint, undercurl = true },
    ['DiagnosticUnderlineInfo'] = { sp = custom.info, undercurl = true },
    ['DiagnosticUnderlineWarn'] = { sp = custom.warn, undercurl = true },
    ['DiagnosticUnderlineError'] = { sp = custom.error, undercurl = true },
    ['DiagnosticSignInformation'] = { link = 'DiagnosticInfo' },
    ['DiagnosticVirtualTextHint'] = { fg = custom.hint, bg = custom.hint_bg },
    ['DiagnosticVirtualTextInfo'] = { fg = custom.info, bg = custom.info_bg },
    ['DiagnosticVirtualTextWarn'] = { fg = custom.warn, bg = custom.warn_bg },
    ['DiagnosticVirtualTextError'] = { fg = custom.error, bg = custom.error_bg },
    ['NvimTreeLspDiagnosticsError'] = { link = 'DiagnosticError' },
    ['NvimTreeLspDiagnosticsWarning'] = { link = 'DiagnosticWarn' },
    ['NvimTreeLspDiagnosticsInformation'] = { link = 'DiagnosticInfo' },
    ['NvimTreeLspDiagnosticsInfo'] = { link = 'DiagnosticInfo' },
    ['NvimTreeLspDiagnosticsHint'] = { link = 'DiagnosticHint' },
    ['LspDiagnosticsUnderlineError'] = { link = 'DiagnosticUnderlineError' },
    ['LspDiagnosticsUnderlineWarning'] = { link = 'DiagnosticUnderlineWarn' },
    ['LspDiagnosticsUnderlineInformation'] = { link = 'DiagnosticUnderlineInfo' },
    ['LspDiagnosticsUnderlineInfo'] = { link = 'DiagnosticUnderlineInfo' },
    ['LspDiagnosticsUnderlineHint'] = { link = 'DiagnosticUnderlineHint' },
    ['LspReferenceRead'] = { bg = p.ui.accent },
    ['LspReferenceText'] = { bg = p.ui.accent },
    ['LspReferenceWrite'] = { bg = p.ui.accent },
    ['LspCodeLens'] = { fg = t.codelens_fg, italic = true },
    ['LspCodeLensSeparator'] = { fg = t.codelens_fg, italic = false },
    ['LspInlayHint'] = { bg = t.cursorline_bg, fg = t.comment.fg },

    -- StatusLine
    ['StatusLine'] = { fg = t.statusline_fg, bg = t.statusline_bg },
    ['StatusLineNC'] = { fg = p.ui.background, bg = t.statusline_bg },
    ['StatusLineSeparator'] = { fg = t.statusline_bg },
    ['StatusLineTerm'] = { fg = t.statusline_bg },
    ['StatusLineTermNC'] = { fg = t.statusline_bg },
  }
end

---@param data ThemeData
---@param custom CustomPalette
---@return horizon.HighlightDef
local function get_plugin_highlights(data, custom)
  local d = data ---@module 'horizon.palette-dark'
  local t, p = d.theme, d.palette
  local lsp_kinds = get_lsp_kind_highlights(t, p)
  return {
    whichkey = {
      ['WhichKey'] = { fg = p.syntax.lavender },
      ['WhichKeySeperator'] = { fg = p.syntax.tacao },
      ['WhichKeyGroup'] = { fg = p.syntax.cranberry },
      ['WhichKeyDesc'] = { fg = t.fg },
      ['WhichKeyFloat'] = { bg = t.float_bg },
    },
    gitsigns = {
      ['SignAdd'] = { fg = t.git_added_fg },
      ['SignChange'] = { fg = t.git_modified_fg },
      ['SignDelete'] = { fg = t.git_deleted_fg },
      ['GitSignsAdd'] = { fg = t.git_added_fg },
      ['GitSignsChange'] = { fg = t.git_modified_fg },
      ['GitSignsDelete'] = { fg = t.git_deleted_fg },
      ['GitSignsUntracked'] = { fg = t.git_untracked_fg },
      ['GitSignsAddInline'] = { link = 'DiffText' },
      ['GitSignsChangeInline'] = { link = 'DiffChange' },
      ['GitSignsDeleteInline'] = { link = 'DiffDelete' },
    },
    quickscope = {
      ['QuickScopePrimary'] = { fg = '#ff007c', underline = true },
      ['QuickScopeSecondary'] = { fg = '#00dfff', underline = true },
    },
    telescope = {
      ['TelescopeSelection'] = { bg = custom.blue },
      ['TelescopeSelectionCaret'] = { fg = p.syntax.cranberry, bg = custom.blue },
      ['TelescopeMatching'] = { fg = p.syntax.tacao, bold = true, italic = true },
      ['TelescopeBorder'] = { fg = t.float_border },
      ['TelescopeNormal'] = { fg = p.ui.lightText, bg = p.ui.background },
      ['TelescopePromptTitle'] = { fg = p.syntax.apricot },
      ['TelescopePromptPrefix'] = { fg = p.syntax.turquoise },
      ['TelescopeResultsTitle'] = { fg = p.syntax.apricot },
      ['TelescopePreviewTitle'] = { fg = p.syntax.apricot },
      ['TelescopePromptCounter'] = { fg = p.syntax.cranberry },
      ['TelescopePreviewHyphen'] = { fg = p.syntax.cranberry },
    },
    nvim_tree = {
      ['NvimTreeFolderIcon'] = { fg = custom.gold },
      ['NvimTreeIndentMarker'] = { fg = custom.gray },
      ['NvimTreeNormal'] = { fg = t.sidebar_fg, bg = t.sidebar_bg },
      ['NvimTreeVertSplit'] = { fg = t.sidebar_bg, bg = t.sidebar_bg },
      ['NvimTreeFolderName'] = { fg = t.sidebar_fg },
      ['NvimTreeOpenedFolderName'] = { fg = t.sidebar_fg, bold = true, italic = true },
      ['NvimTreeEmptyFolderName'] = t.comment,
      ['NvimTreeGitIgnored'] = t.comment,
      ['NvimTreeImageFile'] = { fg = p.ui.lightText },
      ['NvimTreeSpecialFile'] = { fg = p.syntax.apricot },
      ['NvimTreeEndOfBuffer'] = { fg = t.comment.fg },
      ['NvimTreeCursorLine'] = { bg = t.cursorline_bg },
      ['NvimTreeGitStaged'] = { fg = t.git_added_fg },
      ['NvimTreeGitNew'] = { fg = t.git_untracked_fg },
      ['NvimTreeGitRenamed'] = { fg = t.git_modified_fg },
      ['NvimTreeGitDeleted'] = { fg = t.git_deleted_fg },
      ['NvimTreeGitMerge'] = { fg = t.git_modified_fg },
      ['NvimTreeGitDirty'] = { fg = t.git_untracked_fg },
      ['NvimTreeSymlink'] = { fg = p.syntax.turquoise },
      ['NvimTreeRootFolder'] = { fg = t.fg, bold = true },
      ['NvimTreeExecFile'] = { fg = '#9FBA89' },
    },
    neo_tree = {
      ['NeoTreeFolderIcon'] = { fg = custom.gold },
      ['NeoTreeIndentMarker'] = { fg = custom.gray },
      ['NeoTreeNormal'] = { fg = t.sidebar_fg, bg = t.sidebar_bg },
      ['NeoTreeFileName'] = { fg = t.sidebar_fg },
      ['NeoTreeFileNameOpened'] = { fg = t.fg, bold = true, italic = true },
      ['NeoTreeDirectoryName'] = { fg = t.sidebar_fg },
      ['NeoTreeDirectoryIcon'] = { fg = custom.gold },
      ['NeoTreeVertSplit'] = { fg = t.sidebar_bg, bg = t.sidebar_bg },
      ['NeoTreeWinSeparator'] = { fg = t.sidebar_bg, bg = t.sidebar_bg },
      ['NeoTreeOpenedFolderName'] = { fg = t.fg, bold = true, italic = true },
      ['NeoTreeEmptyFolderName'] = { fg = t.comment.fg, italic = true },
      ['NeoTreeGitIgnored'] = { fg = t.comment.fg, italic = true },
      ['NeoTreeDotfile'] = { fg = t.comment.fg, italic = true },
      ['NeoTreeHiddenByName'] = { fg = t.comment.fg, italic = true },
      ['NeoTreeEndOfBuffer'] = { fg = t.comment.fg },
      ['NeoTreeCursorLine'] = { bg = t.cursorline_bg },
      ['NeoTreeGitStaged'] = { fg = t.git_added_fg },
      ['NeoTreeGitUntracked'] = { fg = t.git_untracked_fg },
      ['NeoTreeGitDeleted'] = { fg = t.git_deleted_fg },
      ['NeoTreeGitModified'] = { fg = t.git_modified_fg },
      ['NeoTreeSymbolicLinkTarget'] = { fg = p.syntax.turquoise },
      ['NeoTreeRootName'] = { fg = t.fg, bold = true },
      ['NeoTreeTitleBar'] = { fg = p.ui.backgroundAlt, bg = t.fg, bold = true },
    },
    barbar = {
      ['BufferCurrent'] = { fg = t.fg, bg = t.bg },
      ['BufferCurrentIndex'] = { fg = t.fg, bg = t.bg },
      ['BufferCurrentMod'] = { fg = p.ui.warning, bg = t.bg },
      ['BufferCurrentSign'] = { fg = p.ui.accentAlt, bg = t.bg },
      ['BufferCurrentTarget'] = { fg = p.syntax.cranberry, bg = t.bg, bold = true },
      ['BufferVisible'] = { fg = t.fg, bg = t.bg },
      ['BufferVisibleIndex'] = { fg = t.fg, bg = t.bg },
      ['BufferVisibleMod'] = { fg = p.ui.warning, bg = t.bg },
      ['BufferVisibleSign'] = { fg = custom.gray, bg = t.bg },
      ['BufferVisibleTarget'] = { fg = p.syntax.cranberry, bg = t.bg, bold = true },
      ['BufferInactive'] = { fg = custom.gray, bg = p.ui.background },
      ['BufferInactiveIndex'] = { fg = custom.gray, bg = p.ui.background },
      ['BufferInactiveMod'] = { fg = p.ui.warning, bg = p.ui.background },
      ['BufferInactiveSign'] = { fg = custom.gray, bg = p.ui.background },
      ['BufferInactiveTarget'] = { fg = p.syntax.cranberry, bg = p.ui.background, bold = true },
    },
    indent_blankline = {
      ['IndentBlanklineContextChar'] = { fg = t.indent_guide_active_fg },
      ['IndentBlanklineContextStart'] = { sp = t.indent_guide_active_fg, underline = true },
      ['IndentBlanklineChar'] = { fg = t.indent_guide_fg },
      ['IblIndent'] = { fg = t.indent_guide_fg },
    },
    cmp = {
      ['CmpItemAbbrMatch'] = { fg = t.pmenu_item_sel_fg },
      ['CmpItemAbbrMatchFuzzy'] = { fg = t.pmenu_item_sel_fg, italic = true },
      ['CmpItemAbbrDeprecated'] = { fg = custom.gray, strikethrough = true },
      ['CmpItemKindVariable'] = lsp_kinds['variable'],
      ['CmpItemKindModule'] = lsp_kinds['module'],
      ['CmpItemKindSnippet'] = lsp_kinds['snippet'],
      ['CmpItemKindFolder'] = lsp_kinds['folder'],
      ['CmpItemKindColor'] = lsp_kinds['color'],
      ['CmpItemKindFile'] = lsp_kinds['file'],
      ['CmpItemKindText'] = lsp_kinds['text'],
      ['CmpItemKindMethod'] = lsp_kinds['method'],
      ['CmpItemKindFunction'] = lsp_kinds['function'],
      ['CmpItemKindConstructor'] = lsp_kinds['constructor'],
      ['CmpItemKindField'] = lsp_kinds['field'],
      ['CmpItemKindProperty'] = lsp_kinds['property'],
      ['CmpItemKindUnit'] = lsp_kinds['unit'],
      ['CmpItemKindValue'] = lsp_kinds['value'],
      ['CmpItemKindEnum'] = lsp_kinds['enum'],
      ['CmpItemKindKeyword'] = lsp_kinds['keyword'],
      ['CmpItemKindReference'] = lsp_kinds['reference'],
      ['CmpItemKindConstant'] = lsp_kinds['constant'],
      ['CmpItemKindStruct'] = lsp_kinds['struct'],
      ['CmpItemKindEvent'] = lsp_kinds['event'],
      ['CmpItemKindOperator'] = lsp_kinds['operator'],
      ['CmpItemKindNamespace'] = lsp_kinds['namespace'],
      ['CmpItemKindPackage'] = lsp_kinds['package'],
      ['CmpItemKindString'] = lsp_kinds['string'],
      ['CmpItemKindNumber'] = lsp_kinds['number'],
      ['CmpItemKindBoolean'] = lsp_kinds['boolean'],
      ['CmpItemKindArray'] = lsp_kinds['array'],
      ['CmpItemKindObject'] = lsp_kinds['object'],
      ['CmpItemKindKey'] = lsp_kinds['key'],
      ['CmpItemKindNull'] = lsp_kinds['null'],
      ['CmpItemKindEnumMember'] = lsp_kinds['enumMember'],
      ['CmpItemKindClass'] = lsp_kinds['class'],
      ['CmpItemKindInterface'] = lsp_kinds['interface'],
      ['CmpItemKindTypeParameter'] = lsp_kinds['typeParameter'],
    },
    navic = {
      ['NavicIconsFile'] = lsp_kinds['file'],
      ['NavicIconsModule'] = lsp_kinds['module'],
      ['NavicIconsNamespace'] = lsp_kinds['namespace'],
      ['NavicIconsPackage'] = lsp_kinds['package'],
      ['NavicIconsClass'] = lsp_kinds['class'],
      ['NavicIconsMethod'] = lsp_kinds['method'],
      ['NavicIconsProperty'] = lsp_kinds['property'],
      ['NavicIconsField'] = lsp_kinds['field'],
      ['NavicIconsConstructor'] = lsp_kinds['constructor'],
      ['NavicIconsEnum'] = lsp_kinds['enum'],
      ['NavicIconsInterface'] = lsp_kinds['interface'],
      ['NavicIconsFunction'] = lsp_kinds['function'],
      ['NavicIconsVariable'] = lsp_kinds['variable'],
      ['NavicIconsConstant'] = lsp_kinds['constant'],
      ['NavicIconsString'] = lsp_kinds['string'],
      ['NavicIconsNumber'] = lsp_kinds['number'],
      ['NavicIconsBoolean'] = lsp_kinds['boolean'],
      ['NavicIconsArray'] = lsp_kinds['array'],
      ['NavicIconsObject'] = lsp_kinds['object'],
      ['NavicIconsKey'] = lsp_kinds['key'],
      ['NavicIconsKeyword'] = lsp_kinds['keyword'],
      ['NavicIconsNull'] = lsp_kinds['null'],
      ['NavicIconsEnumMember'] = lsp_kinds['enumMember'],
      ['NavicIconsStruct'] = lsp_kinds['struct'],
      ['NavicIconsEvent'] = lsp_kinds['event'],
      ['NavicIconsOperator'] = lsp_kinds['operator'],
      ['NavicIconsTypeParameter'] = lsp_kinds['typeParameter'],
      ['NavicText'] = { fg = t.fg },
      ['NavicSeparator'] = { fg = t.fg },
    },
    packer = {
      ['packerString'] = { fg = custom.gold },
      ['packerHash'] = { fg = p.ansi.normal.blue },
      ['packerOutput'] = { fg = custom.purple1 },
      ['packerRelDate'] = { fg = custom.gray },
      ['packerSuccess'] = { fg = p.ui.positive },
      ['packerStatusSuccess'] = { fg = p.ansi.normal.blue },
    },
    symbols_outline = {
      ['SymbolsOutlineConnector'] = { fg = custom.gray },
      ['FocusedSymbol'] = { bg = '#36383F' },
    },
    notify = {
      ['NotifyERRORBorder'] = { fg = tint(custom.error, -0.6) },
      ['NotifyWARNBorder'] = { fg = tint(custom.warn, -0.4) },
      ['NotifyINFOBorder'] = { fg = tint(custom.info, -0.4) },
      ['NotifyDEBUGBorder'] = { fg = tint(custom.hint, -0.4) },
      ['NotifyTRACEBorder'] = { fg = t.float_border },
      ['NotifyERRORIcon'] = { fg = custom.error },
      ['NotifyWARNIcon'] = { fg = custom.warn },
      ['NotifyINFOIcon'] = { fg = custom.info },
      ['NotifyDEBUGIcon'] = { fg = custom.hint },
      ['NotifyTRACEIcon'] = { fg = t.float_border },
      ['NotifyERRORTitle'] = { fg = custom.error },
      ['NotifyWARNTitle'] = { fg = custom.warn },
      ['NotifyINFOTitle'] = { fg = custom.info },
      ['NotifyDEBUGTitle'] = { fg = custom.hint },
      ['NotifyTRACETitle'] = { fg = t.float_border },
    },
    rainbow_delimiter = {
      ['RainbowDelimiterGreen'] = { fg = p.ansi.normal.green },
      ['RainbowDelimiterCyan'] = { fg = p.syntax.turquoise },
      ['RainbowDelimiterOrange'] = { fg = t.constant.fg },
      ['RainbowDelimiterRed'] = { fg = t.variable.fg },
      -- The three bracket pair colours VS Code uses by default, since the Horizon theme sets none.
      -- A bracket also caught as an operator would turn italic, which VS Code never does.
      ['RainbowDelimiterYellow'] = { fg = '#FFD700', nocombine = true },
      ['RainbowDelimiterViolet'] = { fg = '#DA70D6', nocombine = true },
      ['RainbowDelimiterBlue'] = { fg = '#179FFF', nocombine = true },
    },
    ts_rainbow = {
      ['TSRainbowGreen'] = { fg = p.ansi.normal.green },
      ['TSRainbowCyan'] = { fg = p.syntax.turquoise },
      ['TSRainbowOrange'] = { fg = t.constant.fg },
      ['TSRainbowRed'] = { fg = t.variable.fg },
      ['TSRainbowYellow'] = { fg = t.type.fg }, --[['#FFD602']]
      ['TSRainbowViolet'] = { fg = t.keyword.fg }, -- [['#DA70D6']]
      ['TSRainbowBlue'] = { fg = '#169FFF' },
    },
    hop = {
      ['HopNextKey'] = { fg = '#4ae0ff' },
      ['HopNextKey1'] = { fg = '#d44eed' },
      ['HopNextKey2'] = { fg = '#b42ecd' },
      ['HopPreview'] = { fg = '#c7ba7d' },
      ['HopUnmatched'] = { fg = custom.gray },
    },
    flash = {
      ['FlashLabel'] = { fg = '#4ae0ff', bold = true, italic = true },
      ['FlashCurrent'] = { fg = '#d44eed', underline = true },
      ['FlashMatch'] = { fg = '#b42ecd' },
      ['FlashBackdrop'] = { fg = custom.gray },
    },
    crates = {
      ['CratesNvimLoading'] = { fg = p.ui.accentAlt },
      ['CratesNvimVersion'] = { fg = p.ui.accentAlt },
    },
  }
end

---Add in any enabled plugin's custom highlighting
---@param config horizon.Config
---@param plugins {[string]: horizon.Opts}
---@param highlights {[string]: horizon.Opts}
local function integrate_plugins(config, plugins, highlights)
  for plugin, enabled in pairs(config.plugins) do
    if enabled and plugins[plugin] then
      for key, value in pairs(plugins[plugin]) do
        highlights[key] = value
      end
    end
  end
  return highlights
end

---@param config horizon.Config
function M.set_highlights(config)
  local data = require('horizon.palette-dark')
  local custom = get_custom_highlights(data)
  local highlights = integrate_plugins(config, get_plugin_highlights(data, custom), get_highlights(data, custom))
  for name, value in pairs(highlights) do
    vim.api.nvim_set_hl(0, name, value --[[@as vim.api.keyset.highlight]])
  end
end

return M
