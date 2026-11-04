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
vim.api.nvim_set_hl(0, "NvimTreeGitFileNewHL", { fg = "#73c991" })
vim.api.nvim_set_hl(0, "NvimTreeGitFolderNewHL", { fg = "#73c991" })
vim.api.nvim_set_hl(0, "NvimTreeGitFileDirtyHL", { fg = "#e2c08d" })
vim.api.nvim_set_hl(0, "NvimTreeGitFolderDirtyHL", { fg = "#e2c08d" })
vim.api.nvim_set_hl(0, "NvimTreeGitFileStagedHL", { fg = "#73c991" })
vim.api.nvim_set_hl(0, "NvimTreeGitFolderStagedHL", { fg = "#73c991" })
vim.api.nvim_set_hl(0, "NvimTreeGitFileDeletedHL", { fg = "#c74e39" })
vim.api.nvim_set_hl(0, "NvimTreeGitFileRenamedHL", { fg = "#73c991" })
vim.api.nvim_set_hl(0, "GitSignsAdd", { fg = "#73c991" })
vim.api.nvim_set_hl(0, "GitSignsChange", { fg = "#e2c08d" })
vim.api.nvim_set_hl(0, "GitSignsDelete", { fg = "#c74e39" })
