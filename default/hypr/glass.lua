-- Frosted glass material system, shared by Glassy windows, the Glassy bar, and
-- the Glassy dock: whatever is behind a see-through surface is deeply blurred.
-- Hairline specular rim borders, soft elevation shadows, and gentle inactive
-- dimming complete the material; corner rounding stays with looknfeel.lua and
-- the theme, and Quickshell mirrors it.
return function()
  -- Blur and shadows cost every frame when the session renders on the CPU, so
  -- the Glassy toggles leave them as they are there: off, unless the user's own
  -- looknfeel.lua turned them on or Appearance turned animations back on.
  if o.software_rendering_defaults() then
    return
  end

  hl.config({
    general = {
      border_size = 1,
      col = {
        active_border = "rgba(cdd6f438)",
        inactive_border = "rgba(cdd6f412)",
      },
    },

    decoration = {
      dim_inactive = true,
      dim_strength = 0.08,

      shadow = {
        enabled = true,
        range = 24,
        render_power = 4,
        color = "rgba(00000045)",
        color_inactive = "rgba(00000025)",
      },

      blur = {
        enabled = true,
        size = 6,
        passes = 2,
        new_optimizations = true,
        xray = false,
        contrast = 1.05,
        brightness = 0.92,
        noise = 0.015,
        vibrancy = 0.20,
        vibrancy_darkness = 0.20,
        popups = true,
      },
    },
  })
end
