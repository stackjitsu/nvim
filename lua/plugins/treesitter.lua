return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").setup({
      ensure_installed = { "go", "java", "lua", "rust", "toml", "vim", "vimdoc", "html", "json", "yaml" },
      highlight = { enable = true },
      indent = { enable = true },
    })
  end,
}
