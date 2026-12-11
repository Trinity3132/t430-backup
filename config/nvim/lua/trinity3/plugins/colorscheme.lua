return {
	{
		"catppuccin/nvim",
		lazy = false,
		name = "catppuccin",
		priority = 1000,
		config = function()
		--	vim.cmd.colorscheme("catppuccin-mocha")
		end,
	},

	-- NOTE: Rose pine
	{
		"rose-pine/neovim",
		name = "rose-pine",
		config = function()
			require("rose-pine").setup({
				variant = "moon",
				dark_variant = "moon",
				dim_inactive_windows = true,
				styles = {
					bold = true,
					italic = true,
					transparency = false,
				},
				highlight_groups = {
					ColorColumn = { bg = "#1C1C21" },
					Normal = { bg = "none" },
					Pmenu = { bg = "", fg = "#e0def4" },
					PmenuSel = { bg = "#4a465d", fg = "#f8f5f2" },
					PmenuSbar = { bg = "#191724" },
					PmenuThumb = { bg = "#9ccfd8" },
				},
				enable = {
					terminal = true,
					legacy_highlights = false,
					migrations = true,
				},
			})
			-- vim.cmd("colorscheme rose-pine")
		end,
	},

	-- NOTE: Gruvbox
	{
		"ellisonleao/gruvbox.nvim",
		config = function()
			require("gruvbox").setup({
				terminal_colors = true,
				undercurl = true,
				underline = true,
				bold = true,
				italic = {
					strings = false,
					emphasis = false,
					comments = false,
					folds = false,
					operators = false,
				},
				inverse = true,
				contrast = "",
				overrides = {
					Pmenu = { bg = "" },
				},
			})
			-- vim.cmd("colorscheme gruvbox")
		end,
	},

	-- NOTE: Kanagawa
	{
		"rebelot/kanagawa.nvim",
		config = function()
			require("kanagawa").setup({
				commentStyle = { italic = true },
				statementStyle = { bold = true },
				transparent = false,
				terminalColors = true,
				theme = "wave",
			})
			-- vim.cmd("colorscheme kanagawa")
		end,
	},

	-- NOTE: Solarized Osaka
	{
		"craftzdog/solarized-osaka.nvim",
		lazy = false,
		config = function()
			require("solarized-osaka").setup({
				transparent = true,
				terminal_colors = true,
				styles = {
					comments = { italic = true },
					keywords = { italic = false },
					sidebars = "dark",
					floats = "dark",
				},
			})
			-- vim.cmd("colorscheme solarized-osaka")
		end,
	},

	-- NOTE: TokyoNight
	{
		"folke/tokyonight.nvim",
		name = "folkeTokyonight",
		config = function()
			require("tokyonight").setup({
				style = "night",
				transparent = false,
				styles = {
					comments = { italic = false },
					keywords = { italic = false },
				},
			})
			-- vim.cmd("colorscheme tokyonight")
		end,
	},
	-- 🧊 Nord – Deeper Polar Night
	{
		"gbprod/nord.nvim",
		lazy = false,
		priority = 1000,
		config = function()
			require("nord").setup({
				transparent = false,
				terminal_colors = true,
				borders = true,

				styles = {
					comments = { italic = true },
					keywords = {},
					functions = {},
					variables = {},
				},

				-- Force deeper, muted Polar Night shades
				on_highlights = function(hl, c)
					local bg0 = "#2e3440" -- darkest background
					local bg1 = "#3b4252" -- window / float background
					local bg2 = "#434c5e" -- selection / visual
					local fg0 = "#d8dee9" -- main foreground
					local gray = "#4c566a" -- dimmed text / line numbers

					-- Core
					hl.Normal = { fg = fg0, bg = bg0 }
					hl.NormalNC = { fg = fg0, bg = bg0 }
					hl.EndOfBuffer = { fg = bg0 }

					-- UI
					hl.CursorLine = { bg = bg1 }
					hl.Visual = { bg = bg2 }
					hl.LineNr = { fg = gray }
					hl.CursorLineNr = { fg = "#88c0d0", bold = true }

					-- Floating windows
					hl.NormalFloat = { fg = fg0, bg = bg1 }
					hl.FloatBorder = { fg = gray, bg = bg1 }

					-- Completion menu
					hl.Pmenu = { fg = fg0, bg = bg1 }
					hl.PmenuSel = { fg = fg0, bg = bg2 }
					hl.PmenuSbar = { bg = bg1 }
					hl.PmenuThumb = { bg = gray }

					-- Splits
					hl.WinSeparator = { fg = "#2e3440" }

					-- Statusline
					hl.StatusLine = { fg = fg0, bg = bg1 }
					hl.StatusLineNC = { fg = "#6b7089", bg = bg0 }

					-- Vert splits / signs
					hl.SignColumn = { bg = bg0 }
					hl.CursorColumn = { bg = bg1 }
				end,
			})

			-- Enable when ready
			-- vim.cmd("colorscheme nord")
		end,
	},
}
