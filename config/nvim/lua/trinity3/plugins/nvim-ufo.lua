return {
	-- Setup Folding with nvim-ufo
	{
		"kevinhwang91/nvim-ufo",
		dependencies = {
			"kevinhwang91/promise-async",
		},
		event = "VeryLazy",
		config = function()
			local ufo = require("ufo")

			ufo.setup({
				-- Use Tree-sitter folding, with indentation as fallback
				provider_selector = function()
					return { "treesitter", "indent" }
				end,

				-- Disable highlight timeout after opening
				open_fold_hl_timeout = 0,
			})

			-- Folding options
			vim.o.foldenable = true
			vim.o.foldcolumn = "0"
			vim.o.foldlevel = 99
			vim.o.foldlevelstart = 99
			vim.o.foldmethod = "manual"

			-- Folding keymaps
			vim.keymap.set("n", "zR", ufo.openAllFolds, {
				desc = "Open all folds",
			})

			vim.keymap.set("n", "zM", ufo.closeAllFolds, {
				desc = "Close all folds",
			})

			vim.keymap.set("n", "zp", ufo.peekFoldedLinesUnderCursor, {
				desc = "Peek folded code",
			})
		end,
	},
}

-- return {
--     -- Setup Folding with nvim-ufo
--     {
--         "kevinhwang91/nvim-ufo",
--         dependencies = {
--             "kevinhwang91/promise-async",
--         },
--         config = function()
--             require("ufo").setup({
--                 -- treesitter not required
--                 -- ufo uses the same query files for folding (queries/<lang>/folds.scm)
--                 -- performance and stability are better than `foldmethod=nvim_treesitter#foldexpr()`-
--                 provider_selector = function(_, _, _)
--                     return { "treesitter", "indent" }
--                 end,
--                 open_fold_hl_timeout = 0, -- Disable highlight timeout after opening
--             })

--             vim.o.foldenable = true
--             vim.o.foldcolumn = '0' -- '0' is not bad
--             vim.o.foldlevel = 99 -- Using ufo provider need a large value, feel free to decrease the value
--             vim.o.foldlevelstart = 99

--             -- za to fold at cursor location is already enabled
--             vim.keymap.set('n', 'zR', require('ufo').openAllFolds)
--             vim.keymap.set('n', 'zM', require('ufo').closeAllFolds)
--         end,
--     }
-- }
