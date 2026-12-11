return {
	-- Neo-tree (your existing config)
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons",
		},
		cmd = "Neotree",
		keys = {
			{ "<leader>/", ":Neotree toggle filesystem left<CR>", desc = "Toggle Neo-tree" },
		},
	},

}
