local colorizer_filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" }

return {

    {
        "nyoom-engineering/oxocarbon.nvim",
        lazy = false,
        priority = 1000,
    },

    { "wakatime/vim-wakatime", event = "VeryLazy" },
    {
        "catgoose/nvim-colorizer.lua",
        ft = colorizer_filetypes,
        opts = { filetypes = colorizer_filetypes },
    },

    -- ys iw " (you surround)
    -- cs " [  (change surround)
    -- ds "    (delete surround)
    -- yss "   (wrap sentence in ")
    -- selection in visual mode + shift+S <p> wrap selection in p tag
    -- left bracket has space, right does not
    "tpope/vim-surround",
    "tpope/vim-repeat",
    "tpope/vim-sleuth",

    {
        "saecki/crates.nvim",
        tag = "stable",
        event = { "BufRead Cargo.toml" },
        opts = {},
    },
}
