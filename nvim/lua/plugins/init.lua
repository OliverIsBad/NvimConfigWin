require("lazy").setup({
  { "rose-pine/neovim", config = function() require("plugins.theme") end },
  { "nvim-treesitter/nvim-treesitter", build=":TSUpdate", config = function() require("plugins.treesitter") end },
  { "nvim-telescope/telescope.nvim", dependencies = {"nvim-lua/plenary.nvim"}, config = function() require("plugins.telescope") end },
  { "neovim/nvim-lspconfig", config = function() require("plugins.lsp") end },
  { "hrsh7th/nvim-cmp", config = function() require("plugins.cmp") end },
  { "hrsh7th/cmp-nvim-lsp" },
  { "L3MON4D3/LuaSnip" },
  {
    "windwp/nvim-autopairs",
    config = function()
      require("nvim-autopairs").setup{}
    end,
  },

  { 
  "nvim-tree/nvim-tree.lua", 
  dependencies = {"nvim-tree/nvim-web-devicons"}, 
  config = function() require("plugins.nvimtree") end 
  },

  {
  "goolord/alpha-nvim",
  config = function() require("plugins.alpha") end
  },

--[[  {
 "akinsho/bufferline.nvim",
  dependencies = "nvim-tree/nvim-web-devicons",
  config = function() require("plugins.bufferline") end
 }, ]]

 {
  "folke/which-key.nvim",
  config = function()
    require("which-key").setup {}
  end
 },




})
