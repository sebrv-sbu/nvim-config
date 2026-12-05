return {
  "lervag/vimtex",
  lazy = false, -- load at startup, not lazily
  init = function()
    vim.g.vimtex_view_method = "zathura" -- or "skim", "sioyek", "general", etc.
    vim.g.vimtex_index_on_ampersands = 0
    vim.g.vimtex_indent_enabled = 0
  end,
}
