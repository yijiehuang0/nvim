return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
      "MunifTanjim/nui.nvim",
      "3rd/image.nvim", -- Optional image support in preview window
    },
    config = function()
        require("neo-tree").setup({
            filesystem = {
              close_if_last_window = true,
              follow_current_file = {
                  enabled = true,
              },
              filtered_items = {
                visible = true,
                hide_dotfiles = false,
                hide_gitignored = true
              },
              components = {
                filesystem = {
                    components = {
                        icon = function(config, node, state)
                            if node.type == 'file' or node.type == 'directory' then return {} end
                            return require('neo-tree.sources.common.components').icon(config, node, state)
                        end,
                    },
                }
              }
            },
            window = {
                position = "left",           -- Set the position of neo-tree
                width = 30,                  -- Set the width of neo-tree
            },
            buffers = {
                follow_current_file = {
                    enabled = true,  -- Ensures the current buffer's file is highlighted
                },
            },
            document_symbols = {
                enable = false  -- Disable the document symbols feature
            },
        })
    end,
}
