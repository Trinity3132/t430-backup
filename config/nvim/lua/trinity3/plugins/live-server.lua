return {
	"barrett-ruth/live-server.nvim",
	build = "npm install -g live-server",
	cmd = { "LiveServerStart", "LiveServerStop" },

	config = function()
		-- Live Server configuration
		vim.g.live_server_port = 5500
		vim.g.live_server_browser_command = "chromium"
		vim.g.live_server_quiet = true
		vim.g.live_server_active = false

		-- Start Live Server
		local function start_live_server(browser)
			vim.g.live_server_browser_command = browser
			vim.cmd("LiveServerStart")
			vim.g.live_server_active = true

			vim.notify("Live Server started in " .. browser, vim.log.levels.INFO)

			pcall(require("lualine").refresh)
		end

		-- Stop Live Server
		local function stop_live_server()
			vim.cmd("LiveServerStop")
			vim.g.live_server_active = false

			vim.notify("Live Server stopped", vim.log.levels.INFO)

			pcall(require("lualine").refresh)
		end

		-- Keymaps
		vim.keymap.set("n", "<leader>lc", function()
			start_live_server("chromium")
		end, { desc = "Start Live Server" })

		vim.keymap.set("n", "<leader>lz", stop_live_server, { desc = "Stop Live Server" })
	end,
}
