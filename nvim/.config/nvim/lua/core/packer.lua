-- Only required if you have packer configured as `opt`
vim.cmd [[packadd packer.nvim]]

return require('packer').startup(function(use)
	-- Packer can manage itself
	use 'wbthomason/packer.nvim'

	use {
		'nvim-telescope/telescope.nvim', tag = '0.1.8',
		requires = { {'nvim-lua/plenary.nvim'} }
	}

  -- COLORS
	use({ 'rose-pine/neovim', as = 'rose-pine' })
  use ({ 'projekt0n/github-nvim-theme' })
  use 'shaunsingh/nord.nvim'
  use 'loctvl842/monokai-pro.nvim'

	use {
		'nvim-treesitter/nvim-treesitter',
		run = ':TSUpdate'
	}

	use 'nvim-treesitter/playground'

	use 'theprimeagen/harpoon'

	use('mbbill/undotree')

	use('tpope/vim-fugitive')

	use {
		"numToStr/Comment.nvim",
		config = function()
			require("Comment").setup()
		end
	}

  use "folke/which-key.nvim"

  use {
  "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    requires = { 
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons", -- not strictly required, but recommended
      "MunifTanjim/nui.nvim",
      "3rd/image.nvim", -- Optional image support in preview window: See `# Preview Mode` for more information
    }
  }

  use {
    'kevinhwang91/nvim-ufo',
      requires = 'kevinhwang91/promise-async'
  }

  use "echasnovski/mini.icons"
  use 'nvim-tree/nvim-web-devicons'

  use {"akinsho/toggleterm.nvim", tag = '*'}

	--LSP
	use {'neovim/nvim-lspconfig'}
	use({'hrsh7th/nvim-cmp'})
	use({'hrsh7th/cmp-nvim-lsp'})

  -- Supermaven AI completion
  use {
    "supermaven-inc/supermaven-nvim",
    config = function()
      require("supermaven-nvim").setup({})
    end,
  }

  use 'hrsh7th/vim-vsnip'
  use 'hrsh7th/vim-vsnip-integ'

  use {
    "windwp/nvim-autopairs",
    config = function()
      require("nvim-autopairs").setup {}
    end
  }

  use {'stevearc/dressing.nvim'}

  use {
    'nvim-lualine/lualine.nvim',
    requires = { 'nvim-tree/nvim-web-devicons', opt = true }
  }

  use 'simrat39/inlay-hints.nvim'

  use {
    'christoomey/vim-tmux-navigator',
    config = function()
        -- Optional: Disable default keybindings if customizing
        vim.g.tmux_navigator_no_mappings = 1
    end
  }

  use {
    'echasnovski/mini.align',
    config = function()
      require('mini.align').setup()
    end
  }

  use({
    "Pocco81/auto-save.nvim",
    config = function()
      require("auto-save").setup {
        -- your config goes here
        -- or just leave it empty :)
      }
    end,
  })

  -- None-ls (maintained fork of null-ls) for diagnostics, formatting, and code actions
  use {
    "nvimtools/none-ls.nvim",
    requires = { "nvim-lua/plenary.nvim" }
  }

  -- Spell checking
  use {
    "davidmh/cspell.nvim",
    requires = { "nvimtools/none-ls.nvim" }
  }

  use "lukas-reineke/indent-blankline.nvim"

  use "norcalli/nvim-colorizer.lua"

  -- VSCode-style diff view
  use {
    "esmuellert/vscode-diff.nvim",
    requires = { "MunifTanjim/nui.nvim" }
  }

  -- Markdown
  use {
    "MeanderingProgrammer/render-markdown.nvim",
    requires = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    ft = "markdown"
  }

  use {
    "iamcco/markdown-preview.nvim",
    run = function() vim.fn["mkdp#util#install"]() end,
    ft = "markdown"
  }

  -- Avante (AI assistant like Cursor)
  use {
    "yetone/avante.nvim",
    branch = "main",
    run = "make",
    requires = {
      "nvim-treesitter/nvim-treesitter",
      "stevearc/dressing.nvim",
      "nvim-lua/plenary.nvim",
      "MunifTanjim/nui.nvim",
      "nvim-tree/nvim-web-devicons",
      "hrsh7th/nvim-cmp",
    },
  }
end)
