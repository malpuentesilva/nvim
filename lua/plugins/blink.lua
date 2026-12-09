require("blink.cmp").setup({
  menu = {
    auto_show = true,
  },
  fuzzy = { implementation = "rust" },
  completition = {
    trigger = {
      show_on_insert = true,
      show_on_keyword = true,
      show_on_trigger_character = true,
      show_on_insert_on_trigger_character = true,
      show_on_accept_trigger_character = true,
    },
  },
  keymap = {
    preset = "enter",
    ["<Tab>"] = { "select_next", "snippet_forward", "fallback" },
    ["<S-Tab>"] = { "select_prev", "snippet_backward", "fallback" },
  },
  signature = { enabled = true },
  sources = {
    providers = {
      snippets = {
        opts = {
          search_paths = { require("nix-info").settings.config_directory .. "/snippets" },
        },
      },
    },
    default = {
      "lsp",
      "snippets",
      "buffer",
      "path",
    },
  },
})
