return {
	"rmagatti/auto-session",
	lazy = false,

	config = function()
		vim.o.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

		local auto_session = require("auto-session")

		auto_session.setup({
			auto_restore = false,
			auto_save = false,
			cwd_change_handling = true,

			suppressed_dirs = {
				"~/",
				"~/Downloads",
				"~/Documents",
				"~/Desktop/",
				"~/Videos",
			},

			allowed_dirs = {
				"~/.config/*",
				"~/.local/*",
				"~/workSpace/*",
				"~/workSpace/",
				"~/testSpace/",
				"~/testSpace/*",
			},
		})

		-- Save session
		vim.keymap.set("n", "<leader>ss", function()
			auto_session.save_session()
		end, { desc = "Save session" })

		-- Search sessions
		vim.keymap.set("n", "<leader>as", "<cmd>AutoSession search<CR>", {
			desc = "Search sessions",
		})

		-- Restore session
		vim.keymap.set("n", "<leader>rs", function()
			auto_session.RestoreSession()
		end, { desc = "Restore session" })
	end,
}
