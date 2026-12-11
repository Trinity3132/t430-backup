return {
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			enabled = false, -- ⬅ start disabled
			indent = {
				char = "│",
			},
			scope = {
				enabled = true, -- highlight current scope
			},
			exclude = {
				filetypes = {
					"help",
					"dashboard",
					"lazy",
					"mason",
					"notify",
					"Trouble",
					"NvimTree",
				},
				buftypes = { "terminal", "nofile" },
			},
		},
		config = function(_, opts)
			require("ibl").setup(opts)

			-- Tokyonight-friendly colors
			vim.api.nvim_set_hl(0, "IblIndent", { fg = "#3b4261" })
			vim.api.nvim_set_hl(0, "IblScope", { fg = "#565f89" })

			-- Track state
			vim.g.ibl_enabled = false

			-- Toggle: <leader>ib
			vim.keymap.set("n", "<leader>ib", function()
				vim.g.ibl_enabled = not vim.g.ibl_enabled
				require("ibl").setup_buffer(0, {
					enabled = vim.g.ibl_enabled,
				})

				vim.notify("Indent guides " .. (vim.g.ibl_enabled and "ON" or "OFF"), vim.log.levels.INFO)
			end, { desc = "Toggle indent-blankline" })
		end,
	},
}
