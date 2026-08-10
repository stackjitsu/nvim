return {
  "nvim-treesitter/nvim-treesitter",
  lazy = false,
  build = ":TSUpdate",
  config = function()
    require("nvim-treesitter").setup()

    vim.schedule(function()
      require("nvim-treesitter").install({
        "c", "cpp", "go", "java", "lua", "odin", "rust", "toml", "vim", "vimdoc", "html", "json", "yaml",
      })
    end)

    vim.api.nvim_create_autocmd("FileType", {
      callback = function(args)
        local ok, _ = pcall(vim.treesitter.start, args.buf)
        if ok then
          vim.bo[args.buf].syntax = ""
        end
      end,
    })
  end,
}
