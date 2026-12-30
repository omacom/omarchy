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
-- go. Recheck after a reload or a monitor arrival, skipping a monitor whose
-- saved rule has already been applied on that connector and still matches.
--
-- Setting omarchy_monitor_panel_settings = false in hypr/monitors.lua leaves
-- that file alone in charge, GDK_SCALE included.

local paths = require("default.hypr.paths")

local STATE_FILE = paths.state_home .. "/omarchy/monitors/settings"

local M = {}

-- Saved rule last applied to each connector in this config load, updated via
-- hl.monitor so runtime panel edits and position = "auto" overrides stay in
-- sync. A monitor arriving after config load (such as on cold boot, before
-- Hyprland connects outputs) can land at its saved coordinates under
-- position = "auto"; without applying its rule once, a later monitor with an
-- explicit position pushes it aside.
local applied = {}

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

local function parse_position(position)
  if type(position) ~= "string" then
    return nil
  end
  local x, y = position:match("^(-?%d+)x(-?%d+)$")
  if not x then
    return nil
  end
  return tonumber(x), tonumber(y)
end

local function parse_mode(mode)
  if type(mode) ~= "string" then
    return nil
  end
  local width, height, rate = mode:match("^(%d+)x(%d+)@([%d.]+)[Hh][Zz]$")
  if not width then
    width, height, rate = mode:match("^(%d+)x(%d+)@([%d.]+)$")
  end
  if width then
    local hz = tonumber(rate)
    if not hz then
      return nil
    end
    return tonumber(width), tonumber(height), hz
  end
  width, height = mode:match("^(%d+)x(%d+)$")
  if width then
    return tonumber(width), tonumber(height), nil
  end
  return nil
end

-- Whether a monitor already runs at its saved mode, position and scale.
local function matches(monitor, saved)
  if saved.scale and math.abs((monitor.scale or 0) - saved.scale) > 0.001 then
    return false
  end

  if saved.position then
    local x, y = parse_position(saved.position)
    if not x or x ~= monitor.x or y ~= monitor.y then
      return false
    end
  end

  if saved.mode then
    local width, height, rate = parse_mode(saved.mode)
    if not width or width ~= monitor.width or height ~= monitor.height then
      return false
    end
    if rate and math.abs((monitor.refresh_rate or 0) - rate) > 0.5 then
      return false
    end
  end

  if saved.transform and saved.transform ~= (monitor.transform or 0) then
    return false
  end

  return true
end

-- Whether the connector's last applied rule already satisfies every saved field.
local function rule_matches(current, saved)
  if not current then
    return false
  end

  if saved.scale then
    local scale = tonumber(current.scale)
    if not scale or math.abs(scale - saved.scale) > 0.001 then
      return false
    end
  end

  if saved.position then
    local sx, sy = parse_position(saved.position)
    local cx, cy = parse_position(current.position)
    if not sx or not cx or cx ~= sx or cy ~= sy then
      return false
    end
  end

  if saved.mode then
    local sw, sh, sr = parse_mode(saved.mode)
    local cw, ch, cr = parse_mode(current.mode)
    if not sw or not cw or cw ~= sw or ch ~= sh then
      return false
    end
    if sr and (not cr or math.abs(cr - sr) > 0.5) then
      return false
    end
  end

  if saved.transform and current.transform ~= saved.transform then
    return false
  end

  return true
end

local function record(spec)
  if type(spec) ~= "table" or type(spec.output) ~= "string" then
    return
  end
  local output = spec.output
  if output == "" or output:match("^desc:") then
    return
  end
  if spec.disabled == true or (type(spec.mirror) == "string" and spec.mirror ~= "") then
    applied[output] = nil
    return
  end

  local entry = applied[output] or {}
  if spec.mode ~= nil then
    entry.mode = spec.mode
  end
  if spec.position ~= nil then
    entry.position = spec.position
  end
  if spec.scale ~= nil then
    entry.scale = spec.scale
  end
  if spec.transform ~= nil then
    entry.transform = spec.transform
  end
  applied[output] = entry
end

local prev = o.monitor_settings
local base_monitor = (prev and prev._wrapper == hl.monitor) and prev._base_monitor or hl.monitor
if type(base_monitor) == "function" then
  local function wrapped_monitor(spec)
    local result = base_monitor(spec)
    record(spec)
    return result
  end
  M._base_monitor = base_monitor
  M._wrapper = wrapped_monitor
  hl.monitor = wrapped_monitor
end

-- Only what was chosen: hl.monitor updates the connector's existing rule, so
-- anything never set in the panel keeps what hypr/monitors.lua gives it.
local function rule(name, saved)
  return { output = name, mode = saved.mode, position = saved.position, scale = saved.scale, transform = saved.transform }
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
-- hypr/monitors.lua would otherwise win; afterwards one whose saved rule is
-- already applied on its connector and that still runs as saved is left alone.
function M.apply(loading, only)
  if _G.omarchy_monitor_panel_settings == false then
    return
  end
  if loading and not only then
    applied = {}
  end
  local settings = load()

  local identities = o.workspaces.identities()
  for _, monitor in ipairs(hl.get_monitors()) do
    local saved = settings[identities[monitor.name]]
    if not monitor.is_mirror and saved and (not only or monitor.name == only)
        and (loading or not rule_matches(applied[monitor.name], saved) or not matches(monitor, saved)) then
      hl.monitor(rule(monitor.name, saved))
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

-- During config load an output leaving Mirror still reports itself as mirrored.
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
