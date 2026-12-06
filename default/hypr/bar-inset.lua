-- Floating windows stay below the top bar.
--
-- The bar reserves its thickness as an exclusive zone, but Hyprland applies
-- that only to tiled windows: a floating one can be dragged or resized into
-- the bar's strip, where the top-layer bar surface covers its titlebar and
-- top controls. So whenever a window opens, is floated, or moves, clamp its
-- top edge to the bar's thickness on its monitor. Pinned and fullscreen
-- windows are left alone: the user asked for those above everything.

local paths = require("default.hypr.paths")

local DEFAULT_BAR_SIZE = 26

-- The top bar's thickness in pixels, or 0 when there is no top bar to stay
-- below: the bar hidden (toggles/bar-off), or placed on another edge.
local function bar_top_inset()
  local hidden = io.open(paths.state_home .. "/omarchy/toggles/bar-off", "r")
  if hidden then
    hidden:close()
    return 0
  end

  -- The bar's position and size come from the active theme's shell.toml
  -- ([bar] position, size-horizontal), as the shell reads them.
  local position, size = "top", DEFAULT_BAR_SIZE
  local file = io.open(paths.state_home .. "/omarchy/current/theme/shell.toml", "r")
  if file then
    local in_bar = false
    for raw in file:lines() do
      local line = raw:gsub("#.*$", ""):gsub("^%s+", ""):gsub("%s+$", "")
      if line:sub(1, 1) == "[" then
        in_bar = line == "[bar]"
      elseif in_bar then
        local key, value = line:match("^(%S+)%s*=%s*(.-)$")
        if key == "position" then
          position = value:gsub('^["\']', ""):gsub('["\']$', "")
        elseif key == "size-horizontal" then
          local n = tonumber(value)
          if n and n > 0 then size = n end
        end
      end
    end
    file:close()
  end

  if position ~= "top" then
    return 0
  end
  return size
end

local function clamp_below_bar(address)
  if type(address) == "table" then
    address = address.address
  end
  if not address then
    return
  end
  local inset = bar_top_inset()
  if inset <= 0 then
    return
  end
  for _, window in ipairs(hl.get_windows()) do
    if window.address == address and window.floating and not window.pinned
      and (window.fullscreen or 0) == 0 then
      local monitor = window.monitor
      if monitor and monitor.y then
        local floor_y = monitor.y + inset
        if window.at.y < floor_y then
          hl.dispatch(hl.dsp.window.move({ window = address, x = window.at.x, y = floor_y }))
        end
      end
    end
  end
end

hl.on("openwindow", clamp_below_bar)
hl.on("changefloatingmode", clamp_below_bar)
hl.on("movewindowv2", clamp_below_bar)
