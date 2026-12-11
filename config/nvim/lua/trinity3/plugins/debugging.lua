return {
	{
		"mfussenegger/nvim-dap",

		dependencies = {
			"nvim-neotest/nvim-nio",
			"rcarriga/nvim-dap-ui",

			-- Go
			"leoluz/nvim-dap-go",

			-- Python
			"mfussenegger/nvim-dap-python",

			-- JavaScript / TypeScript / Node
			"mxsdev/nvim-dap-vscode-js",

			-- Neovim Lua
			"jbyuki/one-small-step-for-vimkind",
		},

		keys = {
			{
				"<leader>db",
				function()
					require("dap").toggle_breakpoint()
				end,
				desc = "Debug: Toggle breakpoint",
			},

			{
				"<leader>dc",
				function()
					require("dap").continue()
				end,
				desc = "Debug: Continue",
			},

			{
				"<leader>do",
				function()
					require("dap").step_over()
				end,
				desc = "Debug: Step over",
			},

			{
				"<leader>di",
				function()
					require("dap").step_into()
				end,
				desc = "Debug: Step into",
			},

			{
				"<leader>du",
				function()
					require("dap").step_out()
				end,
				desc = "Debug: Step out",
			},

			{
				"<leader>dr",
				function()
					require("dap").repl.open()
				end,
				desc = "Debug: REPL",
			},

			{
				"<leader>dt",
				function()
					require("dap").terminate()
				end,
				desc = "Debug: Terminate",
			},

			-- Go: debug nearest test
			{
				"<leader>dg",
				function()
					require("dap-go").debug_test()
				end,
				ft = "go",
				desc = "Debug: Go test",
			},

			-- Neovim Lua debugger
			{
				"<leader>dl",
				function()
					require("osv").launch({ port = 8086 })
				end,
				ft = "lua",
				desc = "Debug: Launch Lua server",
			},
		},

		config = function()
			local dap = require("dap")
			local dapui = require("dapui")

			------------------------------------------------------------------
			-- DAP UI
			------------------------------------------------------------------

			dapui.setup()

			dap.listeners.after.event_initialized["dapui_config"] = function()
				dapui.open()
			end

			dap.listeners.before.event_terminated["dapui_config"] = function()
				dapui.close()
			end

			dap.listeners.before.event_exited["dapui_config"] = function()
				dapui.close()
			end

			------------------------------------------------------------------
			-- Go
			------------------------------------------------------------------

			require("dap-go").setup()

			------------------------------------------------------------------
			-- Python
			------------------------------------------------------------------

			require("dap-python").setup("python3")

			------------------------------------------------------------------
			-- JavaScript / TypeScript / Node
			------------------------------------------------------------------

			require("dap-vscode-js").setup({
				adapters = {
					"pwa-node",
					"pwa-chrome",
				},
			})

			for _, language in ipairs({
				"javascript",
				"typescript",
				"javascriptreact",
				"typescriptreact",
			}) do
				dap.configurations[language] = {
					{
						type = "pwa-node",
						request = "launch",
						name = "Launch current file",
						program = "${file}",
						cwd = "${workspaceFolder}",
						sourceMaps = true,
					},

					{
						type = "pwa-node",
						request = "launch",
						name = "Launch Node.js",
						program = "${workspaceFolder}/index.js",
						cwd = "${workspaceFolder}",
						sourceMaps = true,
					},

					{
						type = "pwa-node",
						request = "attach",
						name = "Attach to Node.js",
						processId = require("dap.utils").pick_process,
						cwd = "${workspaceFolder}",
						sourceMaps = true,
					},
				}
			end

			------------------------------------------------------------------
			-- Rust / C / C++
			------------------------------------------------------------------
			--
			-- CodeLLDB is installed separately through Mason.
			--

			local codelldb = vim.fn.stdpath("data") .. "/mason/bin/codelldb"

			dap.adapters.codelldb = {
				type = "executable",
				command = codelldb,
			}

			local codelldb_config = {
				{
					name = "Launch executable",
					type = "codelldb",
					request = "launch",

					program = function()
						return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
					end,

					cwd = "${workspaceFolder}",
					stopOnEntry = false,
					args = {},
				},
			}

			dap.configurations.rust = codelldb_config
			dap.configurations.c = codelldb_config
			dap.configurations.cpp = codelldb_config

			------------------------------------------------------------------
			-- Neovim Lua
			------------------------------------------------------------------

			dap.adapters.nlua = function(callback, config)
				callback({
					type = "server",
					host = config.host or "127.0.0.1",
					port = config.port or 8086,
				})
			end

			dap.configurations.lua = {
				{
					type = "nlua",
					request = "attach",
					name = "Attach to running Neovim",
				},
			}
		end,
	},
}
