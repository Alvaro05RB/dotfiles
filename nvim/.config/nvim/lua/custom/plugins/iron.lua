return {
	"Vigemus/iron.nvim",
	config = function()
		local iron = require("iron.core")

		iron.setup({
			config = {
				scratch_repl = true,
				repl_definition = {
					python = {
						command = { "ipython" },
						format = require("iron.fts.common").bracketed_paste_python,
					},
				},
				repl_open_cmd = require("iron.view").split.vertical.botright("40%"),
			},
			keymaps = {
				send_motion = "<space>sc",
				visual_send = "<space>sc",
				send_line = "<space>sl",
			},
			ignore_blank_lines = true,
		})

		vim.keymap.set("n", "<leader>ro", "<cmd>IronRepl<cr>", { desc = "REPL Open" })
		vim.keymap.set("n", "<leader>rr", "<cmd>IronRestart<cr>", { desc = "REPL Restart" })
		vim.keymap.set("n", "<leader>rh", "<cmd>IronHide<cr>", { desc = "REPL Hide" })
	end,
}
