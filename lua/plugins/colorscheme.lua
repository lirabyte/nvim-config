return {
  "folke/tokyonight.nvim",
  lazy = false,
  priority = 1000, -- colorscheme precisa carregar antes dos demais
  opts = {
    style = "moon",
    on_highlights = function(hl, c)
      -- números de linha mais legíveis que o padrão do tema
      hl.LineNr = { fg = c.fg_dark } -- relativos (#828bb8)
      hl.LineNrAbove = { fg = c.fg_dark }
      hl.LineNrBelow = { fg = c.fg_dark }
      hl.CursorLineNr = { fg = c.orange, bold = true } -- linha atual em destaque
    end,
  },
  config = function(_, opts)
    require("tokyonight").setup(opts)
    vim.cmd.colorscheme("tokyonight")
  end,
}
