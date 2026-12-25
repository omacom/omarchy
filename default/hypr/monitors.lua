-- Omarchy's monitor defaults: every monitor at its preferred mode, placed
-- automatically, at the scale Hyprland picks for it. The display panel's
-- choices for a monitor (default/hypr/monitor-settings.lua) and anything in
-- hypr/monitors.lua load after these and win.
local monitor = hl.monitor
local positions, order = {}, {}

-- Hyprland exposes live coordinates, but not whether a position is automatic.
hl.monitor = function(rule)
  if type(rule) == "table" and type(rule.output) == "string" then
    for i, output in ipairs(order) do
      if output == rule.output then
        table.remove(order, i)
        break
      end
    end
    order[#order + 1] = rule.output
    if type(rule.position) == "string" then
      positions[rule.output] = rule.position
    end
  end
  return monitor(rule)
end

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })

-- GDK_SCALE is the factor GTK draws its own UI at, which sizes X11/XWayland
-- windows: Omarchy leaves those unscaled by the compositor so they stay crisp.
-- 2 suits the high-density displays Omarchy assumes; a scale chosen in the
-- display panel replaces it with one following the lowest monitor scale.
hl.env("GDK_SCALE", "2")

function o.monitor_position(output)
  for i = #order, 1, -1 do
    local selector = order[i]
    local prefix = selector:match("^desc:%s*(.-)%s*$")
    if selector == output.name or (prefix and (output.description or ""):sub(1, #prefix) == prefix) then
      return positions[selector] or "auto"
    end
  end
  return positions[""] or "auto"
end
