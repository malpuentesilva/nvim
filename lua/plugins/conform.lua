require("conform").setup({
	formatters_by_ft = {
		nix = { "nixfmt" },
		lua = { "stylua" },
		c = { "clang-format" },
	},
	format_on_save = true,
	log_level = vim.log.levels.DEBUG,
})
