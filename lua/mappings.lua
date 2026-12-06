require "nvchad.mappings"

-- disable some default mappings
local nomap = vim.keymap.del
-- nomap("n", "<leader>fm")

-- add yours here

local map = vim.keymap.set

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

map("i", "<C-s>", "<ESC>:w<CR>", { desc = "Save in insert mode" })
map("n", "<C-n>", ":Telescope git_files <CR>", { desc = "Telescope Files" })

-- movement
map("n", "<C-u>", "<C-u>zz", { desc = "move up" })
map("n", "<C-d>", "<C-d>zz", { desc = "move down" })

-- lsp stuff
map("n", "K", function()
  vim.lsp.buf.hover { border = "rounded" }
end, { desc = "LSP Hover" })

map("n", "<leader>ls", function()
  vim.lsp.buf.signature_help { border = "rounded" }
end, { desc = "LSP Signature Help" })

map("n", "<leader>lf", function()
  vim.diagnostic.open_float { border = "rounded" }
end, { desc = "LSP Signature Help" })

-- git (per-buffer hunk mappings live in configs/gitsigns.lua)
map("n", "<leader>gv", "<cmd>DiffviewOpen<CR>", { desc = "Git diff view (all changes)" })
map("n", "<leader>gh", "<cmd>DiffviewFileHistory %<CR>", { desc = "Git history of current file" })
map("n", "<leader>gH", "<cmd>DiffviewFileHistory<CR>", { desc = "Git history of repo" })
map("v", "<leader>gh", ":DiffviewFileHistory<CR>", { desc = "Git history of selection" })

-- formatter
map("n", "gf", function()
  require("conform").format { lsp_fallback = true }
end, { desc = "format files" })

-- Copilot
map("i", "<C-l>", function()
  vim.fn.feedkeys(vim.fn["copilot#Accept"](), "")
end, {
  desc = "Copilot Accept",
  replace_keycodes = true,
  nowait = true,
  silent = true,
  expr = true,
  noremap = true,
})
