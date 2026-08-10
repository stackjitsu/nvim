return {
  "neovim/nvim-lspconfig",
  dependencies = {
    "williamboman/mason.nvim",
    "williamboman/mason-lspconfig.nvim",
  },
  config = function()
    require("mason").setup({})
    require("mason-lspconfig").setup({
      ensure_installed = { "gopls", "lua_ls", "clangd" },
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

    local cwd_root = function(_, on_dir)
      on_dir(vim.fn.getcwd())
    end

    vim.lsp.config("gopls", {
      root_dir = cwd_root,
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

    vim.lsp.config("lua_ls", {
      root_dir = cwd_root,
      settings = {
        Lua = {
          runtime = { version = "LuaJIT" },
          workspace = {
            checkThirdParty = false,
            library = { vim.env.VIMRUNTIME },
          },
        },
      },
    })

    vim.lsp.config("clangd", {
      root_dir = cwd_root,
      cmd = { "clangd", "--background-index", "--clang-tidy", "--completion-style=detailed" },
    })

    vim.lsp.config("hyprlang", {
      cmd = { "hyprls" },
      filetypes = { "hyprlang", "conf" },
      root_dir = cwd_root,
    })

    vim.lsp.config("nixd", {
      filetypes = { "nix" },
      root_dir = cwd_root,
    })

    local ols_root = function(bufnr, on_dir)
      local fname = vim.api.nvim_buf_get_name(bufnr)
      local root = vim.fs.root(fname, { "ols.json", ".git" })
      on_dir(root or vim.fn.getcwd())
    end

    vim.lsp.config("ols", {
      cmd = { "ols" },
      filetypes = { "odin" },
      root_dir = ols_root,
      settings = {
        enable_semantic_tokens = false,
        enable_document_symbols = true,
        enable_hover = true,
        enable_snippets = true,
      },
    })

    vim.api.nvim_create_autocmd("FileType", {
      pattern = "odin",
      callback = function()
        vim.bo.shiftwidth = 4
        vim.bo.tabstop = 4
        vim.bo.expandtab = false
      end,
    })

    vim.lsp.enable({ "gopls", "lua_ls", "clangd", "hyprlang", "nixd", "ols" })

    vim.diagnostic.config({
      virtual_text = true,
      signs = true,
      underline = true,
      update_in_insert = false,
      severity_sort = true,
    })
  end,
}
