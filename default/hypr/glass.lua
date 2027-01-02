-- Frosted glass from the glassy Starship (#14726), shared by Glassy windows and
-- the Glassy bar: whatever is behind a see-through surface is blurred.
local paths = require("default.hypr.paths")

return function()
  -- Saved Glassy toggles load after Tiny and software rendering turn blur off.
  if o.tiny() or o.software_rendering_defaults() then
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
        -- Floating windows otherwise recompute live blur every frame. Cached
        -- blur samples the wallpaper, which is the same trade tiled windows
        -- already make.
        xray = true,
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
