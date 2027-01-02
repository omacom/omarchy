-- Double-click the empty end of a floating browser's tab strip to maximize it,
-- or to put it back, as Omarchy's titlebar does for other windows. These apps
-- draw their own header, so they get no titlebar, and their own maximize
-- requests stay suppressed (see o.self_framed_apps).
--
-- This only spots the double-click. omarchy-hyprland-window-header-maximize
-- looks at what was clicked and leaves tabs and buttons alone.

require("default.hypr.helpers")

local TAG = "omarchy-self-framed"
local HEADER_HEIGHT = 40
local INTERVAL = 400
-- How far the pointer may wander between the clicks, so that a drag isn't one.
local SLOP = 6

local first, second

o.window(o.self_framed_apps, { tag = "+" .. TAG })

local function self_framed(window)
  for _, tag in ipairs(window.tags or {}) do
    -- A tag that came from a rule carries a trailing asterisk.
    if tag == TAG or tag == TAG .. "*" then
      return true
    end
  end
  return false
end

local function header_press()
  local window, cursor = hl.get_active_window(), hl.get_cursor_pos()
  if not window or not cursor or not window.floating or window.fullscreen == 2 or not self_framed(window) then
    return nil
  end

  local x, y = cursor.x - window.at.x, cursor.y - window.at.y
  if x < 0 or x >= window.size.x or y < 0 or y >= HEADER_HEIGHT then
    return nil
  end

  return { address = window.address, x = cursor.x, y = cursor.y, top = window.at.y }
end

local function near(press, point)
  return point and math.abs(press.x - point.x) <= SLOP and math.abs(press.y - point.y) <= SLOP
end

hl.bind("mouse:272", function()
  local press = header_press()
  if press and first and first.address == press.address and near(first, press) then
    first, second = nil, press
    return
  end

  first, second = press, nil
  if press then
    hl.timer(function()
      if first == press then
        first = nil
      end
    end, { timeout = INTERVAL, type = "oneshot" })
  end
end, { non_consuming = true })

hl.bind("mouse:272", function()
  local press = second
  second = nil
  if press and near(press, hl.get_cursor_pos()) then
    hl.dispatch(hl.dsp.exec_cmd(string.format("omarchy-hyprland-window-header-maximize %s %d %d %d",
      press.address, math.floor(press.x), math.floor(press.y), math.floor(press.top))))
  end
end, { non_consuming = true, release = true })
