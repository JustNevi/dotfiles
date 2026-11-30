-- Loaded on demand by `colorscheme ruby-x` (require("nvim-xresources")),
-- like LazyVim's own colorschemes
return {
  "martineausimon/nvim-xresources",
  lazy = true,
  opts = {
    xresources_path = os.getenv("HOME") .. "/.Xresources",
    auto_light = { enable = false },
  },
}
