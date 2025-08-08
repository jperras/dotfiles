return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    config = function()
      require('nvim-treesitter.configs').setup({
        ensure_installed = {},
        highlight = { enable = true },
        indent = { enable = true },
        additional_vim_regex_highlighting = false,
        auto_install = true,
      })
    end,
  },
}
