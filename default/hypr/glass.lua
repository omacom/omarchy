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
      },
    },
  })

  -- Hyprland's blur is global: on for a glassy bar or dock, it also blurs
  -- behind every window that doesn't mark itself opaque, which is every
  -- Chromium and Electron app. Each such window makes its monitor redraw and
  -- re-blur whole whenever anything beneath it changes, every frame of a video
  -- wallpaper. Keep window blur off by default when neither Glassy windows
  -- nor the user's looknfeel.lua enabled it.
  local window_glassy = io.open(paths.state_home .. "/omarchy/toggles/hypr/window-glassy.lua", "r")
  if window_glassy then
    window_glassy:close()
  elseif not animations_off and not o.blur_before_glass then
    hl.window_rule({ name = "omarchy-layer-glass-no-window-blur", enabled = true })
  end
end
