require("conform").setup({
	formatters_by_ft = {
		nix = { "nixfmt" },
		lua = { "stylua" },
		c = { "clang-format" },
	},
	format_on_save = true,
	log_level = vim.log.levels.DEBUG,
})

vim.diagnostic.config({
	virtual_lines = false,
	virtual_text = {
		spacing = 2,
		prefix = function(diagnostic)
			local icons = {
				[vim.diagnostic.severity.ERROR] = " ",
				[vim.diagnostic.severity.WARN] = "󰉀 ",
				[vim.diagnostic.severity.INFO] = " ",
				[vim.diagnostic.severity.HINT] = "󰌵 ",
			}
			return icons[diagnostic.severity] or ""
		end,
	},
	signs = false,
	underline = false,
	update_in_insert = false,
})
