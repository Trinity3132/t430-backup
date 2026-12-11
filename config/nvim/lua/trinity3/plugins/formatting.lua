-- ~/.config/nvim/lua/trinity3/plugins/formatting.lua

return {
	"stevearc/conform.nvim",
	event = { "BufReadPre", "BufNewFile" },

	config = function()
		local conform = require("conform")

		-- Global toggle variable
		vim.g.format_on_save_enabled = true

		-- Toggle formatting
		vim.keymap.set("n", "<leader>tf", function()
			vim.g.format_on_save_enabled = not vim.g.format_on_save_enabled

			vim.notify(
				"Formatting: " .. (vim.g.format_on_save_enabled and "On  " or "Off  "),
				vim.log.levels.INFO
			)

			-- Refresh lualine instantly
			pcall(function()
				require("lualine").refresh()
			end)
		end, { desc = "Toggle format on save" })

		-- Setup Conform
		conform.setup({
			format_on_save = function()
				if not vim.g.format_on_save_enabled then
					return nil
				end
				return {
					lsp_fallback = true,
					async = false,
					timeout_ms = 1000,
				}
			end,

			formatters_by_ft = {
				lua = { "stylua" },
				python = { "black" },
				c = { "clang-format" },
				go = { "gopls" },

				javascript = { "biome" },
				typescript = { "biome" },

				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },

				html = { "prettier" },
				css = { "prettier" },
				rust = { "rust_analyzer" },
			},
		})
	end,
}
