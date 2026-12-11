return {
	-- LuaSnip snippet engine
	{
		"L3MON4D3/LuaSnip",
		version = "2.*", -- optional: pin to v2
		dependencies = {
			"rafamadriz/friendly-snippets", -- VSCode snippet collection
		},
		config = function()
			local luasnip = require("luasnip")

			-- Load friendly snippets automatically
			require("luasnip.loaders.from_vscode").lazy_load()

			-- Load custom VSCode React snippet pack (ES7)
			require("luasnip.loaders.from_vscode").lazy_load({
				paths = { "~/.config/nvim/snippets/react" },
			})

			-- Extend JS/TS filetypes to include React snippets
			luasnip.filetype_extend("javascript", { "javascriptreact" })
			luasnip.filetype_extend("typescript", { "typescriptreact" })

			-- Optional: keymaps for snippet expansion
			vim.keymap.set({ "i", "s" }, "<Tab>", function()
				return luasnip.expand_or_jumpable() and "<Plug>luasnip-expand-or-jump" or "<Tab>"
			end, { expr = true, silent = true })

			vim.keymap.set({ "i", "s" }, "<S-Tab>", function()
				return luasnip.jumpable(-1) and "<Plug>luasnip-jump-prev" or "<S-Tab>"
			end, { expr = true, silent = true })
		end,
	},
}
