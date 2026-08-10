vim.g.mapleader = " "

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { import = "plugins" },
  },
})

-- Zero-mouse workflow: disable mouse
vim.opt.mouse = ""

-- Clipboard
vim.opt.clipboard = "unnamedplus"
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.splitright = true
vim.opt.splitbelow = true
vim.opt.sidescrolloff = 8
-- Neovim does not expose a stable 'ligatures' option here; terminals/fonts handle ligatures.
-- Keep this config inert so the rest of the startup does not break on unsupported builds.
-- vim.g.disable_ligatures_in_insert_mode = true

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

vim.opt.smartindent = true
vim.opt.wrap = false
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undofile = false

vim.opt.hlsearch = false
vim.opt.incsearch = true
vim.opt.termguicolors = true
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.updatetime = 50
-- vim.opt.colorcolumn = "80"

-- Capital WASD movement layer
-- Lowercase w/a/s/d keep their normal Vim behavior.
-- Modes: normal, visual/select, and operator-pending.
vim.keymap.set({ "n", "x", "o" }, "W", "k", { desc = "WASD: move up" })
vim.keymap.set({ "n", "x", "o" }, "A", "h", { desc = "WASD: move left" })
vim.keymap.set({ "n", "x", "o" }, "S", "j", { desc = "WASD: move down" })
vim.keymap.set({ "n", "x", "o" }, "D", "l", { desc = "WASD: move right" })

-- Preserve displaced capital Vim commands.
-- These use non-recursive mappings, so the right-hand side calls the original command.
vim.keymap.set({ "n", "x", "o" }, "<leader>mW", "W", { desc = "Original W: next WORD" })
vim.keymap.set("n", "<leader>mA", "A", { desc = "Original A: append at end of line" })
vim.keymap.set("n", "<leader>mS", "S", { desc = "Original S: substitute line" })
vim.keymap.set("n", "<leader>mD", "D", { desc = "Original D: delete to end of line" })

vim.keymap.set("n", "<leader>pv", "<cmd>NvimTreeToggle<CR>")
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")
vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("x", "<leader>p", [["_dP]])
vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]])
vim.keymap.set("n", "<leader>Y", [["+Y]])
vim.keymap.set({ "n", "v" }, "<leader>d", "\"_d")
vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("n", "Q", "<nop>")

vim.keymap.set("n", "]q", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "[q", "<cmd>cprev<CR>zz")
vim.keymap.set("n", "]l", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "[l", "<cmd>lprev<CR>zz")

vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })
vim.keymap.set("n", "<leader>o", "<cmd>Oil<CR>")

vim.keymap.set("n", "<leader><leader>", function()
  vim.cmd("so")
end)

-- Window navigation with Ctrl+hjkl
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

-- Quick save/quit with leader
vim.keymap.set("n", "<leader>w", ":w<CR>")
vim.keymap.set("n", "<leader>q", ":q<CR>")

-- Java compile/run keymaps (terminal split workflow)
vim.keymap.set("n", "<leader>jc", "<cmd>split | term javac %<CR>", { silent = true })
vim.keymap.set("n", "<leader>jr", "<cmd>split | term java %:r<CR>", { silent = true })

-- Go test/build keymaps (terminal split workflow)
vim.keymap.set("n", "<leader>tt", "<cmd>split | term go test ./...<CR>", { silent = true })
vim.keymap.set("n", "<leader>tf", "<cmd>split | term go test -v .<CR>", { silent = true })
vim.keymap.set("n", "<leader>rr", "<cmd>split | term go run .<CR>", { silent = true })
vim.keymap.set("n", "<leader>bb", "<cmd>split | term go build .<CR>", { silent = true })
vim.keymap.set("n", "<leader>tc", "<cmd>split | term go test -cover .<CR>", { silent = true })

-- Optional: Toggle mouse on/off with F12
vim.keymap.set("n", "<F12>", function()
  if vim.o.mouse == "" then
    vim.o.mouse = "a"
    print("Mouse ON")
  else
    vim.o.mouse = ""
    print("Mouse OFF")
  end
end)

vim.cmd.colorscheme("gruvbox")
