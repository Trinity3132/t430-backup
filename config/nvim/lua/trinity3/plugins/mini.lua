return {
	-- Mini Nvim
	{ "echasnovski/mini.nvim", version = false },

	-- File explorer

	{
		"echasnovski/mini.files",
		config = function()
			local MiniFiles = require("mini.files")
			MiniFiles.setup({
				mappings = {
					go_in = "<CR>",
					go_in_plus = "L",
					go_out = "-",
					go_out_plus = "H",
				},
			})
			vim.keymap.set("n", "<leader>ee", "<cmd>lua MiniFiles.open()<CR>", { desc = "Toggle mini file explorer" })
			vim.keymap.set("n", "<leader>ef", function()
				MiniFiles.open(vim.api.nvim_buf_get_name(0), false)
				MiniFiles.reveal_cwd()
			end, { desc = "Toggle into currently opened file" })
		end,
	},

	-- Surround

	{
		"echasnovski/mini.surround",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			highlight_duration = 8000,
			mappings = {
				add = "sa",
				delete = "ds",
				find = "sf",
				find_left = "sF",
				highlight = "sh",
				replace = "sr",
				update_n_lines = "sn",
				suffix_last = "l",
				suffix_next = "n",
			},
			n_lines = 20,
			respect_selection_type = false,
			search_method = "cover",
			silent = false,
		},
	},

	-- Get rid of whitespace
	{
		"echasnovski/mini.trailspace",
		event = { "BufReadPost", "BufNewFile" },
		config = function()
			local miniTrailspace = require("mini.trailspace")
			miniTrailspace.setup({ only_in_normal_buffers = true })

			vim.keymap.set("n", "<leader>cw", function()
				miniTrailspace.trim()
			end, { desc = "Erase Whitespace" })

			vim.api.nvim_create_autocmd("CursorMoved", {
				pattern = "*",
				callback = function()
					require("mini.trailspace").unhighlight()
				end,
			})
		end,
	},

	-- Split & join
	{
		"echasnovski/mini.splitjoin",
		config = function()
			local miniSplitJoin = require("mini.splitjoin")
			miniSplitJoin.setup({ mappings = { toggle = "" } })
			vim.keymap.set({ "n", "x" }, "sj", function()
				miniSplitJoin.join()
			end, { desc = "Join arguments" })
			vim.keymap.set({ "n", "x" }, "sk", function()
				miniSplitJoin.split()
			end, { desc = "Split arguments" })
		end,
	},

	{
		"echasnovski/mini.indentscope",
		version = false,
		event = { "BufReadPre", "BufNewFile" },
		config = function()
			require("mini.indentscope").setup({
				symbol = "│",
				options = { try_as_border = true },
			})

			-- Tokyonight-friendly subtle color
			vim.api.nvim_set_hl(0, "MiniIndentscopeSymbol", { fg = "#565f89" })
			vim.api.nvim_set_hl(0, "MiniIndentscopePrefix", { fg = "#565f89" })

			-- Disable by default on startup (for real file buffers)
			vim.api.nvim_create_autocmd("FileType", {
				pattern = { "help", "dashboard", "lazy", "mason", "notify", "Trouble", "NvimTree" },
				callback = function(ev)
					vim.b[ev.buf].miniindentscope_disable = true
				end,
			})

			-- Keep disabled in some special buffers
			vim.api.nvim_create_autocmd("FileType", {
				pattern = { "help", "dashboard", "lazy", "mason", "notify", "Trouble", "NvimTree" },
				callback = function()
					vim.b.miniindentscope_disable = true
				end,
			})

			-- Disable by default in all buffers
			vim.api.nvim_create_autocmd({ "BufEnter", "FileType" }, {
				callback = function(ev)
					vim.b[ev.buf].miniindentscope_disable = true
				end,
			})

			-- Toggle <leader>is
			vim.keymap.set("n", "<leader>is", function()
				local disabled = vim.b.miniindentscope_disable
				vim.b.miniindentscope_disable = not disabled

				vim.notify("Indent scope " .. (disabled and "ON" or "OFF"), vim.log.levels.INFO)
			end, { desc = "Toggle indent scope" })
		end,
	},
}
