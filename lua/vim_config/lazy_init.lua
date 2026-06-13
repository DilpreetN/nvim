local lazypath = vim.fn.stdpath("config") .. "/vendor/lazy.nvim"
vim.opt.rtp:prepend(lazypath)

local is_airgapped = vim.env.NVIM_AIRGAPPED == "1"

require("lazy").setup({
    spec = "vim_config.lazy",
    rocks = {
        enabled = false,
    },
    install = {
        missing = not is_airgapped,
    },
    checker = {
        enabled = not is_airgapped,
    },
    change_detection = {
        enabled = false,
    },
})
