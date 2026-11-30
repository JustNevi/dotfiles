-- Keep `K` as "move up and center" (lua/config/keymaps.lua) instead of LSP hover
return {
  "neovim/nvim-lspconfig",
  init = function()
    -- Neovim maps a buffer-local `K` to hover on attach when no global `K`
    -- exists yet (keymaps.lua only loads on VeryLazy), so drop it again.
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("user_keep_K", { clear = true }),
      callback = function(args)
        pcall(vim.keymap.del, "n", "K", { buffer = args.buf })
      end,
    })
  end,
  opts = {
    servers = {
      ["*"] = {
        keys = {
          { "K", false },
        },
      },
    },
  },
}
