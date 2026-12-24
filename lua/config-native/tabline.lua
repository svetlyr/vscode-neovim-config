local horizon = require("horizon.palette-dark")

local TEXT = horizon.palette.ui.lightText
local DIMMED_TEXT = horizon.theme.sidebar_fg
local MODIFIED_TEXT = horizon.palette.syntax.rosebud
local ACTIVE_BACKGROUND = horizon.palette.ui.accent

-- The colorscheme has no colors for this plugin, and with its defaults the current file does not stand out.
local HIGHLIGHTS = {
  MiniTablineCurrent = { fg = TEXT, bg = ACTIVE_BACKGROUND, bold = true },
  MiniTablineHidden = { fg = DIMMED_TEXT },
  MiniTablineModifiedCurrent = { fg = MODIFIED_TEXT, bg = ACTIVE_BACKGROUND, bold = true },
  MiniTablineModifiedVisible = { fg = MODIFIED_TEXT },
  MiniTablineModifiedHidden = { fg = MODIFIED_TEXT },
}

return {
  "nvim-mini/mini.tabline",
  version = "*",
  config = function()
    require("mini.tabline").setup({ tabpage_section = "none" })
    for name, highlight in pairs(HIGHLIGHTS) do
      vim.api.nvim_set_hl(0, name, highlight)
    end
  end,
}
