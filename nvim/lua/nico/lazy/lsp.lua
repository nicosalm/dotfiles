local servers = {
    "lua_ls", "clangd", "rust_analyzer", "basedpyright", "ruff",
    "ts_ls", "eslint", "biome", "svelte", "tailwindcss", "html", "cssls", "jsonls",
}
local tools = { "stylua", "clang-format", "prettierd" }

local function read_json(path)
    local ok, lines = pcall(vim.fn.readfile, path)
    if not ok then return nil end
    local decoded, data = pcall(vim.json.decode, table.concat(lines, "\n"))
    return decoded and data or nil
end

local function native_typescript(bufnr)
    for dir in vim.fs.parents(vim.api.nvim_buf_get_name(bufnr)) do
        local path = vim.fs.joinpath(dir, "node_modules", "typescript", "package.json")
        if vim.uv.fs_stat(path) then
            local pkg = read_json(path)
            local major = pkg and type(pkg.version) == "string" and tonumber(pkg.version:match("^%d+"))
            return major ~= nil and major >= 7
        end
    end
    return false
end

local function uses_tailwind(bufnr)
    local dir = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr))
    local path = vim.fs.find("package.json", { upward = true, path = dir, type = "file" })[1]
    local pkg = path and read_json(path)
    return pkg ~= nil and ((pkg.dependencies or {}).tailwindcss or (pkg.devDependencies or {}).tailwindcss) ~= nil
end

local function gate(name, predicate)
    local upstream = vim.lsp.config[name]
    vim.lsp.config(name, {
        cmd = upstream.cmd,
        root_dir = function(bufnr, on_dir)
            if predicate(bufnr) then upstream.root_dir(bufnr, on_dir) end
        end,
    })
end

local function ensure_tools()
    local registry = require("mason-registry")
    registry.refresh(function()
        for _, name in ipairs(tools) do
            if not registry.is_installed(name) then
                registry.get_package(name):install()
            end
        end
    end)
end

return {
    {
        "rmagatti/goto-preview",
        event = "LspAttach",
        opts = {
            default_mappings = false,
            post_open_hook = function(buf, _)
                local close = function() require("goto-preview").close_all_win() end
                vim.keymap.set("n", "<Esc>", close, { buffer = buf })
                vim.keymap.set("n", "q", close, { buffer = buf })
            end,
        },
        keys = {
            { "<leader>pd", function() require("goto-preview").goto_preview_definition() end, desc = "Peek definition" },
            { "<leader>pt", function() require("goto-preview").goto_preview_type_definition() end, desc = "Peek type definition" },
            { "<leader>pc", function() require("goto-preview").close_all_win() end, desc = "Close peek windows" },
        },
    },
    { "b0o/SchemaStore.nvim", lazy = true },
    {
        "mason-org/mason.nvim",
        lazy = false,
        build = ":MasonUpdate",
        config = function()
            require("mason").setup()
            vim.api.nvim_create_autocmd("User", { pattern = "VeryLazy", once = true, callback = ensure_tools })
        end,
    },
    {
        "mason-org/mason-lspconfig.nvim",
        dependencies = { "mason-org/mason.nvim" },
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            ensure_installed = servers,
            automatic_enable = false,
        },
    },
    {
        "neovim/nvim-lspconfig",
        dependencies = { "saghen/blink.cmp", "mason-org/mason-lspconfig.nvim" },
        event = { "BufReadPre", "BufNewFile" },
        config = function()
            gate("ts_ls", function(bufnr) return not native_typescript(bufnr) end)
            gate("tsc", native_typescript)
            gate("tailwindcss", uses_tailwind)

            vim.lsp.config("lua_ls", {
                settings = {
                    Lua = {
                        workspace = { checkThirdParty = false },
                    },
                },
            })

            vim.lsp.config("clangd", {
                cmd = { "clangd", "--log=error" },
            })

            vim.lsp.config("basedpyright", {
                settings = {
                    basedpyright = { disableOrganizeImports = true },
                },
            })

            vim.lsp.config("html", {
                filetypes = { "html", "htmldjango" },
                init_options = { provideFormatter = false },
                settings = { css = { lint = {} } },
            })

            vim.lsp.config("biome", {
                filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact", "json", "jsonc", "css", "svelte" },
            })

            vim.lsp.config("eslint", {
                settings = { format = false },
            })

            vim.lsp.config("jsonls", {
                init_options = { provideFormatter = false },
                settings = { json = { validate = { enable = true } } },
                before_init = function(_, config)
                    config.settings.json.schemas = require("schemastore").json.schemas()
                end,
            })

            vim.lsp.enable(servers)
            vim.lsp.enable("tsc")
        end,
    },
}
