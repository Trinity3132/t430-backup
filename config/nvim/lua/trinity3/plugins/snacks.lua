return {
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			-- Explicitly disable image support
			-- image = {
			-- 	enabled = false,
			-- },

			styles = {
				input = {
					keys = {
						n_esc = { "<C-c>", { "cmp_close", "cancel" }, mode = "n", expr = true },
						i_esc = { "<C-c>", { "cmp_close", "stopinsert" }, mode = "i", expr = true },
					},
				},
			},

			input = {
				enabled = true,
			},

			quickfile = {
				enabled = true,
				exclude = { "latex" },
			},

			picker = {
				enabled = true,

				matchers = {
					frecency = true,
					cwd_bonus = false,
				},

				formatters = {
					file = {
						filename_first = false,
						filename_only = false,
						icon_width = 2,
					},
				},

				layout = {
					preset = "telescope",
					cycle = false,
				},

				-- 🚫 NO PREVIEW WINDOWS AT ALL
				layouts = {
					select = {
						preview = false,
						layout = {
							backdrop = false,
							width = 0.6,
							min_width = 80,
							height = 0.4,
							min_height = 10,
							box = "vertical",
							border = "rounded",
							title = "{title}",
							title_pos = "center",
							{ win = "input", height = 1, border = "bottom" },
							{ win = "list", border = "none" },
						},
					},

					telescope = {
						reverse = true,
						layout = {
							box = "vertical",
							backdrop = false,
							width = 0.8,
							height = 0.6,
							border = "rounded",
							{ win = "input", height = 1, border = "bottom" },
							{ win = "list", border = "none" },
						},
					},

					ivy = {
						layout = {
							box = "vertical",
							backdrop = false,
							width = 0,
							height = 0.4,
							position = "bottom",
							border = "top",
							title = " {title} {live} {flags}",
							title_pos = "left",
							{ win = "input", height = 1, border = "bottom" },
							{ win = "list", border = "none" },
						},
					},
				},
			},

			dashboard = {
				enabled = true,

				preset = {
					keys = {
						{
							icon = " ",
							key = "f",
							desc = "Find File",
							action = ":lua Snacks.dashboard.pick('files')",
						},
						{ icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
						{
							icon = " ",
							key = "g",
							desc = "Find Text",
							action = ":lua Snacks.dashboard.pick('live_grep')",
						},
						{
							icon = " ",
							key = "r",
							desc = "Recent Files",
							action = ":lua Snacks.dashboard.pick('oldfiles')",
						},
						{
							icon = " ",
							key = "c",
							desc = "Config",
							action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})",
						},
						{ icon = " ", key = "s", desc = "Restore Session", action = ":AutoSession restore" },
						{ icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy" },
						{ icon = " ", key = "q", desc = "Quit", action = ":qa" },
					},
				},

				sections = {
					{ section = "header" },
					{ section = "keys", gap = 1, padding = 1 },
					{ section = "startup" },
				},
			},
		},

		keys = {
			{
				"<leader>lg",
				function()
					require("snacks").lazygit()
				end,
				desc = "Lazygit",
			},
			{
				"<leader>gl",
				function()
					require("snacks").lazygit.log()
				end,
				desc = "Lazygit Logs",
			},
			{
				"<leader>rf",
				function()
					require("snacks").rename.rename_file()
				end,
				desc = "Rename File",
			},
			{
				"<leader>bd",
				function()
					require("snacks").bufdelete()
				end,
				desc = "Delete Buffer",
			},

			{
				"<leader>sp",
				function()
					require("snacks").picker.files()
				end,
				desc = "Find Files",
			},

			{
				"<leader>fb",
				function()
					require("snacks").picker.buffers()
				end,
				desc = "Find Buffers",
			},

			{
				"<leader>sd",
				function()
					local dirs = {
						"~/.local/src/suckless/",
						"~/.local/bin/scripts/",
						"~/.config/",
						"~/workSpace/",
						"~/testSpace/",
						"~",
					}
					vim.ui.select(dirs, {
						prompt = "Search in directory:",
					}, function(choice)
						if not choice then
							return
						end
						require("snacks").picker.files({ cwd = vim.fn.expand(choice) })
					end)
				end,
				desc = "Find Files (Pick Folder)",
			},

			{
				"<leader>wp",
				function()
					require("snacks").picker.grep_word()
				end,
				desc = "Search Word / Selection",
				mode = { "n", "x" },
			},

			{
				"<leader>km",
				function()
					require("snacks").picker.keymaps({ layout = "ivy" })
				end,
				desc = "Keymaps",
			},

			{
				"<leader>gb",
				function()
					require("snacks").picker.git_branches({ layout = "select" })
				end,
				desc = "Git Branches",
			},

			{
				"<leader>th",
				function()
					require("snacks").picker.colorschemes({ layout = "ivy" })
				end,
				desc = "Themes",
			},
			{
				"<leader>vh",
				function()
					require("snacks").picker.help()
				end,
				desc = "Help",
			},
		},
	},

	{
		"folke/todo-comments.nvim",
		event = { "BufReadPre", "BufNewFile" },
		optional = true,
		keys = {
			{
				"<leader>td",
				function()
					require("snacks").picker.todo_comments()
				end,
				desc = "Todo",
			},
			{
				"<leader>ct",
				function()
					require("snacks").picker.todo_comments({ keywords = { "TODO", "FIX", "FIXME" } })
				end,
				desc = "Todo / Fix / Fixme",
			},
		},
	},
}
