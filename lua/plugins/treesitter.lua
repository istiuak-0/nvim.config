return {
    "nvim-treesitter/nvim-treesitter",
    branch = 'master',
    lazy = false,
    build = ":TSUpdate",
    config = function()
        local TS = require("nvim-treesitter.configs")

        TS.setup({
            ensure_installed = {"lua", "javascript", "typescript", "tsx", "html", "css", "json", "json5", "yaml",
                                "dockerfile", "graphql", "sql", "rust", "markdown", "markdown_inline", "toml"},
            sync_install = false,
            auto_install = true,
            highlight = {
                enable = true
            },
            indent = {
                enable = true
            }

        })
    end
}
