vim.pack.add({'https://github.com/webhooked/kanso.nvim'})
vim.pack.add({'https://github.com/f-person/auto-dark-mode.nvim'})

require('kanso').setup({
  background = {
    dark = 'zen',
    light = 'pearl',
  },
})

vim.cmd.colorscheme('kanso')

require('auto-dark-mode').setup({
  update_interval = 3000,
  set_dark_mode = function()
    vim.api.nvim_set_option_value("background", "dark", {})
    vim.cmd.colorscheme("kanso-zen")
  end,
  set_light_mode = function()
    vim.api.nvim_set_option_value("background", "light", {})
    vim.cmd.colorscheme("kanso-pearl")
  end,
})
