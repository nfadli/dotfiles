-- bind
vim.g.mapleader = " "
vim.keymap.set("n", "Q", "Q*q=", { desc = "Normal Mode" })
vim.keymap.set("i", "jk", "<Esc>", { desc = "Normal Mode" })
vim.keymap.set("n", "<leader>w", ":w<cr>", { desc = "Save file" })
vim.keymap.set("n", "<leader>q", ":q<cr>", { desc = "Quit" })
vim.keymap.set("n", "<leader>nh", ":nohl<cr>", { desc = "No hightlight" })
vim.keymap.set("n", "<leader>b", ":bd<cr>", { desc = "Close Buffer" })
local opt = vim.opt
-- Options
opt.number = true
opt.relativenumber = true
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true
opt.wrap = false
opt.cursorline = true
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = false
opt.incsearch = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.showmode = false
opt.splitright = true
opt.splitbelow = true
opt.clipboard = "unnamedplus"
opt.iskeyword:append("-")
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.updatetime = 250
opt.timeoutlen = 300

-- Plugins Oil
vim.pack.add({
	"https://github.com/stevearc/oil.nvim",
})

_G.oil_dired_header = function()
	local dir = require("oil").get_current_dir()
	if not dir then
		return ""
	end

	local handle = io.popen("df -h " .. vim.fn.shellescape(dir) .. " 2>/dev/null | awk 'NR==2 {print $3, $4}'")
	local disk_info = ""
	if handle then
		local used, avail = handle:read("*a"):match("(%S+)%s+(%S+)")
		handle:close()
		if used and avail then
			disk_info = string.format("  used %s available %s", used, avail)
		end
	end

	return "  " .. vim.fn.fnamemodify(dir, ":~") .. ":" .. disk_info
end

require("oil").setup({
	default_file_explorer = true,
	delete_to_trash = true,
	columns = {
		"permissions",
		"size",
		"mtime",
		"icon",
	},
	win_options = {
		winbar = "%!v:lua.oil_dired_header()",
	},
	view_options = {
		show_hidden = true,
	},
})

vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
vim.keymap.set("n", "<leader>e", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- Plugins Snacks
vim.pack.add({
	"https://github.com/folke/snacks.nvim",
})

require("snacks").setup({
	dashboard = { enabled = false },
	explorer = { enabled = false },
	picker = { enabled = true },
})

vim.keymap.set("n", "<leader>ff", function()
	Snacks.picker.files()
end, { desc = "Find Files" })

vim.keymap.set("n", "<leader>/", function()
	Snacks.picker.grep()
end, { desc = "Grep" })

-- Plugins blink.cmp , blink.pairs
vim.pack.add({
	"https://github.com/saghen/blink.lib",
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("^1") },
	{ src = "https://github.com/saghen/blink.pairs", version = vim.version.range("*") },
})

require("blink.pairs").download():pwait(60000)

require("blink.cmp").setup({
	keymap = { preset = "default" },
	appearance = {
		nerd_font_variant = "mono",
	},
	completion = {
		documentation = { auto_show = true, auto_show_delay_ms = 200 },
		menu = {
			border = "rounded",
			draw = {
				columns = {
					{ "label", "label_description", gap = 1 },
					{ "kind_icon", "kind", gap = 1 },
					{ "source_name" },
				},
				components = {
					source_name = {
						text = function(ctx)
							local names = {
								LSP = "[LSP]",
								Buffer = "[Buffer]",
								Path = "[Path]",
								Snippets = "[Snippet]",
							}
							return names[ctx.source_name] or ("[" .. ctx.source_name .. "]")
						end,
						highlight = "BlinkCmpSource",
					},
				},
			},
		},
	},
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},
	fuzzy = { implementation = "prefer_rust_with_warning" },
})

require("blink.pairs").setup({
	mappings = {
		enabled = true,
	},
	highlights = {
		enabled = true,
		cmdline = false,
	},
})
-- Plugins fidget, lsp , diagnosctic,formatter
vim.pack.add({
	"https://github.com/j-hui/fidget.nvim",
})

require("fidget").setup({
	progress = {
		display = {
			render_limit = 5,
			done_ttl = 3,
			done_icon = "✔",
		},
	},
	notification = {
		override_vim_notify = true,
		window = {
			winblend = 0,
			border = "rounded",
		},
	},
})
vim.pack.add({
	"https://github.com/neovim/nvim-lspconfig",
	"https://github.com/rachartier/tiny-inline-diagnostic.nvim",
})
require("tiny-inline-diagnostic").setup()
vim.diagnostic.config({ virtual_text = false })
vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			diagnostics = {
				globals = { "vim" },
			},
			workspace = {
				checkThirdParty = false,
				library = {
					vim.env.VIMRUNTIME,
				},
			},
			telemetry = { enable = false },
		},
	},
})

-- pnpm add -g @vtsls/language-server vscode-langservers-extracted @tailwindcss/language-server @olrtg/emmet-language-server @biomejs/biome
vim.lsp.enable({
	"lua_ls",
	"clangd",
	"vtsls",
	"html",
	"cssls",
	"jsonls",
	"tailwindcss",
	"emmet_language_server",
	"biome",
})

vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(ev)
		local opts = { buffer = ev.buf }
		vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
		vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
		vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
		vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
		vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
		vim.keymap.set("n", "<leader>d", vim.diagnostic.open_float, opts)
	end,
})
vim.pack.add({
	"https://github.com/stevearc/conform.nvim",
})

require("conform").setup({
	formatters_by_ft = {
		lua = { "stylua" },
		sh = { "shfmt" },
		bash = { "shfmt" },
	},
	format_on_save = {
		timeout_ms = 500,
		lsp_format = "fallback",
	},
})
-- Plugins tree-sitter-manager
vim.pack.add({
	{ src = "https://github.com/romus204/tree-sitter-manager.nvim" },
})

require("tree-sitter-manager").setup({
	auto_install = true,
	noauto_install = {},
})
vim.pack.add({
	{ src = "https://github.com/catppuccin/nvim" },
})
vim.cmd[[colorscheme catppuccin-mocha]]



-- Plugins Rust
vim.pack.add({
	"https://github.com/mrcjkb/rustaceanvim",
})
