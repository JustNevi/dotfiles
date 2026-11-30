-- Extends LazyVim's telescope extra (imported in lua/config/lazy.lua)
return {
  "nvim-telescope/telescope.nvim",
  keys = {
    {
      "<C-p>",
      function()
        require("telescope.builtin").find_files()
      end,
      desc = "Find Files (Telescope)",
    },
    {
      "<leader>fg",
      function()
        require("telescope.builtin").live_grep()
      end,
      desc = "Live Grep (Telescope)",
    },
  },
}
