local opt = vim.opt
local g = vim.g

-- Basic options (ported from .vimrc)
opt.hidden = true
opt.clipboard = "unnamedplus"
opt.wrap = false
opt.foldignore = ""
opt.list = true
opt.ruler = true
opt.backup = false
opt.writebackup = false
opt.swapfile = false
opt.splitright = true
opt.ignorecase = true
opt.smartcase = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.foldmethod = "manual"
opt.autoindent = true
opt.autoread = true
opt.backspace = { "indent", "eol", "start" }
opt.display:append("lastline")
opt.hlsearch = false
opt.incsearch = true
opt.laststatus = 2
opt.listchars = { tab = '› ', nbsp = '+' }
opt.smarttab = true
opt.tabpagemax = 50
opt.undofile = true
opt.undodir = vim.fn.stdpath('data') .. "/undo"
opt.colorcolumn = "80"
opt.wrapscan = false
opt.termguicolors = true
opt.mouse = "a"
opt.cursorline = true
opt.background = "dark"
opt.gdefault = true
opt.spelllang = { "en" }

-- Signcolumn for Neovim
opt.signcolumn = "yes"

-- Colorscheme (will be set by plugin config too)
vim.cmd([[colorscheme onedark]])
