require("default.hypr.helpers")
local paths = require("default.hypr.paths")
local require_all = require("default.hypr.require_all")

o.with_default_bindings(function()
  require_all.files(paths.omarchy_path .. "/default/hypr/bindings", "default.hypr.bindings")
end)
