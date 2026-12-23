local function set_wrap()
	vim.wo.wrap = true
	vim.wo.linebreak = true
	vim.keymap.set("n", "j", "gj")
	vim.keymap.set("n", "k", "gk")
end

local function set_nowrap()
	vim.wo.wrap = false
	vim.wo.linebreak = false
	vim.keymap.set("n", "j", "j")
	vim.keymap.set("n", "k", "k")
end

-- Clear search highlights
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

-- Centered scrolling & search
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half-page down (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half-page up (centered)" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result (centered)" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })

-- Visual indent & line moving
vim.keymap.set("v", ">", ">gv", { noremap = true })
vim.keymap.set("v", "<", "<gv", { noremap = true })
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down", silent = true })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up", silent = true })
vim.keymap.set("x", "<leader>p", [["_dP]], { desc = "Paste without overwriting yank" })

-- Clipboard & Yank
vim.keymap.set("n", "Y", "yy")
vim.keymap.set("v", "<C-c>", '"+y')
vim.keymap.set("n", "<C-c>", function()
	vim.fn.setreg("+", vim.fn.getline("."))
end, { noremap = true, silent = true })

-- Word wrap
vim.keymap.set("n", "<leader>w", set_wrap, { desc = "Enable word wrap" })
vim.keymap.set("n", "<leader>W", set_nowrap, { desc = "Disable word wrap" })

-- Quickfix & Diagnostics
vim.keymap.set("n", "<leader>x", "<cmd>cclose<CR>", { desc = "Close quickfix" })
vim.keymap.set("n", "<leader>sn", "<cmd>cnext<CR>", { noremap = true, desc = "Next quickfix" })
vim.keymap.set("n", "<leader>sp", "<cmd>cprev<CR>", { noremap = true, desc = "Previous quickfix" })
vim.keymap.set("n", "<leader>ge", function() vim.diagnostic.jump({ count = 1 }) end, { desc = "Next diagnostic" })
vim.keymap.set("n", "<leader>gE", function() vim.diagnostic.jump({ count = -1 }) end, { desc = "Previous diagnostic" })

-- Standard window/split focus & management
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Focus left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Focus lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Focus upper window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Focus right window" })
vim.keymap.set("n", "<leader>-", "<cmd>split<CR>", { desc = "Horizontal split" })
vim.keymap.set("n", "<leader>|", "<cmd>vsplit<CR>", { desc = "Vertical split" })

-- Buffer navigation
vim.keymap.set("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Close buffer" })
