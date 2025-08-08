return {
  {
    "nvim-lua/plenary.nvim",
  },
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
      require('telescope').setup({ defaults = { mappings = { i = { ["<esc>"] = require('telescope.actions').close } } } })
    end,
  },
}
