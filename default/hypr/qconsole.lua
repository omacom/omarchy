-- The Quake console: a dimmed overlay that drops down over whatever workspace
-- you are on. It is its own special workspace, separate from the full-size
-- scratchpad on Super + S. Its bindings live in bindings/tiling.lua, and its
-- slide is animated below.

-- How much of the usable screen the console covers, measured from the top.
local share = 0.5

-- The share of the screen's width a dragged console keeps. Until the console is
-- dragged, its width follows the window count below; once it has been, the
-- width is the one the drag left it at, however many apps share it.
local width_share

-- A console holding a single window is boxed into a centered panel this many
-- times wider than it is tall, rather than stretched the width of the screen.
-- A second app on the console gets the full width back: two windows splitting
-- a half-width column is worse than the band this replaced.
local box = 2

local CONSOLE = "special:qconsole"

-- Seed the console with a terminal or the default agent, whichever is picked in
-- Setup > Keyboard > Qconsole, the first time it opens, rather than at boot, so
-- nothing is running until it is wanted. The exec rule has to pin
-- the workspace itself: Hyprland only tags a spawn with the workspace it came
-- from while misc.initial_workspace_tracking is on, and looknfeel turns it off.
-- Omarchy ships without a default agent, so --pick offers the choice instead
-- of an empty console that explains nothing. One that has to be installed
-- first does so in a floating terminal and then moves into the console; see
-- omarchy-default-agent. A console created by moving a window onto it is not
-- empty, and is left alone.
hl.on("workspace.created", function(ws)
  if ws and ws.name == CONSOLE and ws.is_empty then
    hl.exec_cmd(
      'if [ "$(omarchy-default-qconsole)" = agent ]; then exec omarchy-agent --cli --pick; else exec omarchy-launch-terminal; fi',
      { workspace = CONSOLE .. " silent" }
    )
  end
end)

-- Dimming only applies while a special workspace is open, so the console gets
-- its separation from the workspace underneath without costing anything the
-- rest of the time.
hl.config({
  decoration = {
    dim_special = 0.6,
  },
})

-- The panel is always flush with the top and always centered, so two numbers
-- describe it: the gap down each side and the gap underneath.
--
-- Refitting replaces the rule in place rather than stacking a new one, but it
-- still schedules a monitor and window state refresh, and monitor.focused fires
-- on every hop between screens. Most of those hops do not change the gaps, so
-- only write the rule when it actually moves.
local beside, below, framed = nil, nil, nil

-- A console being dragged shows the active border, so the edges being moved are
-- visible against the dimming.
local resizing = false

local function cover(side, bottom)
  if beside == side and below == bottom and framed == resizing then
    return false
  end
  beside, below, framed = side, bottom, resizing

  hl.workspace_rule({
    workspace = CONSOLE,
    gaps_in = 0,
    gaps_out = { top = 0, right = side, bottom = bottom, left = side },

    -- Nothing to highlight in a console that is only ever focused when it is
    -- open, and the active border reads as a stray frame around a panel that
    -- is already set apart by the dimming behind it. The one exception is a
    -- drag, which needs to show where the edges are.
    no_border = not resizing,
  })

  return true
end

-- One window reads as a console and gets the panel. A second app has turned the
-- console into a workspace, and a workspace wants the whole width. Only tiled
-- windows count: the gaps are what size the panel, and a floating window on top
-- of the console is not laid out by them.
local function tiled()
  local count = 0
  for _, window in ipairs(hl.get_workspace_windows(CONSOLE)) do
    if not window.floating then
      count = count + 1
    end
  end
  return count
end

local function alone()
  return tiled() <= 1
end

-- The panel as last fitted, in logical pixels from the monitor's corner, so a
-- drag can tell whether it started on the console and how big it was.
local panel

-- Sizing the console with a window rule would freeze it at whatever the screen
-- measured when it first opened, because Hyprland resolves those expressions
-- once, as the window maps. Rescaling the monitor afterwards would leave a
-- console that is no longer half of anything. Gaps are re-applied by the layout
-- instead, so the console is sized by the area left around it, and that area is
-- recomputed whenever the monitor it opens on changes.
local function fit(monitor)
  -- A monitor handle whose output has gone away answers nil to every field, and
  -- layout changes are exactly when that happens, so this also covers reading
  -- width, height and reserved below.
  if not monitor or not monitor.scale or monitor.scale <= 0 then
    return false
  end

  -- Width and height are the panel's own pixels, so a monitor turned on its
  -- side still reports them the way the panel is built. The odd transforms are
  -- the quarter turns, and those are the ones that swap the work area.
  local width, height = monitor.width, monitor.height
  if monitor.transform % 2 == 1 then
    width, height = height, width
  end

  -- Monitor dimensions are in physical pixels; gaps are logical, so the scale
  -- has to come out before the reserved area (already logical) comes off.
  local reserved = monitor.reserved
  height = height / monitor.scale - reserved.top - reserved.bottom
  width = width / monitor.scale - reserved.left - reserved.right

  local tall = math.floor(height * share)
  local wide = width
  if width_share then
    wide = math.floor(width * width_share)
  elseif alone() then
    wide = math.min(width, tall * box)
  end

  local side = math.floor((width - wide) / 2)
  panel = {
    left = reserved.left + side,
    top = reserved.top,
    width = width,
    height = height,
    wide = wide,
    tall = tall,
  }

  return cover(side, math.floor(height - tall))
end

-- The console keeps the geometry of the output it is open on: a follow_mouse hop
-- onto another screen must not resize a console that is already showing. While
-- it is hidden there is nothing to size but the output that will show it next.
local function console_monitor()
  local ws = hl.get_workspace(CONSOLE)
  local mon = ws and ws.visible and ws.monitor

  if mon and mon.scale and mon.scale > 0 then
    return mon
  end

  return hl.get_active_monitor()
end

local function refit(monitor)
  if fit(monitor or console_monitor()) then
    -- Land the new gaps in this pass rather than a frame later, so the console
    -- does not visibly resize itself once it has already dropped down.
    hl.exec_scheduled_prop_refresh_immediately()
  end
end

-- Until a monitor can be read, cover the whole work area rather than leaving
-- the console unruled, so it is never seeded without its placement. A reload
-- runs this again with the console already on screen, so it starts from the
-- output the console is on rather than whichever one the pointer is over.
cover(0, 0)
fit(console_monitor())

hl.on("monitor.layout_changed", function()
  refit()
end)

hl.on("monitor.focused", function()
  refit()
end)

-- Special workspaces open on the monitor they are toggled on, not on whichever
-- output last happened to be focused when the rule was written, so these two
-- take the monitor they are handed rather than looking one up.
hl.on("workspace.special_active", function(ws, mon)
  if ws and ws.name == CONSOLE then
    refit(mon)
  end
end)

hl.on("workspace.move_to_monitor", function(ws, mon)
  if ws and ws.name == CONSOLE then
    refit(mon)
  end
end)

-- The panel is only centered while the console holds one tiled window, so the
-- count has to be rechecked as apps come and go: opened and closed, moved on or
-- off (Super+Shift+Grave, Super+Shift+1), and floated or tiled (Super+T, Super+O).
-- window.close is left out, since it still counts the window on its way out and
-- window.destroy follows it anyway. Measured on Hyprland 0.56.2, a move is
-- trailed by several window.update_rules, as is a float toggle, and the last of
-- those always reads the settled count; the earlier ones refit to what the rule
-- already is, which cover() skips.
--
-- Only while it is on screen, though. A hidden console is refitted on its way in
-- by workspace.special_active, and every window opened anywhere on the desktop
-- would otherwise rewrite the rule.
local function recount()
  local ws = hl.get_workspace(CONSOLE)
  if ws and ws.visible then
    refit()
  end
end

hl.on("window.open", recount)
hl.on("window.destroy", recount)
hl.on("window.move_to_workspace", recount)
hl.on("window.update_rules", recount)

-- The direction names the edge the offset is measured from, not where the
-- workspace goes: "slide top" drops it down into view, and "slide bottom"
-- retracts it back up the way a Quake console does.
hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 3, bezier = "easeOutQuint", style = "slide top" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2, bezier = "easeOutQuint", style = "slide bottom" })

-- Super+Shift and a left drag resize the console as one panel, however many
-- windows are tiled in it: down and up for its height, and out or in from
-- either side for its width, which stays centered. Hyprland reports no pointer
-- motion to Lua, so the drag polls the cursor, and only while it lasts. The
-- size holds until Hyprland reloads. A drag that starts off the console, or on
-- one with no tiled window in it, does nothing.
local drag
local poll

local function stop_resize()
  drag = nil
  if poll then
    poll:set_enabled(false)
  end
  if resizing then
    resizing = false
    cover(beside, below)
  end
end

local function held(left, right)
  return hl.is_key_down(left) or hl.is_key_down(right)
end

local function follow()
  local ws = hl.get_workspace(CONSOLE)
  local monitor = ws and ws.visible and ws.monitor

  -- The release can go missing: letting go of Super or Shift before the button
  -- leaves Hyprland nothing to match the release against. A drag whose chord is
  -- no longer held, or whose console has gone, ends here instead.
  if not drag or not monitor or monitor.name ~= drag.monitor
    or not held("Super_L", "Super_R") or not held("Shift_L", "Shift_R") then
    stop_resize()
    return
  end

  local cursor = hl.get_cursor_pos()
  local dx, dy = cursor.x - drag.x, cursor.y - drag.y
  if dx == drag.dx and dy == drag.dy then
    return
  end
  drag.dx, drag.dy = dx, dy

  -- The panel stays centered, so moving one edge moves both, and the width
  -- changes by twice the distance dragged.
  width_share = math.max(0.2, math.min(1, (drag.wide + 2 * drag.side * dx) / drag.width))
  share = math.max(0.2, math.min(0.95, (drag.tall + dy) / drag.height))
  if fit(monitor) then
    hl.exec_scheduled_prop_refresh_immediately()
  end
end

local function start_resize()
  local ws = hl.get_workspace(CONSOLE)
  local monitor = ws and ws.visible and ws.monitor
  -- Only tiled windows are laid out by the gaps a drag changes. A console whose
  -- windows all float (Super+T) keeps their own geometry, so it is left to
  -- Hyprland's own window resize.
  if not monitor or tiled() == 0 then
    return
  end

  fit(monitor)
  if not panel then
    return
  end

  local cursor = hl.get_cursor_pos()
  local x, y = cursor.x - monitor.position.x - panel.left, cursor.y - monitor.position.y - panel.top
  if x < 0 or x > panel.wide or y < 0 or y > panel.tall then
    return
  end

  drag = {
    monitor = monitor.name,
    x = cursor.x,
    y = cursor.y,
    dx = 0,
    dy = 0,
    width = panel.width,
    height = panel.height,
    wide = panel.wide,
    tall = panel.tall,
    -- Grabbed left of center, dragging left widens it; right of center, right.
    side = x < panel.wide / 2 and -1 or 1,
  }

  resizing = true
  cover(beside, below)
  hl.exec_scheduled_prop_refresh_immediately()

  poll = poll or hl.timer(follow, { timeout = 16, type = "repeat" })
  poll:set_enabled(true)
end

-- Bound to Super+Shift and the left button in bindings/tiling.lua, beside the
-- console's other bindings.
return {
  start_resize = start_resize,
  stop_resize = stop_resize,
}
