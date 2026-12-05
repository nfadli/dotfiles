vim.pack.add({
	{ src = "https://github.com/stevearc/oil.nvim" },
})

require("oil").setup({
	default_file_explorer = true,
	columns = {
		"icon",
		"permissions",
		"size",
		"mtime",
	},
	win_options = {
		winbar = "",
	},
	constrain_cursor = false,
	view_options = {
		show_hidden = true,
		natural_order = true,
	},
	delete_to_trash = true,
	skip_confirm_for_simple_edits = true,
	keymaps = {
		["g?"] = "actions.show_help",
		["<CR>"] = "actions.select",
		["-"] = "actions.parent",
		["_"] = "actions.open_cwd",
		["q"] = "actions.close",
		["<C-c>"] = "actions.close",
		["R"] = "actions.refresh",
	},
})

require("util.oil-header").setup()

vim.keymap.set("n", "<leader>e", "<CMD>Oil<CR>", { desc = "Open Oil Dired" })
