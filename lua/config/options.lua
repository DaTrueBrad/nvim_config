-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Cursor settings for cyberpunk theme - thick vertical line for maximum visibility
vim.opt.guicursor = "n-v-c-sm:ver100,i-ci-ve:ver100,r-cr-o:ver100,a:blinkwait300-blinkoff200-blinkon300"
vim.opt.termguicolors = true

-- Enhanced UI for cyberpunk experience
vim.opt.pumblend = 10 -- Make popup menu slightly transparent
vim.opt.winblend = 10 -- Make floating windows slightly transparent
vim.opt.cursorline = true -- Highlight the cursor line
vim.opt.number = true -- Show line numbers
vim.opt.relativenumber = false -- Disable relative line numbers

-- Better visual feedback
vim.opt.showmode = false -- Don't show mode since we have statusline
vim.opt.showcmd = true -- Show command in bottom bar
vim.opt.cmdheight = 1 -- Command line height
vim.opt.laststatus = 3 -- Global statusline
