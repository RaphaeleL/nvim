local gh = function(x) return "https://github.com/" .. x end

vim.pack.add({

    -- 1_utils.lua
	{ src = gh("nvim-lua/plenary.nvim") },
	{ src = gh("terrortylor/nvim-comment") },
	{ src = gh("kdheepak/lazygit.nvim") },

    -- 2_ui.lua
	{ src = gh("nvim-treesitter/nvim-treesitter") },
	{ src = gh("lewis6991/gitsigns.nvim"), version = vim.version.range("*") },
	{ src = gh("j-hui/fidget.nvim") },

    -- 3_theme.lua
	{ src = gh("rebelot/kanagawa.nvim") },
	-- { src = gh("rose-pine/neovim") },

    -- 4_explorer.lua
	{ src = gh("stevearc/oil.nvim"), version = vim.version.range("*")  },
	{ src = gh("nvim-telescope/telescope.nvim"), version = vim.version.range("*")  },

    -- 5_completion.lua
	{ src = gh("saghen/blink.cmp"), version = vim.version.range("1.*") },

    -- 6_lsp.lua
	{ src = gh("neovim/nvim-lspconfig") },

}, {confirm = false})

