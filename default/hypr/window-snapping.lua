-- Window snapping, the way Windows and KDE do it. Turned on with
-- `omarchy-hyprland-window-snapping-toggle` (Appearance > Windows), whose
-- toggles/window-snapping.lua calls enable() here.
--
--   Drag to an edge  (by the titlebar, Super + drag, or an app's own titlebar):
--                    a side edge snaps to that half, the top or bottom quarter
--                    of a side edge to a quarter, the top edge maximizes. On an
--                    edge shared with another monitor it snaps after a pause, so
--                    a window can still be dragged across.
--   Drag away        a snapped window gets back the size it had before.
--   Super + Arrow    on a floating workspace: a half, then a quarter (Left,
--                    then Up = top-left); towards an edge the window is
--                    against already, maximize. Anywhere else, on a tiled
--                    window, and where an arrow names no tile, the arrows
--                    move focus as ever.
--   Open a window    on a floating workspace, beside snapped ones: it takes the
--                    tile they leave free (the right half next to a left half).
--                    With none free, the half used last shares with it. Beside
--                    one window that is not snapped, the two take a half each.
--   Close a window   on a quarter: the window sharing its half grows back.
--
-- A drag snaps a floating window on a workspace of any mode, a tiling one too,
-- unless it is pinned or fullscreen. A tiled window, which Hyprland floats
-- only while it is dragged, never snaps. The arrows snap, and windows are
-- arranged, only on a floating workspace.
--
-- The tile maths is in window-snapping-geometry.lua. Everything else comes
-- from the titlebars plugin (omarchy-hyprland-titlebars): its hyprbars.drag_*
-- events, the size it gives back on pickup, and the size of a window's
-- decorations and limits. Without a plugin that has those, nothing snaps or
-- is arranged, and the arrows stay as they are.
--
-- This module is loaded with the defaults, ahead of the bindings, so that
-- bindings.lua can put snapping on keys of its own:
--   o.bind("SUPER + Y", "Snap left", o.snap.key("left"))
--
-- The tile a drag would drop into is announced as a Hyprland event for the
-- shell to draw (shell/plugins/snap-preview):
--   custom>>snap-preview <monitor> <x> <y> <w> <h>   (layout coordinates)
--   custom>>snap-preview none

local G = require("default.hypr.window-snapping-geometry")

local M = {}

-- How long a drag rests on an edge shared with another monitor before it snaps.
local SHARED_EDGE_PAUSE_MS = 250

-- The titlebars plugin (hl.plugin.hyprbars), set by enable().
local plugin

-- A window snaps when it floats, not pinned above every workspace and not
-- fullscreen (0 is none, 1 maximized, 2 and 3 fullscreen).
local function snappable(window)
  return window.floating and not window.pinned and window.fullscreen < 2
end

local function side(value, key)
  if type(value) == "table" then
    return value[key] or value.left or 0
  end
  return tonumber(value) or 0
end

local function gaps()
  local outer, inner = hl.get_config("general.gaps_out"), hl.get_config("general.gaps_in")
  return {
    outer = { left = side(outer, "left"), top = side(outer, "top"), right = side(outer, "right"), bottom = side(outer, "bottom") },
    inner = side(inner, "left"),
  }
end

-- The client area a window would have in a tile on a monitor, or nil when its
-- app does not take that size: Hyprland would clamp it to the limits the app
-- declares, and it would overlap its neighbour.
local function client_in(window, tile, monitor)
  local client = G.client_box(G.tile_box(G.usable(monitor), tile, gaps()), plugin.extents(window))
  local limits = plugin.limits(window)
  local min, max = limits.min or {}, limits.max or {}
  if (min.x and client.w < min.x - 1) or (min.y and client.h < min.y - 1)
    or (max.x and client.w > max.x + 1) or (max.y and client.h > max.y + 1) then
    return nil
  end
  return client
end

-- Whether a window can take a tile on a monitor; any window can maximize.
local function takes(window, tile, monitor)
  return tile == "max" or client_in(window, tile, monitor) ~= nil
end

-- The client area a window gets when you snap it to a tile: the tile's, or
-- when its app won't take that size, the nearest it will, against the tile's
-- outer edges, as Windows does. Files is 720 px wide at least, more than half
-- of a 1280 px screen: it goes against the left edge and reaches past the
-- middle. Nil only for a window that would not fit on the monitor at all.
-- Arranging never uses this: it only moves windows into tiles they fill.
local function fit_in(window, tile, monitor)
  local e, area, g = plugin.extents(window), G.usable(monitor), gaps()
  -- "max" is the usable area on whole pixels, so a fitted window lands on them.
  return G.fit(G.client_box(G.tile_box(area, tile, g), e), tile, plugin.limits(window), G.client_box(G.tile_box(area, "max", g), e))
end

-- Whether you can snap a window to a tile on a monitor.
local function fits(window, tile, monitor)
  return tile == "max" or fit_in(window, tile, monitor) ~= nil
end

-- A window's snap-restore tag and what it holds, when it has one.
local function restore_of(window)
  for _, tag in ipairs(window.tags) do
    local restore = G.parse_tag(tag)
    if restore then
      return restore, tag
    end
  end
end

-- The tile each window was last put in, by address, for snapped_to.
local placed = {}

-- Put a window into a tile on a monitor, or leave it as it is when it can't
-- take the tile. With `fit`, for a snap by hand, a window the tile is too
-- small or too large for gets the nearest size it takes (fit_in). Its size
-- from before the first snap is kept in a snap-restore tag, with the size it
-- was snapped to, for the titlebars plugin to give back when it is dragged
-- away. A window maximized on the monitor its drag began on comes back to
-- `start`, where the drag began, rather than to the top edge.
local function place(window, tile, monitor, start, fit)
  local client = tile ~= "max" and (fit and fit_in or client_in)(window, tile, monitor)
  if tile ~= "max" and not client then
    return
  end
  placed[window.address] = tile ~= "max" and tile or nil
  -- A drop on another monitor: Hyprland gives a dropped window the workspace
  -- under its centre, which can be the monitor it came from. A special
  -- workspace shown on the monitor is the one in front.
  local elsewhere = window.monitor.name ~= monitor.name
  local workspace = monitor.active_special_workspace or monitor.active_workspace
  if elsewhere and workspace then
    hl.dispatch(hl.dsp.window.move({ workspace = workspace, follow = true, window = window }))
  end
  if tile == "max" then
    -- Hyprland moves a window to the monitor under its centre during the
    -- drag, so the window's own monitor can't tell where the drag began.
    if start and start.monitor == monitor.name then
      hl.dispatch(hl.dsp.window.move({ x = start.x, y = start.y, relative = false, window = window }))
    end
    hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "set", window = window }))
    return
  end

  -- Snapped already: keep the size from before the first snap, unless it was
  -- resized by hand since; then the size it has now is the one to go back to.
  local restore_w, restore_h = window.size.x, window.size.y
  local restore, tag = restore_of(window)
  if restore and math.abs(restore_w - restore.snapped_w) <= 1 and math.abs(restore_h - restore.snapped_h) <= 1 then
    restore_w, restore_h = restore.w, restore.h
  end

  -- Resize first: a floating resize keeps the window's center, then the move
  -- places it.
  hl.dispatch(hl.dsp.window.resize({ x = client.w, y = client.h, relative = false, window = window }))
  hl.dispatch(hl.dsp.window.move({ x = client.x, y = client.y, relative = false, window = window }))
  if tag then
    hl.dispatch(hl.dsp.window.tag({ tag = "-" .. tag, window = window }))
  end
  hl.dispatch(hl.dsp.window.tag({ tag = "+" .. G.tag(restore_w, restore_h, client.w, client.h), window = window }))
end

local function client_of(window)
  return { x = window.at.x, y = window.at.y, w = window.size.x, h = window.size.y }
end

-- The tile a window fills now, "max", or nil.
local function tile_of(window)
  if window.fullscreen == 1 then
    return "max"
  end
  return G.tile_of(client_of(window), plugin.extents(window), G.usable(window.monitor), gaps())
end

-- The tile a window was snapped to: the one it fills, or the one it was
-- fitted to by hand (fit_in), so the next arrow goes on from there.
local function snapped_to(window)
  local tile = tile_of(window)
  if tile then
    return tile
  end
  local client = { x = window.at.x, y = window.at.y, w = window.size.x, h = window.size.y }
  local function fills(candidate)
    local f = fit_in(window, candidate, window.monitor)
    return f and math.abs(f.x - client.x) <= 1 and math.abs(f.y - client.y) <= 1
      and math.abs(f.w - client.w) <= 1 and math.abs(f.h - client.h) <= 1
  end
  -- A size limit can fit two tiles to the same box: a window that can't be
  -- taller than a quarter fills its half as it fills the top quarter. The one
  -- it was put in decides, as long as it still fills that.
  local chosen = placed[window.address]
  if chosen and fills(chosen) then
    return chosen
  end
  for _, candidate in ipairs(G.TILES) do
    if fills(candidate) then
      return candidate
    end
  end
end

-- Super + Arrow, by direction: where Hyprland moves focus. The binds that also
-- snap are written out in bindings/tiling.lua (o.snap_binds), where their
-- descriptions reach the keybindings catalog and its translations.
local FOCUS = { left = "l", right = "r", up = "u", down = "d" }

-- Whether a window is on a floating workspace. Omarchy tags it there
-- (workspace-modes.lua, loaded after this module), and leaves the tag on a
-- window carried off to a special workspace, such as the scratchpad or the
-- dock's minimized windows, so the workspace must be a regular one too.
local function on_floating_workspace(window)
  local id = window.workspace and tonumber(window.workspace.id)
  return id ~= nil and id >= 1 and o.has_tag(window, require("default.hypr.workspace-modes").WORKSPACE_TAG)
end

-- An arrow snaps a floating window on a floating workspace. For any other
-- window, with snapping off, and where the arrow names no tile (Up or Down on
-- a window on neither side), it moves focus, so the key loses nothing it did
-- before.
local function press(direction)
  local window = plugin and hl.get_active_window()
  local tile
  if window and snappable(window) and on_floating_workspace(window) then
    tile = G.press(snapped_to(window), direction)
  end
  if not tile then
    hl.dispatch(hl.dsp.focus({ direction = FOCUS[direction] }))
  elseif fits(window, tile, window.monitor) then
    if window.fullscreen == 1 then
      -- Hyprland gives a window its own size back as it leaves maximized, so
      -- the tile can follow at once.
      hl.dispatch(hl.dsp.window.fullscreen({ mode = "maximized", action = "unset", window = window }))
    end
    place(window, tile, window.monitor, nil, true)
  end
end

-- A bind's action for an arrow: "left", "right", "up" or "down". The
-- keybindings menu replays a bind as `hyprctl dispatch 'o.snap.key("left")'`,
-- which needs the function back.
function M.key(direction)
  assert(FOCUS[direction], "o.snap.key: left, right, up or down")
  local action = function() press(direction) end
  o.bind_expressions[action] = string.format("o.snap.key(%q)", direction)
  return action
end

-- Arranging, only on a floating workspace. Snapped windows are moved, and a
-- window that has the workspace to itself when the next one opens.

-- The other windows snapped on a window's workspace, and their tiles.
local function beside(window)
  local others, tiles = {}, {}
  for _, other in ipairs(hl.get_workspace_windows(window.workspace)) do
    local tile = other.address ~= window.address and snappable(other) and tile_of(other)
    if tile then
      table.insert(others, { window = other, tile = tile })
      table.insert(tiles, tile)
    end
  end
  return others, tiles
end

-- The only other window on a window's workspace, when the floating mode
-- floated it. A pinned window is on every workspace and a minimized one on
-- none, so neither counts; with any other window there, tiled, fullscreen or
-- floating on its own, there is none.
local function alone_beside(window)
  local found
  for _, other in ipairs(hl.get_workspace_windows(window.workspace)) do
    if other.address ~= window.address and not other.pinned then
      local floated = snappable(other) and o.has_tag(other, require("default.hypr.workspace-modes").FLOATED_TAG)
      if found or not floated then
        return nil
      end
      found = other
    end
  end
  return found
end

-- A new window takes the one tile the snapped windows leave free. When they
-- fill the screen, the half used last makes room, keeping its top quarter.
-- With nothing snapped or maximized and one window there, that one takes the
-- half it is on and the new window the other, when both can. Only a window the floating mode
-- opened (its open rule tags it): a dialog, or an app that floats on its own,
-- opens where it would anyway.
local function opened(window)
  if not snappable(window) or window.fullscreen == 1 or not o.has_tag(window, require("default.hypr.workspace-modes").OPENED_TAG) then
    return
  end
  local monitor = window.monitor
  local others, tiles = beside(window)
  local free = G.free(tiles)
  local alone = #others == 0 and alone_beside(window)
  if alone then
    local half = G.nearer(client_of(alone), G.usable(monitor))
    local other = half == "left" and "right" or "left"
    if takes(alone, half, monitor) and takes(window, other, monitor) then
      place(alone, half, monitor)
      place(window, other, monitor)
    end
  elseif free then
    place(window, free, monitor)
  elseif G.full(tiles) then
    local half
    for _, other in ipairs(others) do
      local is_half = other.tile == "left" or other.tile == "right"
      if is_half and (not half or other.window.focus_history_id < half.window.focus_history_id) then
        half = other
      end
    end
    if half and takes(half.window, "top-" .. half.tile, monitor) and takes(window, "bottom-" .. half.tile, monitor) then
      place(half.window, "top-" .. half.tile, monitor)
      place(window, "bottom-" .. half.tile, monitor)
    end
  end
end

-- A window closing on a quarter gives its space back: the window on the other
-- quarter of that half grows into the half.
local function closed(window)
  if not window.monitor or not snappable(window) or not on_floating_workspace(window) then
    return
  end
  local others, tiles = beside(window)
  if #others == 0 then
    return
  end
  -- It has lost its titlebar already, so it is measured with a neighbour's
  -- decorations, and its top to within a titlebar: a browser that draws its
  -- own frame has none.
  local bar = tonumber(hl.get_config("plugin.hyprbars.bar_height")) or 0
  local tile = G.tile_of(client_of(window), plugin.extents(others[1].window), G.usable(window.monitor), gaps(), bar)
  local quarter, half = G.merge(tile, tiles)
  for _, other in ipairs(others) do
    if other.tile == quarter then
      place(other.window, half, window.monitor)
    end
  end
end

-- Dragging.

-- The drag in progress: its window's address, where it began, whether it
-- snaps, the zone and monitor under the pointer (candidate) and the tile a
-- drop would snap to (zone), which on a shared edge follows after the pause.
local drag

-- What the shell was last told to outline. It drops its outline on a config
-- reload by itself, which is where this starts.
local NO_PREVIEW = "snap-preview none"
local announced = NO_PREVIEW

-- Tell the shell where a window will land, or nothing, when that changes:
-- the tile, or for a window fitted to it, the box it will really fill.
local function preview(monitor, zone, window)
  local message = NO_PREVIEW
  if zone then
    local box = G.tile_box(G.usable(monitor), zone, gaps())
    local f = zone ~= "max" and window and fit_in(window, zone, monitor)
    if f then
      local e = plugin.extents(window)
      box = { x = f.x - e.left, y = f.y - e.top, w = f.w + e.left + e.right, h = f.h + e.top + e.bottom }
    end
    message = string.format("snap-preview %s %d %d %d %d", monitor.name, box.x, box.y, box.w, box.h)
  end
  if message ~= announced then
    announced = message
    hl.dispatch(hl.dsp.event(message))
  end
end

-- A start lies on the monitor under the window's centre there, as Hyprland
-- assigns a window: also after a reload, when the window may be on another.
local function begin(window, tiled, x, y)
  local under = hl.get_monitor_at(x + window.size.x / 2, y + window.size.y / 2)
  local start = { x = x, y = y, monitor = under and under.name }
  drag = { address = window.address, snaps = not tiled and snappable(window), start = start, generation = 0 }
end

-- The plugin sends where the drag began with every motion, so a drag picked
-- up again after a config reload still knows it; without it, where the window
-- is now.
local function moved(window, x, y, tiled, from_x, from_y)
  if not drag or drag.address ~= window.address then
    begin(window, tiled, from_x or window.at.x, from_y or window.at.y) -- a config reload in the middle of a drag
  end
  if not drag.snaps then
    return
  end
  local monitor = hl.get_monitor_at(x, y)
  local name = monitor and monitor.name
  local zone = monitor and G.zone({ x = x, y = y }, G.usable(monitor)) or nil
  local same = zone == drag.candidate and name == drag.candidate_monitor
  if zone and not same and not fits(window, zone, monitor) then
    zone = nil -- no outline for a window that can't go there at all
  end
  -- Monitors of different sizes share only part of an edge, so the pointer can
  -- go from an outer part to a shared one without leaving the zone.
  local shared = false
  if zone then
    -- The monitors stay put during a drag: read them once, not on every motion.
    if not drag.boxes then
      drag.boxes = {}
      for _, other in ipairs(hl.get_monitors()) do
        drag.boxes[other.name] = G.box(other)
      end
    end
    shared = G.shared_side(zone, drag.boxes, name, { x = x, y = y })
  end
  if same and shared == drag.candidate_shared then
    return
  end

  drag.candidate, drag.candidate_monitor, drag.candidate_shared = zone, name, shared
  drag.generation = drag.generation + 1
  drag.zone, drag.monitor = nil, name
  if zone and shared then
    local current, generation = drag, drag.generation
    hl.timer(function()
      local rested = hl.get_monitor(name)
      if drag == current and current.generation == generation and rested then
        current.zone = zone
        preview(rested, zone, window)
      end
    end, { type = "oneshot", timeout = SHARED_EDGE_PAUSE_MS })
  else
    drag.zone = zone
  end
  preview(monitor, drag.zone, window)
end

-- The end of a drag. The plugin has no window left to name when it went away
-- in the middle of it: nil.
local function dropped(window)
  local current = drag
  drag = nil
  preview()
  if not window or not current or not current.zone or current.address ~= window.address then
    return
  end
  -- Not from inside the event: Hyprland is still ending the drag there, and a
  -- window maximized at that point later unmaximizes to the size of the screen
  -- instead of its own. By the time it is done the window can have closed,
  -- or been tiled or grouped where it was dropped.
  hl.timer(function()
    local monitor = hl.get_monitor(current.monitor)
    if window.mapped and monitor and snappable(window) then
      place(window, current.zone, monitor, current.start, true)
    end
  end, { type = "oneshot", timeout = 1 })
end

-- Hyprland loads the titlebars plugin after the config pass that asks for it
-- and reloads, which gets here again. The plugin is told apart by what it
-- offers: an older one has no drags to report. The keybindings menu reads the
-- config with a stand-in hl that answers everything with a table, and goes on
-- from here too, so it sees the arrows bound below and can run them.
function M.enable()
  local found = type(hl.plugin) == "table" and hl.plugin.hyprbars
  if type(found) ~= "table" or not found.extents then
    return
  end
  plugin = found
  -- Hyprland has moved the window by the first motion when the drag starts:
  -- the plugin says where it was picked up.
  hl.on("hyprbars.drag_start", function(window, _, _, tiled, from_x, from_y) begin(window, tiled, from_x, from_y) end)
  hl.on("hyprbars.drag_move", moved)
  hl.on("hyprbars.drag_end", dropped)
  hl.on("window.close", function(window)
    placed[window.address] = nil
  end)

  hl.on("window.close", closed)
  -- Once Omarchy's own handling of the new window is through, which puts it
  -- where a floating workspace opens windows (workspace-modes.lua).
  hl.on("window.open", function(window)
    hl.timer(function()
      if window.mapped then
        opened(window)
      end
    end, { type = "oneshot", timeout = 1 })
  end)

  -- The arrows that are still Omarchy's focus binds snap from here on. One
  -- that bindings.lua unbound or rebound is no longer among them and stays
  -- the way the user has it, and omarchy_default_bindings = false leaves none.
  for direction, bind in pairs(o.focus_binds or {}) do
    if bind.enabled then
      bind:remove()
      o.snap_binds[direction](M.key(direction))
    end
  end
end

o.snap = M

return M
