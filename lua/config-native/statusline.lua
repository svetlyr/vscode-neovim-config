return {
  "echasnovski/mini.statusline",
  version = "*",
  config = function()
    local statusline = require("mini.statusline")
    statusline.setup({ use_icons = vim.g.have_nerd_font })

    -- The plugin has no option for the location format, so its section function is replaced.
    ---@diagnostic disable-next-line: duplicate-set-field
    statusline.section_location = function() return "%2l:%-2v" end
  end,
}
