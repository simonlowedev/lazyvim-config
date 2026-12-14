-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

Snacks.toggle({
  name = "Inline Completion",
  get = function()
    return not require("copilot.client").is_disabled()
  end,
  set = function(on)
    vim.cmd("Copilot " .. (on and "enable" or "disable"))
  end,
}):map("<leader>ai")

-- :Unlink + <leader>fU, from ~/Code/worktree-tools
local unlink = vim.fn.expand("~/Code/worktree-tools/nvim/unlink.lua")
if vim.uv.fs_stat(unlink) then
  dofile(unlink)
end
