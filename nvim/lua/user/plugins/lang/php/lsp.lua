
local servers = {
    -- phpactor = require 'user.plugins.lang.php.lsp.phpactor',
    -- intelephense = require 'user.plugins.lang.php.lsp.intelephense',
    -- phpantom_lsp = require 'user.plugins.lang.php.lsp.phpantom',
    -- laravel_ls = require 'user.plugins.lang.php.lsp.larvel-ls',
    devsense = require 'user.plugins.lang.php.lsp.devsense',
    -- php_lsp = require 'user.plugins.lang.php.lsp.php-lsp',
    php_tmpl = require 'user.plugins.lang.php.lsp.php-tmpl',
}

return {
    "neovim/nvim-lspconfig",
    opts = {
        servers = servers
    },
}
