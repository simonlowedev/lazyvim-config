local M = {}

function M.switch()
  if vim.o.background == "light" then
    vim.cmd.colorscheme("catppuccin-latte")
  else
    vim.cmd.colorscheme("tokyonight-night")
  end
end

return M
