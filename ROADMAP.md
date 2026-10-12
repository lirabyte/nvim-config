# 🗺️ Roadmap — Evoluções futuras da config

Fluxo combinado: **planejar → aprovar → aplicar**. Nada entra aqui sem discussão primeiro.

---

## Pendentes (por prioridade)

### Alta — qualidade de vida diária

- [ ] **which-key.nvim** — popup automático ao apertar `<leader>` mostrando os keymaps disponíveis. Os `desc` que já colocamos nos keymaps alimentam ele sozinho.
- [ ] **lualine.nvim** — statusline à altura do bufferline: modo, arquivo, LSP ativo, contagem de diagnósticos. Hoje a statusline é a default e destoa do resto.

### Média — integração com git e formatação

- [ ] **gitsigns.nvim** — marcas de adição/modificação/remição na signcolumn, navegação entre hunks, blame linha a linha. (A `signcolumn = "yes"` que já aplicamos deixa o espaço reservado.)
- [ ] **conform.nvim** — formatação ao salvar (`:w`). Para Java: `google-java-format` (baixar o jar) ou o formatador do clangd/ruff/prettier para as outras linguagens.

### Quando mergulhar de vez em Java

- [ ] **nvim-jdtls** — upgrade do jdtls básico atual: debug com breakpoints (DAP), rodar testes JUnit dentro do nvim, organizar imports automático, extração de métodos/variáveis. Substituiria o `vim.lsp.enable("jdtls")` simples por um setup por projeto.

### Baixa — polimento

- [ ] **trouble.nvim** — lista navegável de diagnósticos/referências do projeto (melhor que `]d`/`[d` um por um).
- [ ] **Dedupe do lsp.lua** — usar `vim.lsp.config("*", { on_attach = ..., capabilities = ... })` como default para todos os servidores e manter só os settings específicos por linguagem (~20 linhas a menos, mesmo comportamento).

---

## Histórico do já aplicado

- **2026-10-11** — Neo-tree: navegação `l`/`h` estilo vinegar (l expande/abre, h fecha/sobe pro pai)
- **2026-10-11** — Treesitter corrigido para a API nova da rewrite (branch main): 23 parsers + highlight via `vim.treesitter.start()`
- **2026-10-11** — Colorscheme tokyonight-moon + números de linha legíveis (`on_highlights`: relativos `#828bb8`, linha atual laranja)
- **2026-10-11** — Java no LSP: jdtls via Mason (`gd`, `K`, rename, code actions, autocomplete)
- **2026-10-11** — cmp consertado: LuaSnip expand de verdade, `<Tab>`/`<S-Tab>` com fallback (navega lista → pula snippet → indenta)
- **2026-10-11** — options: `signcolumn=yes`, `undofile`, `ignorecase+smartcase`, `updatetime=250`
- **2026-10-11** — keymaps `silent`/`desc` + `<Esc>` limpa realce de busca; `lazy.lua` usando `vim.uv`
- **2026-10-11** — Warning do mason corrigido (dartls fora do `ensure_installed`; LSP de dart fica pronto pro dia em que o Dart SDK for instalado)

## Ambiente (verificado em 2026-10-11)

Neovim 0.12.4 · OpenJDK 26 + Maven + Gradle · rg, fd, gcc, tree-sitter-cli ✓ · Dart SDK ausente
