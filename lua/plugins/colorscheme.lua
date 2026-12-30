return {
  "rebelot/kanagawa.nvim",
  lazy = false,
  priority = 1000, -- load colorscheme before other plugins
  opts = {
    theme = "wave",
    overrides = function(colors)
      local palette = colors.palette
      return {
        -- Keep line numbers clearly readable and highlight current line
        LineNr = { fg = palette.fujiGray },
        LineNrAbove = { fg = palette.fujiGray },
        LineNrBelow = { fg = palette.fujiGray },
        CursorLineNr = { fg = palette.surimiOrange, bold = true },
      }
    end,
  },
  config = function(_, opts)
    require("kanagawa").setup(opts)
    vim.cmd.colorscheme("kanagawa-wave")
  end,
}
