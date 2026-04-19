--- inir.nvim — iNiR Material You colorscheme for Neovim
--- Reads palette.json + terminal.json from the iNiR theming pipeline
--- and applies a fully dynamic, transparent colorscheme.
---@class inir
---@field config inir.Config
local M = {}

--- Load and apply the colorscheme
function M.load()
  local config = require("inir.config").resolve()
  local palette = require("inir.palette").load(config)
  require("inir.highlights").apply(palette, config)
  require("inir.terminal").apply(palette)

  vim.g.colors_name = "inir"

  -- Start the file watcher for live reloading (if not already started)
  if config.live_reload then
    require("inir.watcher").start(config)
  end
end

--- Configure the plugin.  Call this from your lazy plugin spec's opts.
---@param opts? inir.Config
function M.setup(opts)
  require("inir.config").setup(opts)
end

return M
