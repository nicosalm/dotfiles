return {
    "tpope/vim-fugitive",
    cmd = { "Git", "G" },
    keys = {
        { "<leader>gs", vim.cmd.Git },
    },
    config = function()
        vim.keymap.set("n", "gu", function()
            return vim.wo.diff and "<cmd>diffget //2<CR>" or "gu"
        end, { expr = true })
        vim.keymap.set("n", "gh", function()
            return vim.wo.diff and "<cmd>diffget //3<CR>" or "gh"
        end, { expr = true })

        vim.api.nvim_create_autocmd("FileType", {
            group = vim.api.nvim_create_augroup("Nico_Fugitive", { clear = true }),
            pattern = "fugitive",
            callback = function(e)
                local opts = { buffer = e.buf }
                vim.keymap.set("n", "<leader>p", function()
                    vim.cmd.Git("push")
                end, opts)
                vim.keymap.set("n", "<leader>P", function()
                    vim.cmd.Git({ "pull", "--rebase" })
                end, opts)
                vim.keymap.set("n", "<leader>t", ":Git push -u origin ", opts)
            end,
        })
    end,
}
