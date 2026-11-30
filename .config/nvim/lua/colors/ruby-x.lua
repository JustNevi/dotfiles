-- ruby-x palette and lualine theme, built from ~/.Xresources by nvim-xresources.
-- Keys: fg, bg, black, red, green, yellow, blue, magenta, cyan, white and their
-- light_* variants (color0-15), see nvim-xresources/lua/nvim-xresources/colors.lua.
local M = {}

function M.palette()
  return require("nvim-xresources.colors")
end

-- Passed to lualine as a function, so lualine rebuilds it on every ColorScheme
function M.lualine()
  local c = M.palette()
  local function mode(color, text)
    return {
      a = { fg = text or c.bg, bg = color, gui = "bold" },
      b = { fg = c.fg, bg = c.bg },
      c = { fg = c.fg, bg = c.bg },
    }
  end
  local dim = { fg = c.light_black, bg = c.bg }
  return {
    normal = mode(c.green),
    insert = mode(c.red),
    visual = mode(c.blue),
    replace = mode(c.magenta, c.fg), -- magenta is too dark for dark text
    command = mode(c.yellow),
    inactive = { a = dim, b = dim, c = dim },
  }
end

-- Re-read the X resources and re-apply ruby-x (after a theme switch).
-- nvim-xresources caches colors in its modules and in stdpath("cache"), and
-- its cache check compares mtimes, which a symlinked ~/.Xresources defeats.
function M.reload()
  os.remove(vim.fn.stdpath("cache") .. "/xresources.lua")
  package.loaded["nvim-xresources.colors"] = nil
  package.loaded["nvim-xresources.theme"] = nil
  if vim.g.colors_name == "ruby-x" then
    vim.cmd.colorscheme("ruby-x")
  end
end

return M
