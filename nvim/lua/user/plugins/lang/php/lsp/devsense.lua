return {
    cmd = { vim.fn.expand("$HOME/.local/devsense.php.ls") },
    filetypes = { "php", "blade" },
    root_dir = vim.fn.getcwd(),
    init_options = {
        initializationOptions = {
            ["php.problems.exclude"] = {
                ['*'] = {6616}
            },
        }
    },
    settings = {
        initializationOptions = {
            ["php.problems.exclude"] = {
                ['*'] = {6616}
            },
        }
    }
}
