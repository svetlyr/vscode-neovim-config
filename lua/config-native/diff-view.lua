return {
  "esmuellert/codediff.nvim",
  version = "*",
  cmd = "CodeDiff",
  keys = {
    { "<leader>gd", "<cmd>CodeDiff<CR>", desc = "[G]it [D]iff of changes" },
    { "<leader>gb", "<cmd>CodeDiff origin/HEAD...<CR>", desc = "[G]it diff of [B]ranch" },
    { "<leader>gh", "<cmd>CodeDiff history<CR>", desc = "[G]it [H]istory" },
  },
  opts = {
    diff = { layout = "inline" },
    explorer = { view_mode = "tree", auto_open_on_cursor = true },
    -- `i` and `S` belong to the comments, see lua/diff-comment.lua.
    keymaps = {
      explorer = { fold_open = "l", fold_close = "h", stage_all = "A", toggle_view_mode = false },
      history = { toggle_view_mode = false },
    },
  },
  config = function(_, opts)
    local codediff = require("codediff")
    codediff.setup(opts)

    vim.api.nvim_create_autocmd("User", {
      pattern = "CodeDiffOpen",
      group = vim.api.nvim_create_augroup("diff-comment-keys", { clear = true }),
      callback = function(event) require("diff-comment").map_keys(event.data.tabpage) end,
    })

    -- The usual color of code comments is too dark on the green and red of a diff.
    local diff_colors = vim.api.nvim_create_namespace("diff-colors")
    vim.api.nvim_set_hl(0, "DiffComment", { fg = "#6E7078", italic = true })
    vim.api.nvim_set_hl(diff_colors, "Comment", { link = "DiffComment" })
    vim.api.nvim_create_autocmd("User", {
      pattern = "CodeDiffRender",
      group = vim.api.nvim_create_augroup("diff-colors", { clear = true }),
      callback = function(event)
        local session = assert(codediff.get_session(event.data.tabpage))
        for _, pane in ipairs({ session.modified, session.original }) do
          if pane.winid then vim.api.nvim_win_set_hl_ns(pane.winid, diff_colors) end
        end
      end,
    })

    -- The file list opens on the right, like Neo-tree.
    -- With `position = "right"` the plugin sizes the list as a bottom panel,
    -- so the position stays "left" and only the side of the new window changes.
    local Split = require("codediff.ui.lib.split")
    local create_split = Split.new
    ---@diagnostic disable-next-line: duplicate-set-field
    Split.new = function(split_opts)
      local split = create_split(split_opts)
      if split._position == "left" then split._position = "right" end
      return split
    end
  end,
}
