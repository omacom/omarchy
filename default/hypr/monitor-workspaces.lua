-- Per-monitor workspaces: every monitor has its own workspaces 1-10, the way
-- Niri gives every output its own.
--
-- Hyprland numbers workspaces globally, so each monitor owns a block of ten:
-- the laptop panel 1-10, the next monitor 11-20, and so on. Super + 3 goes to
-- the third workspace in the focused monitor's block, and the bar labels each
-- monitor's workspaces 1-10.
--
-- A block belongs to the physical monitor, named by its make, model and serial.
-- The connector and Hyprland's monitor id would both be wrong: a dock renames
-- its connectors between plugs, and Hyprland hands a free id to whichever
-- display turns up next. The assignment lives in a state file, so a monitor
-- gets the same block every time it comes back, and the bar reads the same
-- file to know which block is its own.
--
-- Hyprland already moves an unplugged monitor's workspaces onto another one and
-- returns them when it comes back, as Niri does, but it recognizes the monitor
-- by its connector, and it puts a new monitor on the next free workspace number
-- rather than in its own block. Reconciling on every monitor change keeps each
-- monitor on its own block. Workspaces whose monitor is unplugged join the
-- block of the one they landed on, after its own, as Niri appends them to
-- another output, and a second state file remembers where each came from so it
-- goes back, under its old number, when that monitor returns. With no room in
-- the block they stay guests, and the bar lists them after the monitor's own.

local paths = require("default.hypr.paths")

local SLOTS = 10
local STATE_DIR = paths.state_home .. "/omarchy/monitors"
local STATE_FILE = STATE_DIR .. "/workspaces"
local MERGED_FILE = STATE_DIR .. "/workspaces-merged"
local EPHEMERAL_FILE = STATE_DIR .. "/workspaces-ephemeral"

local M = { slots = SLOTS }

-- Identity -> block, kept across sessions.
local blocks = {}
local written = nil
local state_dir_ready = false

-- Identities of blocks held for an output the session made rather than found.
-- The compositor takes such an output with it when the session ends, so a saved
-- block for one is worth keeping only until the next session starts.
local ephemeral = {}
local written_ephemeral = nil

local function open_state_file(path)
  local file = io.open(path, "w")
  if file then
    state_dir_ready = true
    return file
  end

  if state_dir_ready then
    return nil
  end

  state_dir_ready = true
  os.execute("mkdir -p " .. o.shell_quote(STATE_DIR))
  return io.open(path, "w")
end

-- Connector -> identity for the monitors plugged in now.
local current = {}

-- Connector -> callback for the latest deferred removal.
local pending_removals = {}

local function load_blocks()
  local file = io.open(STATE_FILE, "r")
  if not file then
    return
  end
  state_dir_ready = true

  for line in file:lines() do
    local block, connector, identity = line:match("^(%d+)\t([^\t]*)\t(.+)$")
    if block then
      blocks[identity] = tonumber(block)
      if connector ~= "" then
        current[connector] = identity
      end
    end
  end

  file:close()
end

load_blocks()

-- Which saved blocks belong to an output the session made, so the next session
-- can tell which of them the compositor took with it.
local function load_ephemeral()
  local file = io.open(EPHEMERAL_FILE, "r")
  if not file then
    written_ephemeral = ""
    return
  end
  state_dir_ready = true

  for line in file:lines() do
    if line ~= "" then
      ephemeral[line] = true
    end
  end

  file:close()
end

load_ephemeral()

local function save_ephemeral()
  local ids = {}
  for identity in pairs(ephemeral) do
    ids[#ids + 1] = identity .. "\n"
  end
  table.sort(ids)

  local content = table.concat(ids)
  if content == written_ephemeral then
    return
  end

  local file = open_state_file(EPHEMERAL_FILE)

  if file then
    file:write(content)
    file:close()
    written_ephemeral = content
  end
end

-- Workspace id -> where it came from, { id, identity }, for each workspace that
-- joined another monitor's block while its own monitor was unplugged. Kept in a
-- file to outlive config reloads, and cleared when Hyprland starts.
local merged = {}

local function load_merged()
  local file = io.open(MERGED_FILE, "r")
  if not file then
    return
  end
  state_dir_ready = true

  for line in file:lines() do
    local id, original, identity = line:match("^(%d+)\t(%d+)\t(.+)$")
    if id then
      merged[tonumber(id)] = { id = tonumber(original), identity = identity }
    end
  end

  file:close()
end

load_merged()

local function save_merged()
  local ids = {}
  for id in pairs(merged) do
    ids[#ids + 1] = id
  end
  table.sort(ids)

  local lines = {}
  for _, id in ipairs(ids) do
    lines[#lines + 1] = id .. "\t" .. merged[id].id .. "\t" .. merged[id].identity .. "\n"
  end

  local file = open_state_file(MERGED_FILE)

  if file then
    file:write(table.concat(lines))
    file:close()
  end
end

-- One line per monitor ever seen: its block, its connector while it is plugged
-- in, and its identity. The bar maps its own connector to a block from this.
local function save(monitors, identities)
  local connector = {}
  for _, monitor in ipairs(monitors) do
    connector[identities[monitor.name]] = monitor.name
  end

  local rows = {}
  for identity, block in pairs(blocks) do
    rows[#rows + 1] = { block = block, line = block .. "\t" .. (connector[identity] or "") .. "\t" .. identity }
  end
  table.sort(rows, function(left, right) return left.block < right.block end)

  local lines = {}
  for _, row in ipairs(rows) do
    lines[#lines + 1] = row.line
  end
  local content = table.concat(lines, "\n") .. "\n"

  if content ~= written then
    local file = open_state_file(STATE_FILE)
    if file then
      file:write(content)
      file:close()
      written = content
    end
  end

  save_ephemeral()
end

local function internal(monitor)
  return monitor.name:match("^eDP") or monitor.name:match("^LVDS") or monitor.name:match("^DSI")
end

-- The monitors that show workspaces of their own. `gone` names one Hyprland
-- still lists while it reports the monitor's removal.
local function connected(gone)
  local monitors = {}

  for _, monitor in ipairs(hl.get_monitors()) do
    if not monitor.is_mirror and monitor.name ~= gone then
      monitors[#monitors + 1] = monitor
    end
  end

  -- The laptop panel claims the first block, so a laptop keeps 1-10 on its own
  -- screen whatever is plugged in.
  table.sort(monitors, function(left, right)
    if (internal(left) ~= nil) ~= (internal(right) ~= nil) then
      return internal(left) ~= nil
    end
    return left.id < right.id
  end)

  return monitors
end

-- Make, model and serial. Two monitors that report the same, such as a pair
-- without serials, are told apart by connector order when they first appear,
-- and each keeps that identity while it stays plugged in, so unplugging one of
-- the pair doesn't hand its block to the other.
local function identities_of(monitors)
  local identities = {}
  local taken = {}

  local function described(monitor)
    local description = monitor.description or ""
    return description ~= "" and description or monitor.name
  end

  for _, monitor in ipairs(monitors) do
    local identity = current[monitor.name]
    if identity and not taken[identity] and identity:gsub(" #%d+$", "") == described(monitor) then
      identities[monitor.name] = identity
      taken[identity] = true
    end
  end

  local ordered = {}
  for _, monitor in ipairs(monitors) do
    ordered[#ordered + 1] = monitor
  end
  table.sort(ordered, function(left, right) return left.name < right.name end)

  for _, monitor in ipairs(ordered) do
    if not identities[monitor.name] then
      local identity = described(monitor)
      local count = 1
      while taken[identity] do
        count = count + 1
        identity = described(monitor) .. " #" .. count
      end
      identities[monitor.name] = identity
      taken[identity] = true
    end
  end

  current = identities

  return identities
end

-- Each connected monitor's identity, keyed by connector, for settings that
-- belong to the physical monitor rather than the port (see monitor-settings).
function M.identities()
  return identities_of(connected())
end

local function free_block()
  local taken = {}
  for _, block in pairs(blocks) do
    taken[block] = true
  end

  local block = 0
  while taken[block] do
    block = block + 1
  end

  return block
end

-- A monitor the compositor made rather than found, such as the headless one a
-- remote-desktop tool adds for a session. It is gone when the session ends and
-- comes back under a name of its own next time, so its block is only worth
-- holding for the session that made it.
--
-- Hyprland 0.57 names the backend that created each output, which says it
-- exactly. 0.56 does not, and there an output the session made is the one that
-- reports nothing about itself at all: no description, and no physical size
-- either, since it has no EDID behind it. A monitor that anonymous is treated
-- the same way; it still keeps its block while it is connected, and only loses
-- it across a restart it was unplugged for.
local function ephemeral_output(monitor)
  local hardware = monitor.hardware_details
  if hardware ~= nil then
    return hardware.backend == "headless"
  end
  return (monitor.description or "") == ""
    and (monitor.physical_width or 0) == 0
    and (monitor.physical_height or 0) == 0
end

-- Hand back the blocks of made outputs from the session that ended. `present`
-- holds the identities connected now: a headless output does not outlive its
-- compositor, so any other one is gone for good.
local function prune_ephemeral(present)
  local dropped = false

  for identity in pairs(ephemeral) do
    if not present[identity] then
      ephemeral[identity] = nil
      blocks[identity] = nil
      dropped = true
    end
  end

  return dropped
end

-- Each connected monitor's block, assigning one to a monitor seen for the first
-- time. Keyed by connector.
local function assign(monitors)
  local identities = identities_of(monitors)
  local by_connector = {}

  for _, monitor in ipairs(monitors) do
    local identity = identities[monitor.name]
    ephemeral[identity] = ephemeral_output(monitor) or nil
    if not blocks[identity] then
      blocks[identity] = free_block()
    end
    by_connector[monitor.name] = blocks[identity]
  end

  save(monitors, identities)

  return by_connector, identities
end

local function block_of_id(id)
  return (id - 1) // SLOTS
end

local function slot_of_id(id)
  return (id - 1) % SLOTS + 1
end

local function identity_of_block(block)
  for identity, owned in pairs(blocks) do
    if owned == block then
      return identity
    end
  end

  return nil
end

local function carry_merged(old, id)
  -- A record left under the new id belonged to a workspace that has gone.
  if merged[old] or merged[id] then
    merged[id] = merged[old]
    merged[old] = nil
    save_merged()
  end
end

-- Give a workspace another id, carrying where it came from with it.
local function renumber(workspace, id)
  local old = workspace.id
  hl.dispatch(hl.dsp.workspace.change_id({ workspace = tostring(old), id = id }))
  carry_merged(old, id)
end

local function owner(id, monitors, by_connector)
  if id < 1 then
    return nil
  end

  for _, monitor in ipairs(monitors) do
    if by_connector[monitor.name] == block_of_id(id) then
      return monitor
    end
  end

  return nil
end

local function regular(workspace)
  return workspace and not workspace.special and workspace.id > 0
end

-- The workspace id of a slot on a monitor.
function M.workspace_id(monitor, slot)
  local by_connector = assign(connected())
  return (by_connector[monitor.name] or 0) * SLOTS + slot
end

local function first_free(block)
  for id = block * SLOTS + 1, block * SLOTS + SLOTS do
    if not hl.get_workspace(id) then
      return id
    end
  end

  return nil
end

-- The lowest workspace of its own already on this monitor.
local function home(monitor, block)
  local best = nil

  for _, workspace in ipairs(hl.get_workspaces()) do
    if regular(workspace) and block_of_id(workspace.id) == block and workspace.monitor
      and workspace.monitor.name == monitor.name and (not best or workspace.id < best) then
      best = workspace.id
    end
  end

  return best
end

-- Show a workspace on a monitor, bringing it over from another or creating it
-- there. Bringing it over is a move rather than a focus on the current monitor,
-- which swaps the two monitors' workspaces when it is visible over there.
local function show(monitor, id)
  local workspace = hl.get_workspace(id)

  if workspace and workspace.monitor and workspace.monitor.name ~= monitor.name then
    hl.dispatch(hl.dsp.workspace.move({ workspace = tostring(id), monitor = monitor.name }))
    workspace = hl.get_workspace(id)
  end

  if workspace then
    monitor:set_workspace(workspace)
  else
    hl.dispatch(hl.dsp.focus({ monitor = monitor.name }))
    hl.dispatch(hl.dsp.focus({ workspace = tostring(id) }))
  end
end

-- Moving a monitor's visible workspace away leaves Hyprland to fill the gap
-- with any workspace it finds, or a fresh one with the lowest free number, so
-- put the monitor back on one of its own. That fresh number can be in the block
-- of an unplugged monitor, such as the panel of a closed laptop. Only one with
-- windows is a workspace that monitor left here.
local function settle(monitor, monitors, by_connector)
  local block = by_connector[monitor.name]
  local active = monitor.active_workspace

  if block and regular(active) and block_of_id(active.id) ~= block
    and (owner(active.id, monitors, by_connector) or (active.windows or 0) == 0) then
    -- Its first slot may still be a guest on the full monitor it just moved to.
    local id = home(monitor, block) or first_free(block)
    if id then
      show(monitor, id)
    end
  end
end

-- Bring a workspace of this monitor's block back from wherever an unplug left
-- it. Moving it explicitly, rather than focusing it on the current monitor,
-- keeps Hyprland from swapping the two monitors' workspaces when it is visible
-- over there.
local function reclaim(monitor, id)
  local workspace = hl.get_workspace(id)
  if not workspace or (workspace.monitor and workspace.monitor.name == monitor.name) then
    return
  end

  local away = workspace.monitor
  hl.dispatch(hl.dsp.workspace.move({ workspace = tostring(id), monitor = monitor.name }))

  if away then
    local monitors = connected()
    settle(away, monitors, assign(monitors))
  end
end

-- Move a workspace onto an id. Renumbers directly when the id is free; when a
-- temporary empty workspace holds it (such as a placeholder Hyprland opened on
-- connect), vacates the placeholder so whole-workspace renumbering still runs
-- and preserves window groups and layout natively. When an empty persistent
-- workspace holds it, moves windows into it instead (temporarily suspending
-- group_on_movetoworkspace so standalone windows and separate groups stay
-- distinct) because Hyprland refuses to renumber or overwrite a persistent
-- workspace. Returns false when the target holds windows or another pending
-- merged workspace.
local function relocate(workspace, id, monitor)
  local old = workspace.id
  if old == id then
    return true
  end

  local target = hl.get_workspace(id)
  if not target then
    renumber(workspace, id)
    return true
  end

  if not regular(target) or (target.windows or 0) > 0 or merged[id] then
    return false
  end

  local dest = monitor or workspace.monitor
  local prev_active = dest and dest.active_workspace and dest.active_workspace.id
  local was_active = prev_active == old

  if dest and (not target.monitor or target.monitor.name ~= dest.name) then
    hl.dispatch(hl.dsp.workspace.move({ workspace = tostring(id), monitor = dest.name }))
    target = hl.get_workspace(id)
  end

  if target and not target.is_persistent and dest and dest.active_workspace and dest.active_workspace.id == id
    and workspace.monitor and workspace.monitor.name == dest.name then
    hl.dispatch(hl.dsp.focus({ workspace = tostring(old) }))
    target = hl.get_workspace(id)
  end

  if not target then
    local current_workspace = hl.get_workspace(old)
    if current_workspace then
      renumber(current_workspace, id)
    end
    if prev_active and prev_active ~= id and prev_active ~= old then
      local previous = hl.get_workspace(prev_active)
      if previous and previous.monitor and previous.monitor.name == dest.name
        and dest.active_workspace and dest.active_workspace.id ~= prev_active then
        hl.dispatch(hl.dsp.focus({ workspace = tostring(prev_active) }))
      end
    end
    return true
  end

  local group_on_move = hl.get_config("group.group_on_movetoworkspace") == true
  if group_on_move then
    hl.config({ group = { group_on_movetoworkspace = false } })
  end

  local ok, err = pcall(function()
    for _, window in ipairs(hl.get_workspace_windows(tostring(old))) do
      if not window.workspace or window.workspace.id ~= id then
        hl.dispatch(hl.dsp.window.move({
          workspace = tostring(id),
          follow = false,
          window = "address:" .. window.address,
        }))
      end
    end
  end)

  if group_on_move then
    hl.config({ group = { group_on_movetoworkspace = true } })
  end

  if not ok then
    error(err, 0)
  end

  carry_merged(old, id)

  if was_active then
    hl.dispatch(hl.dsp.focus({ workspace = tostring(id) }))
  end

  return true
end

-- Place a workspace into a block, keeping its slot when that one is free or
-- empty and taking the first free or empty one otherwise. Returns the new id,
-- or nil when all ten hold windows.
local function adopt(workspace, block)
  local wanted = block * SLOTS + (workspace.id - 1) % SLOTS + 1
  local candidates = { wanted }
  for slot = 1, SLOTS do
    candidates[#candidates + 1] = block * SLOTS + slot
  end

  for _, id in ipairs(candidates) do
    if relocate(workspace, id) then
      return id
    end
  end

  return nil
end

-- The first free id after the highest of a block in use, as Niri appends an
-- unplugged output's workspaces after another's, or any free one in the block
-- when the last is taken. Nil when all ten are.
local function append_slot(block)
  local highest = block * SLOTS
  for _, workspace in ipairs(hl.get_workspaces()) do
    if regular(workspace) and block_of_id(workspace.id) == block and workspace.id > highest then
      highest = workspace.id
    end
  end

  if highest < block * SLOTS + SLOTS then
    return highest + 1
  end

  return first_free(block)
end

local function occupied_slot_bounds(block)
  local min_slot, max_slot = nil, nil
  for _, workspace in ipairs(hl.get_workspaces()) do
    if regular(workspace) and block_of_id(workspace.id) == block and (workspace.windows or 0) > 0 then
      local slot = slot_of_id(workspace.id)
      if not min_slot or slot < min_slot then
        min_slot = slot
      end
      if not max_slot or slot > max_slot then
        max_slot = slot
      end
    end
  end

  return min_slot, max_slot
end

-- Step one slot within the monitor's 1-10 block, allowing at most one empty
-- workspace past the occupied range so repeated swipes don't stack hidden ones.
local function step_slot(monitor, delta)
  local by_connector = assign(connected())
  local block = by_connector[monitor.name] or 0
  local active = monitor.active_workspace

  local current_slot = (regular(active) and block_of_id(active.id) == block)
    and slot_of_id(active.id)
    or slot_of_id(home(monitor, block))

  local target = current_slot + delta
  if target < 1 then
    target = 1
  elseif target > SLOTS then
    target = SLOTS
  end

  local min_slot, max_slot = occupied_slot_bounds(block)
  if min_slot and max_slot then
    if delta > 0 and target > max_slot + 1 then
      target = math.max(current_slot, max_slot + 1)
    elseif delta < 0 and target < min_slot - 1 then
      target = math.min(current_slot, min_slot - 1)
    end
  end

  return target
end

local function target_monitor(name)
  if name then
    return hl.get_monitor(name)
  end

  return hl.get_active_monitor()
end

-- Bind actions return functions for hl.dispatch, so `hyprctl dispatch
-- 'o.workspaces.focus(3)'` runs the same thing as the key. The keybindings menu
-- replays a bind through that expression.
local function action(fn, expression)
  o.bind_expressions[fn] = expression
  return fn
end

local function literal(value)
  if value == nil then
    return "nil"
  end
  return string.format("%q", value)
end

-- Go to a slot on a monitor, the focused one unless named.
function M.focus(slot, monitor_name)
  return action(function()
    local monitor = target_monitor(monitor_name)
    if not monitor then
      return
    end

    if not monitor.focused then
      hl.dispatch(hl.dsp.focus({ monitor = monitor.name }))
    end

    local id = M.workspace_id(monitor, slot)
    reclaim(monitor, id)
    hl.dispatch(hl.dsp.focus({ workspace = tostring(id) }))
  end, "o.workspaces.focus(" .. slot .. (monitor_name and ", " .. literal(monitor_name) or "") .. ")")
end

-- Move the active window to a slot on the focused monitor, following it unless
-- `follow` is false.
function M.move_window(slot, follow)
  return action(function()
    local window = hl.get_active_window()
    local monitor = hl.get_active_monitor()
    if not window or not monitor then
      return
    end

    local id = M.workspace_id(monitor, slot)
    reclaim(monitor, id)
    hl.dispatch(hl.dsp.window.move({ workspace = tostring(id), follow = follow ~= false, window = "address:" .. window.address }))
  end, "o.workspaces.move_window(" .. slot .. (follow == false and ", false" or "") .. ")")
end

-- Step focus to an adjacent slot within the focused monitor's block.
function M.focus_step(delta, monitor_name)
  return action(function()
    local monitor = target_monitor(monitor_name)
    if not monitor then
      return
    end

    if not monitor.focused then
      hl.dispatch(hl.dsp.focus({ monitor = monitor.name }))
    end

    local slot = step_slot(monitor, delta)
    local id = M.workspace_id(monitor, slot)
    reclaim(monitor, id)
    hl.dispatch(hl.dsp.focus({ workspace = tostring(id) }))
  end, "o.workspaces.focus_step(" .. delta .. (monitor_name and ", " .. literal(monitor_name) or "") .. ")")
end

-- Move the active window to an adjacent slot within the focused monitor's block.
function M.move_window_step(delta, follow)
  return action(function()
    local window = hl.get_active_window()
    local monitor = hl.get_active_monitor()
    if not window or not monitor then
      return
    end

    local slot = step_slot(monitor, delta)
    local id = M.workspace_id(monitor, slot)
    reclaim(monitor, id)
    hl.dispatch(hl.dsp.window.move({ workspace = tostring(id), follow = follow ~= false, window = "address:" .. window.address }))
  end, "o.workspaces.move_window_step(" .. delta .. (follow == false and ", false" or "") .. ")")
end

-- Move the active workspace to the monitor in a direction, where it joins that
-- monitor's block, under the same number when it is free. With all ten taken it
-- keeps its number and stays a guest until its own monitor wants it back.
function M.move_to_monitor(direction)
  return action(function()
    local workspace = hl.get_active_workspace()
    if not regular(workspace) then
      return
    end

    -- Hyprland reports a move toward no monitor as an error on screen.
    local target = hl.get_monitor(direction)
    if not target then
      return
    end

    local id = workspace.id
    local from = hl.get_active_monitor()
    local focused = hl.get_active_window()
    hl.dispatch(hl.dsp.workspace.move({ monitor = target.name }))

    local moved = hl.get_workspace(id)
    if not moved or not moved.monitor or (from and moved.monitor.name == from.name) then
      return
    end

    -- Moved by hand, it belongs where it was put, as in Niri.
    if merged[id] then
      merged[id] = nil
      save_merged()
    end

    local monitors = connected()
    local by_connector = assign(monitors)
    local block = by_connector[moved.monitor.name]
    if block and block_of_id(id) ~= block then
      id = adopt(moved, block) or id
    end
    if from then
      settle(from, monitors, by_connector)
    end

    -- Moving windows into a persistent slot can change which window is focused.
    local window = focused and hl.get_window("address:" .. focused.address)
    if window and window.workspace and window.workspace.id == id then
      hl.dispatch(hl.dsp.focus({ window = "address:" .. window.address }))
    else
      hl.dispatch(hl.dsp.focus({ workspace = tostring(id) }))
    end
  end, "o.workspaces.move_to_monitor(" .. literal(direction) .. ")")
end

-- Move the focused window onto the workspace the monitor in that direction
-- shows, and follow it there.
function M.move_window_to_monitor(direction)
  return action(function()
    local target = hl.get_monitor(direction)
    if target then
      hl.dispatch(hl.dsp.window.move({ monitor = target.name }))
    end
  end, "o.workspaces.move_window_to_monitor(" .. literal(direction) .. ")")
end

-- Put every workspace whose monitor is plugged in back on it, and every monitor
-- on a workspace of its own. `added` names a monitor that just arrived, which
-- leaves whatever Hyprland put it on; `gone` one being removed.
function M.reconcile(added, gone)
  local monitors = connected(gone)
  if #monitors == 0 then
    return
  end

  local by_connector, identities = assign(monitors)
  local focused_window = hl.get_active_window()
  local focused_monitor = hl.get_active_monitor()
  local focused_name = focused_monitor and focused_monitor.name
  local changed = false

  local function own_views()
    for _, monitor in ipairs(monitors) do
      local block = by_connector[monitor.name]
      local active = monitor.active_workspace
      local own = regular(active) and block_of_id(active.id) == block

      -- A workspace whose monitor is unplugged stays in view where it was put,
      -- unless this monitor has only just arrived on it. An empty one is only
      -- the number Hyprland starts a monitor on.
      local guest = regular(active) and not owner(active.id, monitors, by_connector) and monitor.name ~= added
        and (active.windows or 0) > 0

      if not own and not guest then
        show(monitor, home(monitor, block) or block * SLOTS + 1)
        changed = true
      end
    end
  end

  -- A workspace sitting on a monitor other than the plugged-in one that owns it
  -- goes home when a monitor arrives, since that is a monitor returning to the
  -- workspaces an unplug left elsewhere. Otherwise it is one that got there some
  -- other way, such as a session from before workspaces were per monitor or a
  -- window rule naming a number, and it joins the block of the monitor it is
  -- on, so its windows don't jump screens. An empty one is only the number
  -- Hyprland parked a monitor on, and goes away once the monitor shows its own.
  local function place()
    for _, workspace in ipairs(hl.get_workspaces()) do
      if regular(workspace) and workspace.monitor and (workspace.windows or 0) > 0 then
        local home_monitor = owner(workspace.id, monitors, by_connector)
        if home_monitor and home_monitor.name ~= workspace.monitor.name then
          local here = by_connector[workspace.monitor.name]
          if added or not here or not adopt(workspace, here) then
            hl.dispatch(hl.dsp.workspace.move({ workspace = tostring(workspace.id), monitor = home_monitor.name }))
          end
          changed = true
        end
      end
    end
  end

  -- Workspaces that joined another monitor's block while theirs was unplugged
  -- go back to it, under their old numbers when those are free or empty.
  local function restore()
    local ids = {}
    for id in pairs(merged) do
      ids[#ids + 1] = id
    end
    table.sort(ids)

    local fallback = {}

    for _, id in ipairs(ids) do
      local origin = merged[id]
      local monitor = nil
      for _, candidate in ipairs(monitors) do
        if identities[candidate.name] == origin.identity then
          monitor = candidate
        end
      end

      if monitor then
        merged[id] = nil
        save_merged()

        local workspace = hl.get_workspace(id)
        if regular(workspace) then
          if not workspace.monitor or workspace.monitor.name ~= monitor.name then
            hl.dispatch(hl.dsp.workspace.move({ workspace = tostring(id), monitor = monitor.name }))
            workspace = hl.get_workspace(id)
          end

          if regular(workspace) then
            local restored = block_of_id(origin.id) == by_connector[monitor.name]
              and relocate(workspace, origin.id, monitor)
            if not restored and block_of_id(id) ~= by_connector[monitor.name] then
              fallback[#fallback + 1] = { id = id, monitor = monitor }
            end
            changed = true
          end
        end
      end
    end

    for _, pending in ipairs(fallback) do
      local workspace = hl.get_workspace(pending.id)
      if regular(workspace) then
        adopt(workspace, by_connector[pending.monitor.name])
      end
    end
  end

  -- A workspace whose monitor is unplugged joins the block of the monitor it
  -- waits on, after that monitor's own, and remembers where it came from. An
  -- empty one is left to go away, and one with no room stays a guest.
  local function merge()
    local guests = {}
    for _, workspace in ipairs(hl.get_workspaces()) do
      if regular(workspace) and workspace.monitor and (workspace.windows or 0) > 0
        and not owner(workspace.id, monitors, by_connector) and by_connector[workspace.monitor.name] then
        guests[#guests + 1] = workspace
      end
    end
    table.sort(guests, function(left, right) return left.id < right.id end)

    for _, workspace in ipairs(guests) do
      local old = workspace.id
      local id = append_slot(by_connector[workspace.monitor.name])
      if id then
        -- One merged before keeps the monitor it first came from.
        local origin = merged[old]
        local identity = identity_of_block(block_of_id(old))
        if not origin and identity then
          merged[old] = { id = old, identity = identity }
        end
        renumber(workspace, id)
        save_merged()
        changed = true
      end
    end
  end

  restore()

  -- Views first for a new monitor, so the number Hyprland gave it is left empty
  -- and goes away instead of being carried to the monitor that owns it.
  if added then
    own_views()
  end
  place()
  merge()

  -- Moving a visible workspace home leaves a gap Hyprland fills with anything.
  own_views()

  if changed then
    local window = focused_window and hl.get_window("address:" .. focused_window.address)
    local workspace = window and window.workspace

    -- Closing the lid can leave no active monitor. Refocusing the window then
    -- crashes Hyprland, so show its workspace directly on the surviving monitor.
    if focused_monitor and window then
      hl.dispatch(hl.dsp.focus({ window = "address:" .. window.address }))
    elseif regular(workspace) and workspace.monitor then
      workspace.monitor:set_workspace(workspace)
    elseif focused_name and focused_name ~= gone and hl.get_monitor(focused_name) then
      hl.dispatch(hl.dsp.focus({ monitor = focused_name }))
    end
  end
end

hl.on("hyprland.start", function()
  -- Windows don't outlive a session, so neither do the workspaces that held them.
  merged = {}
  save_merged()

  -- Nor does an output the session made for itself, so a block saved for one that
  -- is not here now belongs to a session that has ended. A session can start with
  -- no monitor at all and get one later, so this runs whether or not one is here.
  local monitors = connected()
  local identities = identities_of(monitors)
  local present = {}
  for _, identity in pairs(identities) do
    present[identity] = true
  end

  -- Nothing connected means reconcile has no work and would leave the file as it
  -- was, so write the rows prune_ephemeral kept.
  if prune_ephemeral(present) and #monitors == 0 then
    save(monitors, identities)
  end

  M.reconcile()
end)

-- A workspace created under a remembered number is a new one; the one that
-- came from elsewhere has gone.
hl.on("workspace.created", function(workspace)
  if workspace and merged[workspace.id] then
    merged[workspace.id] = nil
    save_merged()
  end
end)

hl.on("config.reloaded", function()
  M.reconcile()
end)

hl.on("monitor.added", function(monitor)
  local name = monitor and monitor.name
  if name then
    pending_removals[name] = nil
  end
  M.reconcile(name)
end)

-- Hyprland reports the removal from inside the monitor's teardown, where moving
-- workspaces or focus onto a monitor that was mirroring it crashes Hyprland, so
-- reconcile once the teardown has returned.
hl.on("monitor.removed", function(monitor)
  local name = monitor and monitor.name
  if not name then
    return
  end

  local function reconcile_removal()
    if pending_removals[name] ~= reconcile_removal then
      return
    end
    pending_removals[name] = nil
    M.reconcile(nil, name)
  end

  pending_removals[name] = reconcile_removal
  hl.timer(reconcile_removal, { type = "oneshot", timeout = 1 })
end)

o.workspaces = M

return M
