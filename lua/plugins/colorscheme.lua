vim.pack.add({'https://github.com/webhooked/kanso.nvim'})

require('kanso').setup({
  background = {
    dark = 'zen',
    light = 'pearl',
  },
})

vim.cmd.colorscheme('kanso')
