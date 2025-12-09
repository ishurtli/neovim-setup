-- ============================
-- BASIC OPTIONS
-- ============================
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true
vim.opt.hlsearch = true

vim.opt.clipboard = "unnamedplus"
vim.opt.termguicolors = true
vim.g.mapleader = " "

-- ============================
-- BOOTSTRAP PACKER
-- ============================
local ensure_packer = function()
  local fn = vim.fn
  local install_path = fn.stdpath("data").."/site/pack/packer/start/packer.nvim"
  if fn.empty(fn.glob(install_path)) > 0 then
    fn.system({"git", "clone", "--depth", "1", 
      "https://github.com/wbthomason/packer.nvim", install_path})
    vim.cmd("packadd packer.nvim")
    return true
  end
  return false
end

local packer_bootstrap = ensure_packer()

-- ============================
-- PLUGINS
-- ============================
require("packer").startup(function(use)
  use "wbthomason/packer.nvim"

  -- Colorscheme
  use "artanikin/vim-synthwave84"

  -- Treesitter for syntax highlighting
  use { "nvim-treesitter/nvim-treesitter", run=":TSUpdate" }

  -- LSP & Autocomplete
  use "neovim/nvim-lspconfig"
  use "hrsh7th/nvim-cmp"
  use "hrsh7th/cmp-nvim-lsp"
  use "hrsh7th/cmp-buffer"
  use "L3MON4D3/LuaSnip"
  use "saadparwaiz1/cmp_luasnip"

  -- Telescope (fuzzy finder)
  use { "nvim-telescope/telescope.nvim", requires = { "nvim-lua/plenary.nvim" } }

  -- Neo-tree (file explorer)
  use {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    requires = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
    }
  }

  -- Git integration
  use "tpope/vim-fugitive"

  -- Python formatting
  use "psf/black"
  use "fisadev/vim-isort"

  -- Statusline
  use "nvim-lualine/lualine.nvim"

  if packer_bootstrap then
    require("packer").sync()
  end
end)

-- ============================
-- COLORS
-- ============================
vim.cmd("colorscheme synthwave84")

-- ============================
-- LSP CONFIG (Python: Pyright)
-- ============================
-- Ensure pyright installed: npm install -g pyright
vim.api.nvim_create_autocmd({"BufReadPost", "BufNewFile"}, {
  pattern = "*.py",
  callback = function()
    local lsp = vim.lsp
    -- Start Pyright LSP server
    lsp.start({
      name = "pyright",
      cmd = { "pyright-langserver", "--stdio" },
      root_dir = vim.fs.dirname(vim.fs.find({ "pyproject.toml", "setup.py", ".git" }, { upward = true })[1] or vim.loop.cwd()),
      on_attach = function(client, bufnr)
        local opts = { noremap=true, silent=true, buffer=bufnr }
        vim.keymap.set("n", "gd", lsp.buf.definition, opts)
        vim.keymap.set("n", "gr", lsp.buf.references, opts)
        vim.keymap.set("n", "K", lsp.buf.hover, opts)
        vim.keymap.set("n", "<leader>rn", lsp.buf.rename, opts)
        vim.keymap.set("n", "<leader>f", lsp.buf.format, opts)
      end
    })
  end
})

-- ============================
-- AUTOFORMAT ON SAVE
-- ============================
vim.api.nvim_create_autocmd("BufWritePre", {
  pattern = "*.py",
  callback = function()
    vim.cmd("silent! Isort")
    vim.cmd("silent! Black")
  end
})

-- ============================
-- AUTOCOMPLETE CONFIG (nvim-cmp)
-- ============================
local cmp = require("cmp")
cmp.setup({
  snippet = {
    expand = function(args) require("luasnip").lsp_expand(args.body) end,
  },
  mapping = cmp.mapping.preset.insert({
    ["<CR>"] = cmp.mapping.confirm({ select = true }),
  }),
  sources = {
    { name = "nvim_lsp" },
    { name = "buffer" },
  }
})

-- ============================
-- KEYMAPS
-- ============================

-- Telescope
vim.keymap.set("n", "<C-p>", "<cmd>Telescope find_files<CR>")
vim.keymap.set("n", "<leader>b", "<cmd>Telescope buffers<CR>")

-- Neo-tree
vim.keymap.set("n", "<C-n>", "<cmd>Neotree toggle<CR>")

-- Save / Quit
vim.keymap.set("n", "<leader>w", ":w<CR>")
vim.keymap.set("n", "<leader>q", ":q<CR>")

-- Move splits
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

-- Yank to system clipboard
vim.keymap.set("n", "<leader>y", '"+y', { noremap = true, silent = true }) -- normal mode
vim.keymap.set("v", "<leader>y", '"+y', { noremap = true, silent = true }) -- visual mode
vim.keymap.set("n", "<leader>Y", '"+Y', { noremap = true, silent = true }) -- entire line

-- Paste from system clipboard
vim.keymap.set("n", "<leader>p", '"+p', { noremap = true, silent = true }) -- normal mode after cursor
vim.keymap.set("n", "<leader>P", '"+P', { noremap = true, silent = true }) -- normal mode before cursor
vim.keymap.set("v", "<leader>p", '"+p', { noremap = true, silent = true }) -- visual mode replaces selection

