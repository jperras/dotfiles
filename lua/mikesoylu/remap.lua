vim.g.mapleader = " "

-- Visual paste without clobbering default register
vim.keymap.set("x", "<leader>p", [['_dP]])

-- Visual search mappings
vim.keymap.set("v", "*", '"zy/<C-R>z<CR>')
vim.keymap.set("v", "#", '"zy?<C-R>z<CR>')

-- Quick arg navigation (preserved)
vim.keymap.set("n", "gi", ":next<CR>", { silent = true })
vim.keymap.set("n", "go", ":previous<CR>", { silent = true })

-- Replace word under cursor
vim.keymap.set("n", "<leader>r", ":%s/\<<C-r><C-w>\>/", { silent = false })

-- Telescope mappings (replace fzf.vim)
local tb = require('telescope.builtin')
vim.keymap.set('n', '<leader>f', tb.find_files)
vim.keymap.set('n', '<leader>g', tb.buffers)
vim.keymap.set('n', '<leader>l', tb.live_grep)
vim.keymap.set('n', '<leader>j', tb.current_buffer_fuzzy_find)
vim.keymap.set({'n', 'v'}, '<leader>s', function()
  if vim.fn.mode() == 'v' then
    vim.cmd([[normal! "zy]])
    tb.grep_string({ search = vim.fn.getreg('z') })
  else
    tb.grep_string()
  end
end)

-- Nvim-tree
vim.keymap.set('n', '<leader>e', require('nvim-tree.api').tree.toggle)

-- LSP-like mappings (COC replacements) set on LspAttach too
vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(args)
    local opts = { buffer = args.buf }
    vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
    vim.keymap.set('n', 'gr', vim.lsp.buf.references, opts)
    vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
    vim.keymap.set('n', 'ga', vim.lsp.buf.code_action, opts)
    vim.keymap.set('n', 'R', vim.lsp.buf.rename, opts)
    vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
    vim.keymap.set('n', 'g[', vim.diagnostic.goto_prev, opts)
    vim.keymap.set('n', 'g]', vim.diagnostic.goto_next, opts)
  end,
})
