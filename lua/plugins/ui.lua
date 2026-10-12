return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    cmd = "Neotree",
    config = function()
      require("neo-tree").setup({
        filesystem = {
          window = {
            mappings = {
              -- abre o diretório sob o cursor (ou o arquivo); se o diretório
              -- já estiver aberto, desce para o primeiro filho
              ["l"] = function(state)
                local node = state.tree:get_node()
                if node.type == "directory" and node:is_expanded() then
                  local children = node:get_child_ids()
                  if #children > 0 then
                    require("neo-tree.ui.renderer").focus_node(state, children[1])
                  end
                else
                  require("neo-tree.sources.filesystem.commands").open(state)
                end
              end,
              -- fecha o diretório aberto sob o cursor; se já estiver fechado
              -- (ou for arquivo), sobe para o pai e o fecha
              ["h"] = "close_node",
            },
          },
        },
      })
    end,
  }
}
