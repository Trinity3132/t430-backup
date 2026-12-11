-- ================================================================================================
-- TITLE : lualine.nvim
-- LINKS :
--   > github : https://github.com/nvim-lualine/lualine.nvim
-- ABOUT : A blazing fast and easy to configure Neovim statusline written in Lua.
-- ================================================================================================

return {
	"nvim-lualine/lualine.nvim",

	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},

	config = function()
		local ollama = require("trinity3.ollama")

		local function fmt_lsp_line()
			local fmt = (vim.g.format_on_save_enabled == false) and "󰨙" or "󰨚 "

			local lsp = (vim.g.lsp_enabled == false) and "󰨙" or "󰨚 "

			return ("FMT: %s | LSP: %s"):format(fmt, lsp)
		end

		require("lualine").setup({

			options = {
				theme = "tokyonight",
				icons_enabled = true,
				section_separators = {
					left = "|",
					right = "|",
				},
				component_separators = "|",
			},

			sections = {

				lualine_a = {
					"mode",
				},

				lualine_b = {
					"branch",
					fmt_lsp_line,
					{
						ollama.status,
						color = ollama.color,
					},
				},

				lualine_c = {
					"filename",
				},

				lualine_x = {
					"filetype",
				},

				-- lualine_y = {
				-- 	"filetype",
				-- },

				lualine_z = {
					"location",
				},
			},
		})
	end,
}
