-- Frosted glass from the glassy Starship (#14726), shared by Glassy windows and
-- the Glassy bar: whatever is behind a see-through surface is blurred.
local paths = require("default.hypr.paths")

return function()
  -- Blur costs every frame when the session renders on the CPU, so the Glassy
  -- toggles leave it as it is there: off, unless the user's own looknfeel.lua
  -- turned it on or Appearance turned animations back on.
  if o.software_rendering_defaults() then
    return
  end

  local no_animations_flag = io.open(paths.state_home .. "/omarchy/toggles/hypr/no-animations.lua", "r")
  local animations_off = no_animations_flag ~= nil
  if no_animations_flag then
    no_animations_flag:close()
  end

  hl.config({
    decoration = {
      blur = {
        enabled = not animations_off,
        size = 4,
        passes = 2,
        new_optimizations = true,
        xray = false,
        contrast = 1.0,
        brightness = 0.75,
        noise = 0.01,
        vibrancy = 0.35,
        vibrancy_darkness = 0.35,
        popups = true,
        -- Skip low-alpha pixels so Chromium/Electron context-menu drop shadows
        -- don't turn into a blurred halo, matching the Glassy layer rules.
        popups_ignorealpha = 0.3,
      },
    },
  })
end
