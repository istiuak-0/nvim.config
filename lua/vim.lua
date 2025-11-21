-- Converts tab key presses into spaces, not actual tab characters.
vim.cmd("set expandtab")

-- When a file contains a real tab character, Neovim will display it as 2 spaces wide.
vim.cmd("set tabstop=2")

-- When you press <Tab> or <Backspace>, Neovim behaves as if a tab is 2 spaces.
vim.cmd("set softtabstop=2")

-- Indentation commands (like >>, <<, ==, auto-indent) use 2 spaces.
vim.cmd("set shiftwidth=2")

-- setup ladder key to space (The leader key is your prefix for custom/global shortcuts)
vim.g.mapleader = " "

-- set up local ladder key (The local leader is used in filetype-specific shortcuts (only active in certain file types like markdown, python, etc.)) 
vim.g.maplocalleader = "\\"



