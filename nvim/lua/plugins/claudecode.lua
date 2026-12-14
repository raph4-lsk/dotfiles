-- Claude runs in its own WezTerm pane, not inside Neovim. Loaded at startup so
-- the server is up when that pane's `claude --ide` looks for it.
return {
  {
    "coder/claudecode.nvim",
    lazy = false,
    opts = {
      terminal = { provider = "none" },
      diff_opts = { layout = "vertical" },
    },
  },
}
