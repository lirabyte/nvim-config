# nvim-config

Minha configuração do Neovim, montada à mão com [lazy.nvim](https://github.com/folke/lazy.nvim) — enxuta, moderna e focada no dia a dia com **Java**, TypeScript, Python, Lua e afins.

> Roadmap de evoluções futuras: [ROADMAP.md](./ROADMAP.md)

## Estrutura

```
~/.config/nvim/
├── init.lua              # entrypoint
├── lua/
│   ├── core/
│   │   ├── options.lua   # opções gerais (indentaçao, busca, undo persistente...)
│   │   ├── keymaps.lua   # atalhos globais
│   │   └── lazy.lua      # bootstrap do lazy.nvim
│   └── plugins/          # um arquivo por plugin/contexto
│       ├── lsp.lua       # Mason + nvim-lspconfig (API nova vim.lsp.enable)
│       ├── cmp.lua       # autocomplete (nvim-cmp + LuaSnip)
│       ├── treesitter.lua# highlight de sintaxe (API nova da rewrite)
│       ├── colorscheme.lua # tokyonight-moon + ajustes de legibilidade
│       ├── ui.lua        # neo-tree com navegação l/h
│       ├── telescope.lua # busca fuzzy
│       ├── bufferline.lua# abas de buffers
│       └── vim-be-good.lua # treino de movimentação
└── lazy-lock.json        # versões exatas dos plugins (versionado de propósito)
```

## Plugins

| Plugin | Para quê |
|---|---|
| [lazy.nvim](https://github.com/folke/lazy.nvim) | gerenciador de plugins |
| [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) | explorador de arquivos com navegação `l`/`h` estilo vinegar |
| [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) + [Mason](https://github.com/williamboman/mason.nvim) | LSP: jdtls (Java), ts_ls, pyright, clangd, rust_analyzer, lua_ls, bashls, dockerls, ansiblels, asm_lsp |
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) + [LuaSnip](https://github.com/L3MON4D3/LuaSnip) | autocomplete com snippets do LSP e `<Tab>` inteligente |
| [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter) (branch `main`) | highlight de sintaxe com 23 parsers, via API nativa `vim.treesitter` |
| [tokyonight.nvim](https://github.com/folke/tokyonight.nvim) | colorscheme (estilo `moon`), com números de linha reforçados |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | busca fuzzy de arquivos e texto |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | linha de buffers no topo |
| [vim-be-good](https://github.com/ThePrimeagen/vim-be-good) | mini-jogo de treino de movimentação |

## Atalhos principais

| Atalho | Ação |
|---|---|
| `<leader>w` / `<leader>q` | salvar / sair |
| `<leader>e` | alternar neo-tree (dentro dele: `l` expande/abre, `h` fecha/sobe) |
| `<leader>ff` / `<leader>fg` | buscar arquivos / buscar texto (telescope) |
| `<Tab>` / `<S-Tab>` | próximo / anterior buffer |
| `<C-h/j/k/l>` | navegar entre splits |
| `<leader>x` | fechar buffer |
| `<Esc>` | limpar realce de busca |
| `gd` / `K` | ir para definição / documentação sob o cursor (LSP) |
| `<leader>rn` / `<leader>ca` | renomear / code action (LSP) |
| `<leader>gl` / `[d` / `]d` | diagnóstico flutuante / anterior / próximo |

## Requisitos

- **Neovim ≥ 0.12** (a config usa `vim.lsp.config`/`vim.lsp.enable` e a rewrite do nvim-treesitter)
- git, um compilador C (`gcc`) — parsers do treesitter e LSPs do Mason compilam na instalação
- `ripgrep` e `fd` — usados pelo telescope (`pacman -S ripgrep fd`)
- `tree-sitter-cli` — compila os parsers de sintaxe. **Atenção no Arch:** o pacote certo é `tree-sitter-cli`; o pacote `tree-sitter` só tem a biblioteca
- Para Java: JDK 17+ (`pacman -S jdk-openjdk`); Maven/Gradle conforme o projeto

## Como aplicar

```bash
# backup da config atual, se existir
mv ~/.config/nvim ~/.config/nvim.bak

# clonar (SSH)
git clone git@github.com:0x6c67dead/nvim-config.git ~/.config/nvim

# abrir — o primeiro startup cuida do resto
nvim
```

No primeiro startup o lazy.nvim clona todos os plugins (respeitando o `lazy-lock.json`), o Mason instala os language servers e o nvim-treesitter compila os parsers. Pode demorar uns minutos; as seguintes são instantâneas.

> Sem highlight de sintaxe? Verifique se a `tree-sitter-cli` está no PATH (`tree-sitter --version`).
