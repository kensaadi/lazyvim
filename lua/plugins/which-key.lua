return {
  {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
      preset = "classic",
      win = {
        border = "rounded",
        padding = { 2, 2, 2, 2 },
      },
    },
    config = function(_, opts)
      local wk = require("which-key")
      wk.setup(opts)

      wk.add({
        -- già esistente
        { "<leader>sp", desc = "Search Text (project)" },
      })
    end,
  },
}
