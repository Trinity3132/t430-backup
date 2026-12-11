-- ~/.config/nvim/lua/trinity3/plugins/lsp/lspconfig.lua

return {
	"neovim/nvim-lspconfig",
	event = { "BufReadPre", "BufNewFile" },

	config = function()
		---------------------------------------------------------------------------
		-- LSP TOGGLE
		---------------------------------------------------------------------------
		vim.g.lsp_enabled = true

		local function refresh_status()
			pcall(function()
				require("lualine").refresh()
			end)
		end

		local function toggle_lsp()
			vim.g.lsp_enabled = not vim.g.lsp_enabled

			if not vim.g.lsp_enabled then
				-- Stop all active clients
				for _, client in ipairs(vim.lsp.get_clients()) do
					client:stop()
				end

				vim.notify("LSP: Disabled ❌", vim.log.levels.WARN)
			else
				vim.notify("LSP: Enabled ✅", vim.log.levels.INFO)

				-- Restart enabled servers
				for _, name in ipairs({
					"pyright",
					"lua_ls",
					"ts_ls",
					"clangd",
					"html",
					"cssls",
					"jsonls",
					"gopls",
					"rust_analyzer",
				}) do
					vim.lsp.enable(name)
				end
			end

			refresh_status()
		end

		vim.keymap.set("n", "<leader>tl", toggle_lsp, { desc = "Toggle LSP On/Off" })

		---------------------------------------------------------------------------
		-- CAPABILITIES
		---------------------------------------------------------------------------
		local capabilities = vim.lsp.protocol.make_client_capabilities()
		local ok, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
		if ok then
			capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
		end

		---------------------------------------------------------------------------
		-- ON_ATTACH
		---------------------------------------------------------------------------
		local on_attach = function(client, bufnr)
			-- Disable formatting from LSP (Conform handles it)
			client.server_capabilities.documentFormattingProvider = false
			client.server_capabilities.documentRangeFormattingProvider = false

			-- If LSP toggle is OFF, immediately stop this client
			if not vim.g.lsp_enabled then
				client.stop()
				return
			end

			local bufmap = function(mode, lhs, rhs, desc)
				vim.keymap.set(mode, lhs, rhs, {
					buffer = bufnr,
					silent = true,
					desc = desc,
				})
			end

			bufmap("n", "gd", vim.lsp.buf.definition, "Go to Definition")
			bufmap("n", "K", vim.lsp.buf.hover, "Hover Docs")
			bufmap("n", "gr", vim.lsp.buf.references, "Find References")
			bufmap("n", "<leader>rn", vim.lsp.buf.rename, "Rename Symbol")
			bufmap("n", "<leader>ca", vim.lsp.buf.code_action, "Code Action")
		end

		---------------------------------------------------------------------------
		-- SERVERS
		---------------------------------------------------------------------------
		local servers = {
			pyright = {},
			lua_ls = {
				settings = {
					Lua = {
						diagnostics = { globals = { "vim" } },
						workspace = { checkThirdParty = false },
						telemetry = { enable = false },
					},
				},
			},
			ts_ls = {},
			clangd = {},
			html = {},
			cssls = {},
			jsonls = {},
			gopls = {},
			rust_analyzer = {
				settings = {
					["rust-analyzer"] = {
						cargo = { allFeatures = true },
						checkOnSave = { command = "clippy" },
					},
				},
			},
		}

		---------------------------------------------------------------------------
		-- ENABLE SERVERS ONLY IF LSP IS ON
		---------------------------------------------------------------------------
		for name, opts in pairs(servers) do
			opts.capabilities = capabilities
			opts.on_attach = on_attach

			vim.lsp.config(name, opts)

			if vim.g.lsp_enabled then
				vim.lsp.enable(name)
			end
		end
	end,
}
