-- The Quake console: a dimmed overlay that drops down over whatever workspace
-- you are on. It is its own special workspace, separate from the full-size
-- scratchpad on Super + S. Its bindings live in bindings/tiling.lua, and its
-- slide is animated below.

-- How much of the usable screen the console covers, measured from the top.
local share = 0.5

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
local beside, below = nil, nil

local function cover(side, bottom)
  if beside == side and below == bottom then
    return false
  end
  beside, below = side, bottom

  hl.workspace_rule({
    workspace = CONSOLE,
    gaps_in = 0,
    gaps_out = { top = 0, right = side, bottom = bottom, left = side },

    -- Nothing to highlight in a console that is only ever focused when it is
    -- open, and the active border reads as a stray frame around a panel that
    -- is already set apart by the dimming behind it.
    no_border = true,
  })

  return true
end

-- One window reads as a console and gets the panel. A second app has turned the
-- console into a workspace, and a workspace wants the whole width. Only tiled
-- windows count: the gaps are what size the panel, and a floating window on top
-- of the console is not laid out by them.
local function alone()
  local tiled = 0
  for _, window in ipairs(hl.get_workspace_windows(CONSOLE)) do
    if not window.floating then
      tiled = tiled + 1
    end
  end
  return tiled <= 1
end

local function work_area(monitor)
  -- A disconnected monitor handle answers nil to every field.
  if not monitor or not monitor.scale or monitor.scale <= 0 then
    return nil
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
  local x, y = monitor.x, monitor.y
  return {
    monitor = monitor,
    width = width / monitor.scale - reserved.left - reserved.right,
    height = height / monitor.scale - reserved.top - reserved.bottom,
    left = x and x + reserved.left,
    top = y and y + reserved.top,
  }
end

-- Gaps are reapplied by the layout when the usable area changes. Window rule
-- sizes would freeze the panel at the size it received when it first opened.
local function fit(area)
  if not area then
    return false
  end
  local width, height = area.width, area.height
  local tall = math.floor(height * share)
  local wide = width
  if alone() then
    wide = math.min(width, tall * box)
  end

  return cover(math.floor((width - wide) / 2), math.floor(height - tall))
end

local function fit_floating(area, reposition)
  local width, height = math.floor(area.width), math.floor(area.height)
  if width < 1 or height < 1 then
    return
  end

  for _, window in ipairs(hl.get_workspace_windows(CONSOLE)) do
    -- A move can emit events before the window has reached the destination.
    if window.mapped and window.monitor == area.monitor and window.floating
      and not window.hidden and not window.pinned and (window.fullscreen or 0) == 0 then
      local size = window.size
      local at = reposition and window.at
      local too_large = size.x > area.width or size.y > area.height
      local clipped = at and area.left and area.top
        and (at.x < area.left - 1 or at.y < area.top - 1
          or at.x + size.x > area.left + area.width + 1 or at.y + size.y > area.top + area.height + 1)

      if too_large then
        hl.dispatch(hl.dsp.window.resize({ x = math.min(size.x, width), y = math.min(size.y, height), relative = false, window = window }))
      end
      if too_large or clipped then
        hl.dispatch(hl.dsp.window.center({ window = window }))
      end
    end
  end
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

local function refit(monitor, reposition)
  local area = work_area(monitor or console_monitor())
  if fit(area) then
    -- Land the new gaps in this pass rather than a frame later, so the console
    -- does not visibly resize itself once it has already dropped down.
    hl.exec_scheduled_prop_refresh_immediately()
  end

  -- Gaps only affect tiled windows. A visible float can keep its old size
  -- or offset after Hyprland moves it to another monitor.
  local ws = hl.get_workspace(CONSOLE)
  if area and ws and ws.visible then
    fit_floating(area, reposition)
  end
end

-- Until a monitor can be read, cover the whole work area rather than leaving
-- the console unruled, so it is never seeded without its placement. A reload
-- runs this again with the console already on screen, so it starts from the
-- output the console is on rather than whichever one the pointer is over.
cover(0, 0)
fit(work_area(console_monitor()))

hl.on("monitor.layout_changed", function()
  refit(nil, true)
end)

hl.on("monitor.focused", function()
  refit()
end)

-- Special workspaces open on the monitor they are toggled on, not on whichever
-- output last happened to be focused when the rule was written, so these two
-- take the monitor they are handed rather than looking one up.
hl.on("workspace.special_active", function(ws, mon)
  if ws and ws.name == CONSOLE then
    refit(mon, true)
  end
end)

hl.on("workspace.move_to_monitor", function(ws, mon)
  if ws and ws.name == CONSOLE then
    refit(mon, true)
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

-- A bar can map after the console has already fitted to a new output.
hl.on("layer.opened", function(layer)
  if layer.namespace ~= "omarchy-bar" then
    return
  end

  local monitor = layer.monitor
  local ws = hl.get_workspace(CONSOLE)
  if monitor and ws and ws.visible and ws.monitor == monitor then
    refit(monitor, true)
  end
end)

-- The direction names the edge the offset is measured from, not where the
-- workspace goes: "slide top" drops it down into view, and "slide bottom"
-- retracts it back up the way a Quake console does.
hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 3, bezier = "easeOutQuint", style = "slide top" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2, bezier = "easeOutQuint", style = "slide bottom" })
