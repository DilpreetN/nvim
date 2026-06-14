local lazypath = vim.fn.stdpath("config") .. "/vendor/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    spec = "vim_config.lazy",
    rocks = {
        enabled = false,
    },
    install = {
        missing = false,
    },
    change_detection = {
        enabled = false,
    },
})
