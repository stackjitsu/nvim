return {
  {
    "mrcjkb/rustaceanvim",
    version = "^6",
    ft = { "rust" },
    config = function()
      vim.g.rustaceanvim = {
        server = {
          root_dir = function()
            return vim.fn.getcwd()
          end,
          default_settings = {
            ["rust-analyzer"] = {
              cargo = {
                allFeatures = true,
              },
              checkOnSave = false,
              check = {
                command = "clippy",
              },
              procMacro = {
                enable = true,
              },
            },
          },
        },
      }

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "rust",
        callback = function(event)
          local opts = { buffer = event.buf }
          vim.keymap.set("n", "<leader>ra", "<cmd>RustLsp codeAction<CR>", opts)
          vim.keymap.set("n", "<leader>rr", "<cmd>RustLsp runnables<CR>", opts)
          vim.keymap.set("n", "<leader>rd", "<cmd>RustLsp debuggables<CR>", opts)
          vim.keymap.set("n", "<leader>re", "<cmd>RustLsp expandMacro<CR>", opts)
          vim.keymap.set("n", "<leader>rh", "<cmd>RustLsp hover actions<CR>", opts)
        end,
      })
    end,
  },
}
