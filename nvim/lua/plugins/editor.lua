-- Oil
require("oil").setup()
vim.keymap.set("n", "<M-1>", "<CMD>Oil<CR>", { desc = "Open Oil" })

-- Git signs
require("gitsigns").setup()

-- Bookmarks
require("bookmarks").setup({
	default_mappings = true,
	db_path = vim.fn.stdpath("data") .. "/bookmarks.db",
})
pcall(require("telescope").load_extension, "bookmarks")

vim.keymap.set("n", "<leader>ba", "<cmd>BookmarkAdd<cr>", { desc = "Add Bookmark", noremap = true, silent = true })
vim.keymap.set("n", "<leader>br", "<cmd>BookmarkRemove<cr>", { desc = "Remove Bookmark", noremap = true, silent = true })
vim.keymap.set("n", "<leader>bl", "<cmd>Bookmarks<cr>", { desc = "List Bookmarks (Telescope)", noremap = true, silent = true })
