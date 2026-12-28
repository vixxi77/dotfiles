local map = vim.keymap.set
local splits = function(fn)
  return function() require("smart-splits")[fn]() end
end

map("n", "<leader>e", "<cmd>NvimTreeToggle<cr>")
map("n", "<leader>E", "<cmd>NvimTreeFindFile<cr>")

map("n", "<C-p>", "<cmd>Telescope find_files<cr>")
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>")
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>")
map("n", "<leader>fw", "<cmd>Telescope grep_string<cr>")
map("n", "<leader>fb", "<cmd>Telescope buffers<cr>")
map("n", "<leader>fr", "<cmd>Telescope oldfiles<cr>")
map("n", "<leader>fs", "<cmd>Telescope git_status<cr>")

-- Git log pickers. The preview lists the files a commit touched, as full
-- paths from the repo root, then its diff; Enter opens the same in a tab
-- instead of checking the commit out.
local function git_show_cmd(sha)
  return { "git", "--no-pager", "show", "--stat=200,160", "-p", "--color=always", sha }
end

local function git_log_opts()
  local previewers = require("telescope.previewers")
  return {
    previewer = previewers.new_termopen_previewer({
      get_command = function(entry) return git_show_cmd(entry.value) end,
    }),
    attach_mappings = function(_, pmap)
      pmap({ "i", "n" }, "<CR>", function(prompt_bufnr)
        local entry = require("telescope.actions.state").get_selected_entry()
        require("telescope.actions").close(prompt_bufnr)
        vim.cmd("tabnew")
        vim.fn.termopen(git_show_cmd(entry.value))
      end)
      return true
    end,
  }
end

map("n", "<leader>fc", function() require("telescope.builtin").git_commits(git_log_opts()) end)
map("n", "<leader>fC", function() require("telescope.builtin").git_bcommits(git_log_opts()) end)

map("n", "]c", "<cmd>Gitsigns next_hunk<cr>")
map("n", "[c", "<cmd>Gitsigns prev_hunk<cr>")
map("n", "<leader>gp", "<cmd>Gitsigns preview_hunk<cr>")
map("n", "<leader>gd", "<cmd>Gitsigns diffthis<cr>")
map("n", "<leader>gr", "<cmd>Gitsigns reset_hunk<cr>")
map("n", "<leader>gs", "<cmd>Gitsigns stage_hunk<cr>")
map("n", "<leader>gb", "<cmd>Gitsigns blame_line<cr>")

map("n", "<leader>c", "<cmd>ClaudeCode<cr>")
map("n", "<leader>cf", "<cmd>ClaudeCodeFocus<cr>")
map("n", "<leader>cr", "<cmd>ClaudeCode --resume<cr>")
map("n", "<leader>cb", "<cmd>ClaudeCodeAdd %<cr>")
map("v", "<leader>cs", "<cmd>ClaudeCodeSend<cr>")
map("n", "<leader>ca", "<cmd>ClaudeCodeDiffAccept<cr>")
map("n", "<leader>cd", "<cmd>ClaudeCodeDiffDeny<cr>")
vim.api.nvim_create_autocmd("FileType", {
  pattern = "NvimTree",
  callback = function(ev)
    map("n", "<leader>cs", "<cmd>ClaudeCodeTreeAdd<cr>", { buffer = ev.buf })
  end,
})

map("n", "<C-h>", splits("move_cursor_left"))
map("n", "<C-j>", splits("move_cursor_down"))
map("n", "<C-k>", splits("move_cursor_up"))
map("n", "<C-l>", splits("move_cursor_right"))
map("t", "<C-h>", "<C-\\><C-n><cmd>lua require('smart-splits').move_cursor_left()<cr>")
map("t", "<C-l>", "<C-\\><C-n><cmd>lua require('smart-splits').move_cursor_right()<cr>")

map("n", "<A-h>", splits("resize_left"))
map("n", "<A-j>", splits("resize_down"))
map("n", "<A-k>", splits("resize_up"))
map("n", "<A-l>", splits("resize_right"))
map("t", "<A-h>", "<C-\\><C-n><cmd>lua require('smart-splits').resize_left()<cr>i")
map("t", "<A-l>", "<C-\\><C-n><cmd>lua require('smart-splits').resize_right()<cr>i")

map("t", "<Esc><Esc>", "<C-\\><C-n>")

map("n", "gd", "<Plug>(coc-definition)")
map("n", "gr", "<Plug>(coc-references)")
map("n", "gy", "<Plug>(coc-type-definition)")
map("n", "gi", "<Plug>(coc-implementation)")
map("n", "K", "<cmd>call CocAction('doHover')<cr>")
