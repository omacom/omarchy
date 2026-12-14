-- Frosted glass from the glassy Starship (#14726), shared by Glassy windows,
-- the Glassy bar, and the Glassy dock: whatever is behind a see-through surface
-- is blurred.
local paths = require("default.hypr.paths")

local function toggle_enabled(name)
  local file = io.open(paths.state_home .. "/omarchy/toggles/hypr/" .. name .. ".lua", "r")
  if not file then
    return false
  end
  file:close()
  return true
end

return function()
  -- Blur costs every frame when the session renders on the CPU, so the Glassy
  -- toggles leave it as it is there: off, unless the user's own looknfeel.lua
  -- turned it on or Appearance turned animations back on.
  if o.software_rendering_defaults() then
    return
  end

  -- Only blur Wayland popups when bar-glassy (which uses PopupWindow menus) or
  -- window-glassy is enabled. Enabling dock-glassy alone has no popup surfaces
  -- and otherwise leaks global 2-pass blur onto every app's context menus.
  local blur_popups = toggle_enabled("bar-glassy") or toggle_enabled("window-glassy")

  hl.config({
    decoration = {
      blur = {
        enabled = true,
        size = 4,
        passes = 2,
        new_optimizations = true,
        xray = false,
        contrast = 1.0,
        brightness = 0.75,
        noise = 0.01,
        vibrancy = 0.35,
        vibrancy_darkness = 0.35,
        popups = blur_popups,
      },
    },
  })
end
