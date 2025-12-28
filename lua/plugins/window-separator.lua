return {
  {
    "LazyVim/LazyVim",
    opts = function()
      --------------------------------------------------------
      -- SEPARATORE ORIZZONTALE – SPESSO E BEN VISIBILE     --
      --------------------------------------------------------

      -- Usa un carattere più spesso al posto di "─"
      vim.opt.fillchars:append({
        horiz = "━", -- parte centrale
        horizup = "┻", -- jonction verso su
        horizdown = "┳", -- jonction verso giù
      })
      vim.opt.fillchars:append({ vert = "┃" })
      -- colore del separatore orizzontale
      vim.api.nvim_set_hl(0, "WinSeparator", { fg = "#303133", bold = true })
    end,
  },
}
