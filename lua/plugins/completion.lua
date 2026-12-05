-- Blink CMP
vim.pack.add({
	{ src = "https://github.com/saghen/blink.cmp", version = "v1" },
	{ src = "https://github.com/rafamadriz/friendly-snippets" },
})
local sources = { "lsp", "path", "snippets", "buffer" }
local providers = {}
if Config.languages.lua then
	table.insert(sources, 1, "lazydev")
	providers.lazydev = {
		name = "LazyDev",
		module = "lazydev.integrations.blink",
		score_offset = 100,
	}
end
require("blink.cmp").setup({
	keymap = { preset = "default" },
	appearance = { use_nvim_cmp_as_default = true, nerd_font_variant = "mono" },
	signature = { enabled = true, trigger = { show_on_accept = true } },
	completion = { documentation = { auto_show = true } },
	sources = { default = sources, providers = providers },
	fuzzy = { implementation = "prefer_rust_with_warning" },
})
