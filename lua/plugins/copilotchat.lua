return {
  {
    "CopilotC-Nvim/CopilotChat.nvim",
    keys = {
      {
        "<leader>ag",
        function()
          return require("CopilotChat").toggle()
        end,
        desc = "Copilot: Toggle",
        mode = { "n", "x" },
      },
      {
        "<leader>ax",
        function()
          return require("CopilotChat").reset()
        end,
        desc = "Copilot: Clear",
        mode = { "n", "x" },
      },
      {
        "<leader>aq",
        function()
          vim.ui.input({
            prompt = "Quick Chat: ",
          }, function(input)
            if input ~= "" then
              require("CopilotChat").ask(input)
            end
          end)
        end,
        desc = "Copilot: Quick Chat",
        mode = { "n", "x" },
      },
      {
        "<leader>ap",
        function()
          require("CopilotChat").select_prompt()
        end,
        desc = "Copilot: Prompt Actions",
        mode = { "n", "x" },
      },
      {
        "<leader>al",
        function()
          local line = vim.api.nvim_get_current_line()
          require("CopilotChat").open({
            context = line,
          })
        end,
        desc = "Copilot: Line as Context",
      },
      {
        "<leader>af",
        function()
          require("CopilotChat").open({
            buffer = vim.api.nvim_get_current_buf(),
          })
        end,
        desc = "Copilot: File as Context",
      },
    },
  },
}
