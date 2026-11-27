local web = { "biome", "prettierd", stop_after_first = true }

return {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    opts = {
        formatters_by_ft = {
            lua             = { "stylua" },
            rust            = { "rustfmt" },
            c               = { "clang-format" },
            cpp             = { "clang-format" },
            python          = { "ruff_organize_imports", "ruff_format" },
            javascript      = web,
            javascriptreact = web,
            typescript      = web,
            typescriptreact = web,
            css             = web,
            json            = web,
            jsonc           = web,
            svelte          = { "biome" },
        },
        formatters = {
            stylua = {
                prepend_args = { "--indent-type", "Spaces", "--indent-width", "4" },
            },
            ["clang-format"] = {
                prepend_args = { "--style={IndentWidth: 4, UseTab: Never}" },
            },
            biome = {
                require_cwd = true,
            },
            prettierd = {
                env = { PRETTIERD_DEFAULT_CONFIG = vim.fn.stdpath("config") .. "/prettier.json" },
            },
        },
        format_on_save = function(bufnr)
            if vim.api.nvim_buf_get_name(bufnr):match("%-lock%.json$") then return end
            return { timeout_ms = 500, lsp_format = "fallback" }
        end,
    },
}
