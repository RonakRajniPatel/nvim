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
      hint = [[
         ^ ^Step^ ^ ^      ^ ^Debug
         out _H_ ^ ^ _L_ into  _c_ continue
         ^ ^ _J_ ^ ^       _<Esc>_ exit
         ^ ^over
      ]],
      config = {
        color = "pink",
        invoke_on_body = true,
        desc = "Debug Mode",
        hint = { type = "window" },
      },
      heads = {
        { "J", dap.step_over, { desc = "Step over" } },
        { "L", dap.step_into, { desc = "Step into" } },
        { "H", dap.step_out, { desc = "Step out" } },
        { "c", dap.continue, { desc = "Continue" } },
        { "<Esc>", nil, { exit = true, nowait = true, desc = "Exit debug mode" } },
      },
    })
  end,
}
