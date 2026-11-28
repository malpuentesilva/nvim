require("conform").setup({
    formatters_by_ft = {
        nix = { "nixfmt"},
    },
    format_on_save = true,
    log_level = vim.log.levels.DEBUG,
})
