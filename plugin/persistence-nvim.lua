vim.pack.add({"https://github.com/folke/persistence.nvim"})

local persistence = require("persistence")

persistence.setup({

  dir = vim.fn.stdpath("state") .. "/sessions/", -- directory where session files are saved
  -- minimum number of file buffers that need to be open to save
  -- Set to 0 to always save
  need = 1,
  branch = true, -- use git branch to save session
})
-- Save the session when the last UI disconnects, e.g. when the terminal is
-- closed while the server keeps running via `silent detach!`. A normal `:qall`
-- still saves through persistence's VimLeavePre handler.
local function has_file_buffer()
  local bufs = vim.tbl_filter(function(buf)
    if vim.bo[buf].buftype ~= "" or vim.tbl_contains({ "gitcommit", "gitrebase", "jj" }, vim.bo[buf].filetype) then
      return false
    end
    return vim.api.nvim_buf_get_name(buf) ~= ""
  end, vim.api.nvim_list_bufs())
  return #bufs >= 1
end

vim.api.nvim_create_autocmd("UILeave", {
  group = vim.api.nvim_create_augroup("persistence-detach", { clear = true }),
  desc = "Save session when the last UI disconnects",
  callback = function()
    if vim.v.exiting ~= vim.NIL then
      return
    end

    vim.schedule(function()
      if #vim.api.nvim_list_uis() > 0 then
        return
      end

      if persistence.active() and has_file_buffer() then
        persistence.save()
      end
    end)
  end,
})
