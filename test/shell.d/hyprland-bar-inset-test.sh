#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

# bar-inset.lua keeps floating windows out of the strip the bar reserves:
# opening or dragging one into the strip clamps it below the bar and any added
# titlebar, windows the no_bar rules leave bare get no titlebar allowance, and
# pinned, fullscreen, and tiled windows are left alone.
OMARCHY_PATH="$ROOT" lua - <<'LUA' || fail "floating windows are clamped below the bar and its titlebar"
package.path = os.getenv("OMARCHY_PATH") .. "/?.lua;" .. package.path

local handlers, timers, moves = {}, {}, {}
local active_window = nil
local bar_height = 30

hl = {
  on = function(event, callback) handlers[event] = callback end,
  timer = function(callback, opts)
    local timer = { run = callback, opts = opts, enabled = true }
    function timer:set_enabled(on) self.enabled = on end
    table.insert(timers, timer)
    return timer
  end,
  dispatch = function(dispatcher) table.insert(moves, dispatcher) end,
  dsp = { window = { move = function(args) return args end } },
  get_active_window = function() return active_window end,
  get_windows = function() return {} end,
  get_config = function(key)
    if key == "plugin.hyprbars.bar_height" then return bar_height end
  end,
  plugin = { hyprbars = {} },
}

require("default.hypr.bar-inset")

local monitor = { y = 0, reserved = { top = 26 } }

local function floating(overrides)
  local window = {
    address = "0xabc",
    class = "foot",
    title = "terminal",
    floating = true,
    pinned = false,
    fullscreen = 0,
    at = { x = 100, y = 10 },
    monitor = monitor,
    tags = { "omarchy-titlebar*" },
  }
  for key, value in pairs(overrides or {}) do
    window[key] = value
  end
  return window
end

local function opened(window)
  moves = {}
  handlers["window.open"](window)
  return moves
end

-- Opening in the bar's strip clamps below the bar and the added titlebar.
local moved = opened(floating())
assert(#moved == 1 and moved[1].y == 26 + 30 and moved[1].x == 100 and moved[1].window.address == "0xabc",
  "a floating window opening in the strip is clamped below the bar and its titlebar")

-- The allowance is the configured hyprbars bar height, so a theme with a
-- shorter titlebar leaves no gap and a taller one stays covered.
bar_height = 20
moved = opened(floating())
assert(#moved == 1 and moved[1].y == 26 + 20, "the titlebar allowance follows plugin.hyprbars.bar_height")
bar_height = 30

-- A Chromium browser on the system title bar — the default for new profiles —
-- gets Omarchy's titlebar (its no_bar rule only exempts client-decorated
-- windows), so it keeps the allowance and its controls clear the bar.
moved = opened(floating({ class = "google-chrome" }))
assert(#moved == 1 and moved[1].y == 26 + 30, "a system-decorated Chromium window keeps the titlebar allowance")

-- Windows the no_bar rules leave bare carry the titlebar tag too, but get no
-- allowance: webcam overlays, the Hermes HUD, and pip.
for _, bare in ipairs({
  floating({ class = "WebcamOverlay-small" }),
  floating({ class = "com.nousresearch.hermes", title = "Hermes HUD" }),
  floating({ tags = { "omarchy-titlebar*", "pip*" } }),
}) do
  moved = opened(bare)
  assert(#moved == 1 and moved[1].y == 26, "a window with no added titlebar stops at the bar's edge: " .. tostring(bare.class))
end

-- A window with no titlebar tag clamps to the bar's edge alone, and one
-- already below the strip does not move.
moved = opened(floating({ tags = {} }))
assert(#moved == 1 and moved[1].y == 26, "no titlebar tag means no titlebar allowance")
assert(#opened(floating({ at = { x = 100, y = 200 } })) == 0, "a window below the strip is left alone")

-- Pinned, fullscreen, and tiled windows are never clamped.
assert(#opened(floating({ pinned = true })) == 0, "a pinned window is left alone")
assert(#opened(floating({ fullscreen = 1 })) == 0, "a fullscreen window is left alone")
assert(#opened(floating({ floating = false })) == 0, "a tiled window is left alone")

-- No reserved strip and no hyprbars plugin mean nothing to clear.
monitor.reserved.top = 0
assert(#opened(floating()) == 0, "a hidden bar reserves no strip")
monitor.reserved.top = 26
hl.plugin.hyprbars = nil
moved = opened(floating())
assert(#moved == 1 and moved[1].y == 26, "without hyprbars there is no titlebar allowance")
hl.plugin.hyprbars = {}

-- The move watcher runs only while the active window is floating.
assert(#timers == 1 and timers[1].enabled == false, "the watcher starts disabled with no active window")
active_window = floating({ at = { x = 100, y = 200 } })
moves = {}
handlers["window.active"](active_window)
assert(timers[1].enabled == true, "the watcher runs while a floating window is active")
assert(#moves == 0, "an active window below the strip is not moved")

-- Dragging the active window into the strip clamps it on the next tick.
moves = {}
active_window.at.y = 10
timers[1].run()
assert(#moves == 1 and moves[1].y == 26 + 30, "dragging into the strip clamps on the next tick")

-- The bar reappearing re-clamps even when the window has not moved.
active_window = floating({ at = { x = 100, y = 10 } })
monitor.reserved.top = 0
moves = {}
handlers["window.active"](active_window)
assert(#moves == 0, "no clamp while the bar is hidden")
monitor.reserved.top = 26
timers[1].run()
assert(#moves == 1 and moves[1].y == 26 + 30, "showing the bar again re-clamps a window that never moved")

active_window = floating({ floating = false })
handlers["window.active"](active_window)
assert(timers[1].enabled == false, "the watcher stops when the active window is not floating")
LUA
pass "floating windows are clamped below the bar and its titlebar"
