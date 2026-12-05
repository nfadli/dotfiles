vim.g.mapleader = " "

local map = vim.keymap.set

map("i", "jk", "<Esc>", { silent = true })
map("n", "<leader>w", "<cmd>w<cr>", { silent = true, desc = "Write Buffer" })
map("n", "<leader>q", "<cmd>q<cr>", { silent = true, desc = "Quit Window" })
map("n", "<leader>nh", "<cmd>nohl<cr>", { silent = true, desc = "Clear Highlights" })
