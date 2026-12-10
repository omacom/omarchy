-- Floating windows stay below the top bar.
--
-- The bar reserves its thickness as an exclusive zone, but Hyprland applies
-- that only to tiled windows: a floating one can be dragged or resized into
-- the bar's strip, where the top-layer bar surface covers its titlebar and
-- top controls. So whenever a window opens, is floated, or moves, clamp its
-- top edge to the strip the bar actually reserves on its monitor. Pinned and
-- fullscreen windows are left alone: the user asked for those above everything.

require("default.hypr.helpers")
local paths = require("default.hypr.paths")

-- The tag the titlebars plugin draws its added bar on (workspace-modes.lua).
local TITLEBAR_TAG = "omarchy-titlebar"

-- Height of the added titlebar on this window, 0 when it has none: hyprbars
-- not loaded, no titlebar tag, or a no_bar rule matching (the same rules
-- workspace-modes.lua sets: self-framed browsers keep their own frame, and
-- pip/overlay/HUD windows stay bare).
local function added_titlebar_height(window)
  if not (hl.plugin and hl.plugin.hyprbars) then
    return 0
  end
  local class = window.class or ""
  if class:match(o.self_framed_apps) then
    return 0
  end
  if class:match("^WebcamOverlay%-(small|medium|large)$") then
    return 0
  end
  if class:match("^Hermes$") and (window.title or ""):match("^Hermes HUD$") then
    return 0
  end
  for _, tag in ipairs(window.tags or {}) do
    if tag == "pip" then
      return 0
    end
  end
  for _, tag in ipairs(window.tags or {}) do
    -- Window rules store the tag with a suffix, so match its prefix.
    if tag:sub(1, #TITLEBAR_TAG) == TITLEBAR_TAG then
      return 30
    end
  end
  return 0
end

-- Returns the body of the object stored under `key` in a JSON document, or
-- nil. String-aware, so braces inside values do not unbalance the scan.
local function json_object_body(content, key)
  local search = 1
  local needle = '"' .. key .. '"'
  while true do
    local s, e = content:find(needle, search, true)
    if not s then
      return nil
    end
    search = e + 1
    -- The key must be followed by a colon and an opening brace.
    local rest = content:sub(e + 1)
    local sep = rest:match("^%s*:%s*")
    if sep and rest:sub(#sep + 1, #sep + 1) == "{" then
      local pos = e + 1 + #sep -- index of the opening brace
      local depth, in_string, escaped = 0, false, false
      for i = pos, #content do
        local ch = content:sub(i, i)
        if in_string then
          if escaped then
            escaped = false
          elseif ch == "\\" then
            escaped = true
          elseif ch == '"' then
            in_string = false
          end
        elseif ch == '"' then
          in_string = true
        elseif ch == "{" then
          depth = depth + 1
        elseif ch == "}" then
          depth = depth - 1
          if depth == 0 then
            return content:sub(pos + 1, i - 1)
          end
        end
      end
      return nil
    end
  end
end

-- The bar edge comes from bar.position in ~/.config/omarchy/shell.json — the
-- same setting `omarchy bar position` writes — not the theme's shell.toml,
-- which moving the bar does not change. Defaults to "top", the shell's own
-- default.
local function bar_position()
  local file = io.open(paths.config_home .. "/omarchy/shell.json", "r")
  if not file then
    return "top"
  end
  local content = file:read("*a") or ""
  file:close()

  local body = json_object_body(content, "bar")
  local position = body and body:match('"position"%s*:%s*"([^"]*)"')
  if position == "bottom" or position == "left" or position == "right" then
    return position
  end
  return "top"
end

-- The strip the bar reserves on top of the given monitor, in logical pixels,
-- or 0 when there is no top bar to stay below: the bar hidden
-- (toggles/bar-off), or placed on another edge. Reading the monitor's
-- reserved area instead of the theme's size-horizontal picks up user size
-- overrides, font scaling and camera-cutout minimums, because the shell
-- sets the layer surface's exclusive zone to the thickness it drew.
local function bar_top_inset(monitor)
  local hidden = io.open(paths.state_home .. "/omarchy/toggles/bar-off", "r")
  if hidden then
    hidden:close()
    return 0
  end

  if bar_position() ~= "top" then
    return 0
  end

  local reserved = monitor and monitor.reserved
  if type(reserved) == "table" then
    return tonumber(reserved.top) or 0
  end
  return tonumber(reserved) or 0
end

local function clamp_window(window)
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
  local inset = bar_top_inset(monitor)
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
  if window.address == last_active_address and x == last_active_x and y == last_active_y then
    return
  end

  last_active_address = window.address
  last_active_x = x
  last_active_y = y
  clamp_window(window)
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
