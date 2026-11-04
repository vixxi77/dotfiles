local o = vim.opt
o.number = true
o.relativenumber = true
o.termguicolors = true
o.laststatus = 0
o.guicursor = "a:block"
o.clipboard = "unnamedplus"
o.splitright = true
o.splitbelow = true

vim.cmd.colorscheme("habamax")
vim.api.nvim_set_hl(0, "Normal", { bg = "NONE" })
vim.api.nvim_set_hl(0, "NonText", { bg = "NONE" })
vim.api.nvim_set_hl(0, "NormalFloat", { bg = "NONE" })
vim.api.nvim_set_hl(0, "NvimTreeNormal", { bg = "NONE" })
vim.api.nvim_set_hl(0, "NvimTreeEndOfBuffer", { bg = "NONE" })
