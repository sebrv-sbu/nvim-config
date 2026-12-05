return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  branch = "main",
  config = function()
    -- Install parsers individually
    require('nvim-treesitter').install('bash')
    require('nvim-treesitter').install('c')
    require('nvim-treesitter').install('latex')
    require('nvim-treesitter').install('rust')
    require('nvim-treesitter').install('python')
    require('nvim-treesitter').install('r')
    require('nvim-treesitter').install('ocaml')
  local colors = {
    mauve='#804960',
    mutier_pink='#CA405F',
    pale_blue='#6a7ab8',
    pale_yellow='#c5c590',
    dark_purple='#4d5088',
    gray='#6a6a6a',
    muted_green='#8a9a7a',
    mutelier_green='#68B649',
    bright_purple='#8a7aa0',
    peach='#b88a70',
    black='#1a1a1a',
    ---rust 
    muted_orange='#da7959',
    brighter_orange='#ff9642',
    dark_orange='#c76e00',
    chestnut='#954535',
    rust='#b7410e',
    red='#922724',
    brighter_red='#EA0B05',
    bright_mute_red='#f42721',
    brown_blue='#516070',
    deaf_purple='#907684',
    bright_deaf_purple='#B09EBE',
    orchid='#A04A95',
    mute_dark_blue='#2868d0',
    mute_cyan='#3992b2',
    mute_blueish_green='#39b265',
    muted_reddish_orange='#da6a59',
  }
  local syn_classes = {
    comment = colors.gray,
    default = colors.bright_deaf_purple,
    label = colors.muted_reddish_orange,
    keyword = colors.peach,
    func = colors.brown_blue,
    type = colors.orchid
  }
    vim.api.nvim_set_hl(0, 'Normal', { fg = syn_classes.default, bg = 'NONE' })
    
    vim.api.nvim_set_hl(0, 'Identifier', { fg = syn_classes.default })
    vim.api.nvim_set_hl(0, 'Special', { fg = syn_classes.label })
    vim.api.nvim_set_hl(0, 'Constant', { fg = colors.peach })
    
    vim.api.nvim_set_hl(0, 'Directory', { fg = colors.bright_purple })
      
    vim.api.nvim_set_hl(0, '@variable', { fg = syn_classes.default })
    vim.api.nvim_set_hl(0, '@variable.builtin', { fg = syn_classes.default })
    vim.api.nvim_set_hl(0, '@parameter', { fg = syn_classes.default })

    -- Operators (=, +, ++, etc.)
    vim.api.nvim_set_hl(0, 'Operator', { link = 'Normal' })
    vim.api.nvim_set_hl(0, '@operator', { link = 'Normal' })

    -- Punctuation ({}, (), ;, etc.)
    vim.api.nvim_set_hl(0, 'Delimiter', { link = 'Normal' })
    vim.api.nvim_set_hl(0, '@punctuation.delimiter', { link = 'Normal' })
    vim.api.nvim_set_hl(0, '@punctuation.bracket', { link = 'Normal' })

    vim.api.nvim_set_hl(0, 'Type', { fg = syn_classes.type })
    vim.api.nvim_set_hl(0, 'Keyword', { fg = syn_classes.keyword })
    vim.api.nvim_set_hl(0, 'Function', { fg = syn_classes.func})
    vim.api.nvim_set_hl(0, 'String', { fg = colors.muted_green })
    vim.api.nvim_set_hl(0, 'Comment', { fg = syn_classes.comment, 
    italic = true })
    vim.api.nvim_set_hl(0, '@label', { fg = syn_classes.label })
    vim.api.nvim_set_hl(0, '@lsp.type.comment.c', {})
    vim.api.nvim_set_hl(0, 'cInclude', { link = 'Keyword' })
    vim.api.nvim_set_hl(0, 'cDefine', { link = 'Keyword' })
    vim.api.nvim_set_hl(0, 'PreProc', { link = 'Keyword' })
    vim.api.nvim_set_hl(0, 'cTypeDef', { fg = syn_classes.label })
    vim.api.nvim_set_hl(0, '@operator.c', { fg=syn_classes.label})
    vim.api.nvim_set_hl(0, '@lsp.type.operator.c', { link = '@operator.c' })
    vim.api.nvim_set_hl(0, '@keyword.import.c', { link = 'Function' }) 
    vim.api.nvim_set_hl(0, '@keyword.directive.c', { link = 'Function'})
    vim.api.nvim_set_hl(0, '@keyword.directive.define.c', { link =
      '@keyword.directive.c'})


    vim.api.nvim_set_hl(0, '@type', { fg = syn_classes.type })
    vim.api.nvim_set_hl(0, '@type.builtin', { fg = syn_classes.type })
    vim.api.nvim_set_hl(0, '@type.builtin.c', { fg = syn_classes.type })
    vim.api.nvim_set_hl(0, '@string.escape', { fg = syn_classes.type })
    vim.api.nvim_set_hl(0, '@string.special', { fg = syn_classes.type })
    vim.api.nvim_set_hl(0, 'cRepeat', { fg = syn_classes.label })
    vim.api.nvim_set_hl(0, 'cOperator', { link = '@operator.c' })
    
--    vim.api.nvim_set_hl(0, '@function', { ctermfg = 'NONE' })  -- main, printf
--    vim.api.nvim_set_hl(0, '@string', { ctermfg = 'NONE' })    -- "%d\n"
--    vim.api.nvim_set_hl(0, '@string.special', { ctermfg = 'NONE' })  -- escape sequences
--    vim.api.nvim_set_hl(0, '@constant', { ctermfg = 'NONE' })  -- constants
--    vim.api.nvim_set_hl(0, '@include', { ctermfg = 'NONE' })   -- #include
--    vim.api.nvim_set_hl(0, '@keyword', { ctermfg = 'NONE' })   -- int, return, goto
--    vim.api.nvim_set_hl(0, '@label', { ctermfg = 'NONE' })     -- rand_label_for_test
  
-- LaTeX commands (\newcommand, \usepackage, etc.)
    vim.api.nvim_set_hl(0, '@function.macro.latex', { fg = syn_classes.label })  -- or your preferred color
    vim.api.nvim_set_hl(0, '@function.latex', { fg = colors.muted_green})
    vim.api.nvim_set_hl(0, 'Title', { fg = syn_classes.func })

    -- Package names and arguments
    vim.api.nvim_set_hl(0, '@string.latex', { fg = colors.muted_green })
    vim.api.nvim_set_hl(0, '@parameter.latex', { fg = syn_classes.default })
    -- Math Stuff
    vim.api.nvim_set_hl(0, '@markup.math.latex', { fg = syn_classes.label })
    vim.api.nvim_set_hl(0, '@punctuation.delimiter.latex', { fg=colors.muted_green })

    --backslash item
    vim.api.nvim_set_hl(0,'@punctuation.special.latex', { fg = syn_classes.type })
    
    --modules
    vim.api.nvim_set_hl(0, '@module.latex', {fg = syn_classes.type})

    --Rust specific commands
    vim.api.nvim_set_hl(0, '@type.rust', { fg = syn_classes.type })
    vim.api.nvim_set_hl(0, '@keyword.function.rust', { fg = colors.dark_orange})
    vim.api.nvim_set_hl(0, '@keyword.rust', { fg = colors.rust})
    vim.api.nvim_set_hl(0, '@function.rust', { fg = colors.chestnut })
    vim.api.nvim_set_hl(0, '@string.rust', { fg = colors.muted_green })
    vim.api.nvim_set_hl(0, '@namespace.rust', { fg = colors.brown_blue})
    vim.api.nvim_set_hl(0, '@attribute.rust', { fg = colors.brown_blue})
    vim.api.nvim_set_hl(0, '@keyword.modifier.rust', { fg = colors.red })
    vim.api.nvim_set_hl(0, '@function.macro.rust', { fg = colors.brown_blue})
    vim.api.nvim_set_hl(0, '@function.call.rust', { link='@function.rust'})
    vim.api.nvim_set_hl(0, '@keyword.operator.rust', { link = '@keyword.modifier.rust' })
    vim.api.nvim_set_hl(0, '@constant.builtin.rust', { fg=colors.orchid })
    vim.api.nvim_set_hl(0, '@variable.member.rust', {fg = colors.chestnut})

    vim.api.nvim_set_hl(0, '@constant.python', { link = 'Normal' })
    vim.api.nvim_set_hl(0, '@keyword.python', { fg = syn_classes.label })
    vim.api.nvim_set_hl(0, '@keyword.import.python', { fg = syn_classes.keyword })
    vim.api.nvim_set_hl(0, '@keyword.conditional.python', { link = '@keyword.python' })
    vim.api.nvim_set_hl(0, '@keyword.repeat.python', { link = '@keyword.python' })

    vim.api.nvim_set_hl(0, '@function.method.call.python', { fg = syn_classes.type })
    vim.api.nvim_set_hl(0, '@number.python', { fg = colors.peach })
    vim.api.nvim_set_hl(0, '@function.python', { fg = syn_classes.func })
    vim.api.nvim_set_hl(0, '@function.builtin.python', { link = '@function.python' })
    vim.api.nvim_set_hl(0, '@constructor.python', { link = '@function.python' })
    vim.api.nvim_set_hl(0, '@number.float.python', { link = '@number.python' })
    vim.api.nvim_set_hl(0, '@keyword.operator.python', { link = '@keyword.python' })
    vim.api.nvim_set_hl(0, '@variable.member.python', { link = '@function.method.call.python' })


    --Bash
    vim.api.nvim_set_hl(0, 'shLoop', {link = "Keyword"})
    vim.api.nvim_set_hl(0, 'shConditional', {link = "Keyword"})
    vim.api.nvim_set_hl(0, 'bashStatement', { fg = syn_classes.func })
    vim.api.nvim_set_hl(0, 'shStatement', { link = "bashStatement" })
    vim.api.nvim_set_hl(0, 'shDerefSimple', { fg=syn_classes.type})
    vim.api.nvim_set_hl(0, 'shArithRegion', { link="shDerefSimple" })
    vim.api.nvim_set_hl(0, 'shArithmetic', { link = "Normal" })

    --R
    vim.api.nvim_set_hl(0, '@variable.member.r', { fg=syn_classes.type })
    vim.api.nvim_set_hl(0, '@operator.r', { fg=syn_classes.label})
  
    --asm
    vim.api.nvim_set_hl(0, 'asmDirective', { link = 'Keyword' })
    vim.api.nvim_set_hl(0, 'asmLabel', { link = '@label' })
    vim.api.nvim_set_hl(0, 'asmIdentifier', { fg=syn_classes.func} )
    
    --lua
  vim .api.nvim_set_hl(0, '@function.builtin.lua', { link = 
   '@function.call.lua'})

   --ocaml
  vim.api.nvim_set_hl(0, 'ocamlTypeDef', { fg = syn_classes.type })
  vim.api.nvim_set_hl(0, 'ocamlTypeConstr', { fg = syn_classes.type })
  vim.api.nvim_set_hl(0, 'ocamlLCIdentifier', { fg = syn_classes.func})


  vim.filetype.add({
    extension = { tex = 'tex' }
  })

    vim.api.nvim_create_autocmd('FileType', {
      pattern = {'c', 'tex', 'rust', 'python', 'r', 'sh', 'haskell'},
      callback = function()
        vim.treesitter.start()
        vim.opt_local.tabstop = 2
        vim.opt_local.softtabstop = 2
        vim.opt_local.expandtab = true
        vim.opt_local.shiftwidth = 2
        vim.opt_local.smartindent=true
      end,
    })
  vim.api.nvim_create_autocmd('FileType', {
    pattern = 'make',  
    callback = function()                                              
    vim.treesitter.start()                                           
    vim.opt_local.tabstop = 2                                        
    vim.opt_local.softtabstop = 0                                    
    vim.opt_local.expandtab = false  -- Keep tabs!                                  
    vim.opt_local.shiftwidth = 2                                     
    vim.opt_local.smartindent = true                                   
  end,                                                               
}) 
  end
}


