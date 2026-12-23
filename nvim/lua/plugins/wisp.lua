local local_debug = vim.fn.expand("~/projects/wisp/target/debug/wisp")
local wisp_bin = vim.fn.executable("wisp") == 1 and "wisp"
  or (vim.fn.executable(local_debug) == 1 and local_debug or "wisp")

-- Neovim is the IDE half of the wisp CLI: run `wisp run ...` in any tmux pane (or :Wisp) and
-- it finds this Neovim, shows edits as diff tabs (ga accept / gr reject), progress in the statusline.
require("wisp").setup({
  wisp_bin = wisp_bin,
  auto_approve = false,
  complete = { model = "fim" }, -- ghost text from ~/.config/wisp/init.lua models.fim
})

vim.keymap.set("n", "<leader>aa", "<cmd>Wisp<CR>", { desc = "Wisp terminal", silent = true })
vim.keymap.set({ "n", "x" }, "<leader>as", ":WispSend<CR>", { desc = "Send @file[:lines] to wisp", silent = true })
vim.keymap.set("n", "<leader>ah", "<cmd>WispSessions<CR>", { desc = "Wisp sessions", silent = true })
vim.keymap.set("n", "<leader>ac", "<cmd>WispComplete toggle<CR>", { desc = "Wisp completion on/off", silent = true })
vim.keymap.set("n", "<leader>ad", "<cmd>WispDoctor<CR>", { desc = "Wisp doctor", silent = true })
