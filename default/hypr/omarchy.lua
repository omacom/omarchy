-- Omarchy Hyprland setup: helpers, defaults, and current theme overrides.

require("default.hypr.helpers")
local tiny = require("default.hypr.tiny")
local require_optional = require("default.hypr.require_optional")

-- Use Omarchy defaults, but don't edit these directly.
if not o.tiny() then
  require("default.hypr.autostart")
end
-- Before any monitor rule, so every one of them passes through it.
require("default.hypr.wide-gamut")
require("default.hypr.monitors")
require("default.hypr.monitor-workspaces")
if _G.omarchy_default_bindings ~= false then
  require("default.hypr.bindings.media")
  require("default.hypr.bindings.clipboard")
  require("default.hypr.bindings.input-method")
  require("default.hypr.bindings.jis")
  require("default.hypr.bindings.tiling")
  require("default.hypr.bindings.utilities")
  require("default.hypr.bindings.dictation")
  require_optional.module("default.hypr.bindings.applications")
end
if _G.omarchy_default_gestures ~= false then
  require("default.hypr.gestures")
end
require("default.hypr.envs")
require("default.hypr.looknfeel")
require("default.hypr.qconsole")
require("default.hypr.input")
require("default.hypr.windows")
require("default.hypr.pop")
require("default.hypr.dictation-backend")

-- Current theme overrides.
require_optional.module("omarchy.current.theme.hyprland")

-- Lighter defaults for a session that renders on the CPU, over the theme's.
require("default.hypr.software-rendering")

-- Adaptive single-column mobile windowing when running on a mobile form factor.
_G.omarchy_mobile_mode = _G.omarchy_form_factor == "mobile"
if _G.omarchy_mobile_mode then
  require("default.hypr.modes.mobile")
end

-- Tiny's lean look, over the theme's.
tiny.apply()
