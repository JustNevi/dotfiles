-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- (<C-s> save and <C-h/j/k/l> window moves come from LazyVim)

-- NORMAL --
vim.keymap.set("n", "J", "jzz", { desc = "Move cursor down and center" })
vim.keymap.set("n", "K", "kzz", { desc = "Move cursor up and center" })
vim.keymap.set("n", "<C-q><C-q>", ":q<CR>:q<CR>", { desc = "Quit" })
vim.keymap.set("n", "<leader>mw", ":%s/", { desc = "Replace" })
vim.keymap.set("n", "<leader>ih", ":Inspect<CR>", { desc = "Inspect highlight groups" })
vim.keymap.set("n", "<leader>k", vim.lsp.buf.hover, { desc = "LSP hover" })

-- VISUAL --
vim.keymap.set("v", "Y", '"+y', { desc = "Copy to clipboard" })
vim.keymap.set("v", "<Tab>", ">gv", { desc = "Indent visual selection" })
vim.keymap.set("v", "<S-Tab>", "<gv", { desc = "Dedent visual selection" })
vim.keymap.set("v", "gf", "*y", { desc = "Find visual selection" })
vim.keymap.set("v", "gr", 'y:%s/<C-r>"//g<Left><Left>', { desc = "Replace selected text in file" })
-- Built-in commenting uses `gc` in visual mode; keep the `gcc` habit too.
-- Reuse the built-in `gc` callback directly: mapping to the keys "gc" would
-- make Neovim wait 'timeoutlen' to tell `gc` from `gcc` on every use.
local builtin_gc = vim.fn.maparg("gc", "x", false, true)
if builtin_gc.callback then
  vim.keymap.set("x", "gcc", builtin_gc.callback, { expr = true, desc = "Comment selected lines" })
end
