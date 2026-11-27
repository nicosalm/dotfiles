local parsers = {
    "bash", "c", "cpp", "css", "diff", "gitcommit", "html", "htmldjango", "javascript", "json",
    "lua", "markdown", "markdown_inline", "python", "rust", "sql", "svelte", "toml", "tsx",
    "typescript", "yaml",
}
local max_filesize = 100 * 1024

return {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
        require("nvim-treesitter").install(parsers)

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("NicoTreesitter", { clear = true }),
            callback = function(args)
                local buf = args.buf
                local lang = vim.treesitter.language.get_lang(args.match)
                if not lang
                    or not vim.treesitter.language.add(lang)
                    or not vim.treesitter.query.get(lang, "highlights")
                then
                    return
                end

                local stats = vim.uv.fs_stat(vim.api.nvim_buf_get_name(buf))
                if stats and stats.size > max_filesize then
                    if not vim.b[buf].ts_large_file_notified then
                        vim.b[buf].ts_large_file_notified = true
                        vim.notify(
                            string.format("file larger than %dKB: treesitter disabled for performance", max_filesize / 1024),
                            vim.log.levels.WARN,
                            { title = "Treesitter" }
                        )
                    end
                    return
                end

                vim.treesitter.start(buf, lang)
                if vim.treesitter.query.get(lang, "indents") then
                    vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
