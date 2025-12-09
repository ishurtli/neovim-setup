return require("packer").startup(function(use)
  -- packer manages itself
  use "wbthomason/packer.nvim"

  -- Colorscheme
  use "artanikin/vim-synthwave84"

  -- LSP
  use "neovim/nvim-lspconfig"

  -- Autocompletion
  use "hrsh7th/nvim-cmp"
  use "hrsh7th/cmp-nvim-lsp"
  use "hrsh7th/cmp-buffer"
  use "L3MON4D3/LuaSnip"
  use "saadparwaiz1/cmp_luasnip"

  -- Treesitter (better syntax highlighting)
  use {
    "nvim-treesitter/nvim-treesitter",
    run = ":TSUpdate"
  }

  -- Telescope (fuzzy finder)
  use {
    "nvim-telescope/telescope.nvim",
    requires = { "nvim-lua/plenary.nvim" }
  }

  -- File tree
  use {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    requires = {
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
    }
  }

  -- Git
  use "tpope/vim-fugitive"

  -- Python formatting
  use "psf/black"
  use "fisadev/vim-isort"

  -- Better status line
  use "nvim-lualine/lualine.nvim"

  if packer_bootstrap then
    require("packer").sync()
  end
end)

