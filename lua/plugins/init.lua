vim.cmd.packadd('nvim.undotree')

vim.pack.add({
  'https://github.com/tpope/vim-fugitive',
  'https://github.com/tpope/vim-sleuth',
})

require('plugins.autopairs')
require('plugins.completion')
require('plugins.conform')
require('plugins.dap')
require('plugins.gitsigns')
require('plugins.lsp')
require('plugins.lualine')
require('plugins.mini')
require('plugins.fzf')
require('plugins.surround')
require('plugins.treesitter')
require('plugins.markview')
require('plugins.image')
require('plugins.colorscheme')
