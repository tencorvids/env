-- stylua: ignore start
-- LSP Config

-- Use EIM's clangd and query the ESP cross-compilers for system headers.
local esp_tools = vim.fn.expand("~/.espressif/tools")
local esp_clangd = esp_tools .. "/esp-clangd/esp-21.1.3_20260408/esp-clangd/bin/clangd"
if vim.fn.executable(esp_clangd) == 1 then
    vim.lsp.config("clangd", {
        cmd = {
            esp_clangd,
            "--resource-dir=" .. esp_tools .. "/esp-clang/esp-21.1.3_20260408/esp-clang/lib/clang/21",
            "--query-driver=" .. table.concat({
                esp_tools .. "/riscv32-esp-elf/esp-15.2.0_20251204/riscv32-esp-elf/bin/riscv32-esp-elf-*",
                esp_tools .. "/xtensa-esp-elf/esp-15.2.0_20251204/xtensa-esp-elf/bin/xtensa-esp*-elf-*",
            }, ","),
        },
    })
end

local servers = {
	"clangd",
	"gopls",
	"lua_ls",
    "emmet_language_server",
    "tsc",
    "tailwindcss",
    "oxfmt",
    "oxlint"
}

for _, server in pairs(servers) do
	vim.lsp.enable(server)
end

vim.keymap.set("n", "<LEADER>rn", function() vim.lsp.buf.rename() end, { desc = "LSP rename" })
vim.keymap.set("n", "<LEADER>ca", function() vim.lsp.buf.code_action() end, { desc = "LSP code action" })

-- Treesitter
local langs = {
	"bash",
	"c",
	"go",
	"lua",
}

require("nvim-treesitter").setup({
	ensure_installed = langs,
	sync_install = false,

	highlight = true,
	indent = true,
})

-- Blink
require("blink.cmp").setup({
	keymap = { preset = "default" },
	sources = {
		default = { "lsp", "path", "snippets", "buffer" },
	},
})

-- Conform
local formatters = {
	lua = { "stylua" },
	go = { "gofmt" },
    javascript = { "oxfmt" },
    javascriptreact = { "oxfmt" },
    typescript = { "oxfmt" },
    typescriptreact = { "oxfmt" },
    css = { "oxfmt" },
    json = { "oxfmt" },
}

require("conform").setup({
	notify_on_error = false,
	format_on_save = {
		timeout_ms = 500,
		lsp_fallback = true,
		lsp_format = "fallback",
	},
	formatters_by_ft = formatters,
})
-- stylua: ignore end
