-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
-- Force clipboard sync (overrides LazyVim's SSH detection)
vim.opt.clipboard = "unnamedplus"

-- Keep LazyGit config under Neovim dotfiles while preserving default config.
local lg_default = vim.fn.expand("~/Library/Application Support/lazygit/config.yml")
local lg_nvim = vim.fn.expand("~/.config/nvim/lazygit/config.yml")
vim.env.LG_CONFIG_FILE = table.concat({ lg_default, lg_nvim }, ",")
