local map = vim.keymap.set


-- salvar
map("n", "<leader>w", ":w<CR>", { silent = true, desc = "Salvar" })

-- sair
map("n", "<leader>q", ":q<CR>", { silent = true, desc = "Sair" })

-- explorer
map("n", "<leader>e", ":Neotree toggle<CR>", { silent = true, desc = "Explorer" })

-- telescope
map("n", "<leader>ff", ":Telescope find_files<CR>", { silent = true, desc = "Buscar arquivos" })
map("n", "<leader>fg", ":Telescope live_grep<CR>", { silent = true, desc = "Buscar texto" })

-- limpar realce de busca
map("n", "<Esc>", ":nohlsearch<CR>", { silent = true, desc = "Limpar busca" })

-- navegação entre splits
map("n", "<C-h>", "<C-w>h")
map("n", "<C-l>", "<C-w>l")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")


-- navegação entre buffers
map("n", "<Tab>", ":bnext<CR>", { silent = true, desc = "Próximo buffer" })
map("n", "<S-Tab>", ":bprev<CR>", { silent = true, desc = "Buffer anterior" })

-- fechar buffer
map("n", "<leader>x", ":bd<CR>", { silent = true, desc = "Close buffer" })

-- atualizar buffer
map('n', '<Leader>r', ':e!<CR>', { silent = true, desc = 'Recarregar buffer' })
