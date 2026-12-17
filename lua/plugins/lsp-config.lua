return {
    {
        'mason-org/mason.nvim',
        opts = {}
    },
    {
        'neovim/nvim-lspconfig',
        config = function()
            vim.lsp.config("roslyn_ls", {
               settings = {
                    ["csharp|background_analysis"] = {
                        dotnet_analyzer_diagnostics_scope = "openFiles",
                        dotnet_compiler_diagnostics_scope = "openFiles",
                    },
                },
            })
            vim.lsp.enable('roslyn_ls')
            vim.lsp.enable('lua_ls')
            vim.lsp.enable('marksman')
            vim.lsp.enable('jsonls')
            vim.keymap.set('n', 'K', vim.lsp.buf.hover)
            vim.keymap.set('n', 'gd', vim.lsp.buf.definition)
            vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action)
        end
    }
}
