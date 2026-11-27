return {
    "nvim-neotest/neotest",
    dependencies = {
        "nvim-lua/plenary.nvim",
        "nvim-treesitter/nvim-treesitter",
        "marilari88/neotest-vitest",
        "nvim-neotest/neotest-python",
        "nvim-neotest/neotest-plenary",
        "nvim-neotest/nvim-nio",
    },
    keys = {
        { "<leader>tc", function() require("neotest").run.run() end },
        { "<leader>tf", function() require("neotest").run.run(vim.fn.expand("%")) end },
    },
    config = function()
        require("neotest").setup({
            adapters = {
                require("neotest-vitest"),
                require("neotest-python"),
                require("neotest-plenary").setup({
                    min_init = "./scripts/tests/minimal.vim",
                }),
            },
        })
    end,
}
