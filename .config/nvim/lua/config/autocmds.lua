-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Theme switcher (~/.local/share/themes/install.sh) sends SIGUSR1 after xrdb
vim.api.nvim_create_autocmd("Signal", {
  group = vim.api.nvim_create_augroup("xresources_reload", { clear = true }),
  pattern = "SIGUSR1",
  nested = true, -- let `colorscheme` fire ColorScheme (transparency, lualine)
  desc = "Reload ruby-x colors from X resources",
  callback = function()
    require("colors.ruby-x").reload()
  end,
})
