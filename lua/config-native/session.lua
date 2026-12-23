return {
  "rmagatti/auto-session",
  enabled = false,
  lazy = false,
  opts = {
    suppressed_dirs = { "~/", "/" },
    auto_restore_last_session = vim.uv.cwd() == vim.uv.os_homedir() and vim.fn.argc() == 0,
    session_lens = { load_on_setup = false },
  },
}
