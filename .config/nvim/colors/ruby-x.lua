-- ruby-x: the xresources colorscheme with ruby accents on top.
-- Backgrounds are cleared by the ColorScheme autocmd in lua/config/options.lua.
require("nvim-xresources").load() -- clears highlights and sets every base group
vim.o.background = "dark"
vim.g.colors_name = "ruby-x"

local c = require("colors.ruby-x").palette()

local highlights = {
  -- Base
  Normal = { fg = c.fg, bg = c.bg },
  NormalFloat = { fg = c.fg, bg = c.bg },
  Comment = { fg = c.light_cyan, italic = true },
  Constant = { fg = c.light_green },
  Identifier = { fg = c.light_magenta },
  Statement = { fg = c.red },
  PreProc = { fg = c.red },
  Type = { fg = c.blue },
  Special = { fg = c.blue },
  Delimiter = { fg = c.red },
  LineNr = { fg = c.red },
  CursorLineNr = { fg = c.red },
  Visual = { bg = c.light_black },
  Search = { fg = c.bg, bg = c.light_white },
  NonText = { fg = c.light_black }, -- also listchars (Whitespace) and inlay hints
  EndOfBuffer = { fg = c.bg }, -- hide the ~ after the last line
  SignColumn = { bg = c.bg },
  TermCursor = { fg = c.fg, bg = c.light_black },

  -- Treesitter
  ["@function"] = { fg = c.yellow },
  ["@variable"] = { fg = c.green },
  ["@keyword"] = { fg = c.light_red },
  ["@string"] = { fg = c.light_yellow },

  -- NvimTree
  NvimTreeNormal = { fg = c.fg, bg = c.bg },
  NvimTreeRootFolder = { fg = c.red, bold = true },
  NvimTreeFolderName = { fg = c.light_green },
  NvimTreeEmptyFolderName = { fg = c.green },
  NvimTreeOpenedFolderName = { fg = c.light_yellow },
  NvimTreeIndentMarker = { fg = c.red },
  NvimTreeCursorLine = { fg = c.light_magenta },
  NvimTreeSpecialFile = { fg = c.light_cyan },

  -- Telescope
  TelescopeNormal = { fg = c.fg, bg = c.bg },
  TelescopeBorder = { fg = c.yellow, bg = c.bg },
  TelescopePromptTitle = { fg = c.light_yellow },
  TelescopePreviewTitle = { fg = c.light_yellow },
  TelescopeSelection = { fg = c.light_white, bg = c.light_black },

  -- Gitsigns
  GitSignsAdd = { fg = c.green, bg = c.bg },
  GitSignsChange = { fg = c.yellow, bg = c.bg },
  GitSignsDelete = { fg = c.red, bg = c.bg },
  GitSignsAddPreview = { fg = c.green, bg = c.light_blue },
  GitSignsDeletePreview = { fg = c.red, bg = c.light_blue },
  GitSignsCurrentLineBlame = { fg = c.light_cyan, italic = true },
}

for group, hl in pairs(highlights) do
  vim.api.nvim_set_hl(0, group, hl)
end
