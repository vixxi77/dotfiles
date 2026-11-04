local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  { "jiangmiao/auto-pairs" },
  { "sphamba/smear-cursor.nvim", opts = {} },
  { "neoclide/coc.nvim", branch = "release" },

  {
    "nvim-tree/nvim-tree.lua",
    cmd = { "NvimTreeToggle", "NvimTreeFocus", "NvimTreeFindFile" },
    opts = {
      view = { width = 30, side = "left" },
      hijack_cursor = true,
      update_focused_file = { enable = true },
      renderer = {
        highlight_git = "name",
        icons = {
          show = { file = false, folder = false, folder_arrow = true, git = false },
          glyphs = { folder = { arrow_closed = ">", arrow_open = "v" } },
        },
        indent_markers = { enable = true },
      },
      git = { enable = true, ignore = false },
      filters = { dotfiles = false, custom = { "^.git$" } },
    },
  },

  {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    opts = {
      terminal_cmd = vim.fn.expand("~/.local/bin/claude"),
      terminal = {
        split_side = "right",
        split_width_percentage = 0.35,
        provider = "snacks",
        auto_insert = true,
      },
      diff_opts = { layout = "vertical" },
    },
  },

  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    cmd = "Telescope",
    opts = {
      defaults = {
        prompt_prefix = "> ",
        selection_caret = "> ",
        layout_strategy = "horizontal",
        layout_config = { width = 0.9, preview_width = 0.55 },
      },
    },
  },

  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    cmd = "Gitsigns",
    opts = {
      signs = {
        add = { text = "+" },
        change = { text = "~" },
        delete = { text = "_" },
        topdelete = { text = "-" },
        changedelete = { text = "~" },
        untracked = { text = "+" },
      },
      signcolumn = true,
    },
  },

  {
    "mrjones2014/smart-splits.nvim",
    opts = { ignored_filetypes = {} },
  },
}, {
  ui = { icons = {} },
  change_detection = { notify = false },
})
