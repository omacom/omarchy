-- Each monitor's mode, position, scale and rotation as chosen in the display
-- panel, kept by the physical monitor rather than the port it's plugged into.
--
-- They live in a state file, one line per monitor ever set: its mode, position,
-- scale, transform and optional docked scale (for internal panels), any of them
-- empty when never chosen, then its identity (make, model and serial, as
-- monitor-workspaces names it). A dock renames its connectors between plugs, so
-- a rule naming DP-1 would hand one monitor's mode to whatever turns up on that
-- port next. omarchy-hyprland-monitor-persist writes the file; nothing here
-- writes it.
--
-- Applied while the config loads, after hypr/monitors.lua, so a choice made in
-- the panel wins over a rule written there and a reload settles on it in one
-- go. Recheck after a reload or a monitor arrival, skipping monitors already
-- running as saved.
--
-- Setting omarchy_monitor_panel_settings = false in hypr/monitors.lua leaves
-- that file alone in charge, GDK_SCALE included.

local paths = require("default.hypr.paths")

local STATE_FILE = paths.state_home .. "/omarchy/monitors/settings"
local UNDOCK_GRACE_MS = 3000
local UNDOCK_SLEEP_POLL_MS = 5000

local M = {}

local pending_undock = nil
local waiting_for_wake = false
local undocked_scale_fallback = {}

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

  -- Mode, position, scale, transform and optional docked scale, then the
  -- identity; lines saved before rotation was saved lack the transform.
  for line in file:lines() do
    local mode, position, scale, transform, docked_scale, identity =
      line:match("^([^\t]*)\t([^\t]*)\t([^\t]*)\t([^\t]*)\t([^\t]*)\t([^\t]+)$")
    if not identity then
      docked_scale = nil
      mode, position, scale, transform, identity =
        line:match("^([^\t]*)\t([^\t]*)\t([^\t]*)\t([^\t]*)\t([^\t]+)$")
    end
    if not identity then
      transform = nil
      mode, position, scale, identity =
        line:match("^([^\t]*)\t([^\t]*)\t([^\t]*)\t([^\t]+)$")
    end
    if identity then
      settings[identity] = {
        mode = mode ~= "" and mode or nil,
        position = position ~= "" and position or nil,
        scale = tonumber(scale),
        transform = tonumber(transform),
        docked_scale = tonumber(docked_scale),
      }
    end
  end

  file:close()
  return settings
end

local function is_internal(name)
  return name ~= nil and (name:match("^eDP%-") or name:match("^LVDS%-") or name:match("^DSI%-")) ~= nil
end

local function is_external(monitor, gone)
  return monitor ~= nil
    and monitor.name ~= gone
    and monitor.name ~= "FALLBACK"
    and monitor.enabled ~= false
    and not monitor.is_mirror
    and not is_internal(monitor.name)
end

local function get_monitors()
  if type(hl.get_monitors) ~= "function" then
    return nil
  end
  local monitors = hl.get_monitors()
  return type(monitors) == "table" and monitors or nil
end

local function get_identities()
  local workspaces = o and o.workspaces
  if type(workspaces) ~= "table" or type(workspaces.identities) ~= "function" then
    return {}
  end
  local identities = workspaces.identities()
  return type(identities) == "table" and identities or {}
end

local function has_external(monitors, gone)
  if type(monitors) ~= "table" then
    return false
  end
  for _, monitor in ipairs(monitors) do
    if is_external(monitor, gone) then
      return true
    end
  end
  return false
end

local function effective_saved(monitor, saved, docked)
  local scale = (is_internal(monitor.name) and docked) and (saved.docked_scale or saved.scale) or saved.scale
  if saved.mode == nil and saved.position == nil and scale == nil and saved.transform == nil then
    return nil
  end
  return {
    mode = saved.mode,
    position = saved.position,
    scale = scale,
    transform = saved.transform,
  }
end

-- Whether a monitor already runs at its saved mode, position and scale.
local function matches(monitor, saved)
  if type(saved.scale) == "number" and math.abs((monitor.scale or 0) - saved.scale) > 0.001 then
    return false
  end

  if saved.position then
    local x, y = saved.position:match("^(-?%d+)x(-?%d+)$")
    if tonumber(x) ~= monitor.x or tonumber(y) ~= monitor.y then
      return false
    end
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

-- GDK_SCALE is one value for the whole session, so it follows the lowest
-- monitor scale: XWayland apps end up a little small on denser screens rather
-- than oversized on the others. GTK only honors integers, so round it. A saved
-- scale still takes precedence over an explicit GDK_SCALE in hypr/monitors.lua.
local function set_gdk_scale(settings, identities, monitors, docked, overrides, force_chosen)
  local lowest = nil
  local chosen = force_chosen == true

  for _, monitor in ipairs(monitors) do
    if not monitor.is_mirror and monitor.enabled ~= false then
      local saved = settings[identities[monitor.name]]
      local effective = saved and effective_saved(monitor, saved, docked)
      chosen = chosen or (effective ~= nil and effective.scale ~= nil)
      local scale = (overrides and overrides[monitor.name]) or (effective and effective.scale) or monitor.scale
      if type(scale) == "number" and (not lowest or scale < lowest) then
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

local function record_undocked_fallback(monitors, identities, docked, settings)
  if docked then
    return
  end

  for _, monitor in ipairs(monitors) do
    if is_internal(monitor.name) and not monitor.is_mirror and monitor.enabled ~= false
      and type(monitor.scale) == "number" then
      local identity = identities[monitor.name]
      if identity then
        local saved = settings[identity]
        local is_leftover_docked = saved ~= nil and saved.scale == nil and saved.docked_scale ~= nil
          and math.abs(monitor.scale - saved.docked_scale) < 0.001
        if not is_leftover_docked then
          undocked_scale_fallback[identity] = monitor.scale
        end
      end
    end
  end
end

local function cancel_pending_undock()
  pending_undock = nil
  waiting_for_wake = false
end

local function schedule_undock(delay_ms)
  if type(hl.timer) ~= "function" then
    return
  end

  local function check_undock()
    if pending_undock ~= check_undock then
      return
    end
    pending_undock = nil

    local settings = load()
    if next(settings) == nil then
      waiting_for_wake = false
      return
    end

    local monitors = get_monitors()
    if not monitors or has_external(monitors) then
      waiting_for_wake = false
      return
    end

    local identities = get_identities()
    local candidates = {}
    for _, monitor in ipairs(monitors) do
      if is_internal(monitor.name) and not monitor.is_mirror and monitor.enabled ~= false then
        local identity = identities[monitor.name]
        local saved = settings[identity]
        if saved and saved.docked_scale ~= nil then
          if saved.scale ~= nil then
            local effective = effective_saved(monitor, saved, false)
            if effective and not matches(monitor, effective) then
              candidates[#candidates + 1] = { monitor = monitor, effective = effective }
            end
          else
            local fallback = undocked_scale_fallback[identity]
            if type(fallback) == "number" then
              local effective = {
                mode = saved.mode,
                position = saved.position,
                scale = fallback,
                transform = saved.transform,
              }
              if not matches(monitor, effective) then
                candidates[#candidates + 1] = { monitor = monitor, effective = effective }
              end
            elseif type(monitor.scale) == "number" and math.abs(monitor.scale - saved.docked_scale) < 0.001 then
              candidates[#candidates + 1] = {
                monitor = monitor,
                effective = {
                  mode = saved.mode,
                  position = saved.position,
                  scale = "auto",
                  transform = saved.transform,
                },
              }
            end
          end
        end
      end
    end

    if #candidates == 0 then
      waiting_for_wake = false
      set_gdk_scale(settings, identities, monitors, false)
      return
    end

    for _, candidate in ipairs(candidates) do
      if candidate.monitor.dpms_status == false then
        waiting_for_wake = true
        schedule_undock(UNDOCK_SLEEP_POLL_MS)
        return
      end
    end

    if waiting_for_wake then
      waiting_for_wake = false
      schedule_undock(UNDOCK_GRACE_MS)
      return
    end

    local overrides = {}
    for _, candidate in ipairs(candidates) do
      hl.monitor(rule(candidate.monitor.name, candidate.effective))
      if type(candidate.effective.scale) == "number" then
        overrides[candidate.monitor.name] = candidate.effective.scale
      end
    end
    set_gdk_scale(settings, identities, get_monitors() or monitors, false, overrides, true)
  end

  pending_undock = check_undock
  hl.timer(check_undock, { type = "oneshot", timeout = delay_ms })
end

-- Apply the saved settings of the connected monitors, or just of `only`. While
-- the config loads every one is applied, since the rules just read from
-- hypr/monitors.lua would otherwise win; afterwards one already running as
-- saved is left alone.
function M.apply(loading, only)
  if _G.omarchy_monitor_panel_settings == false then
    return
  end

  local monitors = get_monitors()
  if not monitors then
    return
  end
  local settings = load()
  local docked = has_external(monitors)
  local identities = get_identities()
  record_undocked_fallback(monitors, identities, docked, settings)

  local external_arrival = only ~= nil and not is_internal(only) and only ~= "FALLBACK" and docked

  for _, monitor in ipairs(monitors) do
    if not monitor.is_mirror and monitor.enabled ~= false then
      local identity = identities[monitor.name]
      local saved = settings[identity]
      if saved then
        local effective = effective_saved(monitor, saved, docked)
        local targeted = not only or monitor.name == only
          or (external_arrival and is_internal(monitor.name) and saved.docked_scale ~= nil)
        if effective and targeted and (loading or not matches(monitor, effective)) then
          if is_internal(monitor.name) and docked and saved.docked_scale ~= nil and saved.scale == nil
            and type(monitor.scale) == "number" and math.abs(monitor.scale - saved.docked_scale) > 0.001 then
            undocked_scale_fallback[identity] = monitor.scale
          end
          hl.monitor(rule(monitor.name, effective))
        end
      end
    end
  end

  set_gdk_scale(settings, identities, monitors, docked)
end

-- Bring GDK_SCALE up to date after a save, without touching any monitor: the
-- command that saved has already applied the change, in the order it chose.
function M.update_gdk_scale()
  if _G.omarchy_monitor_panel_settings ~= false then
    local monitors = get_monitors()
    if not monitors then
      return
    end
    set_gdk_scale(load(), get_identities(), monitors, has_external(monitors))
  end
end

M.apply(true)

-- During config load an output leaving Mirror still reports itself as mirrored.
hl.on("config.reloaded", function()
  cancel_pending_undock()
  M.apply(false)
end)

hl.on("hyprland.start", function()
  cancel_pending_undock()
  M.apply(false)
end)

hl.on("monitor.added", function(monitor)
  local name = monitor and monitor.name
  if name and not is_internal(name) and name ~= "FALLBACK" then
    local monitors = get_monitors()
    if monitors and has_external(monitors) then
      cancel_pending_undock()
    end
  end
  M.apply(false, name)
end)

-- The removed monitor is still listed during teardown. When the last external
-- monitor leaves and an enabled internal panel has a docked scale saved, defer
-- both the undock scale switch and GDK_SCALE update behind the grace/wake timer;
-- otherwise read the remaining monitors once teardown returns to update GDK_SCALE.
hl.on("monitor.removed", function(monitor)
  if _G.omarchy_monitor_panel_settings == false then
    return
  end

  local name = monitor and monitor.name
  local monitors = get_monitors()
  if name and not is_internal(name) and name ~= "FALLBACK" and monitors and not has_external(monitors, name) then
    local settings = load()
    local identities = get_identities()
    local has_docked_internal = false
    local any_asleep = false
    for _, candidate in ipairs(monitors) do
      if is_internal(candidate.name) and not candidate.is_mirror and candidate.enabled ~= false then
        local saved = settings[identities[candidate.name]]
        if saved and saved.docked_scale ~= nil then
          has_docked_internal = true
          if candidate.dpms_status == false then
            any_asleep = true
          end
        end
      end
    end

    if has_docked_internal then
      if any_asleep then
        waiting_for_wake = true
        schedule_undock(UNDOCK_SLEEP_POLL_MS)
      else
        waiting_for_wake = false
        schedule_undock(UNDOCK_GRACE_MS)
      end
      return
    end
  end

  if type(hl.timer) == "function" then
    hl.timer(M.update_gdk_scale, { type = "oneshot", timeout = 1 })
  end
end)

local function check_wake()
  if not waiting_for_wake then
    return
  end

  local monitors = get_monitors()
  if not monitors then
    return
  end
  if has_external(monitors) then
    cancel_pending_undock()
    return
  end

  local found = false
  for _, monitor in ipairs(monitors) do
    if is_internal(monitor.name) and not monitor.is_mirror and monitor.enabled ~= false then
      found = true
      if monitor.dpms_status == false then
        return
      end
    end
  end

  if found then
    waiting_for_wake = false
    schedule_undock(UNDOCK_GRACE_MS)
  end
end

hl.on("input.keyboard.key", check_wake)
hl.on("monitor.focused", check_wake)

o.monitor_settings = M

return M
