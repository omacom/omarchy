#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command lua

ROOT="$ROOT" lua -E - <<'LUA' || fail "screenshot picker leaves the user's binds on its keys alone"
local binds = {}
local handlers = {}

-- Like Hyprland's, unbinding removes every bind on the chord and expires their handles.
local function unbind(keys)
  for index = #binds, 1, -1 do
    if binds[index].keys == keys then
      binds[index].expired = true
      table.remove(binds, index)
    end
  end
end

local function bind(keys)
  local keybind = { keys = keys, enabled = true }

  -- Hyprland's methods crash on an expired handle; only tostring() reports it.
  local function live(self)
    assert(not self.expired, "called a method on an expired handle: " .. self.keys)
  end

  function keybind:set_enabled(enabled)
    live(self)
    self.enabled = enabled
  end

  function keybind:unbind()
    live(self)
    unbind(self.keys)
  end

  table.insert(binds, keybind)
  return setmetatable(keybind, {
    __tostring = function(self)
      return self.expired and "HL.Keybind(expired)" or "HL.Keybind(live)"
    end,
  })
end

hl = {
  bind = bind,
  unbind = unbind,
  dsp = { exec_cmd = function(command) return command end },
  on = function(event, handler) handlers[event] = handler end,
}
o = setmetatable({}, { __index = function() return function() end end })

-- Only omarchy-capture-region's slurp carries the picker marker.
local processes = {
  ["101"] = { comm = "slurp\n", environ = "PATH=/usr/bin\0OMARCHY_CAPTURE_REGION_PICKER=1\0" },
  ["202"] = { comm = "wl-kbptr\n", environ = "OMARCHY_CAPTURE_REGION_PICKER=1\0" },
  ["303"] = { comm = "slurp\n", environ = "PATH=/usr/bin\0" },
}
local real_open = io.open
io.open = function(path, mode)
  local pid, file = path:match("^/proc/(%d+)/(%a+)$")
  if not pid then
    return real_open(path, mode)
  end
  local process = processes[pid]
  local contents = process and process[file]
  if not contents then
    return nil
  end
  return {
    read = function(_, format) return format == "*l" and contents:match("[^\n]*") or contents end,
    close = function() end,
  }
end

dofile(os.getenv("ROOT") .. "/default/hypr/bindings/utilities.lua")

local user = bind("CTRL + TAB")

local function enabled_picker_binds()
  local count = 0
  for _, keybind in ipairs(binds) do
    if keybind ~= user and keybind.enabled then
      count = count + 1
    end
  end
  return count
end

local function layer(address, pid)
  return { address = address, namespace = "selection", pid = pid }
end

for _, other in ipairs({
  layer("wl-kbptr", 202),
  layer("plain-slurp", 303),
  layer("gone", 404),
  layer("no-pid", nil),
  { namespace = "selection", pid = 101 },
}) do
  handlers["layer.opened"](other)
end
assert(enabled_picker_binds() == 0, "another client's selection layer gets none of the picker's binds")
for _, other in ipairs({ layer("wl-kbptr"), layer("plain-slurp"), layer("gone"), layer("no-pid"), { namespace = "selection" } }) do
  handlers["layer.closed"](other)
end

local function use_picker()
  handlers["layer.opened"](layer("monitor-1", 101))
  handlers["layer.opened"](layer("monitor-1", 101))
  handlers["layer.opened"](layer("monitor-2", 101))
  assert(enabled_picker_binds() == 8, "the picker enables its eight binds while open")

  handlers["layer.closed"](layer("monitor-1"))
  handlers["layer.closed"](layer("unknown"))
  assert(enabled_picker_binds() == 8, "the picker keeps its binds while a layer is still open")

  handlers["layer.closed"](layer("monitor-2"))
  assert(enabled_picker_binds() == 0, "the picker disables its binds once every layer closes")
end

use_picker()
use_picker()

local kept = false
for _, keybind in ipairs(binds) do
  kept = kept or keybind == user
end
assert(kept and user.enabled, "the user's own CTRL + TAB survives the picker")
assert(#binds == 9, "the picker reuses its binds rather than adding more each time")

hl.unbind("TAB")
use_picker()
assert(#binds == 9, "the picker binds a chord again after something else unbinds it")

handlers["layer.opened"](layer("monitor-1", 101))
hl.unbind("RETURN")
handlers["layer.closed"](layer("monitor-1"))
assert(enabled_picker_binds() == 0, "the picker closes cleanly after a chord is unbound while open")
LUA

pass "screenshot picker leaves the user's binds on its keys alone"

# A bare click on a monitor other than the focused one snaps to that monitor.
stub_bin=$(mktemp -d)
owned_pid=""
plain_pid=""
cleanup() {
  [[ -n $owned_pid ]] && kill -KILL "$owned_pid" 2>/dev/null || true
  [[ -n $plain_pid ]] && kill -KILL "$plain_pid" 2>/dev/null || true
  [[ -n $owned_pid ]] && wait "$owned_pid" 2>/dev/null || true
  [[ -n $plain_pid ]] && wait "$plain_pid" 2>/dev/null || true
  rm -rf "$stub_bin"
}
trap cleanup EXIT

process_has_env() {
  local pid=$1 expected=$2 variable

  [[ -r /proc/$pid/environ ]] || return 1
  while IFS= read -r -d '' variable; do
    [[ $variable == "$expected" ]] && return 0
  done 2>/dev/null <"/proc/$pid/environ"

  return 1
}

wait_for_process_env() {
  local pid=$1 expected=$2 attempt

  for ((attempt = 0; attempt < 100; attempt++)); do
    process_has_env "$pid" "$expected" && return 0
    sleep 0.05
  done

  return 1
}

cat >"$stub_bin/hyprctl" <<'STUB'
#!/bin/bash
case $1 in
monitors)
  echo '[
    {"name": "eDP-1", "focused": true, "x": 0, "y": 0, "width": 1920, "height": 1200, "scale": 1, "transform": 0, "mirrorOf": "none", "activeWorkspace": {"id": 1}},
    {"name": "DP-1", "focused": false, "x": 1920, "y": 0, "width": 2560, "height": 1440, "scale": 1, "transform": 0, "mirrorOf": "none", "activeWorkspace": {"id": 2}}
  ]'
  ;;
clients)
  # Maximizing leaves the covered sibling hidden=false but visible=false.
  echo '[
    {"at": [10, 40], "size": [1900, 1150], "hidden": false, "visible": true, "workspace": {"id": 1}},
    {"at": [10, 40], "size": [940, 1030], "hidden": false, "visible": false, "workspace": {"id": 1}},
    {"at": [2000, 100], "size": [800, 600], "hidden": false, "visible": true, "workspace": {"id": 2}},
    {"at": [2100, 200], "size": [300, 300], "hidden": false, "visible": true, "workspace": {"id": 3}}
  ]'
  ;;
esac
STUB
printf '#!/bin/bash\ncat >"$SLURP_RECTS"\necho "$SLURP_OUT"\n' >"$stub_bin/slurp"
printf '#!/bin/bash\n' >"$stub_bin/hyprpicker"
chmod +x "$stub_bin"/*

picked=$(SLURP_OUT="2200,300 1x1" SLURP_RECTS="$stub_bin/rects" PATH="$stub_bin:$PATH" "$ROOT/bin/omarchy-capture-region" smart --match-monitor)
[[ $picked == "monitor:DP-1" ]] || fail "a bare click on an unfocused monitor snaps to it (got: $picked)"

rects=$(<"$stub_bin/rects")
[[ $rects == *"2000,100 800x600"* && $rects != *"2100,200 300x300"* ]] || fail "the picker hints windows on every visible workspace and no hidden one (got: $rects)"

pass "capture picker snaps a bare click on any monitor"

for mode in windows smart; do
  SLURP_OUT="10,40 1900x1150" SLURP_RECTS="$stub_bin/rects" PATH="$stub_bin:$PATH" \
    "$ROOT/bin/omarchy-capture-region" "$mode" --match-monitor >/dev/null
  rects=$(<"$stub_bin/rects")
  [[ $rects == *"10,40 1900x1150"* && $rects != *"10,40 940x1030"* ]] || fail "$mode picker keeps the maximized window and excludes its covered sibling" "$rects"
done
pass "window and screen-recording pickers keep the maximized window and exclude its covered sibling"

mkdir -p "$stub_bin/tag-bin" "$stub_bin/ctrl-bin" "$stub_bin/runtime"
cat >"$stub_bin/tag-bin/hyprpicker" <<'SH'
#!/bin/bash
exec sleep 30
SH
cat >"$stub_bin/tag-bin/slurp" <<'SH'
#!/bin/bash
[[ ${OMARCHY_CAPTURE_REGION_PICKER:-} == "1" ]] || exit 42
echo "10,20 30x40"
SH
chmod +x "$stub_bin/tag-bin/hyprpicker" "$stub_bin/tag-bin/slurp"

tagged_selection=$(PATH="$stub_bin/tag-bin:$PATH" XDG_RUNTIME_DIR="$stub_bin/runtime" "$ROOT/bin/omarchy-capture-region" region) ||
  fail "capture-region tags the slurp process it launches"
[[ $tagged_selection == "10,20 30x40" ]] || fail "capture-region tags the slurp process it launches" "$tagged_selection"
pass "capture-region tags the slurp process it launches"

cp "$(command -v sleep)" "$stub_bin/ctrl-bin/slurp"
cat >"$stub_bin/ctrl-bin/pgrep" <<'SH'
#!/bin/bash
for pid in $PGREP_PIDS; do
  printf '%s\n' "$pid"
done
SH
cat >"$stub_bin/ctrl-bin/pkill" <<'SH'
#!/bin/bash
# Only unpatched code invokes pkill; forward to real kill on PGREP_PIDS so tests catch indiscriminate kills.
for pid in $PGREP_PIDS; do
  kill "$pid" 2>/dev/null || true
done
SH
cat >"$stub_bin/ctrl-bin/hyprctl" <<'SH'
#!/bin/bash
case ${1:-} in
cursorpos) echo "10, 10" ;;
monitors) echo '[{"focused":true,"name":"DP-1","x":0,"y":0,"width":1920,"height":1080,"scale":1,"transform":0,"mirrorOf":"none","activeWorkspace":{"id":1}}]' ;;
clients) echo '[{"workspace":{"id":1},"visible":true,"at":[0,0],"size":[100,100]}]' ;;
eval) printf '%s\n' "$*" >>"$HYPRCTL_LOG" ;;
*) exit 1 ;;
esac
SH
chmod +x "$stub_bin/ctrl-bin/pgrep" "$stub_bin/ctrl-bin/pkill" "$stub_bin/ctrl-bin/hyprctl"

"$stub_bin/ctrl-bin/slurp" 30 &
plain_pid=$!
for ((attempt = 0; attempt < 100; attempt++)); do
  [[ -r /proc/$plain_pid/environ ]] && break
  sleep 0.05
done

ctrl_log="$stub_bin/hyprctl.log"
: >"$ctrl_log"
PGREP_PIDS="$plain_pid" HYPRCTL_LOG="$ctrl_log" XDG_RUNTIME_DIR="$stub_bin/runtime" \
  PATH="$stub_bin/ctrl-bin:$PATH" "$ROOT/bin/omarchy-capture-region" --select-window next
[[ ! -s $ctrl_log ]] || fail "select-window ignores an untagged slurp process" "$(<"$ctrl_log")"

for take_flag in --take-window --take-fullscreen; do
  PGREP_PIDS="$plain_pid" HYPRCTL_LOG="$ctrl_log" XDG_RUNTIME_DIR="$stub_bin/runtime" \
    PATH="$stub_bin/ctrl-bin:$PATH" "$ROOT/bin/omarchy-capture-region" "$take_flag"
  kill -0 "$plain_pid" 2>/dev/null || fail "$take_flag leaves an untagged slurp process running"
done
[[ ! -e "$stub_bin/runtime/omarchy-capture-region-window" && ! -e "$stub_bin/runtime/omarchy-capture-region-fullscreen" ]] ||
  fail "take actions write no markers when only an untagged slurp is running"
pass "picker keyboard controls ignore an untagged slurp process"

OMARCHY_CAPTURE_REGION_PICKER=1 "$stub_bin/ctrl-bin/slurp" 30 &
owned_pid=$!
wait_for_process_env "$owned_pid" "OMARCHY_CAPTURE_REGION_PICKER=1" ||
  fail "owned fake slurp never exposed its picker marker"

PGREP_PIDS="$owned_pid $plain_pid" HYPRCTL_LOG="$ctrl_log" XDG_RUNTIME_DIR="$stub_bin/runtime" \
  PATH="$stub_bin/ctrl-bin:$PATH" "$ROOT/bin/omarchy-capture-region" --select-window next
[[ -s $ctrl_log ]] || fail "select-window runs when an owned slurp picker is running"

PGREP_PIDS="$owned_pid $plain_pid" HYPRCTL_LOG="$ctrl_log" XDG_RUNTIME_DIR="$stub_bin/runtime" \
  PATH="$stub_bin/ctrl-bin:$PATH" "$ROOT/bin/omarchy-capture-region" --take-window
wait "$owned_pid" 2>/dev/null && fail "take-window dismisses the owned slurp picker"
owned_pid=""
[[ -e "$stub_bin/runtime/omarchy-capture-region-window" ]] || fail "take-window writes the window marker"
kill -0 "$plain_pid" 2>/dev/null || fail "take-window leaves an untagged slurp process alive"

OMARCHY_CAPTURE_REGION_PICKER=1 "$stub_bin/ctrl-bin/slurp" 30 &
owned_pid=$!
wait_for_process_env "$owned_pid" "OMARCHY_CAPTURE_REGION_PICKER=1" ||
  fail "second owned fake slurp never exposed its picker marker"

PGREP_PIDS="$owned_pid $plain_pid" HYPRCTL_LOG="$ctrl_log" XDG_RUNTIME_DIR="$stub_bin/runtime" \
  PATH="$stub_bin/ctrl-bin:$PATH" "$ROOT/bin/omarchy-capture-region" --take-fullscreen
wait "$owned_pid" 2>/dev/null && fail "take-fullscreen dismisses the owned slurp picker"
owned_pid=""
[[ -e "$stub_bin/runtime/omarchy-capture-region-fullscreen" ]] || fail "take-fullscreen writes the fullscreen marker"
kill -0 "$plain_pid" 2>/dev/null || fail "take-fullscreen leaves an untagged slurp process alive"
pass "picker keyboard controls target only the owned slurp picker"
