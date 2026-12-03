vim.pack.add({'https://github.com/webhooked/kanso.nvim'})

require('kanso').setup({
  background = {
    dark = 'zen',
    light = 'pearl',
  },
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
