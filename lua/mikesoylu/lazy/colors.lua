return {
  {
    "navarasu/onedark.nvim",
    priority = 1000,
    config = function()
      require('onedark').setup({ style = 'dark', ending_tildes = true })
      pcall(vim.cmd.colorscheme, 'onedark')
    end,
  },
}
