return {
	"linux-cultist/venv-selector.nvim",
	dependencies = {
		"neovim/nvim-lspconfig",
		"mfussenegger/nvim-dap",
		"nvim-telescope/telescope.nvim",
	},
	lazy = false,
	opts = {
		settings = {
			options = {
				notify_user_on_venv_activation = true,
			},
		},
	},
	keys = {
		{ "<leader>vs", "<cmd>VenvSelect<cr>", desc = "Select Python Venv" },
	},
}
