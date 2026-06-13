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
    checker = {
        enabled = false,
    },
    change_detection = {
        enabled = false,
    },
    git = {
        -- prevent any git fetch/clone attempts
        timeout = 0,
    },
})
