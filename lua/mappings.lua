require "nvchad.mappings"

-- add yours here
local map = vim.keymap.set

-- ===============================
-- Tmux Navigation
-- ===============================
vim.api.nvim_set_keymap("n", "<C-h>", "<Cmd>TmuxNavigateLeft<CR>", { noremap = true, silent = true, desc = "Tmux Navigate Left" })
vim.api.nvim_set_keymap("n", "<C-j>", "<Cmd>TmuxNavigateDown<CR>", { noremap = true, silent = true, desc = "Tmux Navigate Down" })
vim.api.nvim_set_keymap("n", "<C-k>", "<Cmd>TmuxNavigateUp<CR>", { noremap = true, silent = true, desc = "Tmux Navigate Up" })
vim.api.nvim_set_keymap("n", "<C-l>", "<Cmd>TmuxNavigateRight<CR>", { noremap = true, silent = true, desc = "Tmux Navigate Right" })
vim.api.nvim_set_keymap("n", "<C-\\>", "<Cmd>TmuxNavigatePrevious<CR>", { noremap = true, silent = true, desc = "Tmux Navigate Previous" })

-- ===============================
-- General
-- ===============================
vim.keymap.set('n', '<C-s>', ':w<CR>', { noremap = true, silent = true, desc = "Save File" })
map("i", "jk", "<ESC>")
map("n","<C-d>","<C-d>zz")
map("n","<C-u>","<C-u>zz")

-- ===============================
-- Window Splits
-- ===============================
vim.keymap.set('n', '<leader>|', ':vsplit<CR>', { noremap = true, silent = true, desc = "Vertical Split" })
vim.keymap.set('n', '<leader>-', ':split<CR>', { noremap = true, silent = true, desc = "Horizontal Split" })
vim.keymap.set('n', '<C-w>', function()
  if vim.fn.winnr('$') == 1 then
    vim.cmd('bd')
  else
    vim.cmd('close')
  end
end, { noremap = true, silent = true, desc = "Close Window/Buffer" })

-- ===============================
-- LSP
-- ===============================
vim.api.nvim_set_keymap('n', 'K', '<Cmd>lua vim.lsp.buf.hover()<CR>', { noremap = true, silent = true, desc = "Hover Info" })
vim.api.nvim_set_keymap('n', 'gd', '<Cmd>lua vim.lsp.buf.definition()<CR>', { noremap = true, silent = true, desc = "Go to Definition" })
vim.api.nvim_set_keymap('n', '<leader>ca', '<Cmd>lua vim.lsp.buf.code_action()<CR>', { noremap = true, silent = true, desc = "Code Actions" })
vim.api.nvim_set_keymap('x', '<leader>ca', '<Cmd>lua vim.lsp.buf.range_code_action()<CR>', { noremap = true, silent = true, desc = "Range Code Actions" })
vim.api.nvim_set_keymap('n', '<space>r', ':lua vim.diagnostic.setloclist()<CR>', { noremap = true, silent = true, desc = "Diagnostics to Location List" })
vim.api.nvim_set_keymap('n', '<leader>l', [[<Cmd>lua require("conform").format({async = true})<CR>]], { noremap = true, silent = true, desc = "Format File" })

-- ===============================
-- Telescope (Double Leader)
-- ===============================
vim.api.nvim_set_keymap("n", "<leader><leader>", ":Telescope find_files<CR>", { noremap = true, silent = true, desc = "Telescope Find Files" })
vim.api.nvim_set_keymap("n", "<leader><leader>g", ":Telescope live_grep<CR>", { noremap = true, silent = true, desc = "Telescope Live Grep" })
vim.api.nvim_set_keymap("n", "<leader>gc", ":Telescope git_commits<CR>", {noremap=true, silent = true, desc = "Search Git Commits"})
vim.api.nvim_set_keymap("n", "<leader>gb", ":Telescope git_bcommits<CR>", {noremap=true, silent = true, desc = "Search Git Commits for File"})

-- ===============================
-- NvimTree
-- ===============================
vim.api.nvim_set_keymap('n', '<leader>ti', ':lua require("nvim-tree").toggle_gitignore()<CR>', { noremap = true, silent = true, desc = "Toggle Git Ignored Files" })

-- ===============================
-- Markdown Preview
-- ===============================
vim.api.nvim_set_keymap("n", "<leader>cp", "<Plug>MarkdownPreviewToggle", { noremap = false, silent = true, desc = "Toggle Markdown Preview" })

-- ===============================
-- Copilot Chat
-- ===============================
vim.api.nvim_set_keymap("n", "<leader>cc", ":CopilotChat<CR>", {noremap=true, silent = true, desc = "Open Copilot Chat"})
vim.api.nvim_set_keymap("n", "<leader>ci", ":CopilotChat Insert<CR>", {noremap=true, silent = true, desc = "Insert Copilot Chat Response"})

