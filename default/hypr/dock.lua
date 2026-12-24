-- Dock actions run against current compositor state, not a cached UI model.
-- Keeping a move and its focus together also avoids clicks racing subprocesses.
o.dock = {}
local generation = 0
local restoring = {}
local restore_workspaces = {}
local RESTORE_TAG = "omarchy-dock-restore"
local RESTORE_TARGET_PREFIX = "omarchy-dock-restore-to-"
local STAGING_PATTERN = "^special:minimized%-output%-"

-- Place a cross-monitor restore while it is still hidden. Removing this
-- temporary rule before revealing it preserves Hyprland's normal fade and
-- the user's animation and opacity preferences.
hl.window_rule({ name = RESTORE_TAG, match = { tag = RESTORE_TAG }, no_anim = true })

local function strip_tag_star(tag)
  return (tag:gsub("%*$", ""))
end

local function find_tagged_workspace(window, prefix)
  for _, raw in ipairs(window.tags or {}) do
    local workspace = strip_tag_star(raw):match("^" .. prefix .. "(%d+)$")
    if workspace then return workspace end
  end
end

local function clear_target_tags(window, target)
  for _, raw in ipairs(window.tags or {}) do
    local tag = strip_tag_star(raw)
    if tag:match("^omarchy%-dock%-restore%-to%-%d+$") then
      hl.dispatch(hl.dsp.window.tag({ window = target, tag = "-" .. tag }))
    end
  end
end

local function has_restore_tag(window)
  for _, raw in ipairs(window.tags or {}) do
    local tag = strip_tag_star(raw)
    if tag == RESTORE_TAG or tag:match("^omarchy%-dock%-restore%-to%-%d+$") then
      return true
    end
  end
  return false
end

-- Hyprland starts a fresh Lua state on config reload, dropping any in-flight
-- 80 ms cross-monitor staging timer. Recover stranded windows and clear their
-- temporary restore tags so reloads never leave a window hidden or un-animated.
local function recover_staged()
  if not hl.get_windows then return end
  for _, window in ipairs(hl.get_windows()) do
    local staged = window.workspace and window.workspace.name
      and window.workspace.name:match(STAGING_PATTERN) ~= nil
    if staged or has_restore_tag(window) then
      local target = "address:" .. window.address
      clear_target_tags(window, target)
      hl.dispatch(hl.dsp.window.tag({ window = target, tag = "-" .. RESTORE_TAG }))
      if staged then
        local destination = find_tagged_workspace(window, "omarchy%-dock%-restore%-to%-")
          or find_tagged_workspace(window, "omarchy%-minimized%-from%-")
        if not destination and window.monitor and window.monitor.active_workspace
          and window.monitor.active_workspace.id and window.monitor.active_workspace.id > 0 then
          destination = tostring(window.monitor.active_workspace.id)
        end
        hl.dispatch(hl.dsp.window.move({ window = target, workspace = destination or "1", follow = false }))
      end
    end
  end
end

recover_staged()

function o.dock.activate(address, workspace, action)
  local window = hl.get_window("address:" .. address)
  if not window or not window.mapped or workspace < 1 then return end
  generation = generation + 1
  local request = generation
  local stable_id = window.stable_id
  local current = window.workspace
  local minimized = current and (current.name == "special:minimized"
    or current.name:match(STAGING_PATTERN))
  local target = "address:" .. address

  local function raise()
    if request ~= generation then return end
    local live = hl.get_window(target)
    if not live or not live.mapped or live.hidden then return end
    hl.dispatch(hl.dsp.focus({ window = target }))
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top", window = target }))
  end

  local destination = minimized and hl.get_workspace(tostring(workspace))
  local monitor = destination and destination.monitor
  if minimized and monitor and (restoring[address] or not window.monitor or window.monitor.id ~= monitor.id) then
    local staging = "special:minimized-output-" .. monitor.id
    if not restore_workspaces[monitor.id] then
      hl.workspace_rule({ workspace = staging, monitor = monitor.name })
      restore_workspaces[monitor.id] = true
    end
    restoring[address] = request
    clear_target_tags(window, target)
    local target_tag = RESTORE_TARGET_PREFIX .. workspace
    hl.dispatch(hl.dsp.window.tag({ window = target, tag = "+" .. RESTORE_TAG }))
    hl.dispatch(hl.dsp.window.tag({ window = target, tag = "+" .. target_tag }))
    hl.dispatch(hl.dsp.window.move({ window = target, workspace = staging, follow = false }))
    hl.timer(function()
      if restoring[address] ~= request then return end
      restoring[address] = nil
      local live = hl.get_window(target)
      if not live or not live.mapped or live.stable_id ~= stable_id then return end
      hl.dispatch(hl.dsp.window.tag({ window = target, tag = "-" .. target_tag }))
      hl.dispatch(hl.dsp.window.tag({ window = target, tag = "-" .. RESTORE_TAG }))
      -- A manual move during staging takes precedence over the dock click.
      if not live.workspace or live.workspace.name ~= staging then return end
      hl.dispatch(hl.dsp.window.move({ window = target, workspace = tostring(workspace), follow = false }))
      hl.timer(raise, { type = "oneshot", timeout = 20 })
    end, { type = "oneshot", timeout = 80 })
  elseif minimized or action == "move" then
    hl.dispatch(hl.dsp.window.move({ window = target, workspace = tostring(workspace), follow = false }))
    -- The workspace mode applies floating geometry on the next event-loop tick.
    hl.timer(raise, { type = "oneshot", timeout = 20 })
  elseif current and current.id ~= workspace then
    hl.dispatch(hl.dsp.focus({ workspace = tostring(current.id) }))
    raise()
  else
    raise()
  end
end
