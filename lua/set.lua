vim.opt.termguicolors = true

--vim.api.nvim_set_hl(0, 'Normal', { fg = '#C5C590', bg = '#222322' })
--vim.api.nvim_set_hl(0, 'NormalFloat', { fg = '#C5C590', bg = '#222322' })



vim.opt.guicursor = ""
vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.tabstop=2
vim.opt.shiftwidth=2
vim.opt.expandtab=true
vim.opt.softtabstop=2
vim.opt.smartindent=true

vim.opt.mouse = ""



vim.keymap.set('n', '<leader>e', vim.diagnostic.open_float, { noremap = true, silent = true })


 vim.keymap.set('t', '<C-e>', '<C-\\><C-n>', { noremap = true, silent = true })
 vim.keymap.set('n', 'ds', function()
  local c = vim.fn.getcharstr()
  if (c == '[' or c == ']'
   or c == '(' or c == ')'
   or c == '<' or c == '>'
   or c == '{' or c == '}')
    then 
    vim.cmd.normal("di" .. c .. "vhp")
   end
 end)

vim.opt.colorcolumn = "80"

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
