-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set({ "n", "v" }, "d", '"_d', {
  desc = "Delete without yanking",
})

vim.keymap.set("n", "<leader>L", function()
  Snacks.dashboard()
end, { desc = "Open Dashboard" })

-- Move macro recording to <leader>q and disable bare 'q'
vim.keymap.set("n", "<leader>qm", "q", { desc = "Record macro" })
vim.keymap.set("n", "q", "<Nop>", { desc = "Disable accidental macro recording" })

Snacks.toggle({
  name = "Raised Exceptions",
  get = function()
    return require("dap").defaults.debugpy.exception_breakpoints ~= "default"
  end,
  set = function(enabled)
    local dap = require("dap")
    local filters = enabled and { "raised", "uncaught" } or "default"
    dap.defaults.debugpy.exception_breakpoints = filters
    if dap.session() and dap.session().config.type == "debugpy" then
      dap.set_exception_breakpoints(filters)
    end
  end,
}):map("<leader>dE")
