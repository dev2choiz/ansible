---@class CoreKeymaps
local M = {}

function M.config_keymaps()
  Snacks.toggle({
    name = "transparency",
    get = function() return require("core.transparency.transparency").enabled end,
    set = function() require("core.transparency.transparency").toggle() end,
    wk_desc = {
      enabled = "Disable ",
      disabled = "Enable ",
    },
  }):map("<leader>ut")

  Snacks.toggle({
    name = "system clipboard",
    get = function() return vim.tbl_contains(vim.opt.clipboard:get(), "unnamedplus") end,
    set = function(state) vim.opt.clipboard = state and "unnamedplus" or "" end,
    wk_desc = {
      enabled = "Disable ",
      disabled = "Enable ",
    },
  }):map("<leader>uC")
end

return M
