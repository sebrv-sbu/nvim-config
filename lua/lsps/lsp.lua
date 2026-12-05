return {
  "neovim/nvim-lspconfig",
  event = "BufReadPre",
  dependencies = { "hrsh7th/cmp-nvim-lsp" },
  config = function()
    vim.lsp.enable('clangd')
    vim.lsp.enable('bashls')  
    vim.lsp.enable('r_language_server')
    vim.lsp.enable('asm-lsp')
    vim.lsp.enable('ltex')
  end

}
