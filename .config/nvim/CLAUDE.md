# Neovim config

Personal Neovim config on Void Linux, built on the **LazyVim starter** (https://github.com/LazyVim/starter). Targets **Neovim 0.12.x** (latest stable API only, no deprecated calls).

## Layout
```
init.lua                 require("config.lazy") only (starter default)
lua/config/lazy.lua      lazy.nvim bootstrap; LazyVim + extras + { import = "plugins" }; colorscheme set via LazyVim opts; checker disabled on purpose
lua/config/options.lua   options on top of LazyVim's (loaded before plugins); Ukrainian langmap lives at the end
lua/config/keymaps.lua   global keymaps on top of LazyVim's (loaded on VeryLazy)
lua/config/autocmds.lua  extra autocmds (loaded on VeryLazy)
lua/plugins/<name>.lua   one spec per file: new plugins, or overrides of LazyVim's specs
colors/ruby-x.lua        the colorscheme: nvim-xresources base + ruby-x overrides (one highlights table)
lua/colors/ruby-x.lua    palette() and lualine() for ruby-x (functions, so they re-read on reload)
lazyvim.json             LazyVim state (extras enabled via :LazyExtras, news version)
lazy-lock.json           pinned plugin commits; always committed
stylua.toml              formatting for Lua (LazyVim formats on save with stylua)
```
LazyVim defaults: https://github.com/LazyVim/LazyVim/tree/main/lua/lazyvim/config (options, keymaps, autocmds) and lua/lazyvim/plugins/ for plugin specs. Check them before adding anything — it may already exist.

## Conventions
- Prefer built-in Neovim features over new plugins.
- New plugin: `lua/plugins/<name>.lua` returning one spec; its config and keymaps go inside it. Prefer a LazyVim extra (`:LazyExtras`) when one exists.
- Overriding a LazyVim plugin: a spec with the same name in `lua/plugins/`; use `opts` (table merges, function mutates) and `keys = { { "<lhs>", false } }` to drop a LazyVim key. Don't copy LazyVim's whole spec.
- Current overrides: telescope extra is the picker; nvim-tree replaces the Snacks explorer (disabled in nvim-tree.lua); lualine uses the ruby-x theme; LSP `K` hover is disabled so `K` stays "up and center" (lsp.lua).
- Keymaps: `vim.keymap.set` with a `desc`. Before adding, check `:map <lhs>` for prefix clashes with built-ins (e.g. `gr*` LSP defaults, `gc`); an ambiguous prefix adds a 'timeoutlen' delay.
- Colors: highlight groups in `colors/<scheme>.lua`, palettes/lualine themes in `lua/colors/`. ruby-x reads ~/.Xresources via nvim-xresources; use its named colors (`red`, `light_cyan`, ...), not color numbers.
- Transparency: a `ColorScheme` autocmd at the end of lua/config/options.lua clears backgrounds for every scheme; add groups to its list there.
- `langmap` (end of lua/config/options.lua) maps Ukrainian keys to QWERTY physical positions, with `langremap=false`.

## Plugins & updates
- Update on purpose: `:Lazy update` → test → commit lazy-lock.json. Auto-check is off.
- Rollback: `git checkout lazy-lock.json` then `:Lazy restore`.
- Commit lazy-lock.json in the same commit as the spec change.
- Commits: Conventional Commits `type(scope): subject` via the `commit` skill, one logical change each. Never push unless asked.

## Before changing things
1. Read the plugin's README **for the branch/tag actually in use** (see the spec and lazy-lock.json), and LazyVim's spec for that plugin if it has one.
2. Check the API exists in the installed version: `~/.local/share/nvim/lazy/<plugin>` and `:h` in 0.12.
3. Run the headless startup check after every change.

## Testing (no UI)
- Noice hijacks `print`/messages once loaded, and VeryLazy (keymaps.lua, autocmds.lua, lualine) doesn't fire headless: in test scripts run `vim.api.nvim_exec_autocmds("User", { pattern = "VeryLazy" })` first and write results with `vim.fn.writefile` instead of `print`.
- Startup (expect no errors):
  `nvim --headless "+lua vim.defer_fn(function() print(vim.fn.execute('messages')) vim.cmd('qa!') end, 1500)"`
- Feature checks: write a Lua script in a temp dir, then
  `nvim --headless "+lua vim.defer_fn(function() dofile('/path/to/t.lua') vim.cmd('qa!') end, 1500)"`.
  In it: `vim.cmd.edit(sample)`, `vim.cmd.redraw()`, act, `print(...)`. Treesitter parses async: `redraw` or `parser:parse(true)` before checking highlights/injections.
- Key latency: `vim.api.nvim_input(keys)`, then return to the main loop and poll from a `vim.uv` timer (`vim.wait` does not process typeahead); time with `vim.uv.hrtime()`.
  A delay near 'timeoutlen' (1000 ms) means an ambiguous mapping; visual `gcc` should take a few ms.
- Config bug or Neovim bug? Reproduce with `nvim --clean`.
- Afterwards: `git diff --exit-code lazy-lock.json` — tests must not change the lockfile.

## Gotchas
- nvim-treesitter is LazyVim's spec on the **`main`** branch; add parsers via `opts = { ensure_installed = { ... } }` (it extends). `require("nvim-treesitter.configs")` does not exist on `main`.
- Parsers are built with the tree-sitter CLI (0.26.1+) in ~/.local/bin (Void's package is too old). Parsers/queries land in ~/.local/share/nvim/site/.
- Commenting is built in (`gc`/`gcc`, no plugin). Visual `gcc` calls the built-in `gc` callback taken via `vim.fn.maparg`; don't remap it to the keys "gc" (adds a 'timeoutlen' delay).
- LazyVim plugins are lazy-loaded; own plugins load at startup (`defaults.lazy = false`). nvim-xresources is `lazy = true` and loads when `colorscheme ruby-x` runs.
- LSP servers/formatters install through Mason (`~/.local/share/nvim/mason`); a headless run that quits early aborts installs.

## Docs
- `:h lua-guide` `:h api` `:h treesitter` `:h commenting` `:h 'langmap'` `:h news` (read on every Neovim update)
- LazyVim: https://www.lazyvim.org/ · lazy.nvim: https://lazy.folke.io/
- nvim-treesitter (main): https://github.com/nvim-treesitter/nvim-treesitter/tree/main
- Plugins: https://github.com/catppuccin/nvim · https://github.com/lewis6991/gitsigns.nvim · https://github.com/nvim-lualine/lualine.nvim · https://github.com/brenoprata10/nvim-highlight-colors · https://github.com/nvim-tree/nvim-tree.lua · https://github.com/nvim-tree/nvim-web-devicons · https://github.com/martineausimon/nvim-xresources · https://github.com/nvim-telescope/telescope.nvim · https://github.com/nvim-lua/plenary.nvim · https://github.com/akinsho/toggleterm.nvim
