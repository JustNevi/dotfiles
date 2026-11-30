-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.laststatus = 2 -- per-window statusline (LazyVim default: 3, global)

-- Same physical keys: Ukrainian layout -> US QWERTY
local function escape(s)
  return vim.fn.escape(s, [[;,"|\]])
end

local uk = [[йцукенгшщзхїфівапролджєячсмитьбю]]
local en = [[qwertyuiop[]asdfghjkl;'zxcvbnm,.]]
local uk_shift = [[ЙЦУКЕНГШЩЗХЇФІВАПРОЛДЖЄЯЧСМИТЬБЮ]]
local en_shift = [[QWERTYUIOP{}ASDFGHJKL:"ZXCVBNM<>]]

vim.opt.langmap = {
  escape(uk_shift) .. ";" .. escape(en_shift),
  escape(uk) .. ";" .. escape(en),
}
vim.opt.langremap = false

-- Transparent background for every colorscheme. Set here (before plugins) so it
-- also catches the first `colorscheme` that LazyVim runs at startup.
vim.api.nvim_create_autocmd("ColorScheme", {
  group = vim.api.nvim_create_augroup("transparent_bg", { clear = true }),
  desc = "Clear backgrounds after a colorscheme loads",
  callback = function()
    for _, group in ipairs({
      "Normal",
      "NormalNC",
      "NormalFloat",
      "FloatBorder",
      "SignColumn",
      "FoldColumn",
      "EndOfBuffer",
      "NvimTreeNormal",
      "NvimTreeNormalNC",
      "NvimTreeEndOfBuffer",
      "TelescopeNormal",
      "TelescopeBorder",
      "GitSignsAdd",
      "GitSignsChange",
      "GitSignsDelete",
    }) do
      local hl = vim.api.nvim_get_hl(0, { name = group })
      if not hl.link then -- linked groups follow their target
        hl.bg, hl.ctermbg = nil, nil
        vim.api.nvim_set_hl(0, group, hl)
      end
    end
  end,
})
