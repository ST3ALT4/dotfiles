local builtin = require("telescope.builtin")

require("telescope").setup({
	pickers = {
		buffers = {
			initial_mode = "normal",
		},
		bookmarks = {
			initial_mode = "normal",
		},
	},
})

-- Current-file symbols: workspace queries come back empty or partial on several servers
local function document_symbols(kinds, title)
	return function()
		builtin.lsp_document_symbols({ symbols = kinds, prompt_title = title })
	end
end

local search_functions = document_symbols({ "Function", "Method" }, "Search Functions")
local search_classes = document_symbols({ "Class", "Struct", "Enum", "Interface" }, "Search Types")
local search_variables = document_symbols({ "Variable", "Constant" }, "Search Variables")

vim.keymap.set("n", "<C-p>", builtin.find_files, { desc = "Find files" })
vim.keymap.set("n", "<C-e>", builtin.oldfiles, { desc = "Find old files" })
vim.keymap.set("n", "<leader>sf", search_functions, { desc = "Search Functions (LSP)" })
vim.keymap.set("n", "<leader>sc", search_classes, { desc = "Search Classes (LSP)" })
vim.keymap.set("n", "<leader>sv", search_variables, { desc = "Search Variables (LSP)" })
vim.keymap.set("n", "gb", "<cmd>Telescope buffers<CR>", { desc = "[G]oto [B]uffer" })
vim.keymap.set("n", "<leader>ss", builtin.lsp_dynamic_workspace_symbols, { desc = "Search All Symbols (LSP)" })
vim.keymap.set("n", "<leader>sg", builtin.live_grep, { desc = "Live Grep" })
vim.keymap.set("n", "<leader>sw", builtin.grep_string, { desc = "[S]earch current [W]ord" })
vim.keymap.set("n", "<leader>sd", builtin.diagnostics, { desc = "[S]earch [D]iagnostics" })
vim.keymap.set("n", "<leader>sb", builtin.buffers, { desc = "Search buffers" })
vim.keymap.set("n", "<leader>sh", builtin.help_tags, { desc = "Search help tags" })
vim.keymap.set("n", "<leader>sq", builtin.quickfix, { desc = "Search quickfix list" })
vim.keymap.set("n", "<leader>sk", builtin.keymaps, { desc = "Search keymaps" })
