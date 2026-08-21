return {
    -- slime (REPL integration)
    {
        "jpalardy/vim-slime",
        keys = {
            { "<leader>rc", "<cmd>SlimeConfig<cr>",               desc = "Slime Config" },
            { "<leader>rr", "<Plug>SlimeSendCell<BAR>/^# %%<CR>", desc = "Slime Send Cell", remap = true },
            { "<leader>rf", "<Plug>SlimeMotionSendaf",            desc = "Slime Send Function", remap = true },
        },
        init = function()
            vim.g.slime_target = "tmux"
            vim.g.slime_cell_delimiter = "# %%"
            vim.g.slime_bracketed_paste = 1
        end,
    },
    { "alexghergh/nvim-tmux-navigation" }
}
