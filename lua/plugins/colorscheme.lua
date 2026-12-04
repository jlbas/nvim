vim.pack.add({'https://github.com/webhooked/kanso.nvim'})

require('kanso').setup({
  background = {
    dark = 'zen',
    light = 'pearl',
  },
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

local function query_terminal_bg()
  if vim.api.nvim_ui_send then
    vim.api.nvim_ui_send('\027]11;?\007')
  else
    io.stdout:write('\027]11;?\007')
  end
end

local bg_timer = vim.uv.new_timer()
if bg_timer then
  bg_timer:start(0, 1000, vim.schedule_wrap(query_terminal_bg))
end
