local fn, cmd = vim.fn, vim.cmd
local o, g = vim.o, vim.g

local M = {}

local defaults = vim.defaulttable()

defaults.plugins = {
  barbar = true,
  bufferline = true,
  notify = true,
  symbols_outline = true,
  telescope = true,
  nvim_tree = true,
  neo_tree = true,
  gitsigns = true,
  indent_blankline = true,
  crates = true,
  hop = true,
  navic = true,
  quickscope = true,
  whichkey = true,
  cmp = true,
  ts_rainbow = true,
  rainbow_delimiter = true,
  flash = true,
}

---@param config horizon.Config?
function M.setup(config)
  config = vim.tbl_deep_extend('force', defaults, config or {})
  config = setmetatable(config, getmetatable(defaults))

  cmd.highlight('clear')

  if fn.exists('syntax_on') then cmd.syntax('reset') end

  o.termguicolors = true
  g.colors_name = 'horizon'

  require('horizon.theme').set_highlights(config)

  -- VS Code colours a readonly name from the default library, like Function.name, as support.constant.
  -- A highlight group names only one modifier, so this marks each such token itself.
  vim.api.nvim_create_autocmd('LspTokenUpdate', {
    group = vim.api.nvim_create_augroup('horizon-support-constant', { clear = true }),
    callback = function(args)
      local token = args.data.token
      if not (token.modifiers.readonly and token.modifiers.defaultLibrary) then return end
      vim.lsp.semantic_tokens.highlight_token(token, args.buf, args.data.client_id, 'Type')
    end,
  })
end

return M
