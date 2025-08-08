return {
  {
    "reedes/vim-pencil",
    ft = { "markdown", "mkd", "text" },
    config = function()
      vim.g["pencil#wrapModeDefault"] = 'soft'
    end,
  },
}
