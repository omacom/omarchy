#!/bin/bash

# A monitor that drops hotplug while the displays are blanked is held disabled
# until a display lights again, and the hold survives a config reload. Runs
# default/hypr/monitor-blank-hold.lua against a fake hl that records what the
# module asks of it.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mkdir -p "$tmpdir/hypr/test-instance"
marker="$tmpdir/hypr/test-instance/omarchy-blank-hold"

cat >"$tmpdir/fake.lua" <<'LUA'
package.path = os.getenv("ROOT") .. "/?.lua;" .. package.path

applied, handlers, monitors, timers, commands = {}, {}, {}, {}, {}

hl = {
  get_monitors = function() return monitors end,
  monitor = function(spec) applied[#applied + 1] = spec end,
  on = function(name, handler) handlers[name] = handler end,
  timer = function(callback) timers[#timers + 1] = callback end,
  exec_cmd = function(command) commands[#commands + 1] = command end,
}

function plug(name, lit)
  monitors[#monitors + 1] = { name = name, enabled = true, dpms_status = lit }
end

function unplug(name)
  for i, monitor in ipairs(monitors) do
    if monitor.name == name then table.remove(monitors, i) return end
  end
end

function load_module()
  package.loaded["default.hypr.monitor-blank-hold"] = nil
  return require("default.hypr.monitor-blank-hold")
end

function tick()
  local pending = timers
  timers = {}
  for _, callback in ipairs(pending) do callback() end
end

function marker_text()
  local file = io.open(os.getenv("MARKER"), "r")
  if not file then return nil end
  local text = file:read("*a")
  file:close()
  return text
end

function check(condition, message)
  if not condition then error(message, 2) end
end
LUA

run_lua() {
  rm -f "$marker"
  ROOT="$ROOT" MARKER="$marker" XDG_RUNTIME_DIR="$tmpdir" HYPRLAND_INSTANCE_SIGNATURE="test-instance" \
    lua -e "dofile('$tmpdir/fake.lua')" - <<<"$1"
}

# Blanked, the monitor drops hotplug: it is held disabled until the laptop
# panel lights, and then the config reloads to bring it back.
run_lua '
plug("eDP-1", false)
plug("HDMI-A-1", false)
load_module()
unplug("HDMI-A-1")
handlers["monitor.removed"]({ name = "HDMI-A-1" })
check(#applied == 1 and applied[1].output == "HDMI-A-1" and applied[1].disabled == true, "disables the monitor that left")
check(marker_text() == "HDMI-A-1", "marks the hold for a reload")
tick()
check(#commands == 0, "keeps holding while the displays stay blanked")
monitors[1].dpms_status = true
tick()
check(commands[1] == "hyprctl reload", "reloads the config once a display lights")
check(marker_text() == nil, "clears the mark on wake")
' || fail "a monitor leaving blanked displays is held until a display lights"
pass "a monitor leaving blanked displays is held until a display lights"

# A monitor unplugged while someone is at the desk, or the laptop panel
# itself, is left to Hyprland.
run_lua '
plug("eDP-1", true)
plug("HDMI-A-1", false)
load_module()
handlers["monitor.removed"]({ name = "HDMI-A-1" })
monitors[1].dpms_status = false
handlers["monitor.removed"]({ name = "eDP-1" })
check(#applied == 0 and marker_text() == nil, "holds nothing")
' || fail "an unplug at a lit desk or the laptop panel is not held"
pass "an unplug at a lit desk or the laptop panel is not held"

# A reload while held holds again; one after a wake it missed clears the mark;
# the keybinding scan, which loads the config with no monitors, leaves the mark
# alone.
run_lua '
local file = io.open(os.getenv("MARKER"), "w")
file:write("HDMI-A-1")
file:close()
load_module()
check(#applied == 0 and marker_text() == "HDMI-A-1", "the keybinding scan leaves the hold alone")
plug("eDP-1", false)
load_module()
check(#applied == 1 and applied[1].output == "HDMI-A-1" and applied[1].disabled == true, "holds again after a reload")
monitors[1].dpms_status = true
applied, timers = {}, {}
load_module()
check(#applied == 0 and marker_text() == nil, "a reload after a wake clears the mark")
' || fail "the hold survives a reload only while the displays are blanked"
pass "the hold survives a reload only while the displays are blanked"
