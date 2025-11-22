return {{
    'nvim-telescope/telescope.nvim',
    tag = 'v0.1.9',
    dependencies = {'nvim-lua/plenary.nvim'},
    config = function()
        -- TODO: CHANGE THESE KEYBOARD BINDIGS ACCORDING TO MY CONFORT
        local builtin = require('telescope.builtin')
        vim.keymap.set('n', '<leader>ff', builtin.find_files, {
            desc = 'Telescope find files'
        })
        vim.keymap.set('n', '<leader>fg', builtin.live_grep, {
            desc = 'Telescope live grep'
        })
        vim.keymap.set('n', '<leader>fb', builtin.buffers, {
            desc = 'Telescope buffers'
        })
        vim.keymap.set('n', '<leader>fh', builtin.help_tags, {
            desc = 'Telescope help tags'
        })
    end
}, {

    "nvim-telescope/telescope-ui-select.nvim",

    config = function()
        local tsc = require("telescope")

        tsc.setup({
            extensions = {
                ["ui-select"] = {require("telescope.themes").get_dropdown {}}
            }
        })

        tsc.load_extension("ui-select")

    end

}}
