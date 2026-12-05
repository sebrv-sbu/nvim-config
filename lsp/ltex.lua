return {
  filetypes = { "tex", "plaintex", "markdown" },
  root_dir = function(fname)
    return vim.fn.fnamemodify(fname, ':h')
  end,
  settings = {
    ltex = {
      language = "en-US",
    },
  },
}
