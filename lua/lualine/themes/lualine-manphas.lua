-- Manphas lualine theme
-- Install: save as ~/.config/nvim/lua/lualine/themes/manphas.lua
--
-- Transparent statusline: sections b and c have no background, the mode
-- pill carries the color. Normal mode uses the pine pill.

local c = {
  dim = "#b0ac9f",
  comment = "#928374",
  dark = "#14110f",
  pill = "#01776D",
  pill_fg = "#f0ece0",
  leather = "#b3825f",
  orange = "#e09a62",
  rose = "#e67e80",
  gold = "#dbbc7f",
  steel = "#7aa5ae",
}

local function mode(bg, fg)
  return {
    a = { bg = bg, fg = fg or c.dark, gui = "bold" },
    b = { bg = "NONE", fg = c.dim },
    c = { bg = "NONE", fg = c.dim },
  }
end

return {
  normal = mode(c.pill, c.pill_fg),
  insert = mode(c.leather),
  visual = mode(c.orange),
  replace = mode(c.rose),
  command = mode(c.gold),
  terminal = mode(c.steel),
  inactive = {
    a = { bg = "NONE", fg = c.comment },
    b = { bg = "NONE", fg = c.comment },
    c = { bg = "NONE", fg = c.comment },
  },
}
