-- Frosted glass from the glassy Starship (#14726), shared by Glassy windows,
-- the Glassy bar, and the Glassy dock: whatever is behind a see-through surface
-- is blurred.
return function(opts)
  -- Blur costs every frame when the session renders on the CPU, so the Glassy
  -- toggles leave it as it is there: off, unless the user's own looknfeel.lua
  -- turned it on or Appearance turned animations back on.
  if o.software_rendering_defaults() then
    return
  end

  local blur = {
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
  }

  -- Only opt into global Wayland popup blur when a toggle with translucent
  -- popups asks for it; omit the key otherwise so dock-glassy neither leaks
  -- blur onto every app's context menus nor clobbers looknfeel.lua.
  if opts and opts.popups then
    blur.popups = true
  end

  hl.config({
    decoration = {
      blur = blur,
    },
  })
end
