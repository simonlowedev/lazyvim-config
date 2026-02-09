return {
  "coder/claudecode.nvim",
  dependencies = { "folke/snacks.nvim" },
  config = true,
  keys = {
    { "<leader>a", nil, desc = "ai" },
    { "<leader>ac", "<cmd>ClaudeCode<cr>", desc = "Claude: Toggle" },
    -- { "<leader>af", "<cmd>ClaudeCodeFocus<cr>", desc = "Focus Claude" },
    { "<leader>ar", "<cmd>ClaudeCode --resume<cr>", desc = "Claude: Resume" },
    { "<leader>aC", "<cmd>ClaudeCode --continue<cr>", desc = "Claude: Continue" },
    -- { "<leader>am", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select model (ClaudeCode)" },
    { "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", desc = "Claude: Add Current Buffer" },
    { "<leader>as", "<cmd>ClaudeCodeSend<cr>", mode = "v", desc = "Claude: Send Selection" },
    {
      "<leader>as",
      "<cmd>ClaudeCodeTreeAdd<cr>",
      desc = "Add file",
      ft = { "NvimTree", "neo-tree", "oil", "minifiles", "netrw" },
    },
    -- Diff management
    { "<leader>aA", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Claude: Accept Diff" },
    { "<leader>aD", "<cmd>ClaudeCodeDiffDeny<cr>", desc = "Claude: Deny Diff" },
  },
  opts = {
    terminal = {
      split_width_percentage = 0.4,
    },
  },
}
