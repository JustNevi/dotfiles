-- Extends LazyVim's lualine spec with the ruby-x theme
return {
  "nvim-lualine/lualine.nvim",
  opts = function(_, opts)
    opts.options.theme = require("colors.ruby-x").lualine -- function: rebuilt on ColorScheme
    opts.options.component_separators = { left = "", right = "" }
    opts.options.section_separators = { left = "", right = "" }
  end,
}
