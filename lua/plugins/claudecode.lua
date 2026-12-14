return {
  "coder/claudecode.nvim",
  dependencies = { "folke/snacks.nvim" },
  config = true,
  -- server must be up before /ide, not on first keypress
  event = "VeryLazy",
  keys = {
    { "<leader>a", nil, desc = "ai" },
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Claude: Add Current Buffer" },
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Claude: Send Selection" },
    {
      "<leader>as",
      "<cmd>ClaudeCodeTreeAdd<cr>",
      desc = "Claude: Add File",
      ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
    },
    -- Diff management
    { "<leader>aA", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Claude: Accept Diff" },
    { "<leader>aD", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Claude: Deny Diff" },
  },
  opts = {
    -- claude runs in its own tmux window; connect with /ide
    terminal = { provider = "none" },
  },
}
