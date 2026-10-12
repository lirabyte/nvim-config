return {
  "nvim-treesitter/nvim-treesitter",
  branch = "main",
  lazy = false, -- a versão nova (rewrite) não suporta lazy-loading
  build = ":TSUpdate",
  config = function()
    -- highlight com a API nativa do Neovim
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "*",
      callback = function(args)
        pcall(vim.treesitter.start, args.buf)
      end,
    })

    -- buffers que já estavam abertos antes deste config rodar
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_loaded(buf) then
        pcall(vim.treesitter.start, buf)
      end
    end

    -- instala os parsers (no-op se já instalados)
    require("nvim-treesitter").install({
      "bash", "c", "cpp", "css", "dart", "dockerfile", "html", "java",
      "javascript", "json", "lua", "markdown", "markdown_inline", "python",
      "query", "regex", "rust", "toml", "tsx", "typescript", "vim",
      "vimdoc", "yaml",
    })
  end,
}
