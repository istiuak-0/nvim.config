return {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {"nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim", "DaikyXendo/nvim-material-icon"},
    lazy = false,
    config = function()
        -- TODO: UPDATE AND SET NEW KEY BINDIGS HERE
        vim.keymap.set('n', '<leader>n', ':Neotree filesystem reveal right<CR>', {})
    end

}
