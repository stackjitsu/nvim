return {
  { import = "plugins.lsp" },
  { import = "plugins.rust" },
  { import = "plugins.treesitter" },
  { import = "plugins.format" },
  { import = "plugins.git" },
  { import = "plugins.explorer" },
  { import = "plugins.vimtutor" },

  { "nvim-lua/plenary.nvim" },
  { "stevearc/oil.nvim",
    opts = {},
  },

  {
    "dmtrKovalenko/fff.nvim",
    build = function()
      require("fff.download").download_or_build_binary()
    end,
    opts = {},
    lazy = false,
    keys = {
      {
        "<leader>ff",
        function()
          require("fff").find_files()
        end,
        desc = "Find files",
      },
      {
        "<leader>fg",
        function()
          require("fff").live_grep()
        end,
        desc = "Live grep",
      },
      {
        "<leader>fz",
        function()
          require("fff").live_grep({ grep = { modes = { "fuzzy", "plain" } } })
        end,
        desc = "Fuzzy grep",
      },
      {
        "<leader>fw",
        function()
          require("fff").live_grep_under_cursor()
        end,
        mode = { "n", "x" },
        desc = "Grep word/selection",
      },
      {
        "<leader>fR",
        function()
          require("fff").scan_files()
        end,
        desc = "FFF rescan files",
      },
    },
  },

  {
    "folke/snacks.nvim",
    opts = {
      input = {},
    },
  },

  { "nickjvandyke/opencode.nvim",
    version = "*",
    dependencies = { "folke/snacks.nvim" },
    config = function()
      vim.g.opencode_opts = {
        server = {
          start = "/home/me/.opencode/bin/opencode serve --port 8765",
          port = 8765,
        },
      }

      vim.o.autoread = true

      -- Opencode keymaps with <leader>o prefix
      vim.keymap.set({ "n", "x" }, "<leader>oa", function()
        require("opencode").ask("@this: ", { submit = true })
      end, { desc = "Ask opencode" })

      vim.keymap.set({ "n", "x" }, "<leader>os", function()
        require("opencode").select()
      end, { desc = "Opencode select" })

      vim.keymap.set({ "n", "x" }, "<leader>ot", function()
        require("opencode").toggle()
      end, { desc = "Toggle opencode" })

      vim.keymap.set({ "n", "x" }, "<leader>oe", function()
        require("opencode").prompt("explain @this")
      end, { desc = "Explain code" })

      vim.keymap.set({ "n", "x" }, "<leader>of", function()
        require("opencode").prompt("fix @this")
      end, { desc = "Fix code" })

      vim.keymap.set({ "n", "x" }, "<leader>or", function()
        require("opencode").prompt("review @this")
      end, { desc = "Review code" })

      vim.keymap.set({ "n", "x" }, "<leader>oi", function()
        require("opencode").prompt("implement @this")
      end, { desc = "Implement code" })

      vim.keymap.set({ "n", "x" }, "<leader>od", function()
        require("opencode").prompt("document @this")
      end, { desc = "Document code" })
    end
  },

  { "ryanoasis/vim-devicons" },

  { "tpope/vim-commentary" },

  { "ellisonleao/gruvbox.nvim" },

  { "folke/persistence.nvim",
    event = "BufReadPre",
    config = function()
      require("persistence").setup()
      vim.keymap.set("n", "<leader>qs", function() require("persistence").load() end)
      vim.keymap.set("n", "<leader>qd", function() require("persistence").stop() end)
    end
  },

  { "saghen/blink.cmp",
    version = "1.*",
    event = "VimEnter",
    dependencies = {
      "L3MON4D3/LuaSnip",
    },
    opts = {
      keymap = {
        preset = "default",
        ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
        ["<Enter>"] = { "accept", "fallback" },
      },
      completion = { documentation = { auto_show = false } },
      sources = { default = { "lsp", "path", "snippets" } },
      fuzzy = { implementation = "lua" },
      signature = { enabled = true },
    }
  },

  { "ahmedkhalf/project.nvim",
    config = function()
      local project = require("project_nvim.project")
      project.find_lsp_root = function()
        local buf_ft = vim.api.nvim_get_option_value("filetype", { buf = 0 })
        local clients = vim.lsp.get_clients({ bufnr = 0 })
        if next(clients) == nil then
          return nil
        end

        for _, client in pairs(clients) do
          local filetypes = client.config.filetypes
          if filetypes and vim.tbl_contains(filetypes, buf_ft) then
            if not vim.tbl_contains(require("project_nvim.config").options.ignore_lsp, client.name) then
              return client.config.root_dir, client.name
            end
          end
        end

        return nil
      end

      require("project_nvim").setup({
        manual_mode = false,
        detection_methods = { "lsp", "pattern" },
        patterns = { ".git", "_darcs", ".hg", ".bzr", ".svn", "Makefile", "package.json", "go.mod" },
      })
      vim.keymap.set("n", "<leader>sp", "<cmd>lua require('snacks').picker.projects()<cr>")
    end
  },

  { "glepnir/dashboard-nvim",
    config = function()
      require("dashboard").setup({
        theme = "hyper",
        config = {
          header = {
            "",
            "   ⣀⣤⣴⬀⬀⬀   ",
            "  ⣶███████ ████████ ⣶   ",
            " ⣿███   ███████   ███  ",
            " ⣿███ ████████████ ███  ",
            " ⣿███ ████████████ ███  ",
            "  ⣶██████████████████ⶶ   ",
            "   ⠉████████████████▓   ",
            "    ⠒████████████████   ",
            "    ⠂            ⠂    ",
            "",
          },
          center = {
            { icon = " ", desc = "Find File          ", key = "SPC ff", action = "lua require('fff').find_files()" },
            { icon = " ", desc = "New File           ", key = "SPC f n", action = "ene" },
          },
          footer = { "nvim-config" }
        }
      })
    end
  },

  { "nvim-lualine/lualine.nvim",
    config = function()
      require("lualine").setup({
        options = {
          theme = "gruvbox",
        },
      })
    end
  },
}
