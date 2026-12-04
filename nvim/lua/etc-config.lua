vim.pack.add({
	"https://github.com/rachartier/tiny-inline-diagnostic.nvim",
})
require("tiny-inline-diagnostic").setup()
vim.diagnostic.config({ virtual_text = false })

vim.pack.add({
	{ src = "https://github.com/windwp/nvim-ts-autotag" },
})
require("nvim-ts-autotag").setup({})
vim.pack.add({
	{ src = "https://github.com/romus204/tree-sitter-manager.nvim" },
})

require("tree-sitter-manager").setup({
	auto_install = true,
	highlight = true,
})
