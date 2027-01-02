#!/bin/bash

# Every monitor has workspaces 1-10 of its own, in a block of ten Hyprland ids
# owned by the physical monitor. Runs default/hypr/monitor-workspaces.lua against
# a small model of Hyprland's workspace handling.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

cat >"$tmpdir/fake.lua" <<'LUA'
-- Monitors, workspaces and windows, with the parts of Hyprland's behaviour the
-- module leans on: workspaces are created on the focused monitor, moving a
-- visible workspace away leaves its monitor on another one or a fresh number,
-- focusing a workspace visible elsewhere on the current monitor swaps the two,
-- and an empty workspace nobody shows goes away.
package.path = os.getenv("ROOT") .. "/?.lua;" .. package.path

-- Neighbours map a monitor to the one in each direction, l, r, u or d.
world = { monitors = {}, workspaces = {}, windows = {}, neighbours = {}, config = {}, focused = nil, active_window = nil, swaps = 0, window_moves = 0, handlers = {}, timers = {}, calls = 0 }

o = {
  bind_expressions = {},
  shell_quote = function(value) return "'" .. value .. "'" end,
}

local monitor_object, workspace_object

function monitor_named(name)
  for _, monitor in ipairs(world.monitors) do
    if monitor.name == name then return monitor end
  end
end

local function workspace_numbered(id)
  for _, workspace in ipairs(world.workspaces) do
    if workspace.id == id then return workspace end
  end
end

local function create(id, monitor)
  local workspace = { id = id, monitor = monitor }
  world.workspaces[#world.workspaces + 1] = workspace
  return workspace
end

local function activate(workspace)
  local monitor = monitor_named(workspace.monitor)
  assert(monitor, "Workspace has no monitor")
  monitor.active = workspace.id
end

local function windows_on(id)
  local count = 0
  for _, window in pairs(world.windows) do
    if window.workspace == id then count = count + 1 end
  end
  return count
end

local function cleanup()
  local kept = {}
  for _, workspace in ipairs(world.workspaces) do
    local monitor = monitor_named(workspace.monitor)
    if workspace.persistent or workspace.special or windows_on(workspace.id) > 0 or (monitor and monitor.active == workspace.id) then
      kept[#kept + 1] = workspace
    end
  end
  world.workspaces = kept
end

local function lowest_free()
  local id = 1
  while workspace_numbered(id) do id = id + 1 end
  return id
end

local function first_window_on(id)
  local first = nil
  for address, entry in pairs(world.windows) do
    if entry.workspace == id and (not first or address < first) then
      first = address
    end
  end
  return first
end

local function move_workspace(workspace, target)
  local old = monitor_named(workspace.monitor)
  if old and old.active == workspace.id then
    local fallback
    for _, other in ipairs(world.workspaces) do
      if other.monitor == old.name and other.id ~= workspace.id then fallback = other break end
    end
    fallback = fallback or create(lowest_free(), old.name)
    old.active = fallback.id
    if world.focused == old.name then
      target.active = workspace.id
      world.focused = target.name
    end
  end
  workspace.monitor = target.name
end

function workspace_object(workspace)
  if not workspace then return nil end
  return setmetatable({}, { __name = "HLWorkspace", __index = function(_, key)
    if key == "id" then return workspace.id end
    if key == "name" then return workspace.name or tostring(workspace.id) end
    if key == "special" then return workspace.special == true end
    if key == "visible" then return workspace.visible == true end
    if key == "is_persistent" then return workspace.persistent == true end
    if key == "windows" then return windows_on(workspace.id) end
    if key == "monitor" then return monitor_object(monitor_named(workspace.monitor)) end
  end })
end

function monitor_object(monitor)
  if not monitor then return nil end
  return setmetatable({
    set_workspace = function(_, spec)
      world.calls = world.calls + 1
      -- Hyprland 0.57 takes a workspace object or selector, not an options table.
      local mt = getmetatable(spec)
      local id = mt and mt.__name == "HLWorkspace" and spec.id or spec
      assert(type(id) == "string" or type(id) == "number",
        "HLMonitor.set_workspace: expected a workspace object or selector")
      local workspace = workspace_numbered(tonumber(id))
      if workspace and workspace.monitor == monitor.name then
        monitor.active = workspace.id
        world.focused = monitor.name
      end
    end,
  }, { __index = function(_, key)
    if key == "focused" then return world.focused == monitor.name end
    if key == "active_workspace" then return workspace_object(workspace_numbered(monitor.active)) end
    if key == "is_mirror" then return false end
    return monitor[key]
  end })
end

local function resolve(id)
  local workspace = workspace_numbered(id)
  return workspace or create(id, world.focused)
end

hl = {
  on = function(name, handler) world.handlers[name] = handler end,
  get_config = function(key) return world.config[key] end,
  config = function(spec)
    local function merge(prefix, tbl)
      for key, value in pairs(tbl) do
        local full = prefix == "" and key or (prefix .. "." .. key)
        if type(value) == "table" then
          merge(full, value)
        else
          world.config[full] = value
        end
      end
    end
    merge("", spec)
  end,
  dispatch = function(dispatcher)
    world.calls = world.calls + 1
    return dispatcher()
  end,
  timer = function(callback) world.timers[#world.timers + 1] = callback end,
  get_monitors = function()
    local list = {}
    for _, monitor in ipairs(world.monitors) do list[#list + 1] = monitor_object(monitor) end
    table.sort(list, function(left, right) return left.id < right.id end)
    return list
  end,
  get_monitor = function(selector)
    local neighbours = world.neighbours[world.focused] or {}
    if selector:match("^[lrud]$") then return monitor_object(monitor_named(neighbours[selector])) end
    return monitor_object(monitor_named(selector))
  end,
  get_active_monitor = function() return monitor_object(monitor_named(world.focused)) end,
  get_active_workspace = function() return workspace_object(workspace_numbered(monitor_named(world.focused).active)) end,
  get_workspace = function(id) return workspace_object(workspace_numbered(tonumber(id))) end,
  get_workspaces = function()
    local list = {}
    for _, workspace in ipairs(world.workspaces) do list[#list + 1] = workspace_object(workspace) end
    return list
  end,
  get_active_window = function()
    if not world.active_window then return nil end
    local win = world.windows[world.active_window]
    return { address = world.active_window, workspace = win and workspace_object(workspace_numbered(win.workspace)) or nil }
  end,
  get_window = function(selector)
    local address = selector:match("^address:(.+)$")
    local window = world.windows[address]
    return window and { address = address, workspace = workspace_object(workspace_numbered(window.workspace)) } or nil
  end,
  get_workspace_windows = function(selector)
    local id = tonumber(selector)
    if not id then
      for _, workspace in ipairs(world.workspaces) do
        if workspace.name == selector then
          id = workspace.id
          break
        end
      end
    end
    local addresses = {}
    for address, win in pairs(world.windows) do
      if win.workspace == id then addresses[#addresses + 1] = address end
    end
    table.sort(addresses)
    local list = {}
    for _, address in ipairs(addresses) do
      list[#list + 1] = setmetatable({}, { __index = function(_, key)
        if key == "address" then return address end
        if key == "pinned" then
          local win = world.windows[address]
          return win and win.pinned == true or false
        end
        if key == "workspace" then
          local win = world.windows[address]
          return win and workspace_object(workspace_numbered(win.workspace)) or nil
        end
      end })
    end
    return list
  end,
  dsp = {
    focus = function(spec)
      return function()
        if spec.monitor then
          world.focused = spec.monitor
        elseif spec.window then
          -- Hyprland 0.57.2 segfaults in rawWindowFocus when no monitor is active.
          assert(world.focused, "focused a window while no monitor was active")
          local address = spec.window:match("^address:(.+)$")
          local workspace = workspace_numbered(world.windows[address].workspace)
          world.active_window = address
          world.focused = workspace.monitor
          activate(workspace)
        elseif spec.workspace then
          local workspace = resolve(tonumber(spec.workspace))
          if spec.on_current_monitor and workspace.monitor ~= world.focused then
            local away = monitor_named(workspace.monitor)
            if away.active == workspace.id then
              world.swaps = world.swaps + 1
              away.active, monitor_named(world.focused).active = monitor_named(world.focused).active, away.active
              workspace_numbered(away.active).monitor = away.name
            end
            workspace.monitor = world.focused
          end
          activate(workspace)
          world.focused = workspace.monitor
          world.active_window = first_window_on(workspace.id)
          for _, other in ipairs(world.workspaces) do
            if other.special and other.monitor == workspace.monitor then other.visible = false end
          end
        end
        cleanup()
      end
    end,
    workspace = {
      move = function(spec)
        return function()
          local target = monitor_named(spec.monitor)
          if not target then error("Monitor not found") end
          local id = spec.workspace and tonumber(spec.workspace) or monitor_named(world.focused).active
          move_workspace(workspace_numbered(id), target)
          cleanup()
        end
      end,
      change_id = function(spec)
        return function()
          local workspace = workspace_numbered(tonumber(spec.workspace))
          -- Hyprland rejects changeworkspaceid when the target id already exists
          -- and refuses to renumber a persistent workspace.
          if not workspace or workspace.persistent or workspace_numbered(spec.id) then
            return
          end
          local old = workspace.id
          workspace.id = spec.id
          for _, monitor in ipairs(world.monitors) do
            if monitor.active == old then monitor.active = spec.id end
          end
          for _, window in pairs(world.windows) do
            if window.workspace == old then window.workspace = spec.id end
          end
        end
      end,
    },
    window = {
      move = function(spec)
        return function()
          if spec.monitor then
            local target = monitor_named(spec.monitor)
            if not target then error("Invalid monitor / monitor doesn't exist") end
            world.windows[world.active_window].workspace = target.active
            world.focused = target.name
            cleanup()
            return
          end
          local workspace = resolve(tonumber(spec.workspace))
          local address = spec.window:match("^address:(.+)$")
          local moving = world.windows[address]
          world.window_moves = world.window_moves + 1
          -- Moving any member of a group moves the whole group together; with
          -- group.group_on_movetoworkspace enabled, Hyprland merges incoming
          -- windows into an existing group on the destination workspace.
          local target_group = nil
          if world.config["group.group_on_movetoworkspace"] then
            for _, other in pairs(world.windows) do
              if other.workspace == workspace.id and other.group then
                target_group = other.group
                break
              end
            end
          end
          local source_group = moving.group
          if source_group then
            for _, other in pairs(world.windows) do
              if other.group == source_group then
                other.workspace = workspace.id
                if target_group then other.group = target_group end
              end
            end
          else
            moving.workspace = workspace.id
            if target_group then moving.group = target_group end
          end
          if spec.follow then
            activate(workspace)
            world.focused = workspace.monitor
          end
          cleanup()
        end
      end,
    },
  },
}

-- Run the callbacks hl.timer queued, as Hyprland's event loop does once the
-- handler that queued them has returned.
function fire_timers()
  local timers = world.timers
  world.timers = {}
  for _, callback in ipairs(timers) do callback() end
end

-- A fresh config load, as a reload or the next session gives.
function load_module()
  package.loaded["default.hypr.monitor-workspaces"] = nil
  return require("default.hypr.monitor-workspaces")
end

-- `backend` and the physical size are what Hyprland reports for the output.
-- Passing no backend leaves `hardware_details` off the monitor, the way
-- Hyprland 0.56 reports a monitor.
function plug(name, id, description, active, backend, width, height)
  world.monitors[#world.monitors + 1] = {
    name = name,
    id = id,
    description = description,
    active = active,
    physical_width = width or 344,
    physical_height = height or 194,
    hardware_details = backend and { backend = backend } or nil,
  }
  if not workspace_numbered(active) then create(active, name) end
end

function unplug(name)
  local kept = {}
  for _, monitor in ipairs(world.monitors) do
    if monitor.name ~= name then kept[#kept + 1] = monitor end
  end
  world.monitors = kept
  -- Hyprland moves the workspaces to a monitor that is still there and drops
  -- persistence rules bound to the departed monitor.
  for _, workspace in ipairs(world.workspaces) do
    if workspace.monitor == name then
      workspace.monitor = world.monitors[1].name
      workspace.persistent = false
    end
  end
  if world.focused == name then world.focused = world.monitors[1].name end
end

function window(address, id, third)
  if not workspace_numbered(id) then create(id, world.focused) end
  if type(third) == "table" then
    world.windows[address] = { workspace = id, group = third.group, pinned = third.pinned == true }
  else
    world.windows[address] = { workspace = id, group = third }
  end
end

function group_members(group)
  local members = {}
  for address, win in pairs(world.windows) do
    if win.group == group then members[#members + 1] = address end
  end
  table.sort(members)
  return table.concat(members, ",")
end

function persistent(id, monitor)
  local workspace = workspace_numbered(id) or create(id, monitor)
  workspace.monitor = monitor
  workspace.persistent = true
end

function special(id, name, monitor, visible)
  local workspace = workspace_numbered(id) or create(id, monitor)
  workspace.name = name
  workspace.special = true
  workspace.monitor = monitor
  workspace.visible = visible == true
  return workspace
end

function on(id)
  local workspace = workspace_numbered(id)
  return workspace and workspace.monitor
end

function shows(name)
  return monitor_named(name).active
end

function state_file()
  local file = io.open(os.getenv("XDG_STATE_HOME") .. "/omarchy/monitors/workspaces")
  local content = file and file:read("a") or ""
  if file then file:close() end
  return content
end

function check(condition, message)
  if not condition then error(message, 2) end
end
LUA

run_lua() {
  local state="$tmpdir/state-$1"
  mkdir -p "$state/omarchy"
  ROOT="$ROOT" XDG_STATE_HOME="$state" lua -e "dofile('$tmpdir/fake.lua')" -e "$2"
}

# --- Which monitor owns which block -------------------------------------------

run_lua blocks '
plug("DP-1", 0, "LG ULTRAGEAR 111", 1)
plug("DP-2", 1, "XENEON EDGE 222", 2)
plug("eDP-1", 2, "Samsung Panel", 3)
world.focused = "DP-1"
local m = load_module()
world.handlers["hyprland.start"]()
check(m.workspace_id(hl.get_monitor("eDP-1"), 1) == 1, "the laptop panel owns the first block")
check(m.workspace_id(hl.get_monitor("DP-1"), 1) == 11, "the next monitor owns the second")
check(m.workspace_id(hl.get_monitor("DP-2"), 10) == 30, "the third monitor owns the third")
check(state_file():find("1\tDP-1\tLG ULTRAGEAR 111\n", 1, true), "the blocks are saved for the bar: " .. state_file())
' || fail "the laptop panel gets 1-10 and each other monitor the next free block"
pass "the laptop panel gets 1-10 and each other monitor the next free block"

run_lua blocks '
plug("DP-7", 0, "XENEON EDGE 222", 1)
world.focused = "DP-7"
local m = load_module()
world.handlers["hyprland.start"]()
check(m.workspace_id(hl.get_monitor("DP-7"), 1) == 21, "a monitor alone on a renamed connector got " .. m.workspace_id(hl.get_monitor("DP-7"), 1))
check(shows("DP-7") == 21, "a monitor starts on its own first workspace, not on " .. shows("DP-7"))
check(state_file():find("0\t\tSamsung Panel\n", 1, true), "an unplugged monitor keeps its block: " .. state_file())
' || fail "a monitor keeps its block across sessions and connectors"
pass "a monitor keeps its block across sessions and connectors"

# --- Outputs the session makes -------------------------------------------------
# A remote-desktop tool adds a headless output for a session and takes it away
# with the session, under a name of its own. Its block must survive a reload and
# be readable by the bar while it is there, and go back to the pool afterwards,
# or each session leaves a block no monitor can ever claim (#18274).

run_lua made-keeps '
plug("eDP-1", 0, "Panel", 1)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()

plug("gliff-1", 1, "", 11, "headless")
world.handlers["monitor.added"]({ name = "gliff-1" })
check(m.workspace_id(hl.get_monitor("gliff-1"), 1) == 11, "the made output got block " .. m.workspace_id(hl.get_monitor("gliff-1"), 1))
check(state_file():find("1\tgliff-1\tgliff-1\n", 1, true), "the bar cannot find the made output: " .. state_file())

-- A reload reads the same file again; the made output is still connected, so it
-- keeps the block it had.
local reloaded = load_module()
world.handlers["config.reloaded"]()
check(reloaded.workspace_id(hl.get_monitor("gliff-1"), 1) == 11, "a reload moved the made output to " .. reloaded.workspace_id(hl.get_monitor("gliff-1"), 1))
check(shows("gliff-1") == 11, "a reload left the made output on " .. shows("gliff-1"))
' || fail "a made output keeps its block while its session runs"
pass "a made output keeps its block while its session runs"

run_lua made-keeps '
-- The session that made gliff-1 has ended, and the output went with it, so the
-- made output of the session that starts now takes that block back.
plug("eDP-1", 0, "Panel", 1)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
check(not state_file():find("gliff-1", 1, true), "a made output outlives its session: " .. state_file())
check(state_file():find("0\teDP-1\tPanel\n", 1, true), "the panel lost its block: " .. state_file())

plug("gliff-2", 1, "", 12, "headless")
world.handlers["monitor.added"]({ name = "gliff-2" })
check(m.workspace_id(hl.get_monitor("gliff-2"), 1) == 11, "the next session did not take the block back: " .. m.workspace_id(hl.get_monitor("gliff-2"), 1))
' || fail "the next session takes a made output's block back"
pass "the next session takes a made output's block back"

run_lua made-disconnect '
plug("eDP-1", 0, "Panel", 1)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()

-- The panel keeps all ten slots, so the workspace of the made output can only
-- wait there as a guest.
for id = 1, 10 do window("0xb" .. id, id) end
plug("gliff-1", 1, "", 11, "headless")
world.handlers["monitor.added"]({ name = "gliff-1" })
window("0xa", 11)

unplug("gliff-1")
world.handlers["monitor.removed"]({ name = "gliff-1" })
fire_timers()

-- Another output turns up before the session ends: it must not take a block that
-- still holds that window.
plug("HEADLESS-2", 1, "", 12, "headless")
world.handlers["monitor.added"]({ name = "HEADLESS-2" })
check(m.workspace_id(hl.get_monitor("HEADLESS-2"), 1) == 21, "a new output took a block holding a window: " .. m.workspace_id(hl.get_monitor("HEADLESS-2"), 1))
check(on(11) == "eDP-1", "the workspace of the window moved to " .. tostring(on(11)))
' || fail "a made output keeps its block after it disconnects"
pass "a made output keeps its block after it disconnects"

# A made output that does report a description is still one the session made, so
# the backend is what tells them apart, not whether the description is empty.
run_lua made-described '
plug("eDP-1", 0, "Panel", 1)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
plug("HEADLESS-1", 1, "Headless output 1", 11, "headless")
world.handlers["monitor.added"]({ name = "HEADLESS-1" })
check(m.workspace_id(hl.get_monitor("HEADLESS-1"), 1) == 11, "the described made output got block " .. m.workspace_id(hl.get_monitor("HEADLESS-1"), 1))
' || fail "a made output that reports a description gets a block"
pass "a made output that reports a description gets a block"

run_lua made-described '
plug("eDP-1", 0, "Panel", 1)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
check(not state_file():find("HEADLESS-1", 1, true), "a described made output outlives its session: " .. state_file())
' || fail "a made output that reports a description still hands its block back"
pass "a made output that reports a description still hands its block back"

run_lua real-unnamed '
plug("eDP-1", 0, "Panel", 1)
plug("DP-3", 1, "", 11)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
check(m.workspace_id(hl.get_monitor("DP-3"), 1) == 11, "a monitor with no description got block " .. m.workspace_id(hl.get_monitor("DP-3"), 1))
' || fail "a monitor with no description is not mistaken for a made output"
pass "a monitor with no description is not mistaken for a made output"

run_lua real-unnamed '
-- A monitor that reports no description is still a monitor: unplugged while the
-- session was down, it keeps the block it was given.
plug("eDP-1", 0, "Panel", 1)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
check(state_file():find("1\t\tDP-3\n", 1, true), "a monitor with no description lost its block: " .. state_file())

plug("DP-4", 1, "New Panel", 12)
world.handlers["monitor.added"]({ name = "DP-4" })
check(m.workspace_id(hl.get_monitor("DP-4"), 1) == 21, "a new monitor took the block of the unplugged one: " .. m.workspace_id(hl.get_monitor("DP-4"), 1))
' || fail "a monitor with no description keeps its block across sessions"
pass "a monitor with no description keeps its block across sessions"

# Hyprland 0.56 does not report a backend, so an output the session made is the
# one that reports nothing about itself: no description and no physical size.
run_lua made-blank '
plug("eDP-1", 0, "Panel", 1)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
plug("gliff-9", 1, "", 11, nil, 0, 0)
world.handlers["monitor.added"]({ name = "gliff-9" })
check(m.workspace_id(hl.get_monitor("gliff-9"), 1) == 11, "the blank output got block " .. m.workspace_id(hl.get_monitor("gliff-9"), 1))
check(state_file():find("1\tgliff-9\tgliff-9\n", 1, true), "the bar cannot find the blank output: " .. state_file())
' || fail "a blank output gets a block while its session runs"
pass "a blank output gets a block while its session runs"

run_lua made-blank '
plug("eDP-1", 0, "Panel", 1)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
check(not state_file():find("gliff-9", 1, true), "a blank output outlives its session: " .. state_file())
' || fail "a blank output hands its block back"
pass "a blank output hands its block back"

run_lua made-claimed '
-- When the backend is reported it decides, even for an output that reports
-- nothing: a named backend that is not headless is not one the session made.
plug("eDP-1", 0, "Panel", 1)
plug("DP-9", 1, "", 11, "drm", 0, 0)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
check(state_file():find("1\tDP-9\tDP-9\n", 1, true), "a monitor with a backend was dropped: " .. state_file())
local eph = io.open(os.getenv("XDG_STATE_HOME") .. "/omarchy/monitors/workspaces-ephemeral", "r")
local eph_text = eph and eph:read("*a") or ""
if eph then eph:close() end
check(not eph_text:find("DP-9", 1, true), "a physical monitor with a reported backend was marked temporary: " .. eph_text)
' || fail "a reported backend decides, not the fields"
pass "a reported backend decides, not the fields"

run_lua made-claimed '
plug("eDP-1", 0, "Panel", 1)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
check(state_file():find("1\t\tDP-9\n", 1, true), "a physical monitor with a reported backend lost its block on restart: " .. state_file())
' || fail "a physical monitor with a reported backend keeps its block across sessions"
pass "a physical monitor with a reported backend keeps its block across sessions"

run_lua made-reclassified '
plug("eDP-1", 0, "Panel", 1)
plug("DP-9", 1, "", 11, nil, 0, 0)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()

-- After an upgrade, the backend identifies the same anonymous output as a
-- physical monitor. Its old temporary mark must not outlive that correction.
monitor_named("DP-9").hardware_details = { backend = "drm" }
load_module()
world.handlers["config.reloaded"]()
' || fail "a physical monitor is recognised after an upgrade"
pass "a physical monitor is recognised after an upgrade"

run_lua made-reclassified '
plug("eDP-1", 0, "Panel", 1)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
check(state_file():find("1\t\tDP-9\n", 1, true), "the reclassified physical monitor lost its block: " .. state_file())
' || fail "a reclassified physical monitor keeps its block while unplugged"
pass "a reclassified physical monitor keeps its block while unplugged"

run_lua made-no-monitor '
plug("eDP-1", 0, "Panel", 1)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
plug("gliff-1", 1, "", 11, "headless")
world.handlers["monitor.added"]({ name = "gliff-1" })
' || fail "a blank startup state is set up"
pass "a blank startup state is set up"

run_lua made-no-monitor '
-- A remote-desktop session can start with no output at all and get one later:
-- the row the last session left must still be handed back.
local m = load_module()
world.handlers["hyprland.start"]()
check(not state_file():find("gliff-1", 1, true), "a made output outlives a session with no monitors: " .. state_file())

plug("HEADLESS-1", 0, "", 1, "headless")
world.handlers["monitor.added"]({ name = "HEADLESS-1" })
check(m.workspace_id(hl.get_monitor("HEADLESS-1"), 1) == 11, "the output of a blank session got block " .. m.workspace_id(hl.get_monitor("HEADLESS-1"), 1))
' || fail "a session with no monitor still hands the last block back"
pass "a session with no monitor still hands the last block back"

# --- The keys ------------------------------------------------------------------

run_lua keys '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "DP-1"
local m = load_module()
world.handlers["hyprland.start"]()

hl.dispatch(m.focus(3))
check(shows("DP-1") == 13 and on(13) == "DP-1" and shows("eDP-1") == 1, "Super + 3 opens the focused monitor'"'"'s third workspace")

window("0xa", 13)
world.active_window = "0xa"
hl.dispatch(m.move_window(4, false))
check(world.windows["0xa"].workspace == 14 and on(14) == "DP-1" and shows("DP-1") == 13, "a silent move stays behind")
hl.dispatch(m.move_window(5))
check(world.windows["0xa"].workspace == 15 and shows("DP-1") == 15, "a move follows the window")

hl.dispatch(m.focus(2, "eDP-1"))
check(shows("eDP-1") == 2 and world.focused == "eDP-1", "a named monitor goes to its own workspace")

check(o.bind_expressions[m.focus(3)] == "o.workspaces.focus(3)", "the menu can replay Super + 3")
check(o.bind_expressions[m.move_window(3, false)] == "o.workspaces.move_window(3, false)", "the menu can replay a silent move")
check(o.bind_expressions[m.focus(2, "DP-1")] == "o.workspaces.focus(2, \"DP-1\")", "the bar names its monitor")
' || fail "Super + N acts on the focused monitor's own workspaces"
pass "Super + N acts on the focused monitor's own workspaces"

run_lua reclaim '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "DP-1"
local m = load_module()
world.handlers["hyprland.start"]()
-- An unplug left the LG'"'"'s third workspace showing on the laptop.
window("0xa", 13)
world.workspaces[#world.workspaces].monitor = "eDP-1"
monitor_named("eDP-1").active = 13

hl.dispatch(m.focus(3))
check(world.swaps == 0, "the workspaces were swapped instead of the stray one brought back")
check(shows("DP-1") == 13 and on(13) == "DP-1", "Super + 3 brings the workspace home")
check(shows("eDP-1") >= 1 and shows("eDP-1") <= 10, "the laptop falls back to one of its own, not " .. shows("eDP-1"))
' || fail "a workspace an unplug left elsewhere comes home on its key"
pass "a workspace an unplug left elsewhere comes home on its key"

run_lua reclaim_monitorless '
plug("DP-1", 0, "Dell", 1)
world.focused = "DP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 2)
world.workspaces[#world.workspaces].monitor = nil

hl.dispatch(m.focus(2))
check(shows("DP-1") == 2 and on(2) == "DP-1", "Super + 2 brings a monitorless workspace home")
check(world.windows["0xa"].workspace == 2, "the orphaned window keeps its workspace")

window("0xb", 3)
world.workspaces[#world.workspaces].monitor = nil
world.active_window = "0xa"
hl.dispatch(m.move_window(3))
check(shows("DP-1") == 3 and on(3) == "DP-1", "moving a window reclaims a monitorless destination")
check(world.windows["0xa"].workspace == 3 and world.windows["0xb"].workspace == 3, "both windows stay reachable")
' || fail "workspace actions reclaim a workspace left without a monitor"
pass "workspace actions reclaim a workspace left without a monitor"

# --- Monitors coming and going -------------------------------------------------

run_lua hotplug '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
world.focused = "DP-1"
window("0xb", 12)
monitor_named("DP-1").active = 12
world.focused = "eDP-1"
world.active_window = "0xa"

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
fire_timers()
check(world.windows["0xb"].workspace == 2 and on(2) == "eDP-1", "an unplugged monitor'"'"'s workspace joins another'"'"'s after its own, not " .. world.windows["0xb"].workspace)
check(shows("eDP-1") == 1, "the other monitor stays where it was")

hl.dispatch(hl.dsp.focus({ workspace = "2" }))
load_module()
world.handlers["config.reloaded"]()
check(shows("eDP-1") == 2 and world.windows["0xb"].workspace == 2, "a reload leaves it be")

-- The monitor comes back on another connector, and Hyprland puts it on the next free number.
plug("DP-3", 3, "LG", 3)
world.handlers["monitor.added"]({ name = "DP-3" })
check(world.windows["0xb"].workspace == 12 and on(12) == "DP-3", "the workspace goes home under its old number, not " .. world.windows["0xb"].workspace)
check(shows("DP-3") >= 11 and shows("DP-3") <= 20, "the returning monitor shows its own, not " .. shows("DP-3"))
check(on(3) == nil, "the number Hyprland gave it is left to go away")
check(shows("eDP-1") >= 1 and shows("eDP-1") <= 10, "the laptop is back on its own, not " .. shows("eDP-1"))
' || fail "an unplugged monitor's workspaces come back with it, whatever the connector"
pass "an unplugged monitor's workspaces come back with it, whatever the connector"

run_lua removed-deferred '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "DP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xb", 11)
world.active_window = "0xb"

-- Hyprland crashes when the handler moves workspaces or focus while the
-- monitor it reports is still being torn down.
unplug("DP-1")
world.calls = 0
world.handlers["monitor.removed"]({ name = "DP-1" })
check(world.calls == 0, "the handler changed workspaces or focus during the teardown")
check(#world.timers == 1, "the handler left the reconcile for later")

fire_timers()
check(world.calls > 0 and world.windows["0xb"].workspace == 2 and on(2) == "eDP-1", "the reconcile ran once the teardown returned")
' || fail "a removed monitor is reconciled after its teardown, not during it"
pass "a removed monitor is reconciled after its teardown, not during it"

run_lua return-visible '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
plug("DP-2", 2, "XENEON", 21)
world.focused = "DP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xb", 11)
world.active_window = "0xb"
unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
fire_timers()
hl.dispatch(hl.dsp.focus({ workspace = "2" }))
check(world.windows["0xb"].workspace == 2 and shows("eDP-1") == 2, "the workspace joined the laptop'"'"'s and is in view")

plug("DP-5", 1, "LG", 3)
world.handlers["monitor.added"]({ name = "DP-5" })
check(world.swaps == 0, "the other monitor was handed the new one'"'"'s number in a swap")
check(on(11) == "DP-5" and shows("DP-5") == 11, "the returning monitor shows its first workspace again")
check(shows("eDP-1") >= 1 and shows("eDP-1") <= 10, "the other monitor is back on its own, not " .. shows("eDP-1"))
' || fail "a returning monitor takes back the workspace in view elsewhere without a swap"
pass "a returning monitor takes back the workspace in view elsewhere without a swap"

run_lua merge '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
plug("DP-2", 2, "XENEON", 21)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
window("0xb", 5)
world.focused = "DP-1"
window("0xc", 11)
window("0xd", 12)
window("0xe", 13)
world.focused = "eDP-1"

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
fire_timers()
check(world.windows["0xc"].workspace == 6 and world.windows["0xd"].workspace == 7 and world.windows["0xe"].workspace == 8,
  "the workspaces follow the laptop'"'"'s own, in order")
check(m.workspace_id(hl.get_monitor("eDP-1"), 7) == 7, "Super + 7 reaches them")

-- Moved by hand, a workspace stays where it was put.
hl.dispatch(hl.dsp.focus({ workspace = "8" }))
world.neighbours = { ["eDP-1"] = { u = "DP-2" } }
hl.dispatch(m.move_to_monitor("u"))
check(world.windows["0xe"].workspace == 28 and on(28) == "DP-2", "the workspace joined the block above under its own slot")
local moved = world.windows["0xe"].workspace

-- A new workspace under a remembered number is not the one that went away.
world.windows["0xd"] = nil
hl.dispatch(hl.dsp.focus({ workspace = "1" }))
check(on(7) == nil, "the emptied workspace went away")
window("0xf", 7)
world.handlers["workspace.created"]({ id = 7 })

plug("DP-3", 3, "LG", 3)
world.handlers["monitor.added"]({ name = "DP-3" })
check(world.windows["0xc"].workspace == 11 and on(11) == "DP-3", "the remembered workspace went home")
check(world.windows["0xe"].workspace == moved and on(moved) == "DP-2", "the one moved by hand stayed")
check(world.windows["0xf"].workspace == 7 and on(7) == "eDP-1", "the new workspace stayed")
' || fail "an unplugged monitor's workspaces join another's after its own until it returns"
pass "an unplugged monitor's workspaces join another's after its own until it returns"

run_lua twins '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
plug("DP-2", 2, "LG", 21)
world.focused = "DP-2"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 11)
window("0xb", 22)
monitor_named("DP-2").active = 22
world.focused = "eDP-1"

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
fire_timers()
check(m.workspace_id(hl.get_monitor("DP-2"), 1) == 21, "the remaining twin took the unplugged one'"'"'s block")
check(world.windows["0xb"].workspace == 22 and on(22) == "DP-2", "the remaining twin'"'"'s workspace moved to " .. world.windows["0xb"].workspace)
check(world.windows["0xa"].workspace == 2 and on(2) == "eDP-1", "the unplugged twin'"'"'s workspace joined the laptop'"'"'s")

m = load_module()
world.handlers["config.reloaded"]()
check(m.workspace_id(hl.get_monitor("DP-2"), 1) == 21, "a reload handed the remaining twin the other'"'"'s block")

plug("DP-3", 3, "LG", 3)
world.handlers["monitor.added"]({ name = "DP-3" })
check(world.windows["0xa"].workspace == 11 and on(11) == "DP-3", "the workspace went home to its own twin")
check(world.windows["0xb"].workspace == 22 and on(22) == "DP-2", "the other twin kept its workspace")
' || fail "a monitor keeps its block when its identical twin is unplugged"
pass "a monitor keeps its block when its identical twin is unplugged"

run_lua reused '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
plug("DP-2", 2, "XENEON", 21)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
world.focused = "DP-1"
window("0xb", 12)
world.focused = "DP-2"
window("0xc", 21)
window("0xd", 22)
monitor_named("DP-2").active = 22
world.focused = "eDP-1"

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
fire_timers()
check(world.windows["0xb"].workspace == 2, "the workspace joined the laptop'"'"'s")
world.windows["0xb"] = nil
hl.dispatch(hl.dsp.focus({ workspace = "1" }))
check(on(2) == nil, "the emptied workspace went away")

-- Another workspace takes the number over without Hyprland creating it.
world.focused = "DP-2"
world.neighbours = { ["DP-2"] = { d = "eDP-1" } }
hl.dispatch(m.move_to_monitor("d"))
check(world.windows["0xd"].workspace == 2 and on(2) == "eDP-1", "the moved workspace took the free number")

plug("DP-3", 3, "LG", 3)
world.handlers["monitor.added"]({ name = "DP-3" })
check(world.windows["0xd"].workspace == 2 and on(2) == "eDP-1", "a stranger was sent to the returning monitor as " .. world.windows["0xd"].workspace)
' || fail "a number taken over by another workspace forgets where the old one came from"
pass "a number taken over by another workspace forgets where the old one came from"

run_lua full '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
for slot = 1, 10 do window("0x" .. slot, slot) end
world.focused = "DP-1"
window("0xb", 12)
world.focused = "eDP-1"

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
fire_timers()
check(world.windows["0xb"].workspace == 12 and on(12) == "eDP-1", "with all ten taken it waits as a guest")

plug("DP-3", 3, "LG", 13)
world.handlers["monitor.added"]({ name = "DP-3" })
check(on(12) == "DP-3", "and goes home all the same")

-- A new session starts with nothing to bring back.
unplug("DP-3")
world.handlers["monitor.removed"]({ name = "DP-3" })
fire_timers()
load_module()
world.handlers["hyprland.start"]()
local file = io.open(os.getenv("XDG_STATE_HOME") .. "/omarchy/monitors/workspaces-merged")
check(file:read("a") == "", "a new session forgot where workspaces came from")
file:close()
' || fail "a workspace with no room to join waits as a guest"
pass "a workspace with no room to join waits as a guest"

run_lua legacy '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 2)
world.focused = "DP-1"
window("0xa", 2)
world.focused = "eDP-1"
local m = load_module()
-- A session from before workspaces were per monitor reloads its config.
world.handlers["config.reloaded"]()
check(world.windows["0xa"].workspace == 12 and on(12) == "DP-1", "the window kept its screen under its new number: " .. world.windows["0xa"].workspace)
check(shows("DP-1") == 12, "the monitor still shows it")
' || fail "a workspace on the wrong block joins its monitor's instead of jumping screens"
pass "a workspace on the wrong block joins its monitor's instead of jumping screens"

run_lua parked '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 6)
local m = load_module()
-- A reload finds the monitor still on the empty workspace Hyprland started it on.
world.handlers["config.reloaded"]()
check(shows("DP-1") == 11, "the monitor shows its first workspace: " .. tostring(shows("DP-1")))
check(on(16) == nil, "the empty workspace was not renumbered into the block")
' || fail "a monitor parked on an empty workspace shows its own first one"
pass "a monitor parked on an empty workspace shows its own first one"

run_lua move '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
window("0xb", 2)
hl.dispatch(hl.dsp.focus({ workspace = "2" }))

hl.dispatch(m.move_to_monitor("DP-1"))
check(world.windows["0xb"].workspace == 12 and on(12) == "DP-1", "a moved workspace joins the block of its new monitor")
check(world.focused == "DP-1" and shows("DP-1") == 12, "focus goes with the workspace")
check(shows("eDP-1") == 1, "the monitor it left shows one of its own")
' || fail "moving a workspace to a monitor makes it that monitor's"
pass "moving a workspace to a monitor makes it that monitor's"

run_lua move-lid-closed '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
plug("DP-2", 2, "Dell", 21)
local m = load_module()
world.handlers["hyprland.start"]()
unplug("eDP-1")
world.handlers["monitor.removed"]({ name = "eDP-1" })
fire_timers()
hl.dispatch(m.focus(1, "DP-2"))
window("0xa", 21)

hl.dispatch(m.move_to_monitor("DP-1"))
check(on(world.windows["0xa"].workspace) == "DP-1", "the workspace moved")
check(shows("DP-2") == 21, "the monitor it left shows one of its own, not the unplugged one'"'"'s " .. shows("DP-2"))

-- With no room to renumber the next workspace, it stays a guest on DP-1.
hl.dispatch(m.focus(1, "DP-1"))
for id = 11, 20 do window("busy" .. id, id) end
hl.dispatch(m.focus(1, "DP-2"))
window("0xb", 21)
hl.dispatch(m.move_to_monitor("DP-1"))
check(on(21) == "DP-1", "the moved workspace stays on the full monitor")
check(shows("DP-2") == 22, "the source takes its next free slot")
' || fail "a monitor left empty with another unplugged shows one of its own"
pass "a monitor left empty with another unplugged shows one of its own"

run_lua window_to_monitor '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.neighbours = { ["eDP-1"] = { u = "DP-1" }, ["DP-1"] = { d = "eDP-1" } }
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
world.active_window = "0xa"

hl.dispatch(m.move_window_to_monitor("u"))
check(world.windows["0xa"].workspace == 11, "the window lands on the workspace the monitor above shows")
check(world.focused == "DP-1", "focus goes with the window")
check(o.bind_expressions[m.move_window_to_monitor("d")] == "o.workspaces.move_window_to_monitor(\"d\")", "the menu can replay it")

-- Nothing is above the top monitor: no error, and nothing moves.
hl.dispatch(m.move_window_to_monitor("u"))
hl.dispatch(m.move_to_monitor("u"))
check(world.windows["0xa"].workspace == 11 and world.focused == "DP-1", "a move toward no monitor did something")
' || fail "a window moves to the monitor in a direction, and nowhere when there is none"
pass "a window moves to the monitor in a direction, and nowhere when there is none"

run_lua replace-same-connector '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
window("0xb", 11)

-- Replace DP-1 with a different monitor on the same connector before the
-- deferred monitor.removed timer runs.
unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
plug("DP-1", 2, "Dell", 2)
world.handlers["monitor.added"]({ name = "DP-1" })

fire_timers()
check(state_file():find("\tDP-1\tDell", 1, true), "the replacement stayed in the workspace map after the old timer fired")
check(m.workspace_id(hl.get_monitor("DP-1"), 1) == 21, "the replacement monitor got its own block")
check(shows("DP-1") == 21 and on(21) == "DP-1", "the replacement monitor shows its own first workspace")
check(world.windows["0xb"].workspace == 2 and on(2) == "eDP-1", "the old monitor'"'"'s workspace joined the laptop'"'"'s block")
' || fail "replacing an external display on the same connector ignores the stale removal timer"
pass "replacing an external display on the same connector ignores the stale removal timer"

run_lua remove-replacement '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
plug("DP-2", 2, "BenQ", 21)
world.focused = "eDP-1"
load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
plug("DP-1", 3, "Dell", 2)
world.handlers["monitor.added"]({ name = "DP-1" })
window("0xb", 31)

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
world.timers[1]()
check(world.windows["0xb"].workspace == 31, "the old timer reconciled the second removal")
world.timers[2]()
check(world.windows["0xb"].workspace == 2 and on(2) == "eDP-1", "the new timer handled the second removal")
check(shows("DP-2") == 21 and on(21) == "DP-2", "the other connector kept its own workspace")
' || fail "only the latest removal of a reused connector merges its workspaces"
pass "only the latest removal of a reused connector merges its workspaces"

run_lua lid_close_no_monitor '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
world.active_window = "0xa"

-- Lid close drops the laptop panel. Hyprland can report no active monitor
-- while the previously focused window is still around, and a config reload
-- then reconciles workspaces.
unplug("eDP-1")
world.focused = nil
world.handlers["config.reloaded"]()
check(world.focused == nil or monitor_named(world.focused), "reconcile focused a monitor that is gone")
check(world.windows["0xa"], "the laptop window disappeared during reconcile")
check(shows("DP-1") == world.windows["0xa"].workspace, "the laptop window was left on a hidden workspace")
' || fail "lid close does not refocus a window while no monitor is active"
pass "lid close does not refocus a window while no monitor is active"

run_lua persistent_restore '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
world.focused = "DP-1"
window("0xb", 11)
window("0xc", 11)
window("0xd", 12)
world.focused = "eDP-1"
world.active_window = "0xa"

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
fire_timers()
check(world.windows["0xb"].workspace == 2 and world.windows["0xc"].workspace == 2 and world.windows["0xd"].workspace == 3,
  "the unplugged monitor'"'"'s workspaces joined the laptop'"'"'s block")

-- Reconnecting with persistent workspace rules pre-creates empty 11-14 before
-- monitor.added runs. Returning workspaces must land back on 11 and 12 instead
-- of skipping past 11-14 to 15 and 16.
plug("DP-3", 3, "LG", 11)
persistent(11, "DP-3")
persistent(12, "DP-3")
persistent(13, "DP-3")
persistent(14, "DP-3")
world.handlers["monitor.added"]({ name = "DP-3" })
check(world.windows["0xb"].workspace == 11 and world.windows["0xc"].workspace == 11 and on(11) == "DP-3",
  "windows from 11 returned to persistent 11, not " .. world.windows["0xb"].workspace)
check(world.windows["0xd"].workspace == 12 and on(12) == "DP-3",
  "windows from 12 returned to persistent 12, not " .. world.windows["0xd"].workspace)
check(hl.get_workspace(11).is_persistent and hl.get_workspace(12).is_persistent,
  "restoring preserved the persistent workspaces")
check(on(2) == nil and on(3) == nil and on(15) == nil and on(16) == nil,
  "no merged or bumped workspaces were left behind")
check(shows("DP-3") == 11 and shows("eDP-1") == 1 and world.active_window == "0xa",
  "both monitors and focus stayed in place")

-- Second cycle while viewing a returning workspace on the laptop.
unplug("DP-3")
world.handlers["monitor.removed"]({ name = "DP-3" })
fire_timers()
hl.dispatch(hl.dsp.focus({ workspace = "2" }))
world.active_window = "0xb"

plug("DP-4", 4, "LG", 11)
persistent(11, "DP-4")
persistent(12, "DP-4")
persistent(13, "DP-4")
persistent(14, "DP-4")
world.handlers["monitor.added"]({ name = "DP-4" })
check(world.swaps == 0, "the returning monitor did not swap workspaces with the laptop")
check(world.windows["0xb"].workspace == 11 and world.windows["0xd"].workspace == 12,
  "visible returning workspaces still landed back on 11 and 12")
check(shows("DP-4") == 11 and shows("eDP-1") == 1 and on(2) == nil and on(3) == nil,
  "the returning monitor took 11 cleanly and the laptop returned to 1")
' || fail "returning workspaces land on pre-created empty persistent workspaces"
pass "returning workspaces land on pre-created empty persistent workspaces"

run_lua persistent_occupied '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
world.focused = "DP-1"
window("0xb", 11)
window("0xc", 12)
world.focused = "eDP-1"

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
fire_timers()

-- 11 already holds a window when the monitor comes back, while 12-14 are empty
-- persistent workspaces: 11 must not be clobbered, 12 gets its own returning
-- workspace back, and the displaced workspace from 11 adopts empty 13.
plug("DP-3", 3, "LG", 11)
persistent(11, "DP-3")
persistent(12, "DP-3")
persistent(13, "DP-3")
persistent(14, "DP-3")
window("0x9", 11)
world.handlers["monitor.added"]({ name = "DP-3" })
check(world.windows["0x9"].workspace == 11 and on(11) == "DP-3",
  "existing windows on occupied origin 11 were not clobbered")
check(world.windows["0xc"].workspace == 12 and on(12) == "DP-3",
  "returning workspace from 12 still reclaimed its own origin 12, not " .. world.windows["0xc"].workspace)
check(world.windows["0xb"].workspace == 13 and on(13) == "DP-3",
  "displaced workspace from occupied 11 adopted empty 13, not " .. world.windows["0xb"].workspace)
check(on(2) == nil and on(3) == nil and on(15) == nil,
  "no merged or bumped workspaces were left behind")
' || fail "an occupied origin workspace is never clobbered and falls back to adopt"
pass "an occupied origin workspace is never clobbered and falls back to adopt"

run_lua persistent_away_and_move '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
window("0xb", 2)
world.focused = "DP-1"
window("0xc", 11)
world.focused = "eDP-1"

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
fire_timers()

-- Empty persistent 11 was parked on the laptop when DP-3 came back.
persistent(11, "eDP-1")
plug("DP-3", 3, "LG", 12)
persistent(12, "DP-3")
persistent(13, "DP-3")
persistent(14, "DP-3")
world.handlers["monitor.added"]({ name = "DP-3" })
check(world.windows["0xc"].workspace == 11 and on(11) == "DP-3",
  "an empty persistent origin sitting on another monitor returned home with its windows")

-- Moving workspace 2 by hand onto DP-3 adopts empty persistent 12 and focuses it.
window("0xd", 2)
-- Hyprland can focus a different window when transplanting the active one.
local move = hl.dsp.window.move
hl.dsp.window.move = function(spec)
  return function()
    move(spec)()
    if spec.window == "address:0xb" then world.active_window = "0xd" end
  end
end
hl.dispatch(hl.dsp.focus({ window = "address:0xb" }))
hl.dispatch(m.move_to_monitor("DP-3"))
check(world.windows["0xb"].workspace == 12 and on(12) == "DP-3",
  "a workspace moved by hand adopted empty persistent 12, not " .. world.windows["0xb"].workspace)
check(world.focused == "DP-3" and shows("DP-3") == 12 and on(2) == nil,
  "focus followed the workspace onto 12 and the old empty workspace vanished")
check(world.active_window == "0xb", "the same window stayed focused after moving to persistent 12")
' || fail "empty persistent targets on another monitor and manual moves land cleanly"
pass "empty persistent targets on another monitor and manual moves land cleanly"

run_lua temporary_placeholder_groups '
world.config["group.group_on_movetoworkspace"] = true
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
world.focused = "DP-1"
window("0xb", 11, "g1")
window("0xc", 11, "g1")
window("0xd", 11)
window("0xe", 12, "g2")
window("0xf", 12, "g2")
window("0x10", 12)
world.focused = "eDP-1"
world.active_window = "0xa"

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
fire_timers()

-- DP-3 returns parked on temporary empty 11, while eDP-1 is focused on
-- temporary empty 12: both placeholders must be vacated so whole-workspace
-- change_id runs and preserves groups without individual window moves.
hl.dispatch(hl.dsp.focus({ workspace = "12" }))
plug("DP-3", 3, "LG", 11)
world.window_moves = 0
world.handlers["monitor.added"]({ name = "DP-3" })
check(world.window_moves == 0, "temporary placeholders used whole-workspace renumbering, not " .. world.window_moves .. " window moves")
check(world.windows["0xb"].workspace == 11 and world.windows["0xc"].workspace == 11 and world.windows["0xd"].workspace == 11,
  "workspace 11 returned to 11")
check(world.windows["0xe"].workspace == 12 and world.windows["0xf"].workspace == 12 and world.windows["0x10"].workspace == 12,
  "workspace 12 returned to 12")
check(group_members("g1") == "0xb,0xc" and world.windows["0xd"].group == nil,
  "standalone terminal stayed outside g1 on temporary 11 (g1=" .. group_members("g1") .. ", 0xd=" .. tostring(world.windows["0xd"].group) .. ")")
check(group_members("g2") == "0xe,0xf" and world.windows["0x10"].group == nil,
  "standalone terminal stayed outside g2 on temporary 12 (g2=" .. group_members("g2") .. ", 0x10=" .. tostring(world.windows["0x10"].group) .. ")")
check(shows("DP-3") == 11 and shows("eDP-1") == 1 and world.active_window == "0xa",
  "monitors and focus stayed on 11 and 1")
check(on(2) == nil and on(3) == nil, "no merged workspaces were left behind")

-- Second cycle: only workspace 12 returns while eDP-1 is focused on temporary
-- empty 12 and DP-4 already shows non-empty 11. Moving 12 off focused eDP-1
-- activates it on DP-4, so vacate must switch DP-4 to the returning workspace,
-- renumber whole-workspace, and restore DP-4 back to 11.
world.windows["0xb"] = nil
world.windows["0xc"] = nil
world.windows["0xd"] = nil
unplug("DP-3")
world.handlers["monitor.removed"]({ name = "DP-3" })
fire_timers()
hl.dispatch(hl.dsp.focus({ workspace = "12" }))
plug("DP-4", 4, "LG", 11)
window("0x9", 11)
world.window_moves = 0
world.handlers["monitor.added"]({ name = "DP-4" })
check(world.window_moves == 0, "vacating a focused placeholder on another monitor used renumber, not " .. world.window_moves .. " window moves")
check(world.windows["0xe"].workspace == 12 and world.windows["0xf"].workspace == 12 and world.windows["0x10"].workspace == 12,
  "workspace 12 returned to 12")
check(group_members("g2") == "0xe,0xf" and world.windows["0x10"].group == nil,
  "groups on 12 stayed intact after vacating a focused away placeholder")
check(shows("DP-4") == 11 and shows("eDP-1") == 1,
  "DP-4 kept showing 11 instead of jumping to 12, and eDP-1 returned to 1")
' || fail "restoring into temporary empty placeholders preserves window groups via renumber"
pass "restoring into temporary empty placeholders preserves window groups via renumber"

run_lua persistent_groups '
world.config["group.group_on_movetoworkspace"] = true
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "eDP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 1)
world.focused = "DP-1"
window("0xb", 11, "g1")
window("0xc", 11, "g1")
window("0xd", 11)
window("0xe", 11, "g2")
window("0xf", 11, "g2")
world.focused = "eDP-1"
world.active_window = "0xa"

unplug("DP-1")
world.handlers["monitor.removed"]({ name = "DP-1" })
fire_timers()

plug("DP-3", 3, "LG", 11)
persistent(11, "DP-3")
persistent(12, "DP-3")
persistent(13, "DP-3")
persistent(14, "DP-3")
world.handlers["monitor.added"]({ name = "DP-3" })
check(world.windows["0xb"].workspace == 11 and world.windows["0xd"].workspace == 11 and world.windows["0xe"].workspace == 11,
  "all windows returned to persistent 11")
check(hl.get_workspace(11).is_persistent, "persistent 11 stayed persistent")
check(group_members("g1") == "0xb,0xc",
  "first group stayed intact: " .. group_members("g1"))
check(group_members("g2") == "0xe,0xf",
  "second group stayed distinct from g1: " .. group_members("g2"))
check(world.windows["0xd"].group == nil,
  "standalone window was not added to a group: " .. tostring(world.windows["0xd"].group))
check(hl.get_config("group.group_on_movetoworkspace") == true,
  "group.group_on_movetoworkspace was restored to true")
check(shows("DP-3") == 11 and shows("eDP-1") == 1 and world.active_window == "0xa" and on(2) == nil,
  "monitors, focus, and cleanup stayed clean")
' || fail "restoring into empty persistent workspaces preserves groups with group_on_movetoworkspace enabled"
pass "restoring into empty persistent workspaces preserves groups with group_on_movetoworkspace enabled"

run_lua move_all '
plug("eDP-1", 0, "Panel", 1)
plug("DP-1", 1, "LG", 11)
world.focused = "DP-1"
local m = load_module()
world.handlers["hyprland.start"]()
window("0xa", 11)
window("0xb", 11)
window("0xc", 2)
window("0xp", 11, { pinned = true })
world.active_window = "0xb"

hl.dispatch(m.move_all_windows(3))
check(world.windows["0xa"].workspace == 13 and world.windows["0xb"].workspace == 13, "all workspace windows moved to the focused monitor'"'"'s slot 3")
check(world.windows["0xc"].workspace == 2, "windows on other monitors stayed put")
check(world.windows["0xp"].workspace == 11, "pinned windows were left alone")
check(shows("DP-1") == 13 and world.focused == "DP-1" and world.active_window == "0xb", "focus followed to slot 3 on the active window")
check(shows("eDP-1") == 1, "the other monitor stayed where it was")

-- Moving to the workspace already in view is a no-op (only the outer test hl.dispatch call increments world.calls).
local calls = world.calls
hl.dispatch(m.move_all_windows(3))
check(world.calls == calls + 1 and world.windows["0xa"].workspace == 13 and shows("DP-1") == 13, "moving to the active workspace did nothing")

-- An empty workspace does nothing and stays put.
hl.dispatch(m.focus(4))
check(shows("DP-1") == 14, "slot 4 is empty")
calls = world.calls
hl.dispatch(m.move_all_windows(5))
check(world.calls == calls + 1 and shows("DP-1") == 14 and on(15) == nil, "an empty workspace stays put")

-- Silent moves leave focus behind, even when reclaiming a straggler from another monitor.
hl.dispatch(m.focus(3))
window("0xd", 15)
world.workspaces[#world.workspaces].monitor = "eDP-1"
monitor_named("eDP-1").active = 15
world.swaps = 0
world.focused = "DP-1"
world.active_window = "0xc"
hl.dispatch(m.move_all_windows(5, false))
check(world.swaps == 0 and on(15) == "DP-1", "silent move reclaims destination without swapping")
check(world.windows["0xa"].workspace == 15 and world.windows["0xb"].workspace == 15 and world.windows["0xd"].workspace == 15, "all windows landed on slot 5")
check(shows("DP-1") == 13 and world.focused == "DP-1", "silent move kept focus on the source workspace")
check(shows("eDP-1") >= 1 and shows("eDP-1") <= 10, "the other monitor settled back onto its own block")

-- An active window outside the moved set does not pull focus away on a following move.
hl.dispatch(m.focus(5))
world.active_window = "0xc"
hl.dispatch(m.move_all_windows(6))
check(world.windows["0xa"].workspace == 16 and world.windows["0xb"].workspace == 16 and world.windows["0xd"].workspace == 16, "windows followed to slot 6")
check(shows("DP-1") == 16 and world.focused == "DP-1" and world.active_window == "0xa", "unmoved active window did not steal workspace focus")
check(o.bind_expressions[m.move_all_windows(3)] == "o.workspaces.move_all_windows(3)", "the menu can replay move_all_windows")
check(o.bind_expressions[m.move_all_windows(3, false)] == "o.workspaces.move_all_windows(3, false)", "the menu can replay a silent move_all_windows")

-- Focusing a special workspace moves its windows instead of the workspace underneath,
-- and an empty visible special workspace leaves underlying windows untouched.
local scratchpad = special(-99, "special:scratchpad", "DP-1", true)
window("0xs1", -99)
window("0xs2", -99)
world.active_window = "0xs2"
hl.dispatch(m.move_all_windows(4))
check(world.windows["0xs1"].workspace == 14 and world.windows["0xs2"].workspace == 14, "special workspace windows moved to slot 4")
check(world.windows["0xa"].workspace == 16 and world.windows["0xb"].workspace == 16 and world.windows["0xd"].workspace == 16, "underlying workspace windows stayed untouched")
check(shows("DP-1") == 14 and world.active_window == "0xs2" and not scratchpad.visible, "following moved focus from the scratchpad and closed it")

scratchpad.visible = true
world.active_window = nil
hl.dispatch(m.move_all_windows(3))
check(world.windows["0xa"].workspace == 16 and shows("DP-1") == 14 and scratchpad.visible, "an empty visible special workspace leaves underlying windows and the scratchpad alone")
' || fail "moving all windows acts on the active workspace of the focused monitor"
pass "moving all windows acts on the active workspace of the focused monitor"
