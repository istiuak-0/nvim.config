-- Converts tab key presses into spaces, not actual tab characters.
vim.cmd("set expandtab")

-- When a file contains a real tab character, Neovim will display it as 2 spaces wide.
vim.cmd("set tabstop=2")

-- When you press <Tab> or <Backspace>, Neovim behaves as if a tab is 2 spaces.
vim.cmd("set softtabstop=2")

-- Indentation commands (like >>, <<, ==, auto-indent) use 2 spaces.
vim.cmd("set shiftwidth=2")

-- Bootstrap lazy.nvim

-- looking for a lua file in that path
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

-- if file not found
if not (vim.uv or vim.loop).fs_stat(lazypath) then

    -- clone the lazy nvims repo to that path
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({"git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath})

    -- if failed to clonde repo then show the error
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({{"Failed to clone lazy.nvim:\n", "ErrorMsg"}, {out, "WarningMsg"},
                           {"\nPress any key to exit..."}}, true, {})
        vim.fn.getchar()
        os.exit(1)
    end

end

vim.opt.rtp:prepend(lazypath)

-- setup ladder key to space (The leader key is your prefix for custom/global shortcuts)
vim.g.mapleader = " "

-- set up local ladder key (The local leader is used in filetype-specific shortcuts (only active in certain file types like markdown, python, etc.)) 
vim.g.maplocalleader = "\\"

require("lazy").setup({
    spec = { -- add your plugins here
    -- tokyo night theme
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        opts = {
            style = "storm",
            transparent = false,
            terminal_colors = true,
            styles = {
                comments = {
                    italic = true
                },
                keywords = {
                    italic = false
                }
            }
        }
    }, -- telescope
    {
        'nvim-telescope/telescope.nvim',
        tag = 'v0.1.9',
        dependencies = {'nvim-lua/plenary.nvim'}

    }, -- treesitter
    {

        "nvim-treesitter/nvim-treesitter",
        branch = 'master',
        lazy = false,
        build = ":TSUpdate",
        config = function()
            local treesitter_configs = require("nvim-treesitter.configs")

            treesitter_configs.setup({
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
    }, {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {"nvim-lua/plenary.nvim", "MunifTanjim/nui.nvim", "DaikyXendo/nvim-material-icon"},
        lazy = false
    }},
    -- colorscheme that will be used when installing plugins.
    install = {
        colorscheme = {"tokyonight"}
    },
    -- automatically check for plugin updates
    checker = {
        enabled = true
    }
})

-- Need To Change these short cuts according to my comfort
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

vim.keymap.set('n','<leader>n',':Neotree filesystem reveal right<CR>',{})
vim.cmd [[colorscheme tokyonight]]
