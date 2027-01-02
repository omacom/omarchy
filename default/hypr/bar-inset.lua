-- Floating windows stay below the top bar.
--
-- The bar reserves its thickness as an exclusive zone, but Hyprland applies
-- that only to tiled windows: a floating one can be dragged or resized into
-- the bar's strip, where the top-layer bar surface covers its titlebar and
-- top controls. So whenever a window opens, is floated, or moves, clamp its
-- top edge to the strip the bar actually reserves on its monitor. Pinned and
-- fullscreen windows are left alone: the user asked for those above everything.

require("default.hypr.helpers")

-- The tag the titlebars plugin draws its added bar on (workspace-modes.lua).
local TITLEBAR_TAG = "omarchy-titlebar"

-- Lua-pattern twins of the bare-overlay no_bar rules in workspace-modes.lua.
-- The rule regexes cannot be reused here: string.match() takes Lua patterns,
-- where | is a literal and an unescaped - is a quantifier.
local WEBCAM_OVERLAY_CLASS_PATTERNS = {
  "^WebcamOverlay%-small$",
  "^WebcamOverlay%-medium$",
  "^WebcamOverlay%-large$",
}
local HERMES_CLASS_PATTERNS = { "^Hermes$", "^com%.nousresearch%.hermes$" }

-- Height of the added titlebar on this window, 0 when it has none: hyprbars
-- not loaded, no titlebar tag, or a no_bar rule leaving it bare (the pip,
-- webcam-overlay and Hermes HUD rules in workspace-modes.lua). Chromium
-- browsers keep the allowance: their no_bar rule only exempts client-decorated
-- windows, and a browser on the system title bar — the default for new
-- profiles — gets Omarchy's titlebar, which the clamp must clear. One drawing
-- its own frame sees a gap of the bar height instead, the safer of the two
-- mistakes now that the window object carries no decoration mode to tell the
-- two apart.
local function added_titlebar_height(window)
  if not (hl.plugin and hl.plugin.hyprbars) then
    return 0
  end
  if not o.has_tag(window, TITLEBAR_TAG) then
    return 0
  end
  local class = window.class or ""
  if o.matches_any(class, WEBCAM_OVERLAY_CLASS_PATTERNS) then
    return 0
  end
  if o.matches_any(class, HERMES_CLASS_PATTERNS) and (window.title or ""):match("^Hermes HUD$") then
    return 0
  end
  if o.has_tag(window, "pip") then
    return 0
  end
  -- The height is the one the shell configured for hyprbars, which themes
  -- override (workspace-modes.lua sets bar_height, place() reads it back the
  -- same way), not a fixed constant.
  return tonumber(hl.get_config("plugin.hyprbars.bar_height")) or 30
end

-- The strip the bar currently reserves on top of the given monitor, in
-- logical pixels. The shell sets the layer surface's exclusive zone to the
-- thickness it drew, so this also reflects visibility, edge and size changes.
local function bar_top_inset(monitor)
  local reserved = monitor and monitor.reserved
  if type(reserved) == "table" then
    return tonumber(reserved.top) or 0
  end
  return tonumber(reserved) or 0
end

local function clamp_window(window, inset)
  if type(window) == "string" then
    -- Defensive: some callers may hand over a bare address.
    local address = window
    window = nil
    for _, w in ipairs(hl.get_windows()) do
      if w.address == address then
        window = w
        break
      end
    end
  end
  if not window or window.floating ~= true or window.pinned then
    return
  end
  if (window.fullscreen or 0) ~= 0 then
    return
  end

  local monitor = window.monitor
  if not monitor then
    return
  end
  inset = inset or bar_top_inset(monitor)
  if inset <= 0 then
    return
  end

  local at = window.at
  local x = type(at) == "table" and at.x or 0
  local y = type(at) == "table" and at.y or nil
  if not y then
    return
  end

  -- The window's at.y is its content top, so the clamp must also clear the
  -- titlebar the hyprbars plugin draws above it (see workspace-modes.lua).
  local floor_y = (monitor.y or 0) + inset + added_titlebar_height(window)
  if y < floor_y then
    hl.dispatch(hl.dsp.window.move({ window = window, x = x, y = floor_y }))
  end
end

local last_active_address = ""
local last_active_x, last_active_y
local last_active_inset

local function active_floating_window()
  local window = hl.get_active_window()
  if not window or window.floating ~= true or window.pinned or (window.fullscreen or 0) ~= 0 then
    return nil
  end
  return window
end

local function check_active_move()
  local window = active_floating_window()
  if not window then
    return
  end

  local at = window.at
  local x = type(at) == "table" and at.x or nil
  local y = type(at) == "table" and at.y or nil
  if not x or not y then
    return
  end
  local inset = bar_top_inset(window.monitor)
  if window.address == last_active_address and x == last_active_x and y == last_active_y and inset == last_active_inset then
    return
  end

  last_active_address = window.address
  last_active_x = x
  last_active_y = y
  last_active_inset = inset
  clamp_window(window, inset)
end

-- Hyprland has no Lua event for interactive window motion. Keep a short
-- watcher only while the focused window is floating; sample that one window
-- and do the bar/config reads only after its position changes.
local active_move_watcher = hl.timer(check_active_move, { timeout = 100, type = "repeat" })

local function update_active_move_watcher()
  local window = active_floating_window()
  active_move_watcher:set_enabled(window ~= nil)
  last_active_address = ""
  last_active_x, last_active_y = nil, nil
  last_active_inset = nil
  if window then
    check_active_move()
  end
end

-- Lua events for the window lifecycle; each passes the window object.
hl.on("window.open", function(window)
  clamp_window(window)
  update_active_move_watcher()
end)
hl.on("window.active", update_active_move_watcher)
-- Floating-mode changes arrive on update_state (its float flag); update_rules
-- is the backstop for float changes driven by window rules.
hl.on("window.update_state", function(window)
  clamp_window(window)
  update_active_move_watcher()
end)
hl.on("window.update_rules", function(window)
  clamp_window(window)
  update_active_move_watcher()
end)
update_active_move_watcher()
