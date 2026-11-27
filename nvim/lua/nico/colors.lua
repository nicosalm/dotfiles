local palette = {
    error  = "#ee5396",
    warn   = "#ffe97b",
    info   = "#78a9ff",
    diff_a = "#1a2e1a",
    diff_c = "#1a1a2e",
    diff_d = "#2e1a1a",
    diff_t = "#1e2a4a",
}

vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("NicoColors", { clear = true }),
    pattern = "oxocarbon",
    callback = function()
        vim.api.nvim_set_hl(0, "DiagnosticError",          { fg = palette.error })
        vim.api.nvim_set_hl(0, "DiagnosticWarn",           { fg = palette.warn })
        vim.api.nvim_set_hl(0, "DiagnosticInfo",           { fg = palette.info })
        vim.api.nvim_set_hl(0, "DiagnosticHint",           { fg = palette.info })
        vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { sp = palette.error, underline = true })
        vim.api.nvim_set_hl(0, "DiagnosticUnderlineWarn",  { sp = palette.warn,  underline = true })
        vim.api.nvim_set_hl(0, "DiagnosticUnderlineInfo",  { sp = palette.info,  underline = true })
        vim.api.nvim_set_hl(0, "DiffAdd",    { bg = palette.diff_a })
        vim.api.nvim_set_hl(0, "DiffChange", { bg = palette.diff_c })
        vim.api.nvim_set_hl(0, "DiffDelete", { bg = palette.diff_d })
        vim.api.nvim_set_hl(0, "DiffText",   { bg = palette.diff_t })
    end,
})

vim.cmd.colorscheme("oxocarbon")
