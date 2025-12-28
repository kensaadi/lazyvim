-- Abilita Copilot globalmente
vim.g.copilot_enabled = true

return {
  {
    "zbirenbaum/copilot.lua",
    cmd = "Copilot",
    build = ":Copilot auth",
    event = "InsertEnter",
    opts = {
      panel = {
        enabled = false, -- niente pannello laterale
      },
      suggestion = {
        enabled = true,
        auto_trigger = true,
        debounce = 75,
        keymap = {
          accept = "<C-l>", -- Ctrl+y to accept suggestion (traditional vim accept key)
          accept_word = false,
          accept_line = false,
          next = "<M-]>",
          prev = "<M-[>",
          dismiss = "<C-\\>",
        },
      },
      filetypes = {
        markdown = false,
        help = false,
        gitcommit = true,
        ["*"] = true,
      },
    },
    config = function(_, opts)
      require("copilot").setup(opts)
    end,
  },

  -- importante: NIENTE copilot-cmp qui
}
