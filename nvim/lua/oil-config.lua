vim.pack.add({
	{ src = "https://github.com/stevearc/oil.nvim" },
})

local function get_dired_header(dir)
	local disk_space = "Unknown"
	local ok, res = pcall(function()
		return vim.system({ "df", "-h", dir }, { text = true }):wait()
	end)
	if ok and res and res.code == 0 and res.stdout then
		local last_line = res.stdout:match("([^\n]+)\n*$")
		if last_line then
			local fields = vim.split(vim.trim(last_line), "%s+")
			if fields[4] and fields[3] then
				disk_space = fields[4] .. " available (" .. fields[3] .. " used)"
			end
		end
	end
	return "  " .. vim.fn.fnamemodify(dir, ":~") .. "  " .. disk_space
end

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

local oil_dired_group = vim.api.nvim_create_augroup("OilDiredHeader", { clear = true })

vim.api.nvim_create_autocmd("User", {
	pattern = "OilEnter",
	group = oil_dired_group,
	callback = function(args)
		local bufnr = args.data.buf
		local dir = require("oil").get_current_dir(bufnr)
		if not dir then
			return
		end

		local header = get_dired_header(dir)
		local first_line = vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1]

		if first_line ~= header then
			vim.bo[bufnr].modifiable = true
			vim.api.nvim_buf_set_lines(bufnr, 0, 0, false, { header })
			vim.bo[bufnr].modified = false
		end
		vim.b[bufnr].oil_dired_header = header

		if not vim.b[bufnr].oil_dired_autocmds then
			vim.b[bufnr].oil_dired_autocmds = true
			vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "InsertEnter" }, {
				buffer = bufnr,
				group = oil_dired_group,
				callback = function()
					local row = vim.api.nvim_win_get_cursor(0)[1]
					vim.bo[bufnr].modifiable = row ~= 1
				end,
			})
		end
	end,
})

vim.api.nvim_create_autocmd("BufWritePre", {
	pattern = "oil://*",
	group = oil_dired_group,
	callback = function(args)
		local bufnr = args.buf
		local header = vim.b[bufnr].oil_dired_header
		local first_line = vim.api.nvim_buf_get_lines(bufnr, 0, 1, false)[1]
		if header and first_line == header then
			vim.bo[bufnr].modifiable = true
			vim.api.nvim_buf_set_lines(bufnr, 0, 1, false, {})
		end
	end,
})

vim.keymap.set("n", "<leader>e", "<CMD>Oil<CR>", { desc = "Open Oil Dired" })
