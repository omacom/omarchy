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
-- A position is the monitor's last one, next to whichever monitors it had. With
-- others connected, monitor-arrangements says where it goes among them.
--
-- Applied while the config loads, after hypr/monitors.lua, so a choice made in
-- the panel wins over a rule written there and a reload settles on it in one
-- go. Recheck after a reload or a monitor arrival, skipping monitors already
-- running as saved.
--
-- Setting omarchy_monitor_panel_settings = false in hypr/monitors.lua leaves
-- that file alone in charge, GDK_SCALE included.

local arrangements = require("default.hypr.monitor-arrangements")
local paths = require("default.hypr.paths")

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

-- Port -> the position its monitor was given. One that Hyprland placed there by
-- itself still moves when another arrives.
local positioned = {}

local function is_at(monitor, position)
  local x, y = position:match("^(-?%d+)x(-?%d+)$")
  return tonumber(x) == monitor.x and tonumber(y) == monitor.y
end

local function in_position(monitor, position)
  return positioned[monitor.name] == position and is_at(monitor, position)
end

-- Whether monitors are on their way to a new position, next to one that was
-- never arranged.
local moving = false

-- Whether a monitor already runs at its saved mode, position and scale.
local function matches(monitor, saved)
  if saved.scale and math.abs((monitor.scale or 0) - saved.scale) > 0.001 then
    return false
  end

  if saved.position and not in_position(monitor, saved.position) then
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

-- Port -> the monitor last seen on it, since the config loaded.
local on_port = {}
local reloading = false

-- Hyprland keeps a port's rule until a reload. One reload clears every
-- replaced monitor's rule and starts this file over.
local function reload_if_replaced(settings, identities)
  if reloading then return end

  for name, identity in pairs(identities) do
    local previous = on_port[name]
    if identity ~= name and previous ~= identity and settings[previous] then
      reloading = true
      hl.exec_cmd("omarchy-hyprland-reload-guard paused || omarchy-restart-hyprctl")
      return
    end

    -- A missing description can be temporary. Keep the saved owner unless
    -- the anonymous monitor has a rule of its own under the port name.
    if identity ~= name or not settings[previous] or settings[name] then
      on_port[name] = identity
    end
  end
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

-- Apply the saved settings of the connected monitors, or just of `only` and
-- move the others to make room. While the config loads every one is applied,
-- since the rules just read from hypr/monitors.lua would otherwise win;
-- afterwards one already running as saved is left alone.
function M.apply(loading, only)
  if _G.omarchy_monitor_panel_settings == false then
    return
  end
  local settings = load()

  local identities = o.workspaces.identities()
  -- Only monitors with a saved position get a place, so all of these have settings.
  local places, arranged, connected = arrangements.places(settings, identities)
  for identity, position in pairs(places) do
    settings[identity].position = position
  end

  moving = false
  for _, monitor in ipairs(hl.get_monitors()) do
    local saved = settings[identities[monitor.name]]
    if not monitor.is_mirror and saved then
      local check = not only or monitor.name == only
      local misplaced = connected > 1 and saved.position and not in_position(monitor, saved.position)
      if misplaced or (check and (loading or not matches(monitor, saved))) then
        hl.monitor(rule(monitor.name, saved))
        positioned[monitor.name] = saved.position
        moving = moving or (misplaced and arranged < connected and not is_at(monitor, saved.position))
      end
    end
  end

  set_gdk_scale(settings, identities)
  reload_if_replaced(settings, identities)
end

-- Remember how the connected monitors are arranged, after the display panel
-- `moved` them: the position given to each, by port.
function M.remember(moved)
  arrangements.save(load(), o.workspaces.identities(), moved)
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

-- Only move monitors to their places, without checking their other settings.
local function move()
  M.apply(false, "")
end

-- Hyprland moves monitors with its next frame, and then places the ones never
-- arranged beside them. Where those end up can take another move.
hl.on("monitor.layout_changed", function()
  if moving then
    move()
  end
end)

-- The removed monitor is still listed during teardown; move the remaining
-- monitors once teardown has returned.
hl.on("monitor.removed", function()
  hl.timer(move, { type = "oneshot", timeout = 1 })
end)

o.monitor_settings = M

return M
