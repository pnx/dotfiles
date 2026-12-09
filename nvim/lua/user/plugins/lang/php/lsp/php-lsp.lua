return {
    cmd = { "php-lsp" },
    filetypes = { "php", "blade" },
    root_dir = vim.fn.getcwd(),
    init_options = {
        features = {
            inlayHints = false
        },
        excludePaths = {
            "cache/*",
            "storage/*"
        }
    }
}
