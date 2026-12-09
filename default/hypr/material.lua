-- What a theme's windows are made of. omarchy-theme-set-templates resolves the
-- material from default/materials, ~/.config/omarchy/materials, the theme's
-- material.toml and its colors.toml, checks every value against its range,
-- and writes this call into the theme's material.lua. That loads after the
-- theme's hyprland.lua and before the user's looknfeel.lua and the toggles, so
-- those still have the last word. Only the keys a material sets are applied.

-- Material keys that are a Hyprland option as they are.
local OPTIONS = {
  border_size = "general.border_size",
  gaps_in = "general.gaps_in",
  gaps_out = "general.gaps_out",
  rounding = "decoration.rounding",
  rounding_power = "decoration.rounding_power",
  dim_inactive = "decoration.dim_inactive",
  dim_strength = "decoration.dim_strength",
  shadow_range = "decoration.shadow.range",
  shadow_power = "decoration.shadow.render_power",
  shadow_sharp = "decoration.shadow.sharp",
}

local BLUR_OPTIONS = {
  blur_size = "size",
  blur_passes = "passes",
  blur_noise = "noise",
  blur_contrast = "contrast",
  blur_brightness = "brightness",
  blur_vibrancy = "vibrancy",
  blur_vibrancy_darkness = "vibrancy_darkness",
  glass_size = "glass.size",
  glass_refraction = "glass.refraction",
  glass_roughness = "glass.roughness",
  acrylic_bulb = "acrylic.bulb",
  acrylic_refraction = "acrylic.refraction",
  acrylic_aberration = "acrylic.aberration",
  acrylic_clarity = "acrylic.clarity",
}

local MOTIONS = {
  glide = { curve = { { 0.22, 1 }, { 0.36, 1 } }, windows = 3.6, open = 3.8, close = 1.6, pop = "popin 90%", layers = 3.2 },
  snap = { curve = { { 0.12, 0.95 }, { 0.2, 1 } }, windows = 1.8, open = 2.0, close = 0.9, pop = "popin 94%", layers = 1.8 },
  spring = { curve = { { 0.34, 1.36 }, { 0.64, 1 } }, windows = 4.2, open = 4.4, close = 1.4, pop = "popin 80%", layers = 3.4 },
}

local function set(config, path, value)
  local parent, last = config, nil
  for key in path:gmatch("[^.]+") do
    if last then
      parent[last] = parent[last] or {}
      parent = parent[last]
    end
    last = key
  end
  parent[last] = value
end

local function round(value)
  return math.floor(value + 0.5)
end

local function rgba(hex, alpha)
  return string.format("rgba(%s%02x)", hex, round(alpha * 255))
end

-- background is the theme's background as #rrggbb, which tints acrylic glass,
-- so the same material reads on a light theme and a dark one.
return function(m, background)
  local config = {}
  for key, path in pairs(OPTIONS) do
    if m[key] ~= nil then
      set(config, path, m[key])
    end
  end

  -- The shadow falls away from the light, which comes from light_angle in
  -- degrees counterclockwise from the right: 135 is the upper left. Its lift
  -- is how far, in pixels, the shadow falls from the window.
  if m.shadow_range then
    local light = math.rad(m.light_angle or 135)
    local lift = m.shadow_lift or 0
    set(config, "decoration.shadow.enabled", m.shadow_range > 0)
    set(config, "decoration.shadow.offset", { round(-math.cos(light) * lift), round(math.sin(light) * lift) })
    if m.shadow_alpha then
      set(config, "decoration.shadow.color", rgba("000000", m.shadow_alpha))
    end
  end

  -- Blur costs every frame when the session renders on the CPU, so a material
  -- leaves it off there, as Glassy does (default/hypr/glass.lua).
  if m.blur_variant and m.blur_variant ~= "none" and not o.software_rendering_defaults() then
    set(config, "decoration.blur.enabled", true)
    set(config, "decoration.blur.variant", m.blur_variant)
    for key, path in pairs(BLUR_OPTIONS) do
      if m[key] ~= nil then
        set(config, "decoration.blur." .. path, m[key])
      end
    end
    if m.acrylic_tint_alpha then
      set(config, "decoration.blur.acrylic.tint", rgba(background:sub(2), m.acrylic_tint_alpha))
    end
  end

  hl.config(config)

  local motion = MOTIONS[m.motion]
  if not motion then
    return
  end
  hl.curve("material", { type = "bezier", points = motion.curve })
  hl.animation({ leaf = "windows", enabled = true, speed = motion.windows, bezier = "material" })
  hl.animation({ leaf = "windowsIn", enabled = true, speed = motion.open, bezier = "material", style = motion.pop })
  hl.animation({ leaf = "windowsOut", enabled = true, speed = motion.close, bezier = "linear", style = motion.pop })
  hl.animation({ leaf = "border", enabled = true, speed = motion.windows, bezier = "material" })
  hl.animation({ leaf = "layers", enabled = true, speed = motion.layers, bezier = "material" })
  hl.animation({ leaf = "layersIn", enabled = true, speed = motion.layers, bezier = "material", style = "fade" })
end
