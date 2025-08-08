require("mikesoylu.set")
require("mikesoylu.remap")
require("mikesoylu.lazy_init")

local augroup = vim.api.nvim_create_augroup
local Group = augroup('mikesoylu', {})

local autocmd = vim.api.nvim_create_autocmd
local yank_group = augroup('HighlightYank', {})

autocmd('TextYankPost', {
  group = yank_group,
  pattern = '*',
  callback = function()
    vim.highlight.on_yank({ higroup = 'IncSearch', timeout = 40 })
  end,
})
