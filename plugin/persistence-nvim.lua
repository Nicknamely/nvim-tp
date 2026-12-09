vim.pack.add({"https://github.com/folke/persistence.nvim"})

local persistence = require("persistence")

persistence.setup({

  dir = vim.fn.stdpath("state") .. "/sessions/", -- directory where session files are saved
  -- minimum number of file buffers that need to be open to save
  -- Set to 0 to always save
  need = 1,
  branch = true, -- use git branch to save session
})
-- load the session for the current directory
vim.keymap.set("n", "<leader>qs", function() persistence.load() end)

-- select a session to load
vim.keymap.set("n", "<leader>fs", function()persistence.select() end)

-- load the last session
vim.keymap.set("n", "<leader>ql", function() persistence.load({ last = true }) end)

-- stop Persistence => session won't be saved on exit
vim.keymap.set("n", "<leader>qd", function() persistence.stop() end)
