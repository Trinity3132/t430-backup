local M = {}

local running = false

-- Resolve script paths before asynchronous callbacks
local start_script = vim.fn.expand("~/.local/bin/scripts/operation/ollama-serve")
local stop_script = vim.fn.expand("~/.local/bin/scripts/operation/ollama-stop-serve")

-- Check Ollama process
function M.check()
	vim.system({ "pgrep", "-x", "ollama" }, {}, function(result)
		local new_state = result.code == 0

		if new_state ~= running then
			running = new_state

			vim.schedule(function()
				pcall(require("lualine").refresh)
			end)
		end
	end)
end

-- Lualine status
function M.status()
	return running and "LLM: 󰨚 " or "LLM: 󰨙 "
end

-- Lualine colors
function M.color()
	if running then
		return { fg = "#7AA1F6" }
	end

	return { fg = "#7AA1F6" }
end

-- Start or stop Ollama
function M.toggle()
	vim.system({ "pgrep", "-x", "ollama" }, {}, function(result)
		local script = result.code == 0 and stop_script or start_script

		vim.system({ script }, {}, function()
			vim.schedule(function()
				vim.defer_fn(M.check, 500)
			end)
		end)
	end)
end

-- Keybinding
vim.keymap.set("n", "<leader>ao", M.toggle, {
	desc = "Toggle Ollama Server",
})

-- Automatic status monitoring
local timer = vim.uv.new_timer()

timer:start(
	0,
	2000,
	vim.schedule_wrap(function()
		M.check()
	end)
)

return M
