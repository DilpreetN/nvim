return {
    "kevinhwang91/nvim-ufo",
    dependencies = {
        "kevinhwang91/promise-async",
    },
    config = function()
        vim.keymap.set('n', 'zR', require('ufo').openAllFolds, { desc = "UFO: Open all folds" })
        vim.keymap.set('n', 'zM', require('ufo').closeAllFolds, { desc = "UFO: Close all folds" })

        require('ufo').setup({
            provider_selector = function(bufnr, filetype, buftype)
                return { 'lsp', 'indent' }
            end
        })
    end
}
