local Snacks = require("snacks")

local map = Snacks.keymap

map.set("n", "<Esc>", "<cmd>nohlsearch<CR>")

map.set("n", "-", "<cmd>Explore<CR>", { desc = "Netrw explorer" })

map.set("t", "<Esc><Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- Tabs
map.set("n", "<leader><tab><tab>", "<cmd>tabnew<CR>", { desc = "New tab" })
map.set("n", "<leader><tab>c", "<cmd>tabclose<CR>", { desc = "Close tab" })
map.set("n", "<leader><tab>o", "<cmd>tabonly<CR>", { desc = "Close other tabs" })

-- Buffers
map.set("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Next buffer" })
map.set("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Previous buffer" })
map.set("n", "<leader>bb", "<cmd>e #<CR>", { desc = "Switch to alternate buffer" })
map.set("n", "<leader>bd", function()
	Snacks.bufdelete()
end, { desc = "Delete Buffer" })
map.set("n", "<leader>bo", function()
	Snacks.bufdelete.other()
end, { desc = "Delete Other Buffers" })

-- Tmux
map.set("n", "<C-h>", "<cmd>TmuxNavigateLeft<CR>", { desc = "Go to left pane" })
map.set("n", "<C-j>", "<cmd>TmuxNavigateDown<CR>", { desc = "Go to lower pane" })
map.set("n", "<C-k>", "<cmd>TmuxNavigateUp<CR>", { desc = "Go to upper pane" })
map.set("n", "<C-l>", "<cmd>TmuxNavigateRight<CR>", { desc = "Go to right pane" })
map.set("n", "<C-\\>", "<cmd>TmuxNavigatePrevious<CR>", { desc = "Go to previous pane" })

-- Session
map.set("n", "<leader>qs", function()
	require("persistence").load()
end, { desc = "Restore session" })
map.set("n", "<leader>sq", function()
	require("persistence").select()
end, { desc = "Select session" })
map.set("n", "<leader>ql", function()
	require("persistence").load({ last = true })
end, { desc = "Last session" })
map.set("n", "<leader>qd", function()
	require("persistence").stop()
end, { desc = "Don't save session" })
