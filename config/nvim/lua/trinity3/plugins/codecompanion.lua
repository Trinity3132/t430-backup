return {
	{
		"olimorris/codecompanion.nvim",
		version = "^20.0.1",

		opts = {
			interactions = {
				chat = {
					adapter = {
						name = "ollama",
						model = "mimo-v2.6:9b",
					},
				},

				inline = {
					adapter = {
						name = "ollama",
						model = "mimo-v2.6:9b",
					},
				},
			},

			display = {
				chat = {
					window = {
						layout = "horizontal",
						position = "bottom",
						height = 0.33,
						border = "single",
					},
				},
			},
		},

		config = function(_, opts)
			require("codecompanion").setup(opts)

			-- AI Chat
			vim.keymap.set("n", "<leader>ac", "<cmd>CodeCompanionChat<CR>", { desc = "AI Chat" })

			-- Inline AI
			vim.keymap.set({ "n", "v" }, "<leader>ai", "<cmd>CodeCompanion<CR>", { desc = "AI Inline Assistant" })

			-- AI Actions
			vim.keymap.set("n", "<leader>aa", "<cmd>CodeCompanionActions<CR>", { desc = "AI Actions" })
		end,
	},
}
