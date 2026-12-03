-- Leader ----------------------------------------------------------------------
vim.g.mapleader = ' '

-- General ---------------------------------------------------------------------
vim.o.swapfile = false
vim.o.undodir = vim.fn.stdpath('config') .. '/misc/undodir'
vim.o.undofile = true

-- UI --------------------------------------------------------------------------
vim.o.breakindent = true
vim.o.conceallevel = 2
vim.o.cursorline = true
vim.o.equalalways = true
vim.o.list = true
vim.o.number = true
vim.o.pumblend = 10
vim.o.pumheight = 10
vim.o.relativenumber = true
vim.o.scrolloff = 5
vim.o.showbreak = '↪ '
vim.o.showmode = false
vim.o.showtabline = 0
vim.o.numberwidth = 3
vim.o.signcolumn = 'yes:1'
vim.o.statuscolumn = '%l%s'
vim.o.smoothscroll = true
vim.o.splitbelow = true
vim.o.splitright = true
vim.o.timeoutlen = 300
vim.o.winblend = 0
vim.o.winborder = 'none'
vim.o.guicursor = 'n-v-c-sm:block,i-ci-ve-t:ver25,r-cr-o:hor20,a:blinkon0'
-- vim.opt.fillchars:append({ diff = ' ' })

-- GUI -------------------------------------------------------------------------
if vim.g.neovide then
  vim.o.guifont = "Iosevka Nerd Font:h11"
  vim.g.neovide_scale_factor = 1.0

  local function change_scale_factor(delta)
    vim.g.neovide_scale_factor = vim.g.neovide_scale_factor * delta
  end

  vim.keymap.set("n", "<C-=>", function() change_scale_factor(1.1) end)
  vim.keymap.set("n", "<C-->", function() change_scale_factor(1 / 1.1) end)
  vim.keymap.set("n", "<C-0>", function() vim.g.neovide_scale_factor = 1.0 end)
end

-- Editing ---------------------------------------------------------------------
vim.g.editorconfig = false
vim.o.cindent = true
vim.o.completeopt = 'menuone,noinsert,noselect'
vim.o.expandtab = true
vim.o.ignorecase = true
vim.o.shiftwidth = 2
vim.o.smartcase = true
vim.o.tabstop = 2

-- Spelling --------------------------------------------------------------------
vim.o.spelloptions = 'camel'

-- Folds -----------------------------------------------------------------------
vim.o.foldenable = false
vim.o.foldlevel = 1
vim.o.foldmethod = 'expr'
vim.o.foldexpr = vim.treesitter.foldexpr

-- Clipboard -------------------------------------------------------------------
vim.g.clipboard = {
  name = 'OSC 52',
  copy = {
    ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
    ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
  },
  paste = {
    ['+'] = function () end,
    ['*'] = function () end,
  },
}
