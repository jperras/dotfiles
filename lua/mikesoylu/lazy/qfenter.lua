return {
  {
    "yssl/QFEnter",
    ft = "qf",
    init = function()
      vim.g.qfenter_keymap = { vopen = { '<c-v>' }, hopen = { '<c-x>' } }
    end,
  },
}
