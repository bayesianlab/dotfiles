vim.g.mapleader = ","
vim.g.maplocalleader = "\\"
vim.opt.timeoutlen = 300
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.expandtab = true
vim.opt.softtabstop = 2

-- =============================================
-- Bootstrap lazy.nvim
-- =============================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
	print("Downloading lazy.nvim...")
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable", -- latest stable version
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
end

vim.opt.rtp:prepend(lazypath) -- runtimepath

-- =============================================
-- Setup lazy.nvim + plugins
-- =============================================
require("lazy").setup({
	spec = {
		-- Your plugins go here
		{
			"nvim-tree/nvim-tree.lua",
			dependencies = { "nvim-tree/nvim-web-devicons" },
			config = true, -- equivalent to calling require("nvim-tree").setup()
		},
		{ "stevearc/oil.nvim", opts = {
      keymaps = {
        ['q'] = "actions.close",
      }
    }, dependencies = { "nvim-tree/nvim-web-devicons" } },

		{
			"folke/flash.nvim",
			event = "VeryLazy",
			opts = { modes = { search = { enabled = true } } },
			keys = {
				{
					"<leader>s",
					mode = { "n", "x", "o" },
					function()
						require("flash").jump()
					end,
					desc = "Flash",
				},
			},
		},

		{
			"stevearc/conform.nvim",
			opts = {
				formatters_by_ft = {
					lua = { "stylua" },
					c = { "clang-format" },
					cpp = { "clang-format" },
				},
			},
			keys = {
				{
					"<F5>",
					function()
						require("conform").format({ async = true, lsp_fallback = true })
					end,
					mode = "n",
					desc = "Format buffer",
				},
			},
		},
		formatters = {
			stylua = {
				prepend_args = { "--indent-type", "Spaces", "indent-width", "2" },
			},
		},

		{ "williamboman/mason.nvim", opts = {} },
		{
			"windwp/nvim-autopairs",
			event = "InsertEnter",
			config = function()
				local npairs = require("nvim-autopairs")
				npairs.setup({
					map_bs = true,
					map_cr = true,
				})
			end,
		},
	},

	-- Optional: lazy.nvim settings
	install = { colorscheme = { "habamax" } }, -- fallback colorscheme
	checker = { enabled = true }, -- auto check for updates
})

vim.opt.number = true
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
