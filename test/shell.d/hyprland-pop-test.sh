#!/bin/bash

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/run/omarchy/windows/test-sig"

OMARCHY_PATH="$ROOT" XDG_RUNTIME_DIR="$test_tmp/run" HYPRLAND_INSTANCE_SIGNATURE="test-sig" TEST_RUNTIME_DIR="$test_tmp/run" lua - <<'LUA' || fail "a window moved to another monitor lands on screen there"
local handlers, timers, dispatched, landed, carried = {}, {}, {}, nil, {}
local config = { ["general.border_size"] = 2 }

hl = {
  on = function(event, callback) handlers[event] = callback end,
  timer = function(callback, opts) table.insert(timers, { run = callback, opts = opts }) end,
  dispatch = function(dispatcher) table.insert(dispatched, dispatcher) end,
  get_window = function() return landed end,
  get_workspace_windows = function() return carried end,
  get_config = function(key) return config[key] end,
  plugin = {},
  dsp = {
    window = {
      center = function(args) return { center = args.window } end,
      move = function(args) return { move = args } end,
    },
  },
}

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
require("default.hypr.pop")

-- A portrait monitor beside a landscape one, as on a desk with one turned on its side.
local portrait = { id = 0, x = 0, y = 0, width = 1920, height = 1080, scale = 1, transform = 1 }
local landscape = { id = 1, x = 1080, y = 684, width = 1920, height = 1080, scale = 1, transform = 0, reserved = { top = 26 } }

local function move(window, from, to, options)
  timers, dispatched = {}, {}
  window.address = "0xabc"
  window.floating = window.floating ~= false
  window.size = window.size or { x = 1100, y = 734 }
  landed = window
  landed.monitor = to
  handlers["window.move_to_workspace"]({ address = window.address, tags = window.tags, monitor = from }, { monitor = to, special = options and options.special })
  if options and options.arrange then
    table.insert(timers, { run = function() options.arrange(window) end })
  end
  for _, timer in ipairs(timers) do timer.run() end
  return dispatched
end

local moved = move({ tags = { "pop" }, at = { x = 1100, y = 700 } }, portrait, landscape)
assert(#moved == 1 and moved[1].center == "address:0xabc", "a popped window moved to another monitor is centered there")

-- Placing it in the event itself would measure the monitor it is leaving.
timers, dispatched = {}, {}
handlers["window.move_to_workspace"]({ address = "0xabc", tags = { "pop" }, monitor = portrait }, { monitor = landscape })
assert(#dispatched == 0, "nothing is placed while the move is still in flight")
assert(#timers == 1 and timers[1].opts.type == "oneshot" and timers[1].opts.timeout > 0, "the window is placed once the move has landed")

-- Minimized from low on the portrait monitor and brought back on the landscape one,
-- Hyprland keeps its offset and puts it below the bottom of the screen.
moved = move({ at = { x = 2121, y = 2243 } }, portrait, landscape)
assert(#moved == 1 and moved[1].move.x == 1898 and moved[1].move.y == 1028 and moved[1].move.relative == false,
  "a window carried off the bottom of a smaller screen is moved just far enough to be on it")

moved = move({ at = { x = 1080, y = 600 }, size = { x = 2400, y = 1400 } }, portrait, landscape)
assert(moved[1].move.x == 1082 and moved[1].move.y == 712, "a window larger than the screen keeps its top-left corner on it, below the bar")

-- A floating window's titlebar is drawn above it, outside its position.
hl.plugin.hyprbars = {}
config["plugin.hyprbars.enabled"] = true
config["plugin.hyprbars.workspace_tag"] = "omarchy-titlebar"
config["plugin.hyprbars.bar_height"] = 30
moved = move({ tags = { "omarchy-titlebar*" }, at = { x = 1500, y = 600 } }, portrait, landscape)
assert(moved[1].move.x == 1500 and moved[1].move.y == 742, "a window with a titlebar lands with the titlebar below the bar")
moved = move({ tags = { "omarchy-titlebar*" }, at = { x = 1500, y = 600 }, floating = false }, portrait, landscape, {
  arrange = function(window) window.floating = true end,
})
assert(moved[1] and moved[1].move.y == 742, "a window entering a floating workspace waits for it to float")
moved = move({ tags = { "omarchy-titlebar*", "pip*" }, at = { x = 1080, y = 710 }, size = { x = 600, y = 338 } }, portrait, landscape)
assert(#moved == 0, "picture-in-picture at the usable edge needs no room for a border or titlebar")
hl.plugin.hyprbars = nil

assert(#move({ at = { x = 2121, y = 2243 } }, portrait, landscape, { special = true }) == 0,
  "minimizing to a store on another monitor preserves the window's position")

local scaled_portrait = { id = 2, x = -800, y = 0, width = 1600, height = 1000, scale = 1.25, transform = 1, reserved = { top = 26 } }
moved = move({ at = { x = 800, y = 2000 }, size = { x = 400, y = 300 } }, landscape, scaled_portrait)
assert(moved[1].move.x == -402 and moved[1].move.y == 978, "a scaled, rotated destination is measured in logical pixels")

assert(#move({ at = { x = 1500, y = 800 } }, portrait, landscape) == 0, "a window already on screen stays where it landed")
assert(#move({ at = { x = 2121, y = 2243 }, fullscreen = 1 }, portrait, landscape) == 0, "a maximized window is left to Hyprland")
assert(#move({ at = { x = 2121, y = 2243 }, floating = false }, portrait, landscape) == 0, "a tiled window is left to the layout")

-- The minimized windows' store can move monitors with a window in it.
moved = move({ at = { x = 2121, y = 2243 } }, landscape, landscape)
assert(#moved == 1 and moved[1].move.y == 1028, "a window brought back entirely out of sight on the same monitor is moved on screen")
assert(#move({ tags = { "pop" }, at = { x = 2500, y = 1500 } }, landscape, landscape) == 0,
  "a window the user left partly off the edge keeps where it was put")

assert(#move({ tags = { "pop" } }, portrait, nil) == 0, "a workspace without a monitor is not measured")

-- Moving a whole workspace carries its windows without moving any of them to
-- another workspace, and may renumber it before they are placed.
local function move_workspace(windows, workspace, to)
  timers, dispatched = {}, {}
  carried = windows
  handlers["workspace.move_to_monitor"](workspace, to)
  carried = {}
  for _, window in ipairs(windows) do window.monitor = to end
  landed = windows[1]
  for _, timer in ipairs(timers) do timer.run() end
  return dispatched
end

local function low_window(tags)
  return { address = "0xabc", tags = tags, floating = true, at = { x = 2121, y = 2243 }, size = { x = 1100, y = 734 }, monitor = portrait }
end

moved = move_workspace({ low_window() }, { id = 3 }, landscape)
assert(#moved == 1 and moved[1].move.x == 1898 and moved[1].move.y == 1028, "a window carried along with its workspace is moved on screen")
moved = move_workspace({ low_window({ "pop" }) }, { id = 3 }, landscape)
assert(#moved == 1 and moved[1].center == "address:0xabc", "a popped window carried along with its workspace is centered")
assert(#move_workspace({ low_window() }, { id = -98, special = true }, landscape) == 0, "a special workspace's windows keep their positions")

assert(#move_workspace({ low_window() }, { id = 3 }, {}) == 0, "a monitor removed before placement is not measured")
local fallback = { id = 9, name = "FALLBACK", x = 0, y = 0, width = 1920, height = 1080, scale = 1 }
assert(#move_workspace({ low_window() }, { id = 3 }, fallback) == 0,
  "parking a workspace while its only monitor sleeps preserves the window's position")

-- Closing a popped floating window removes its session geometry file.
local runtime_dir = os.getenv("TEST_RUNTIME_DIR")
local geom_dir = runtime_dir .. "/omarchy/windows/test-sig"
local geom_path = geom_dir .. "/pop-0xdead-geometry"
local f = assert(io.open(geom_path, "w"))
f:write("640 480 100 120\n")
f:close()
handlers["window.destroy"]({ address = "0xdead" })
assert(io.open(geom_path, "r") == nil, "closing a window cleans up its saved pop geometry")
LUA
pass "a window moved to another monitor lands on screen there, and closing one cleans up its saved geometry"

env -u XDG_RUNTIME_DIR OMARCHY_PATH="$ROOT" HYPRLAND_INSTANCE_SIGNATURE="test-sig" lua - <<'LUA' || fail "window.destroy is a safe no-op without XDG_RUNTIME_DIR"
local handlers = {}
hl = { on = function(event, callback) handlers[event] = callback end }
dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
require("default.hypr.pop")
handlers["window.destroy"]({ address = "0xdead" })
LUA
pass "window.destroy is a safe no-op without XDG_RUNTIME_DIR"

rm -rf "$test_tmp/run/omarchy"

cat >"$test_tmp/bin/hyprctl" <<'SH'
#!/bin/bash
if [[ $1 == "activewindow" && $2 == "-j" ]]; then
  cat "$FAKE_ACTIVE_WINDOW"
  exit 0
fi

if [[ $1 == "monitors" && $2 == "-j" ]]; then
  cat "$FAKE_MONITORS"
  exit 0
fi

if [[ $1 == "--batch" ]]; then
  printf '%s\n' "$2" >>"$FAKE_DISPATCH_LOG"
  IFS=';' read -ra cmds <<<"$2"
  for _ in "${cmds[@]}"; do printf 'ok\n\n\n'; done
  exit 0
fi

if [[ $1 == "dispatch" ]]; then
  printf '%s\n' "$2" >>"$FAKE_DISPATCH_LOG"
  exit 0
fi

exit 1
SH
chmod +x "$test_tmp/bin/hyprctl"

cat >"$test_tmp/monitors.json" <<'JSON'
[
  { "id": 0, "x": 0, "y": 0, "width": 2560, "height": 1440, "scale": 1, "transform": 0, "reserved": [0, 30, 0, 0] },
  { "id": 1, "x": 2560, "y": 0, "width": 1920, "height": 1080, "scale": 1, "transform": 0, "reserved": [0, 30, 0, 0] }
]
JSON

run_pop() {
  printf '%s\n' "$1" >"$test_tmp/active.json"
  : >"$test_tmp/dispatch.log"
  XDG_RUNTIME_DIR="${2-$test_tmp/run}" \
    HYPRLAND_INSTANCE_SIGNATURE="test-sig" \
    FAKE_ACTIVE_WINDOW="$test_tmp/active.json" \
    FAKE_MONITORS="${FAKE_MONITORS:-$test_tmp/monitors.json}" \
    FAKE_DISPATCH_LOG="$test_tmp/dispatch.log" \
    PATH="$test_tmp/bin:$PATH" \
    "$ROOT/bin/omarchy-hyprland-window-pop"
}

geom_file="$test_tmp/run/omarchy/windows/test-sig/pop-0x111-geometry"

# 1. Floating window pop/unpop round trip on the same monitor restores size, position, and floating state.
run_pop '{"address":"0x111","pinned":false,"floating":true,"monitor":0,"size":[720,540],"at":[140,180]}'
[[ -f $geom_file ]] || fail "popping a floating window saves geometry in the session runtime dir"
if grep -Fq 'hl.dsp.window.float(' "$test_tmp/dispatch.log"; then
  fail "popping an already floating window leaves it floating" "$(<"$test_tmp/dispatch.log")"
fi

run_pop '{"address":"0x111","pinned":true,"floating":true,"monitor":0,"size":[1300,900],"at":[630,270]}'
[[ ! -e $geom_file ]] || fail "unpopping removes the saved geometry file"
grep -Fq 'hl.dsp.window.resize({ window = "address:0x111", x = 720, y = 540 })' "$test_tmp/dispatch.log" ||
  fail "unpopping restores original floating size" "$(<"$test_tmp/dispatch.log")"
grep -Fq 'hl.dsp.window.move({ window = "address:0x111", x = 140, y = 180 })' "$test_tmp/dispatch.log" ||
  fail "unpopping restores original floating position on same monitor" "$(<"$test_tmp/dispatch.log")"
if grep -Fq 'action = "off"' "$test_tmp/dispatch.log"; then
  fail "unpopping a previously floating window keeps it floating" "$(<"$test_tmp/dispatch.log")"
fi
pass "floating window pop/unpop round trip restores size, position, and floating state"

# 2. Popping on monitor 0, moving to monitor 1, and unpopping keeps the window on monitor 1.
run_pop '{"address":"0x111","pinned":false,"floating":true,"monitor":0,"size":[720,540],"at":[140,180]}'
run_pop '{"address":"0x111","pinned":true,"floating":true,"monitor":1,"size":[1300,900],"at":[2870,90]}'
grep -Fq 'hl.dsp.window.move({ window = "address:0x111", x = 2700, y = 180 })' "$test_tmp/dispatch.log" ||
  fail "unpopping on another monitor preserves offset within the destination monitor" "$(<"$test_tmp/dispatch.log")"

run_pop '{"address":"0x111","pinned":false,"floating":true,"monitor":0,"size":[720,540],"at":[2000,900]}'
run_pop '{"address":"0x111","pinned":true,"floating":true,"monitor":1,"size":[1300,900],"at":[2870,90]}'
grep -Fq 'hl.dsp.window.resize({ window = "address:0x111", x = 720, y = 540 })' "$test_tmp/dispatch.log" ||
  fail "unpopping on another monitor keeps original size when it fits" "$(<"$test_tmp/dispatch.log")"
# Offset (2000, 900) on monitor 1 (x=2560..4480, y=30..1080) clamps to x=2560+1920-720=3760, y=1080-540=540.
grep -Fq 'hl.dsp.window.move({ window = "address:0x111", x = 3760, y = 540 })' "$test_tmp/dispatch.log" ||
  fail "unpopping after a monitor move clamps to the destination monitor work area" "$(<"$test_tmp/dispatch.log")"
pass "unpopping after a monitor move keeps the window on the destination monitor"

# A monitor rescaled while the window was popped out no longer has room where the window used to sit.
run_pop '{"address":"0x111","pinned":false,"floating":true,"monitor":0,"size":[720,540],"at":[1500,700]}'
sed 's/"width": 2560, "height": 1440, "scale": 1/"width": 2560, "height": 1440, "scale": 2/' "$test_tmp/monitors.json" >"$test_tmp/rescaled.json"
FAKE_MONITORS="$test_tmp/rescaled.json" run_pop '{"address":"0x111","pinned":true,"floating":true,"monitor":0,"size":[1300,900],"at":[0,0]}'
grep -Fq 'hl.dsp.window.move({ window = "address:0x111", x = 560, y = 180 })' "$test_tmp/dispatch.log" ||
  fail "unpopping on a rescaled monitor keeps the window on it" "$(<"$test_tmp/dispatch.log")"
pass "unpopping on a rescaled monitor keeps the window on it"

# 3. Tiled window pop/unpop still returns to tiled.
run_pop '{"address":"0x222","pinned":false,"floating":false,"monitor":0,"size":[1200,800],"at":[10,40]}'
run_pop '{"address":"0x222","pinned":true,"floating":true,"monitor":0,"size":[1300,900],"at":[630,270]}'
grep -Fq 'hl.dsp.window.float({ window = "address:0x222", action = "off" })' "$test_tmp/dispatch.log" ||
  fail "unpopping a previously tiled window tiles it again" "$(<"$test_tmp/dispatch.log")"
pass "tiled window pop/unpop returns to tiled"

# 4. Without XDG_RUNTIME_DIR nothing is saved, and the window still pops out.
run_pop '{"address":"0x333","pinned":false,"floating":true,"monitor":0,"size":[720,540],"at":[140,180]}' ""
grep -Fq 'hl.dsp.window.tag({ window = "address:0x333", tag = "+pop" })' "$test_tmp/dispatch.log" ||
  fail "popping still succeeds when XDG_RUNTIME_DIR is unset" "$(<"$test_tmp/dispatch.log")"
pass "popping a floating window still works without XDG_RUNTIME_DIR"
