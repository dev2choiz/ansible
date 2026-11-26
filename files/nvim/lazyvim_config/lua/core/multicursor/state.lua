local state = require("core.state.init").get_multicursor()

local M = {}

-- Temporarily use vim-visual-multi until the native multicursor crash
-- in visual mode is fixed in Neovim.
-- https://github.com/jake-stewart/multicursor.nvim/issues/156
-- local defaultPlugin = "multicursors.nvim"
local defaultPlugin = "vim-visual-multi"

local plugin_key = "plugin"

function M.get_plugin()
  return state.get(plugin_key, defaultPlugin)
end

function M.set_plugin(v)
  return state.set(plugin_key, v)
end

function M.is_vim_visual_multi()
  return M.get_plugin() == "vim-visual-multi"
end
function M.is_multicursors_nvim()
  return M.get_plugin() == "multicursors.nvim"
end

local transitions = {
  ["vim-visual-multi"] = "multicursors.nvim",
  ["multicursors.nvim"] = "native",
  ["native"] = "vim-visual-multi",
}

function M.toggle_plugin()
  local next_plugin = transitions[M.get_plugin()] or defaultPlugin
  M.set_plugin(next_plugin)
  return next_plugin
end

return M
