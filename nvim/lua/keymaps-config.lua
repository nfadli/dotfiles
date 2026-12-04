vim.g.mapleader = " "
local map = vim.keymap.set
map("i", "jk", "<Esc>", { silent = true })
map("n", "<leader>w", "<cmd>w<cr>", { silent = true })
map("n", "<leader>q", "<cmd>q<cr>", { silent = true })
map("n", "<leader>nh", "<cmd>nohl<cr>", { silent = true })
