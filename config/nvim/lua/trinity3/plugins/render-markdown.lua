return {
	"MeanderingProgrammer/render-markdown.nvim",
	enabled = true,
	ft = { "markdown", "rmd", "org", "norg" }, -- lazy load only when needed
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	opts = {
		heading = {
			sign = false,
			icons = { "󰎤 ", "󰎧 ", "󰎪 ", "󰎭 ", "󰎱 ", "󰎳 " },
		},

		code = {
			sign = false,
			width = "block",
			right_pad = 1,
		},

		bullet = {
			enabled = true,
		},

		checkbox = {
			enabled = true,
			position = nil, -- ✅ FIX (must be nil)
			unchecked = {
				icon = "   󰄱 ",
				highlight = "RenderMarkdownUnchecked",
				scope_highlight = nil,
			},
			checked = {
				icon = "   󰱒 ",
				highlight = "RenderMarkdownChecked",
				scope_highlight = nil,
			},
		},

		latex = {
			enabled = false, -- ✅ removes latex warnings
		},
	},
}
