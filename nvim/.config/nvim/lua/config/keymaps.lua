-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "<S-n>", ":bprevious<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<S-o>", ":bnext<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<C-w>", function()
  Snacks.bufdelete()
end, { desc = "Delete Buffer" })

local function git_show(rev)
  local root = LazyVim.root.git()
  local lines = vim.fn.systemlist({ "git", "-C", root, "show", "--stat", "--patch", rev })
  if vim.v.shell_error ~= 0 then
    return vim.notify(table.concat(lines, "\n"), vim.log.levels.ERROR)
  end
  vim.cmd("vnew")
  vim.bo.buftype, vim.bo.bufhidden, vim.bo.swapfile = "nofile", "wipe", false
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.bo.filetype = "diff"
  vim.bo.modifiable = false
  vim.api.nvim_buf_set_name(0, "git-show://" .. rev)
  vim.keymap.set("n", "q", "<cmd>close<cr>", { buffer = true, desc = "Close" })
end

vim.keymap.set("n", "<leader>gc", function()
  git_show("HEAD")
end, { desc = "Git show HEAD (current commit)" })
vim.keymap.set("n", "<leader>gC", function()
  vim.ui.input({ prompt = "Commit: ", default = "HEAD" }, function(rev)
    if rev and rev ~= "" then
      git_show(rev)
    end
  end)
end, { desc = "Git show commit..." })
