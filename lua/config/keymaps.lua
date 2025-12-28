-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
--

vim.keymap.set("n", "<leader>b<Tab>", "<cmd>enew<cr>", {
  desc = "New empty buffer",
})

vim.keymap.set("n", "<leader>bc", "<cmd>terminal<cr>", {
  desc = "New terminal buffer",
})
