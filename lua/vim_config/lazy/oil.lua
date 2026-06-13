return {
    "stevearc/oil.nvim",
    opts = {
        columns = {
            "icon",
        },
        keymaps = {
            ["<C-r>"] = { "actions.refresh", desc = "Refresh" },
            ["<leader>qq"] = { "actions.close", desc = "Close" },
        },
        skip_confirm_for_simple_edits = true,
        constrain_cursor = "editable",
        default_file_explorer = false,
        view_options = {
            show_hidden = true,
        },
        win_options = {
            concealcursor = "ncv",
            conceallevel = 3,
            cursorcolumn = false,
            foldcolumn = "0",
            list = false,
            signcolumn = "no",
            spell = false,
            wrap = false,
        },
    },
    config = function(_, opts)
        require("oil").setup(opts)
        vim.keymap.set("n", "<leader>fb", ":Oil<CR>", { desc = "Open Oil File Browser" })
    end
}
