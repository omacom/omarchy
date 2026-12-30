-- Each monitor's mode, position, scale and rotation as chosen in the display
-- panel, kept by the physical monitor rather than the port it's plugged into.
--
-- They live in a state file, one line per monitor ever set: its mode, position,
-- scale and transform, any of them empty when never chosen, then its identity (make,
-- model and serial, as monitor-workspaces names it). A dock renames its
-- connectors between plugs, so a rule naming DP-1 would hand one monitor's
-- mode to whatever turns up on that port next. omarchy-hyprland-monitor-persist
-- writes the file; nothing here writes it.
--
-- Applied while the config loads, after hypr/monitors.lua, so a choice made in
-- the panel wins over a rule written there and a reload settles on it in one
-- go. Recheck after a reload or a monitor arrival, skipping monitors already
-- running as saved.
--
-- Setting omarchy_monitor_panel_settings = false in hypr/monitors.lua leaves
-- that file alone in charge, GDK_SCALE included.

local paths = require("default.hypr.paths")

local function configured_position(monitor)
  return o.monitor_position and o.monitor_position(monitor) or "auto"
end

local STATE_FILE = paths.state_home .. "/omarchy/monitors/settings"

local M = {}

local explicit_gdk_scale = os.getenv("GDK_SCALE") or ""
if explicit_gdk_scale == "" then
  hl.env("GDK_SCALE", "2")
end

local function load()
  local settings = {}

  local file = io.open(STATE_FILE, "r")
  if not file then
    return settings
  end

  -- Mode, position, scale and transform, then the identity; lines saved before
  -- rotation was saved lack the transform.
  for line in file:lines() do
    local mode, position, scale, transform, identity = line:match("^([^\t]*)\t([^\t]*)\t([^\t]*)\t([^\t]*)\t([^\t]+)$")
    if not identity then
      mode, position, scale, identity = line:match("^([^\t]*)\t([^\t]*)\t([^\t]*)\t([^\t]+)$")
    end
    if identity then
      settings[identity] = {
        mode = mode ~= "" and mode or nil,
        position = position ~= "" and position or nil,
        scale = tonumber(scale),
        transform = tonumber(transform),
      }
    end
  end

  file:close()
  return settings
end

local function at_position(monitor, position)
  local x, y = position:match("^(-?%d+)x(-?%d+)$")
  return tonumber(x) == monitor.x and tonumber(y) == monitor.y
end

-- Whether a monitor already runs at its saved mode, position and scale.
local function matches(monitor, saved, position)
  if saved.scale and math.abs((monitor.scale or 0) - saved.scale) > 0.001 then
    return false
  end

  if position and position ~= "auto" and not at_position(monitor, position) then
    return false
  end

  if saved.mode then
    local width, height, rate = saved.mode:match("^(%d+)x(%d+)@?([%d.]*)$")
    if tonumber(width) ~= monitor.width or tonumber(height) ~= monitor.height then
      return false
    end
    if rate ~= "" and math.abs((monitor.refresh_rate or 0) - tonumber(rate)) > 0.5 then
      return false
    end
  end

  if saved.transform and saved.transform ~= (monitor.transform or 0) then
    return false
  end

  return true
end

-- Only what was chosen: hl.monitor updates the connector's existing rule, so
-- anything never set in the panel keeps what hypr/monitors.lua gives it.
local function rule(name, saved)
  return { output = name, mode = saved.mode, position = saved.position, scale = saved.scale, transform = saved.transform }
end

local function rectangle(monitor, saved, position)
  local x, y
  if position then
    local sx, sy = position:match("^(-?%d+)x(-?%d+)$")
    x, y = tonumber(sx), tonumber(sy)
  else
    x, y = monitor.x, monitor.y
  end
  local width, height = monitor.width, monitor.height
  local scale, transform = monitor.scale, monitor.transform

  if saved then
    if saved.mode then
      local sw, sh = saved.mode:match("^(%d+)x(%d+)")
      width, height = tonumber(sw), tonumber(sh)
    end
    scale = saved.scale or scale
    transform = saved.transform or transform
  end

  if not x or not y or not width or not height or not scale or scale <= 0 then
    return
  end
  if (transform or 0) % 2 == 1 then
    width, height = height, width
  end
  return { x = x, y = y, right = x + math.floor(width / scale + 0.5), bottom = y + math.floor(height / scale + 0.5) }
end

local function overlaps(rect, placed)
  for _, other in ipairs(placed) do
    if rect.x < other.right and other.x < rect.right and rect.y < other.bottom and other.y < rect.bottom then
      return true
    end
  end
  return false
end

-- GDK_SCALE is one value for the whole session, so it follows the lowest
-- monitor scale: XWayland apps end up a little small on denser screens rather
-- than oversized on the others. GTK only honors integers, so round it. A saved
-- scale still takes precedence over an explicit GDK_SCALE in hypr/monitors.lua.
local function set_gdk_scale(settings, identities)
  local lowest = nil
  local chosen = false

  for _, monitor in ipairs(hl.get_monitors()) do
    if not monitor.is_mirror then
      local saved = settings[identities[monitor.name]]
      chosen = chosen or (saved ~= nil and saved.scale ~= nil)
      local scale = (saved and saved.scale) or monitor.scale
      if scale and (not lowest or scale < lowest) then
        lowest = scale
      end
    end
  end

  if not chosen and explicit_gdk_scale ~= "" then
    hl.env("GDK_SCALE", explicit_gdk_scale, true)
  elseif lowest then
    hl.env("GDK_SCALE", tostring(math.max(1, math.floor(lowest + 0.5))), true)
  end
end

-- Apply the saved settings of the connected monitors, or just of `only`. While
-- the config loads every one is applied, since the rules just read from
-- hypr/monitors.lua would otherwise win; afterwards one already running as
-- saved is left alone.
function M.apply(loading, only)
  if _G.omarchy_monitor_panel_settings == false then
    return
  end
  local settings = load()

  local identities = o.workspaces.identities()
  local monitors = hl.get_monitors()
  local restoring, placed = {}, {}
  local automatic_neighbor = false
  for _, monitor in ipairs(monitors) do
    if not monitor.is_mirror then
      local saved = (not only or monitor.name == only) and settings[identities[monitor.name]]
      restoring[monitor.name] = saved
      if not saved or not saved.position then
        local position = configured_position(monitor)
        -- An automatic output is placed after the fixed ones by Hyprland.
        if position:match("^(-?%d+)x(-?%d+)$") then
          placed[#placed + 1] = rectangle(monitor, saved, loading and position or nil)
        elseif only and monitor.name ~= only then
          automatic_neighbor = true
          -- A previous arrival can already be at its saved position on auto.
          local previous = settings[identities[monitor.name]]
          if previous and previous.position and at_position(monitor, previous.position) then
            placed[#placed + 1] = rectangle(monitor)
          end
        end
      end
    end
  end

  -- Saved positions can come from different display sets. Let Hyprland place
  -- a conflicting output after the fixed ones, without forgetting its position.
  for _, monitor in ipairs(monitors) do
    local saved = restoring[monitor.name]
    if saved then
      local spec = rule(monitor.name, saved)
      local position = configured_position(monitor)
      if saved.position then
        local rect = rectangle(monitor, saved, saved.position)
        -- Pinning a matching position would move automatic neighbors behind it.
        if (rect and overlaps(rect, placed))
            or (automatic_neighbor and position == "auto" and at_position(monitor, saved.position)) then
          spec.position = "auto"
        else
          placed[#placed + 1] = rect
        end
      end
      if loading or (spec.position and position ~= spec.position) or not matches(monitor, saved, spec.position) then
        hl.monitor(spec)
      end
    end
  end

  set_gdk_scale(settings, identities)
end

-- Bring GDK_SCALE up to date after a save, without touching any monitor: the
-- command that saved has already applied the change, in the order it chose.
function M.update_gdk_scale()
  if _G.omarchy_monitor_panel_settings ~= false then
    set_gdk_scale(load(), o.workspaces.identities())
  end
end

M.apply(true)

-- During config load an output leaving Mirror still reports itself as mirrored,
-- and automatic placement has yet to settle.
hl.on("config.reloaded", function()
  M.apply(false)
end)

hl.on("hyprland.start", function()
  M.apply(false)
end)

hl.on("monitor.added", function(monitor)
  M.apply(false, monitor and monitor.name)
end)

-- The removed monitor is still listed during teardown; read the remaining
-- monitors once teardown has returned, without applying any monitor rules.
hl.on("monitor.removed", function()
  hl.timer(M.update_gdk_scale, { type = "oneshot", timeout = 1 })
end)

o.monitor_settings = M

return M
