return {
  "nvimtools/hydra.nvim",
  dependencies = { "mfussenegger/nvim-dap" },
  keys = {
    { "<leader>d,", desc = "Debug Mode" },
  },
  config = function()
    local dap = require("dap")

    require("hydra")({
      name = "Debug",
      mode = "n",
      body = "<leader>d,",
      config = {
        color = "pink",
        invoke_on_body = true,
        desc = "Debug Mode",
        hint = {
          type = "window",
          position = "bottom-right",
          float_opts = { border = "rounded" },
        },
      },
      heads = {
        { "H", dap.step_out, { desc = "out" } },
        { "J", dap.step_over, { desc = "over" } },
        { "K", dap.step_back, { desc = "back" } },
        { "L", dap.step_into, { desc = "into" } },
        { "t", dap.toggle_breakpoint, { desc = "toggle breakpoint" } },
        { "T", dap.clear_breakpoints, { desc = "clear breakpoints" } },
        { "c", dap.continue, { desc = "continue" } },
        { "x", dap.terminate, { desc = "terminate" } },
        { "r", dap.repl.open, { exit = true, desc = "open repl" } },
        { "q", nil, { exit = true, nowait = true, desc = "exit" } },
      },
    })
  end,
}
