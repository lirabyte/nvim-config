return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    -- Inicializando Mason
    require("mason").setup()

    require("mason-lspconfig").setup({
      ensure_installed = {
       "ts_ls",         -- ts, tsx, js, jsx
       "pyright",       -- python
       "bashls",        -- bash
       "asm_lsp",       -- assembly
       "ansiblels",     -- ansible
       "dockerls",      -- docekr
       "clangd",        -- c, cpp
       "rust_analyzer", -- rust
       "lua_ls",        -- lua
       "jdtls"          -- java
       -- dartls não entra aqui: o LSP de dart vem com o próprio Dart SDK,
       -- não é instalável via mason (gerava warning no startup)
      }
    })

    vim.diagnostic.config({
      virtual_text = true,
      signs = true,
      underline = true,
      update_in_insert = false,
    })

    local on_attach = function(_, bufnr)
      local opts = { buffer = bufnr, remap = false }
      vim.keymap.set("n", "gd", function() vim.lsp.buf.definition() end, opts)
      vim.keymap.set("n", "K", function() vim.lsp.buf.hover() end, opts)
      vim.keymap.set("n", "<leader>rn", function() vim.lsp.buf.rename() end, opts)
      vim.keymap.set("n", "<leader>ca", function() vim.lsp.buf.code_action() end, opts)
      vim.keymap.set("n", "<leader>gl", vim.diagnostic.open_float, opts)
      vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
      vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
    end

    local capabilities = require("cmp_nvim_lsp").default_capabilities()

    local servers = { "pyright", "bashls", "dockerls", "asm_lsp", "clangd", "rust_analyzer", "dartls" }

    for _, server in ipairs(servers) do
      vim.lsp.config(server, {
        on_attach = on_attach,
        capabilities = capabilities,
      })

      vim.lsp.enable(server)
    end

    vim.lsp.config("ts_ls", {
      on_attach = on_attach,
      capabilities = capabilities,
    })
    vim.lsp.enable("ts_ls")

    vim.lsp.config("ansiblels", {
      on_attach = on_attach,
      capabilities = capabilities,
      filetypes = { "yaml.ansible" },
    })
    vim.lsp.enable("ansiblels")

    vim.lsp.config("lua_ls", {
      on_attach = on_attach,
      capabilities = capabilities,
      settings = {
        Lua = {
          diagnostics = {
            globals = { "vim" }
          }
        }
      }
    })
    vim.lsp.enable("lua_ls")

    vim.lsp.config("jdtls", {
      on_attach = on_attach,
      capabilities = capabilities,
    })
    vim.lsp.enable("jdtls")

  end
}
