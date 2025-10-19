return require("lazy").setup({
	-- Theme
	{ 
		"folke/tokyonight.nvim", 
		lazy = false, 
		priority = 1000 
	},
	-- Treesitter
	{
		"nvim-treesitter/nvim-treesitter",
		build = ":TSUpdate",
		config = function()
			require("plugins.treesitter").setup()
		end,
	},
	-- Completion
	{
		"hrsh7th/nvim-cmp",
		dependencies = {
			"hrsh7th/cmp-nvim-lsp",
			"hrsh7th/cmp-buffer",
			"hrsh7th/cmp-path",
			"L3MON4D3/LuaSnip",
			"saadparwaiz1/cmp_luasnip",
			"rafamadriz/friendly-snippets",
		},
		config = function()
			require("plugins.cmp").setup()
		end,

	},
	-- LSP Management
	{
		"williamboman/mason.nvim",
		buid = ":MasonUpdate",
		config = function()
			require("plugins.mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = {
			"neovim/nvim-lspconfig"
		},
		config = function()
			require("plugins.lsp").setup()
		end,
	},
  -- Linters
  {
    "mfussenegger/nvim-lint",
    config = function()
      require("plugins.lint").setup()
    end
  },
  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = {
      "williamboman/mason.nvim"
    },
    config = function()
      require("mason").setup()
      require("mason-tool-installer").setup({
        ensure_installed = {
          "eslint_d",
          "ruff",
          "shellcheck",
          "markdownlint",
        },
      })
    end,
  },
	-- Autopairs
	{
		"windwp/nvim-autopairs",
		config = function()
			require("plugins.autopairs").setup()
		end,
	},
  -- Autotag
	{
		"windwp/nvim-ts-autotag"
	},
})
