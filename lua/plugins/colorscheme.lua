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

vim.cmd.colorscheme('modus') -- or 'kanso'

local function query_terminal_bg()
  local query = '\027]11;?\007'
  if vim.env.TMUX then
    query = '\027Ptmux;\027' .. query .. '\027\\' .. query
  end
  if vim.api.nvim_ui_send then
    vim.api.nvim_ui_send(query)
  else
    io.stdout:write(query)
  end
end

local function query_windows_theme()
  vim.system({
    'reg.exe', 'query',
    [[HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize]],
    '/v', 'AppsUseLightTheme',
  }, { text = true }, vim.schedule_wrap(function(res)
    local value = res.code == 0 and res.stdout:match('AppsUseLightTheme%s+REG_DWORD%s+0x(%x+)')
    if not value then return end
    local bg = tonumber(value, 16) == 0 and 'dark' or 'light'
    if vim.o.background ~= bg then vim.o.background = bg end
  end))
end

local poll = vim.env.TMUX and vim.fn.executable('reg.exe') == 1 and query_windows_theme or query_terminal_bg
local bg_timer = vim.uv.new_timer()
if bg_timer then
  bg_timer:start(0, 1000, vim.schedule_wrap(poll))
end
