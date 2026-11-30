-- Extends LazyVim's gitsigns spec
return {
  "lewis6991/gitsigns.nvim",
  keys = {
    { "<leader>gp", "<cmd>Gitsigns preview_hunk<cr>", desc = "Preview Hunk" },
  },
}
