return {
	{
		"petertriho/nvim-scrollbar",
		dependencies = {
			"lewis6991/gitsigns.nvim",
		},
		opts = {
			scrollbar = {
				preset = "minimal",
				autohide = false,
			},

			providers = {
				cursor = true,
				diagnostic = true,
				search = true,
				gitsigns = true,
			},
		},
	},
}
