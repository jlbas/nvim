local function in_foot()
  if (vim.env.TERM or ''):match('^foot') then return true end
  if not vim.env.TMUX then return false end
  local client = vim.fn.system({ 'tmux', 'display-message', '-p', '#{client_termname}' })
  return client:match('^foot') ~= nil
end

if not in_foot() then return end

vim.pack.add({'https://github.com/3rd/image.nvim'})

require('image').setup({
  backend = 'sixel',
})
