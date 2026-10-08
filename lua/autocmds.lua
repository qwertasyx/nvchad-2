require "nvchad.autocmds"

vim.o.autoread = true

local timer = vim.uv.new_timer()
timer:start(1000, 1000, vim.schedule_wrap(function()
  -- Avoid reloads while typing or using the command-line window.
  if vim.fn.mode() == "n" and vim.fn.getcmdwintype() == "" then
    vim.cmd "checktime"
  end
end))

vim.api.nvim_create_autocmd("VimLeavePre", {
  once = true,
  callback = function()
    timer:stop()
    timer:close()
  end,
})
