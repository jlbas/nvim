vim.pack.add({
  'https://github.com/webhooked/kanso.nvim',
  'https://github.com/miikanissi/modus-themes.nvim',
})

require('kanso').setup({
  background = {
    dark = 'zen',
    light = 'pearl',
  },
})

-- Follows 'background': operandi when light, vivendi when dark
require('modus-themes').setup({
  line_nr_column_background = false,
  sign_column_background = false,
})

local function set_win_separator()
  local comment = vim.api.nvim_get_hl(0, { name = 'Comment', link = false })
  vim.api.nvim_set_hl(0, 'WinSeparator', { fg = comment.fg, bg = 'NONE' })
end

vim.api.nvim_create_autocmd('ColorScheme', {
  pattern = 'kanso*',
  callback = set_win_separator,
})

vim.api.nvim_create_autocmd('OptionSet', {
  pattern = 'background',
  callback = function()
    vim.schedule(set_win_separator)
  end,
})

vim.cmd.colorscheme('kanso')
