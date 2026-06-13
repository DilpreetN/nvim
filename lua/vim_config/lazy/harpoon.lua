return {
    "ThePrimeagen/harpoon",
    branch = "harpoon2",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
        local harpoon = require("harpoon")
        harpoon:setup()

        vim.keymap.set("n", "<leader>A", function()
            harpoon:list():prepend()
        end, { desc = "Prepend file to Harpoon list" })

        vim.keymap.set("n", "<leader>a", function()
            harpoon:list():add()
        end, { desc = "Add file to Harpoon list" })

        vim.keymap.set("n", "<C-e>", function()
            harpoon.ui:toggle_quick_menu(harpoon:list())
        end, { desc = "Toggle Harpoon quick menu" })

        -- Select from Harpoon list
        vim.keymap.set("n", "<leader>1", function()
            harpoon:list():select(1)
        end, { desc = "Harpoon: Select file 1" })

        vim.keymap.set("n", "<leader>2", function()
            harpoon:list():select(2)
        end, { desc = "Harpoon: Select file 2" })

        vim.keymap.set("n", "<leader>3", function()
            harpoon:list():select(3)
        end, { desc = "Harpoon: Select file 3" })

        vim.keymap.set("n", "<leader>4", function()
            harpoon:list():select(4)
        end, { desc = "Harpoon: Select file 4" })

        vim.keymap.set("n", "<leader>5", function()
            harpoon:list():select(5)
        end, { desc = "Harpoon: Select file 5" })

        -- Replace Harpoon entries
        vim.keymap.set("n", "<leader>r1", function()
            harpoon:list():replace_at(1)
        end, { desc = "Harpoon: Replace file 1" })

        vim.keymap.set("n", "<leader>r2", function()
            harpoon:list():replace_at(2)
        end, { desc = "Harpoon: Replace file 2" })

        vim.keymap.set("n", "<leader>r3", function()
            harpoon:list():replace_at(3)
        end, { desc = "Harpoon: Replace file 3" })

        vim.keymap.set("n", "<leader>r4", function()
            harpoon:list():replace_at(4)
        end, { desc = "Harpoon: Replace file 4" })

        vim.keymap.set("n", "<leader>r5", function()
            harpoon:list():replace_at(5)
        end, { desc = "Harpoon: Replace file 5" })

        -- Cycle through Harpoon entries
        vim.keymap.set("n", "<C-S-P>", function()
            harpoon:list():prev()
        end, { desc = "Harpoon: Previous file" })

        vim.keymap.set("n", "<C-S-N>", function()
            harpoon:list():next()
        end, { desc = "Harpoon: Next file" })
    end,
}
