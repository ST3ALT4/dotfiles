vim.pack.add({
	-- Editor & Navigation
	{ src = "https://github.com/tpope/vim-sleuth" },
	{ src = "https://github.com/stevearc/oil.nvim.git" },
	{ src = "https://github.com/refractalize/oil-git-status.nvim" },
	{ src = "https://github.com/sindrets/diffview.nvim" },
	{ src = "https://github.com/lewis6991/gitsigns.nvim" },
	{ src = "https://github.com/heilgar/bookmarks.nvim" },
	{ src = "https://github.com/kkharji/sqlite.lua" },

	-- UI
	{ src = "https://github.com/rcarriga/nvim-notify" },
	{ src = "https://github.com/MunifTanjim/nui.nvim" },
	{ src = "https://github.com/folke/noice.nvim" },
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://github.com/akinsho/nvim-bufferline.lua" },
	{ src = "https://github.com/nvim-tree/nvim-web-devicons" },
	{ src = "https://github.com/folke/which-key.nvim" },

	-- Treesitter
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },

	-- LSP, Mason & Formatting
	{ src = "https://github.com/mason-org/mason.nvim.git" },
	{ src = "https://github.com/mason-org/mason-lspconfig.nvim.git" },
	{ src = "https://github.com/neovim/nvim-lspconfig.git" },
	{ src = "https://github.com/stevearc/conform.nvim" },

	-- Completion
	{ src = "https://github.com/Saghen/blink.cmp", version = "v1.6.0" },

	-- Telescope
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/nvim-telescope/telescope.nvim" },

	-- AI / Wisp
	{ src = "file://" .. vim.env.HOME .. "/projects/wisp.nvim" },
})

require("plugins.ui")
require("plugins.treesitter")
require("plugins.lsp")
require("plugins.completion")
require("plugins.telescope")
require("plugins.editor")
require("plugins.wisp")
require("plugins.crix")
