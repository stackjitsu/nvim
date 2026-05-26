return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    require("mason").setup({})
    require("mason-lspconfig").setup({
      ensure_installed = { "gopls", "lua_ls", "jdtls" },
      automatic_enable = false,
    })

    local registry = require("mason-registry")
    local function ensure_installed(packages)
      for _, pkg in ipairs(packages) do
        if not registry.is_installed(pkg) then
          registry.get_package(pkg):install()
        end
      end
    end
    ensure_installed({ "google-java-format" })

    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("lsp-attach", { clear = true }),
      callback = function(event)
        local opts = { buffer = event.buf }
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
        vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        vim.keymap.set("n", "]d", vim.diagnostic.goto_next, opts)
        vim.keymap.set("n", "[d", vim.diagnostic.goto_prev, opts)
      end,
    })

    vim.lsp.config("gopls", {
      settings = {
        gopls = {
          staticcheck = true,
          gofumpt = true,
          analyses = {
            shadow = true,
            nilness = true,
            unusedparams = true,
            unusedwrite = true,
          },
        },
      },
    })

    vim.lsp.config("lua_ls", {})
    vim.lsp.config("jdtls", {})

    vim.lsp.enable({ "gopls", "lua_ls", "jdtls" })

    vim.diagnostic.config({
      virtual_text = true,
      signs = true,
      underline = true,
      update_in_insert = false,
      severity_sort = true,
    })
  end,
}
