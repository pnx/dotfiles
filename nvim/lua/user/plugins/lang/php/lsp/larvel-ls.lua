return {
    cmd = { vim.fn.expand('$HOME/code/go/laravel-ls/start.sh'), '--log-level', 'debug' },
    filetypes = { 'php', 'blade' },
    root_dir = vim.fn.getcwd(),
    root_markers = { 'composer.json', '.git' },
}
