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

-- Seed the console with the default agent the first time it opens, rather than
-- at boot, so nothing is running until it is wanted. The exec rule has to pin
-- the workspace itself: Hyprland only tags a spawn with the workspace it came
-- from while misc.initial_workspace_tracking is on, and looknfeel turns it off.
-- Omarchy ships without a default agent, so --pick offers the choice instead
-- of an empty console that explains nothing. One that has to be installed
-- first does so in a floating terminal and then moves into the console; see
-- omarchy-default-agent. A console created by moving a window onto it is not
-- empty, and is left alone.
hl.on("workspace.created", function(ws)
  if ws and ws.name == CONSOLE and ws.is_empty then
    hl.exec_cmd("omarchy-agent --cli --pick", { workspace = CONSOLE .. " silent" })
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

-- The monitor's work area in logical pixels: its box less the reserved strips
-- (the bar). Width and height are the panel's own pixels, so a monitor turned
-- on its side still reports them the way the panel is built. The odd transforms
-- are the quarter turns, and those are the ones that swap the work area.
-- Monitor dimensions are physical; gaps and windows are logical, so the scale
-- has to come out before the reserved area (already logical) comes off.
--
-- A monitor handle whose output has gone away answers nil to every field, and
-- layout changes are exactly when that happens, so the scale guard has to come
-- before anything else is read off it.
local function work_area(monitor)
  if not monitor or not monitor.scale or monitor.scale <= 0 then
    return nil
  end

  local width, height = monitor.width, monitor.height
  if monitor.transform % 2 == 1 then
    width, height = height, width
  end

  local reserved = monitor.reserved
  return {
    width = width / monitor.scale - reserved.left - reserved.right,
    height = height / monitor.scale - reserved.top - reserved.bottom,
  }
end

-- Sizing the console with a window rule would freeze it at whatever the screen
-- measured when it first opened, because Hyprland resolves those expressions
-- once, as the window maps. Rescaling the monitor afterwards would leave a
-- console that is no longer half of anything. Gaps are re-applied by the layout
-- instead, so the console is sized by the area left around it, and that area is
-- recomputed whenever the monitor it opens on changes.
local function fit(monitor)
  local area = work_area(monitor)
  if not area then
    return false
  end

  local tall = math.floor(area.height * share)
  local wide = area.width
  if alone() then
    wide = math.min(area.width, tall * box)
  end

  return cover(math.floor((area.width - wide) / 2), math.floor(area.height - tall))
end

-- The gaps lay out only the tiled console. A window floated on it (Super+T)
-- keeps whatever size Hyprland last laid it out with -- for the console's own
-- window, the whole of the screen it first opened on -- and Hyprland carries a
-- floating window to another monitor at the same offset, or centers it, but
-- never resizes one. So a console floated on a 3440x1440 monitor and opened on
-- a 1280x800 laptop shows only its middle. It is cut down to the work area
-- instead, each side only as far as it has to, and centered in it.
--
-- Only windows that are still on screen: this runs on window.destroy too,
-- where the window on its way out is still listed, and one that is gone has no
-- layout left to resize. Pinned ones follow monitors on their own account, and
-- a fullscreen one already covers exactly the monitor.
local function fit_floating(area)
  for _, window in ipairs(hl.get_workspace_windows(CONSOLE)) do
    local size = window.mapped and window.floating and not window.pinned and (window.fullscreen or 0) == 0 and window.size
    if size and (size.x > area.width or size.y > area.height) then
      local target = "address:" .. window.address
      hl.dispatch(hl.dsp.window.resize({ x = math.min(size.x, math.floor(area.width)), y = math.min(size.y, math.floor(area.height)), relative = false, window = target }))
      hl.dispatch(hl.dsp.window.center({ window = target }))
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

local function refit(monitor)
  local mon = monitor or console_monitor()

  -- Read the work area for the floating windows before the rule is written:
  -- writing it schedules a state refresh, and measured on Hyprland 0.56.2 a
  -- monitor plugged in during the session can read as not yet placed (no
  -- position, no reserved area) for a moment after one.
  local ws = hl.get_workspace(CONSOLE)
  local area = ws and ws.visible and work_area(mon) or nil

  if fit(mon) then
    -- Land the new gaps in this pass rather than a frame later, so the console
    -- does not visibly resize itself once it has already dropped down.
    hl.exec_scheduled_prop_refresh_immediately()
  end

  -- Only while the console is on screen. It is refitted on its way in, and a
  -- window is only ever cut down here, never grown back, so a hidden console
  -- must not be cut down for whichever monitor the pointer is over.
  if area then
    fit_floating(area)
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
-- The bar arriving on the monitor changes the work area under a console that is
-- already open: the shell's bar on a monitor plugged in a moment ago, or after
-- the shell restarts. Hyprland has taken the reserved area into account by the
-- time layer.opened fires, and nothing else refits for it.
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
hl.on("layer.opened", recount)

-- The direction names the edge the offset is measured from, not where the
-- workspace goes: "slide top" drops it down into view, and "slide bottom"
-- retracts it back up the way a Quake console does.
hl.animation({ leaf = "specialWorkspaceIn", enabled = true, speed = 3, bezier = "easeOutQuint", style = "slide top" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 2, bezier = "easeOutQuint", style = "slide bottom" })
