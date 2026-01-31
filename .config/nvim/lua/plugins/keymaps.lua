return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {},
  config = function(_, opts)
    local wk = require("which-key")
    wk.setup(opts)

    vim.g.mapleader = " "

    -- ==========================================
    -- GENERAL UTILITIES
    -- ==========================================
    
    -- Clear highlights on ESC
    vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Clear highlights" })
    
    -- Save File (Standard)
    vim.keymap.set({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

    -- Better Paste (Don't lose register when pasting over selection)
    vim.keymap.set("x", "<leader>p", "\"_dP", { desc = "Paste without losing register" })

    -- Center cursor when scrolling (Popular in 2024/2025)
    vim.keymap.set("n", "<C-d>", "<C-d>zz")
    vim.keymap.set("n", "<C-u>", "<C-u>zz")
    vim.keymap.set("n", "n", "nzzzv")
    vim.keymap.set("n", "N", "Nzzzv")

    -- ==========================================
    -- WINDOW MANAGEMENT
    -- ==========================================
    vim.keymap.set("n", "<leader>wd", "<C-W>c", { desc = "Delete Window" })
    vim.keymap.set("n", "<leader>-", "<C-W>s", { desc = "Split Window Below" })
    vim.keymap.set("n", "<leader>|", "<C-W>v", { desc = "Split Window Right" })

    -- Navigation
    vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to left window" })
    vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to below window" })
    vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to above window" })
    vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to right window" })

    -- Resize
    vim.keymap.set("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
    vim.keymap.set("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
    vim.keymap.set("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
    vim.keymap.set("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

    -- ==========================================
    -- VISUAL MODE MOVEMENT
    -- ==========================================
    vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
    vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line up" })
    vim.keymap.set("v", "<", "<gv")
    vim.keymap.set("v", ">", ">gv")

    -- ==========================================
    -- OTHER PLUGIN SHORTCUTS
    -- ==========================================
    -- File Explorer (NeoTree)
    vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<cr>", { desc = "Toggle Explorer" })
    vim.keymap.set("n", "<leader>o", "<cmd>Neotree focus<cr>", { desc = "Focus Explorer" })

    -- Buffers (Cycle)
    vim.keymap.set("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev Buffer" })
    vim.keymap.set("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next Buffer" })
    vim.keymap.set("n", "<leader>bd", "<cmd>bdelete<cr>", { desc = "Delete Buffer" })

    -- Register Groups
    wk.add({
      { "<leader>f", group = "Find/File" },
      { "<leader>b", group = "Buffers" },
      { "<leader>w", group = "Window" },
      { "<leader>c", group = "Code/LSP" },
      { "<leader>g", group = "Git" },
    })
  end,
}
