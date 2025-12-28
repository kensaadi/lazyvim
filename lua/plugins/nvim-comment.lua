-- lua/plugins/nvim-comment.lua
return {
  "terrortylor/nvim-comment",
  keys = { "gc", "gcc", "gb" },
  config = function()
    require("nvim_comment").setup()
  end,
}
