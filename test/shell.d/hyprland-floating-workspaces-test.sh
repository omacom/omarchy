#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

# Reload this session's Hyprland, as a desktop does, even when run over ssh.
export HYPRLAND_INSTANCE_SIGNATURE=test

require_command lua
require_command jq

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

stub_dir="$tmpdir/bin"
fake="$tmpdir/hyprland"
home_dir="$tmpdir/home"
state_home="$home_dir/.local/state"
runtime_dir="$tmpdir/runtime"
modes_dir="$state_home/omarchy/workspace-layouts"
mkdir -p "$stub_dir" "$fake" "$home_dir" "$runtime_dir"

# Answers come from files the cases write, and everything else is logged.
cat >"$stub_dir/hyprctl" <<'EOF'
#!/bin/bash

case "$1" in
  activeworkspace) cat "$FAKE/activeworkspace.json" ;;
  activewindow) cat "$FAKE/activewindow.json" ;;
  clients) cat "$FAKE/clients.json" ;;
  monitors) cat "$FAKE/monitors.json" ;;
  workspaces) cat "$FAKE/workspaces.json" ;;
  plugin) printf '[]\n' ;;
  getoption) printf '{"option": "%s", "str": "%s"}\n' "$2" "${HYPRCTL_LAYOUT:-dwindle}" ;;
  *) printf '%s\n' "$*" >>"$FAKE/hyprctl.log" ;;
esac
EOF

for command in omarchy-notification-send omarchy-bar omarchy-shell; do
  printf '#!/bin/bash\nprintf "%%s\\n" "%s $*" >>"$FAKE/commands.log"\n' "$command" >"$stub_dir/$command"
done
# -p prints the notification's id, or nothing where it was dropped (NOTIFY_ID=).
printf '[[ " $* " == *" -p "* ]] && echo "${NOTIFY_ID-7}"\nexit 0\n' >>"$stub_dir/omarchy-notification-send"
chmod +x "$stub_dir"/*

run() {
  env HOME="$home_dir" XDG_STATE_HOME="$state_home" XDG_RUNTIME_DIR="$runtime_dir" FAKE="$fake" \
    PATH="$stub_dir:$ROOT/bin:$PATH" "$@"
}

dispatched() {
  grep -F "dispatch hl.dsp.$1" "$fake/hyprctl.log" >/dev/null
}

reset_logs() {
  : >"$fake/hyprctl.log"
  : >"$fake/commands.log"
}

cat >"$fake/monitors.json" <<'EOF'
[{ "id": 0, "name": "DP-1", "x": 0, "y": 0, "width": 2560, "height": 1440, "scale": 1, "transform": 0, "reserved": [0, 30, 0, 0] }]
EOF
printf '{ "id": 2, "name": "2", "tiledLayout": "dwindle" }\n' >"$fake/activeworkspace.json"
printf '[{ "id": 2, "name": "2", "tiledLayout": "dwindle" }, { "id": 4, "name": "4", "tiledLayout": "scrolling" }]\n' >"$fake/workspaces.json"
printf '[]\n' >"$fake/clients.json"
reset_logs

# --- Which layout a workspace is in -------------------------------------------

[[ $(run omarchy-hyprland-workspace-layout-current) == "dwindle" ]] ||
  fail "a workspace with nothing saved reports Hyprland's tiled layout"
[[ $(run omarchy-hyprland-workspace-layout-current 4) == "scrolling" ]] ||
  fail "another workspace reports its own tiled layout"

mkdir -p "$modes_dir"
printf 'o.workspace_mode({ workspace = "4", mode = "floating" })\n' >"$modes_dir/4.lua"
[[ $(run omarchy-hyprland-workspace-layout-current 4) == "floating" ]] ||
  fail "a saved floating mode is reported, though Hyprland cannot report it"
pass "the layout of a workspace comes from its saved mode before Hyprland's"

for bad in abc 0 -1 01 08 ""; do
  if run omarchy-hyprland-workspace-layout-current "$bad" >"$tmpdir/out" 2>"$tmpdir/err"; then
    fail "an invalid workspace id ($bad) is refused"
  fi
  [[ ! -s $tmpdir/out ]] ||
    fail "an invalid workspace id ($bad) prints nothing to stdout" "$(cat "$tmpdir/out")"
  [[ $(<"$tmpdir/err") == "Usage: omarchy-hyprland-workspace-layout-current [workspace-id]" ]] ||
    fail "an invalid workspace id ($bad) prints usage to stderr" "$(cat "$tmpdir/err")"
done
if run omarchy-hyprland-workspace-layout-current 1 extra >"$tmpdir/out" 2>"$tmpdir/err"; then
  fail "extra workspace arguments are refused"
fi
[[ ! -s $tmpdir/out ]] ||
  fail "extra workspace arguments print nothing to stdout" "$(cat "$tmpdir/out")"
[[ $(<"$tmpdir/err") == "Usage: omarchy-hyprland-workspace-layout-current [workspace-id]" ]] ||
  fail "extra workspace arguments print usage to stderr" "$(cat "$tmpdir/err")"
pass "invalid and extra workspace arguments are refused"

# --- The default layout -------------------------------------------------------

[[ $(run omarchy-hyprland-workspace-layout-default) == "dwindle" ]] || fail "the default layout starts as tiling"
[[ $(HYPRCTL_LAYOUT=scrolling run omarchy-hyprland-workspace-layout-default) == "scrolling" ]] ||
  fail "without a saved default, Hyprland's own layout is the default"
run omarchy-hyprland-workspace-layout-default scrolling
grep -qxF 'o.workspace_mode({ default = "scrolling" })' "$modes_dir/default.lua" ||
  fail "the default layout is saved" "$(cat "$modes_dir/default.lua" 2>&1)"
[[ $(run omarchy-hyprland-workspace-layout-default) == "scrolling" ]] || fail "the saved default is reported"
grep -qx 'reload' "$fake/hyprctl.log" || fail "a new default reloads Hyprland"
grep -qF 'omarchy-shell -q omarchy.workspaces refresh' "$fake/commands.log" || fail "a new default refreshes the bar"
grep -qF 'omarchy-shell -q omarchy.dock refresh' "$fake/commands.log" || fail "a new default refreshes the dock"
pass "the default layout is saved, applied, and shown"

run omarchy-hyprland-workspace-layout-default floating
[[ $(run omarchy-hyprland-workspace-layout-current 2) == "floating" ]] ||
  fail "a workspace without a layout of its own follows the default"
[[ $(run omarchy-hyprland-workspace-layout-current 4) == "floating" ]] ||
  fail "a saved floating workspace still reports floating"
printf 'o.workspace_mode({ workspace = "4", mode = "dwindle" })\n' >"$modes_dir/4.lua"
[[ $(run omarchy-hyprland-workspace-layout-current 4) == "dwindle" ]] ||
  fail "a workspace given its own layout keeps it under a floating default"
pass "workspaces without a layout of their own follow the default, others keep theirs"

if run omarchy-hyprland-workspace-layout-default sideways 2>/dev/null; then
  fail "an unknown default layout is refused"
fi
[[ $(run omarchy-hyprland-workspace-layout-default) == "floating" ]] || fail "a refused default leaves the saved one alone"
pass "an unknown default layout is refused"
rm -f "$modes_dir"/*.lua

# A new default leaves workspaces with windows on them as they are, saving the
# layout each one has as its own; empty ones take the new default.
printf '[{ "id": 2, "name": "2", "tiledLayout": "dwindle", "windows": 3 }, { "id": 4, "name": "4", "tiledLayout": "scrolling", "windows": 0 }, { "id": 6, "name": "6", "tiledLayout": "dwindle", "windows": 1 }]\n' >"$fake/workspaces.json"
printf 'o.workspace_mode({ workspace = "6", mode = "floating" })\n' >"$modes_dir/6.lua"
printf 'o.workspace_mode({ workspace = "4", mode = "dwindle" })\n' >"$modes_dir/4.lua"
printf 'o.workspace_mode({ workspace = "9", mode = "scrolling" })\n' >"$modes_dir/9.lua"
run omarchy-hyprland-workspace-layout-default floating
grep -qxF 'o.workspace_mode({ workspace = "2", mode = "dwindle" })' "$modes_dir/2.lua" ||
  fail "a workspace with windows kept the layout it had" "$(cat "$modes_dir/2.lua" 2>&1)"
[[ ! -e $modes_dir/4.lua && $(run omarchy-hyprland-workspace-layout-current 4) == "floating" ]] ||
  fail "an empty workspace takes the new default, even with a layout of its own"
[[ ! -e $modes_dir/9.lua ]] || fail "a workspace not opened yet takes the new default"
grep -qxF 'o.workspace_mode({ workspace = "6", mode = "floating" })' "$modes_dir/6.lua" ||
  fail "a workspace with a layout of its own keeps it"
pass "a new default leaves workspaces with windows as they are"

rm -f "$modes_dir"/*.lua
printf 'o.workspace_mode({ default = "floating" })\n' >"$modes_dir/default.lua"
printf 'o.workspace_mode({ workspace = "4", mode = "floating" })\n' >"$modes_dir/4.lua"
printf 'o.workspace_mode({ workspace = "8", mode = "floating" })\n' >"$modes_dir/8.lua"
printf '[{ "id": 4, "name": "4", "windows": 0 }, { "id": 8, "name": "8", "windows": 0 }]\n' >"$fake/workspaces.json"
cat >"$fake/clients.json" <<'EOF'
[
  {
    "address": "0xabc",
    "workspace": { "name": "special:minimized", "type": "special" },
    "tags": ["omarchy-minimized-from-4"]
  },
  {
    "address": "0xdef",
    "workspace": { "name": "special:scratchpad", "type": "special" },
    "tags": ["omarchy-minimized-from-8"]
  }
]
EOF
run omarchy-hyprland-workspace-layout-default dwindle
grep -qxF 'o.workspace_mode({ workspace = "4", mode = "floating" })' "$modes_dir/4.lua" ||
  fail "a workspace with a minimized window keeps its floating layout" "$(cat "$modes_dir/4.lua" 2>&1)"
[[ ! -e $modes_dir/8.lua ]] || fail "a scratchpad window does not keep another workspace's layout"
[[ $(run omarchy-hyprland-workspace-layout-current 4) == "floating" ]] ||
  fail "the minimized window's workspace still reports floating"
[[ $(run omarchy-hyprland-workspace-layout-current 8) == "dwindle" ]] ||
  fail "an empty workspace takes the new default"
pass "a minimized window keeps its workspace floating, and an empty one does not"

rm -f "$modes_dir"/*.lua
printf 'o.workspace_mode({ default = "floating" })\n' >"$modes_dir/default.lua"
printf '[{ "id": 2, "name": "2", "windows": 0 }]\n' >"$fake/workspaces.json"
printf '[{ "address": "0xabc", "workspace": { "name": "special:minimized" }, "tags": ["omarchy-minimized-from-2"] }]\n' >"$fake/clients.json"
run omarchy-hyprland-workspace-layout-default scrolling
grep -qxF 'o.workspace_mode({ workspace = "2", mode = "floating" })' "$modes_dir/2.lua" ||
  fail "a minimized window's workspace keeps floating when the default changes" "$(ls "$modes_dir"; echo '---'; cat "$modes_dir"/*.lua)"
grep -qxF 'o.workspace_mode({ default = "scrolling" })' "$modes_dir/default.lua" ||
  fail "the new default is still saved"
[[ $(run omarchy-hyprland-workspace-layout-current 2) == "floating" ]] ||
  fail "the minimized window's workspace stays floating"
pass "a minimized window pins the floating layout the default used to give its workspace"

rm -f "$modes_dir"/*.lua
printf 'o.workspace_mode({ default = "floating" })\n' >"$modes_dir/default.lua"
printf '[{ "id": 2, "name": "2", "windows": 0 }]\n' >"$fake/workspaces.json"
jq -n '[range(200) | { address: "0x\(.)", workspace: { name: "3" }, title: ("x" * 1000) }] +
  [{ address: "0xabc", workspace: { name: "special:minimized" }, tags: ["omarchy-minimized-from-2"] }]' >"$fake/clients.json"
run omarchy-hyprland-workspace-layout-default scrolling ||
  fail "a new default is set however long the client list"
grep -qxF 'o.workspace_mode({ workspace = "2", mode = "floating" })' "$modes_dir/2.lua" ||
  fail "a long client list still keeps a minimized window's workspace floating"
pass "a client list longer than one argument still sets the default"

rm -f "$modes_dir"/*.lua
printf 'o.workspace_mode({ default = "floating" })\n' >"$modes_dir/default.lua"
printf 'o.workspace_mode({ workspace = "2", mode = "floating" })\n' >"$modes_dir/2.lua"
cp "$modes_dir/default.lua" "$tmpdir/default.before"
printf '[{ "id": 2, "name": "2", "windows": 0 }]\n' >"$fake/workspaces.json"
printf 'not json\n' >"$fake/clients.json"
if run omarchy-hyprland-workspace-layout-default scrolling 2>/dev/null; then
  fail "a new default is refused when minimized windows cannot be read"
fi
[[ -f $modes_dir/2.lua ]] || fail "an unreadable client list keeps the saved layouts"
cmp -s "$modes_dir/default.lua" "$tmpdir/default.before" || fail "an unreadable client list keeps the old default"
pass "an unreadable client list leaves the saved layouts alone"
printf '[]\n' >"$fake/clients.json"

# A failed workspace query changes nothing, rather than taking every saved
# layout for an empty workspace's.
printf 'o.workspace_mode({ workspace = "2", mode = "dwindle" })\n' >"$modes_dir/2.lua"
cp "$modes_dir/default.lua" "$tmpdir/default.before"
printf 'not json\n' >"$fake/workspaces.json"
if run omarchy-hyprland-workspace-layout-default scrolling 2>/dev/null; then
  fail "a new default is refused when the workspaces cannot be read"
fi
[[ -f $modes_dir/2.lua ]] || fail "a failed workspace query keeps the saved layouts"
cmp -s "$modes_dir/default.lua" "$tmpdir/default.before" || fail "a failed workspace query keeps the old default"
pass "a failed workspace query leaves the saved layouts alone"
rm -f "$modes_dir"/*.lua
printf '[{ "id": 2, "name": "2", "tiledLayout": "dwindle" }, { "id": 4, "name": "4", "tiledLayout": "scrolling" }]\n' >"$fake/workspaces.json"

# --- The workspace mode in Hyprland --------------------------------------------

mkdir -p "$state_home/omarchy/current/theme"
cat >"$state_home/omarchy/current/theme/colors.toml" <<'EOF'
background = "#112233"
lighter_background = "#223344"
selection = "#334455"
foreground = "#ddeeff"
accent = "#ff8800"
EOF

lua_harness="$tmpdir/harness.lua"
cat >"$lua_harness" <<'LUA'
local all = {}
local subscriptions = {}
local plugin_loads = 0
local titlebar_config = nil
local buttons = {}
local config = { ["decoration.shadow.enabled"] = false }
local rules = {}
local placed = {}
local active = { id = 1 }
local titlebars_installed = os.getenv("TITLEBARS_INSTALLED") == "1"

local monitor = { width = 2560, height = 1440, scale = 1, transform = 0, reserved = { left = 0, right = 0, top = 30, bottom = 0 } }

function window(address, workspace, options)
  options = options or {}
  local created = {
    address = address,
    floating = options.floating or false,
    fullscreen = options.fullscreen or 0,
    pinned = false,
    tags = options.tags or {},
    workspace = { id = workspace },
    monitor = monitor,
    at = options.at or { x = 0, y = 30 },
    size = options.size or { x = 2560, y = 1410 },
  }
  table.insert(all, created)
  return created
end

function has_tag(target, tag)
  for _, held in ipairs(target.tags) do
    if held == tag then
      return true
    end
  end
  return false
end

local real_open = io.open
io.open = function(path, mode)
  if path == "/usr/lib/omarchy-hyprland-titlebars/titlebars.so" then
    return titlebars_installed and { close = function() end } or nil
  end
  return real_open(path, mode)
end

hl = {
  workspace_rule = function() end,
  window_rule = function(rule) table.insert(rules, rule) end,
  get_workspace_windows = function(selector)
    local found = {}
    for _, candidate in ipairs(all) do
      if tostring(candidate.workspace.id) == tostring(selector) then
        table.insert(found, candidate)
      end
    end
    return found
  end,
  get_windows = function(filter)
    local found = {}
    for _, candidate in ipairs(all) do
      if not filter or (filter.tag and has_tag(candidate, filter.tag)) then
        table.insert(found, candidate)
      end
    end
    return found
  end,
  dispatch = function(action)
    local target = action.window
    if action.kind == "place" then
      placed[target.address] = true
      if action.relative == false then
        target[action.geometry] = { x = action.x, y = action.y }
      end
    elseif action.kind == "fullscreen" then
      if action.mode == "maximized" then
        target.fullscreen = action.action == "unset" and 0 or 1
      end
    elseif action.tag then
      local name = action.tag:sub(2)
      if action.tag:sub(1, 1) == "+" then
        if not has_tag(target, name) then
          table.insert(target.tags, name)
        end
      else
        for index, held in ipairs(target.tags) do
          if held == name then
            table.remove(target.tags, index)
            break
          end
        end
      end
    else
      target.floating = action.action == "on"
    end
  end,
  dsp = {
    window = {
      float = function(spec) return spec end,
      tag = function(spec) return spec end,
      resize = function(spec) spec.kind = "place" spec.geometry = "size" return spec end,
      center = function(spec) spec.kind = "place" return spec end,
      move = function(spec) spec.kind = "place" spec.geometry = "at" return spec end,
      fullscreen = function(spec) spec.kind = "fullscreen" return spec end,
    },
  },
  on = function(event, callback)
    subscriptions[event] = subscriptions[event] or {}
    table.insert(subscriptions[event], callback)
  end,
  timer = function(callback) callback() end,
  get_active_workspace = function() return active end,
  get_config = function(key) return config[key] end,
  config = function(values)
    if values.plugin then
      titlebar_config = titlebar_config or {}
      for key, value in pairs(values.plugin.hyprbars) do titlebar_config[key] = value end
    end
    local function flatten(prefix, options)
      for key, value in pairs(options) do
        if type(value) == "table" then
          flatten(prefix .. key .. ".", value)
        else
          config[prefix .. key] = value
        end
      end
    end
    flatten("", values)
  end,
  plugin = {
    load = function(path)
      plugin_loads = plugin_loads + 1
      assert(path == "/usr/lib/omarchy-hyprland-titlebars/titlebars.so", "the titlebars were loaded from the wrong place")
    end,
  },
}

function state()
  return {
    plugin_loads = plugin_loads,
    titlebar_config = titlebar_config,
    buttons = buttons,
    config = config,
    rules = rules,
    placed = placed,
    subscriptions = subscriptions,
    active = active,
  }
end

function latest_open_rule(index)
  local found
  for _, rule in ipairs(rules) do
    if rule.name == "omarchy-floating-open-" .. tostring(index or 1) then
      found = rule
    end
  end
  return found
end

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
require("default.hypr.helpers")
require("default.hypr.tiny")
-- A plugin already in stays in through a reload, so the theme finds it.
if os.getenv("TITLEBARS_LOADED") == "1" then
  hl.plugin.hyprbars = { add_button = function(button) table.insert(buttons, button) end }
end
require("default.hypr.require_optional").module("omarchy.current.theme.hyprland")
require("default.hypr.workspace-modes").titlebars()
LUA

run_lua() {
  local script=$1
  shift
  printf 'dofile("%s")\n%s\n' "$lua_harness" "$script" >"$tmpdir/case.lua"
  env HOME="$home_dir" XDG_STATE_HOME="$state_home" OMARCHY_PATH="$ROOT" "$@" lua "$tmpdir/case.lua"
}

rm -rf "$modes_dir"

# Nothing floats: no window changes. The titlebar plugin still loads, since a
# dialog or a window floated with Super + T on a tiled workspace gets a titlebar.
if ! run_lua '
local tiled = window("0x1", 1)
require("default.hypr.workspace-layouts")
local s = state()
assert(s.plugin_loads == 1, "the titlebar plugin was not loaded with nothing floating")
assert(not tiled.floating, "a window floated with nothing floating")
assert(#s.rules == 0, "window rules were added with nothing floating")
' TITLEBARS_INSTALLED=1; then
  fail "nothing changes for a session where no workspace floats"
fi
pass "nothing changes for a session where no workspace floats"

# A floating default floats every regular workspace without a mode of its own,
# and leaves special workspaces and those with their own layout alone.
mkdir -p "$modes_dir"
printf 'o.workspace_mode({ default = "floating" })\n' >"$modes_dir/default.lua"
printf 'o.workspace_mode({ workspace = "2", mode = "dwindle" })\n' >"$modes_dir/2.lua"

if ! run_lua '
local first = window("0x1", 1)
local dialog = window("0x2", 1, { floating = true })
local own_layout = window("0x3", 2)
local scratch = window("0x4", -98)
local fullscreen = window("0x5", 3, { fullscreen = 1 })
require("default.hypr.workspace-layouts")
local s = state()

assert(first.floating and has_tag(first, "omarchy-mode-floated"), "a window on an unsaved workspace was not floated")
assert(s.placed["0x1"], "a window the mode floated was not given a place")
assert(has_tag(first, "omarchy-floating-workspace"), "a floated window got no titlebar tag")
assert(has_tag(dialog, "omarchy-floating-workspace"), "a window floating already got no titlebar tag")
assert(not has_tag(dialog, "omarchy-mode-floated"), "a window floating already was claimed")
assert(not s.placed["0x2"], "a window floating already was moved")
assert(not own_layout.floating, "a workspace with its own layout was floated")
assert(not has_tag(own_layout, "omarchy-floating-workspace"), "a tiled window got a titlebar tag")
assert(not scratch.floating and #scratch.tags == 0, "a window on a special workspace was touched")
assert(not fullscreen.floating, "a fullscreen window was floated")
assert(has_tag(fullscreen, "omarchy-floating-workspace"), "a fullscreen window on a floating workspace got no titlebar tag")

-- Shadows only for windows on floating workspaces, when the user has none.
assert(s.config["decoration.shadow.enabled"] == true, "floating windows got no shadows to tell them apart")
assert(#s.rules >= 3, "the floating window rules were not added")
' TITLEBARS_INSTALLED=1; then
  fail "a floating default floats every regular workspace without a layout of its own"
fi
pass "a floating default floats every regular workspace without a layout of its own"

# A tiled default is Hyprland's own layout for workspaces without a rule.
rm -f "$modes_dir"/*.lua
printf 'o.workspace_mode({ default = "scrolling" })\n' >"$modes_dir/default.lua"
if ! run_lua '
require("default.hypr.workspace-layouts")
assert(state().config["general.layout"] == "scrolling", "a scrolling default did not set the layout: " .. tostring(state().config["general.layout"]))
'; then
  fail "a scrolling default is Hyprland's default layout"
fi
pass "a scrolling default is Hyprland's default layout"

# Moving the default away from floating is a fresh start, and the windows it floated
# have to be given back even though nothing names their workspace any more. With
# no workspace given a layout of its own, no saved mode is left to start the mode.
rm -f "$modes_dir"/*.lua
if ! run_lua '
local floated = window("0x1", 1, { floating = true, tags = { "omarchy-mode-floated", "omarchy-floating-workspace" } })
local dialog = window("0x2", 1, { floating = true, tags = { "omarchy-floating-workspace" } })
local scratch = window("0x3", -98, { floating = true, tags = { "omarchy-mode-floated" } })
require("default.hypr.workspace-layouts")
assert(not floated.floating, "a window the mode floated stayed floating once floating was off")
assert(not has_tag(floated, "omarchy-mode-floated"), "a window given back is still claimed")
assert(not has_tag(floated, "omarchy-floating-workspace"), "a tiled window kept its titlebar tag")
assert(dialog.floating, "a dialog was tiled when floating was turned off")
assert(not has_tag(dialog, "omarchy-floating-workspace"), "a dialog on a tiled workspace kept its titlebar tag")
assert(scratch.floating and has_tag(scratch, "omarchy-mode-floated"), "a window on the scratchpad was tiled")
'; then
  fail "turning floating off gives back what it floated, but not what is on the scratchpad"
fi
pass "turning floating off gives back what it floated, but not what is on the scratchpad"

# A tiled window that was fullscreen when its workspace started floating is
# left as it is, and floats once it comes out of fullscreen.
printf 'o.workspace_mode({ workspace = "1", mode = "floating" })\n' >"$modes_dir/1.lua"
if ! run_lua '
local video = window("0x1", 1, { fullscreen = 2 })
require("default.hypr.workspace-layouts")
assert(not video.floating, "a fullscreen window was floated")
video.fullscreen = 0
state().subscriptions["window.fullscreen"][1](video)
assert(video.floating and has_tag(video, "omarchy-mode-floated"), "a window leaving fullscreen on a floating workspace stayed tiled")
'; then
  fail "a window leaving fullscreen on a floating workspace floats"
fi
pass "a window leaving fullscreen on a floating workspace floats"

# A window opening on a floating workspace floats from its first frame through
# a window rule, which tags it the way rules do, with a trailing "*". The mode
# claims it as it opens, so it tiles again when the workspace stops floating,
# and the rule stops applying.
printf 'o.workspace_mode({ workspace = "1", mode = "floating" })\n' >"$modes_dir/1.lua"
if ! run_lua '
require("default.hypr.workspace-layouts")
local function open_rule()
  local found
  for _, candidate in ipairs(state().rules) do
    if candidate.name == "omarchy-floating-open-1" then found = candidate end
  end
  return found
end
local rule = open_rule()
assert(rule and rule.float and rule.enabled and rule.match.workspace == "r[1-1]", "no open rule floats windows on the floating workspace")
local first_position = rule.move
local opened = window("0x1", 1, { floating = true, tags = { "omarchy-mode-opened*" } })
state().subscriptions["window.open"][1](opened)
assert(has_tag(opened, "omarchy-mode-floated"), "a window the open rule floated was not claimed by the mode")
assert(open_rule().move ~= first_position, "the next window opens exactly on top of the last")
o.workspace_mode({ workspace = "1", mode = "dwindle" })
assert(not opened.floating, "a window the open rule floated kept floating once the workspace tiled")
assert(open_rule().enabled == false, "the open rule still applies after the workspace tiled")
'; then
  fail "windows the open rule floats tile again when the workspace stops floating"
fi
pass "windows the open rule floats tile again when the workspace stops floating"

# A workspace floated with windows on it keeps them where they were tiled, so
# none lands on another. A window that had the workspace to itself, and one
# scrolled out of view, have no spot to keep and take the mode's own size.
rm -f "$modes_dir"/*.lua
if ! run_lua '
require("default.hypr.workspace-layouts")
local left = window("0x1", 1, { at = { x = 0, y = 26 }, size = { x = 720, y = 784 } })
local right = window("0x2", 1, { at = { x = 720, y = 26 }, size = { x = 720, y = 784 } })
local scrolled_away = window("0x3", 1, { at = { x = 721, y = 26 }, size = { x = 720, y = 784 } })
local alone = window("0x4", 2, { at = { x = 0, y = 26 }, size = { x = 1440, y = 784 } })
local monitor = left.monitor
monitor.width, monitor.height, monitor.scale = 1920, 1080, 1.3333333730697632
monitor.reserved.top = 26
o.workspace_mode({ workspace = "1", mode = "floating" })
o.workspace_mode({ workspace = "2", mode = "floating" })

assert(left.floating and right.floating, "the tiled windows were not floated")
assert(left.at.x == 10 and left.size.x == 700, "a window at the bottom edge lost its tiled spot")
assert(right.at.x == 730 and right.size.x == 700, "a window at the right edge lost its tiled spot")
assert(scrolled_away.size.x == 921, "a window scrolled out of view kept a spot nobody can see")
assert(alone.size.x == 921, "a window alone on its workspace floated at the size of the whole screen")
'; then
  fail "a workspace floated all at once keeps its windows where they were tiled"
fi
pass "a workspace floated all at once keeps its windows where they were tiled"

# A maximized window on a floating workspace comes back to its own size when
# another window opens there, and one on a tiled workspace is left maximized.
printf 'o.workspace_mode({ workspace = "1", mode = "floating" })\n' >"$modes_dir/1.lua"
if ! run_lua '
require("default.hypr.workspace-layouts")
local maximized = window("0x1", 1, { floating = true, fullscreen = 1 })
local tiled_max = window("0x2", 2, { fullscreen = 1 })
local opening = window("0x3", 1, { floating = true })
state().subscriptions["window.open"][1](opening)
assert(maximized.fullscreen == 0, "a maximized window stayed maximized when another opened on its floating workspace")
local next_door = window("0x4", 2)
state().subscriptions["window.open"][1](next_door)
assert(tiled_max.fullscreen == 1, "a maximized window on a tiled workspace was unmaximized")
'; then
  fail "a new window on a floating workspace brings a maximized one back to size"
fi
pass "a new window on a floating workspace brings a maximized one back to size"

# Apps with float rules of their own keep them on a floating workspace: the
# open rule passes them over, so they open at their own size and the mode never
# claims them.
printf 'o.workspace_mode({ workspace = "1", mode = "floating" })\n' >"$modes_dir/1.lua"
if ! run_lua '
o.window("^float-me$", { float = true })
o.window({ title = "^Picker$" }, { float = true })
o.window("^tile-me$", { opacity = "0.9" })
require("default.hypr.workspace-layouts")
local rule
for _, candidate in ipairs(state().rules) do
  if candidate.name == "omarchy-floating-open-1" then rule = candidate end
end
assert(rule.match.class == "negative:(?:^float-me$)", "the open rule does not pass over an app that floats on its own: " .. tostring(rule.match.class))
assert(rule.match.title == "negative:(?:^Picker$)", "the open rule does not pass over a window titled to float: " .. tostring(rule.match.title))
'; then
  fail "apps with float rules of their own are left to them on a floating workspace"
fi
pass "apps with float rules of their own are left to them on a floating workspace"

# Apps floated through a tag keep their floating too: one tagged into a tag a
# float rule matches is passed over, while a rule floating a tag together with
# a title passes over only that title, not everything with the tag.
printf 'o.workspace_mode({ workspace = "1", mode = "floating" })\n' >"$modes_dir/1.lua"
if ! run_lua '
o.window("^1password$", { tag = "+floating-window" })
o.window({ tag = "floating-window" }, { float = true })
o.window("^chromium$", { tag = "+chromium-based-browser" })
o.window({ tag = "chromium-based-browser", title = "^Meet - .+" }, { float = true })
require("default.hypr.workspace-layouts")
local rule
for _, candidate in ipairs(state().rules) do
  if candidate.name == "omarchy-floating-open-1" then rule = candidate end
end
assert(rule.match.class == "negative:(?:^1password$)", "the open rule does not pass over an app tagged to float: " .. tostring(rule.match.class))
assert(rule.match.title == "negative:(?:^Meet - .+)", "the open rule does not pass over just the title a tag rule floats: " .. tostring(rule.match.title))
'; then
  fail "apps floated through a tag are left to it on a floating workspace"
fi
pass "apps floated through a tag are left to it on a floating workspace"

# The user config loads saved workspace modes before its personal-rule tail.
# Refresh exclusions before the first window, without relying on window.open.
if ! run_lua '
require("default.hypr.workspace-layouts")
o.window("^late-class$", { float = true })
assert(latest_open_rule().match.class == "negative:(?:^late-class$)", "a late class float rule did not refresh the first-window exclusion")
o.window({ title = "^Late picker$" }, { float = true })
assert(latest_open_rule().match.title == "negative:(?:^Late picker$)", "a late title float rule did not refresh the first-window exclusion")
'; then
  fail "personal float rules registered after saved modes exclude the first window"
fi
pass "personal float rules registered after saved modes exclude the first window"

# Either half of a tag relationship can arrive after the workspace modes.
if ! run_lua '
o.window("^tagged-before$", { tag = "+late-float-tag" })
o.window({ tag = "early-float-tag" }, { float = true })
require("default.hypr.workspace-layouts")
o.window({ tag = "late-float-tag" }, { float = true })
assert(latest_open_rule().match.class == "negative:(?:^tagged-before$)", "a late tag float rule missed an earlier tagged app")
o.window({ title = "^Tagged later$" }, { tag = "+early-float-tag" })
assert(latest_open_rule().match.title == "negative:(?:^Tagged later$)", "a late tagging rule missed an earlier float tag")
'; then
  fail "late tag relationships refresh exclusions in either registration order"
fi
pass "late tag relationships refresh exclusions in either registration order"

# Two personal rules added in the tail must also work in either order.
if ! run_lua '
require("default.hypr.workspace-layouts")
o.window("^tag-first$", { tag = "+tag-first" })
o.window({ tag = "tag-first" }, { float = true })
assert(latest_open_rule().match.class == "negative:(?:^tag-first$)", "two late rules missed the tag-first app")
o.window({ tag = "float-first" }, { float = true })
o.window({ title = "^Float first$" }, { tag = "+float-first" })
assert(latest_open_rule().match.title == "negative:(?:^Float first$)", "two late rules missed the float-first title")
'; then
  fail "tag and float rules both registered late exclude their first window"
fi
pass "tag and float rules both registered late exclude their first window"

if ! run_lua '
require("default.hypr.workspace-layouts")
o.workspace_mode({ workspace = "3", mode = "floating" })
o.window("^late-on-either$", { float = true })
for index = 1, 2 do
  assert(latest_open_rule(index).match.class == "negative:(?:^late-on-either$)", "a late rule missed a floating workspace")
end
o.workspace_mode({ workspace = "1", mode = "dwindle" })
o.workspace_mode({ workspace = "3", mode = "dwindle" })
o.window({ title = "^After tiling$" }, { float = true })
for index = 1, 2 do
  assert(latest_open_rule(index).enabled == false, "a late personal rule re-enabled floating mode")
end
'; then
  fail "late rules refresh all floating workspaces without reviving disabled modes"
fi
pass "late rules refresh all floating workspaces without reviving disabled modes"

if ! run_lua '
require("default.hypr.workspace-layouts")
local before = #state().rules
o.window("^ordinary-rule$", { opacity = "0.9" })
assert(#state().rules == before + 1, "an unrelated personal rule rebuilt floating rules")
package.loaded["default.hypr.helpers"] = nil
require("default.hypr.helpers")
before = #state().rules
o.window("^fresh-config$", { float = true })
assert(#state().rules == before + 1, "reloading helpers retained the previous modes callback")
'; then
  fail "unrelated rules and fresh helpers leave generated rules alone"
fi
pass "unrelated rules and fresh helpers leave generated rules alone"

# A window moved to a special workspace, like the scratchpad, is left alone.
printf 'o.workspace_mode({ workspace = "1", mode = "floating" })\n' >"$modes_dir/1.lua"
if ! run_lua '
local moving = window("0x1", 1)
require("default.hypr.workspace-layouts")
local moved = state().subscriptions["window.move_to_workspace"][1]
assert(moving.floating, "the window was not floated to begin with")

moved(moving, { id = -98 })
assert(moving.floating and has_tag(moving, "omarchy-mode-floated"), "a window was tiled on its way to the scratchpad")

moved(moving, { id = 2 })
assert(not moving.floating, "a window carried to a tiled workspace kept floating")
'; then
  fail "the mode leaves windows on their way to a special workspace alone"
fi
pass "the mode leaves windows on their way to a special workspace alone"

# Titlebars: asked for only when installed, and themed once loaded.
if ! run_lua '
window("0x1", 1)
require("default.hypr.workspace-layouts")
assert(state().plugin_loads == 0, "titlebars were asked for without being installed")
'; then
  fail "a missing titlebar package leaves floating without titlebars"
fi

if ! run_lua '
window("0x1", 1)
require("default.hypr.workspace-layouts")
local s = state()
assert(s.plugin_loads == 1, "the titlebar plugin was not loaded with a workspace floating")
local bar = s.titlebar_config
assert(bar, "the titlebars were not configured once loaded")
assert(bar.bar_color == "rgb(223344)", "titlebars do not stand out from the window background: " .. tostring(bar.bar_color))
assert(bar.inactive_button_color == nil, "an unfocused titlebar button draws a face over the titlebar")
for _, button in ipairs(s.buttons) do
  assert(button.bg_color == "rgba(00000000)", "a titlebar button draws a face over the titlebar")
  assert(button.shape and button.icon, "a titlebar button is not drawn as a shape")
end
assert(bar.col.text == "rgb(ddeeff)", "titlebar text does not follow the theme foreground")
' TITLEBARS_INSTALLED=1 TITLEBARS_LOADED=1; then
  fail "titlebars load when a workspace floats and follow the theme"
fi
pass "titlebars load when a workspace floats and follow the theme"

# A theme.toml's titlebars and frame, as omarchy-theme-unpack writes them.
cat >"$state_home/omarchy/current/theme/hyprland.lua" <<'EOF'
if o.frames() then
  o.frame = { frame_image = "/knit.svg" }
end
o.titlebar = { bar_height = 20, bar_image = "/bar.svg" }
o.titlebar_buttons = { { action = "front", side = "left", image = "/front.svg" }, { action = "close" } }
EOF
themed='
window("0x1", 1, { at = { x = 20, y = 50 }, size = { x = 900, y = 600 } })
hl.config({ plugin = { hyprbars = { bar_image = "/mine.svg" } } })
require("default.hypr.workspace-layouts")
local s = state()
'
if ! run_lua "$themed"'
local bar = s.titlebar_config
assert(bar.bar_height == 20 and bar.bar_color, "the theme does not draw the titlebar")
assert(bar.bar_image == "/mine.svg", "the theme wins over the user")
assert(bar.frame_image == "/knit.svg", "the theme draws no frame")
assert(#s.buttons == 2 and s.buttons[1].align == "left" and s.buttons[1].image == "/front.svg", "the theme does not pick the buttons")
assert(s.buttons[1].action:find("alter_zorder") and s.buttons[2].action:find("window.close"), "a theme button does something else")
' TITLEBARS_INSTALLED=1 TITLEBARS_LOADED=1; then
  fail "a theme draws the titlebars and the frame"
fi
printf 'o.workspace_mode({ workspace = "1", mode = "floating" })\n' >"$modes_dir/1.lua"
mkdir -p "$state_home/omarchy/toggles/hypr"
touch "$state_home/omarchy/toggles/hypr/window-no-gaps.lua"
if ! run_lua "$themed"'
assert(not s.titlebar_config.frame_image, "a frame stays with gaps turned off")
local placed = hl.get_windows()[1].at.y
assert(placed == 50 + 10 + 20, "a saved floating workspace places windows below another titlebar: " .. tostring(placed))
' TITLEBARS_INSTALLED=1 TITLEBARS_LOADED=1; then
  fail "a frame goes with the gaps, and saved workspaces fit the theme's titlebar"
fi
rm "$state_home/omarchy/current/theme/hyprland.lua" "$state_home/omarchy/toggles/hypr/window-no-gaps.lua" "$modes_dir/1.lua"
pass "a theme draws the titlebars and the frame"

for tiny in "" 1; do
  if ! run_lua '
require("default.hypr.workspace-layouts")
local shapes = {}
for _, button in ipairs(state().buttons) do shapes[button.shape] = true end
assert(shapes.close and shapes.tile and shapes.maximize, "other titlebar buttons are missing")
assert((shapes.minimize == true) == not o.tiny(), "the minimize button is wrong for this session")
' TITLEBARS_INSTALLED=1 TITLEBARS_LOADED=1 OMARCHY_TINY="$tiny"; then
    fail "titlebars minimize, except in Tiny"
  fi
done
pass "titlebars minimize, except in Tiny"

# Every floating window gets a titlebar, so titlebars are on with no workspace
# floating, and keyed to a tag every window carries rather than the mode's. A
# workspace that starts floating with Super + L does not set them up again.
rm -f "$modes_dir"/*.lua
if ! run_lua '
window("0x1", 3)
require("default.hypr.workspace-layouts")
local s = state()
assert(s.plugin_loads == 1, "the titlebar plugin was not loaded with nothing floating")
assert(s.titlebar_config and s.titlebar_config.enabled, "titlebars were not turned on with nothing floating")
local tag = s.titlebar_config.workspace_tag
assert(tag ~= "omarchy-floating-workspace", "titlebars are limited to floating workspaces")
local tagged = false
for _, rule in ipairs(s.rules) do
  if rule.match.class == ".*" and rule.tag == "+" .. tag then
    tagged = true
  end
end
assert(tagged, "not every window carries the titlebar tag")
local buttons = #s.buttons
o.workspace_mode({ workspace = "3", mode = "floating" })
assert(state().plugin_loads == 1 and #state().buttons == buttons, "titlebars were set up again for a floating workspace")
' TITLEBARS_INSTALLED=1 TITLEBARS_LOADED=1; then
  fail "floating windows get titlebars on any workspace"
fi
pass "floating windows get titlebars on any workspace"

# A tiled window has no titlebar to float it again from, so the tile button
# says which key does, the first time only.
reset_logs
mkdir -p "$tmpdir/down"
printf '#!/bin/bash\nexit 1\n' >"$tmpdir/down/hyprctl"
chmod +x "$tmpdir/down/hyprctl"
run env PATH="$tmpdir/down:$stub_dir:$ROOT/bin:$PATH" omarchy-hyprland-window-tile 0xabc || true
[[ ! -s $fake/commands.log ]] ||
  fail "a tile that failed keeps the hint for one that works" "$(cat "$fake/commands.log")"
# A hint that was dropped (Tiny shows no notifications) waits for one shown.
run env NOTIFY_ID= omarchy-hyprland-window-tile 0xabc
run omarchy-hyprland-window-tile 0xabc
run omarchy-hyprland-window-tile 0xabc
[[ $(grep -cF 'dispatch hl.dsp.window.float({ action = "off", window = "address:0xabc" })' "$fake/hyprctl.log") == 3 ]] ||
  fail "the tile button tiles its window" "$(cat "$fake/hyprctl.log")"
[[ $(grep -c "omarchy-notification-send" "$fake/commands.log") == 2 ]] ||
  fail "the tile button's hint shows once, after one that was dropped" "$(cat "$fake/commands.log")"
pass "the tile button tiles its window and explains the way back once"
printf 'o.workspace_mode({ workspace = "1", mode = "floating" })\n' >"$modes_dir/1.lua"

# A theme whose raised surface is its background would hide the titlebar again,
# so it takes the selection color instead.
theme="$state_home/omarchy/current/theme/colors.toml"
cp "$theme" "$theme.saved"
sed -i 's/^lighter_background = .*/lighter_background = "#112233"/' "$theme"
if ! run_lua '
window("0x1", 1)
require("default.hypr.workspace-layouts")
local bar = state().titlebar_config
assert(bar and bar.bar_color == "rgb(334455)", "a flat theme does not fall back to its selection color: " .. tostring(bar and bar.bar_color))
' TITLEBARS_INSTALLED=1 TITLEBARS_LOADED=1; then
  fail "titlebars stand out on a theme whose raised surface is its background"
fi
mv "$theme.saved" "$theme"
pass "titlebars stand out on a theme whose raised surface is its background"

# omarchy-theme-set writes the current theme under ~/.local/state even when
# XDG_STATE_HOME points elsewhere, so that is where the titlebars find it.
other_state="$tmpdir/other-state"
mkdir -p "$other_state/omarchy/workspace-layouts"
cp "$modes_dir/1.lua" "$other_state/omarchy/workspace-layouts/"
if ! run_lua '
window("0x1", 1)
require("default.hypr.workspace-layouts")
local bar = state().titlebar_config
assert(bar and bar.bar_color == "rgb(223344)", "titlebars missed the theme with XDG_STATE_HOME elsewhere: " .. tostring(bar and bar.bar_color))
' TITLEBARS_INSTALLED=1 TITLEBARS_LOADED=1 XDG_STATE_HOME="$other_state"; then
  fail "titlebars follow the theme when XDG_STATE_HOME points elsewhere"
fi
pass "titlebars follow the theme when XDG_STATE_HOME points elsewhere"

run_node_test <<'JS'
const source = require('fs').readFileSync(path.join(root, 'shell/plugins/bar/widgets/Workspaces.qml'), 'utf8')

// Run the widget's own cache logic against a fake Hyprland and process.
function body(pattern) {
  const match = source.match(pattern)
  if (!match) fail('Workspaces.qml cache logic can be extracted', String(pattern))
  return match[1]
}
// QML resolves bare calls like readMode() on the widget, so it is passed in too.
const args = ['root', 'Hyprland', 'modeProc', 'Qt', 'readMode']
const fn = name => new Function(...args, body(new RegExp(`\\n  function ${name}\\(\\) \\{([\\s\\S]*?)\\n  \\}`)))
const streamFinished = new Function(...args, 'text', body(/onStreamFinished: \{([\s\S]*?)\n      \}/))
const exited = new Function(...args, body(/onExited: \{([\s\S]*?)\n    \}/))

const hyprland = {}
const proc = { running: false, command: null, runs: [] }
const deferred = []
const qt = { callLater: callback => deferred.push(callback) }
// Each bar follows the workspace its own monitor shows.
const widget = { monitor: { activeWorkspace: { id: 1 } }, activeMode: 'dwindle', modeStale: false, modeCache: {}, modeGeneration: 0, modeProcWorkspace: -1, modeProcGeneration: 0 }
for (const name of ['activeWorkspaceId', 'showActiveMode', 'readMode', 'refresh']) {
  const call = fn(name)
  widget[name] = () => call(widget, hyprland, proc, qt, widget.readMode)
}
const start = () => { if (proc.running) proc.runs.push(proc.command[1]) }
// Quickshell still reports the process running while it signals exit, so a
// retry has to be deferred until after the handler returns.
const finish = output => {
  streamFinished(widget, hyprland, proc, qt, widget.readMode, output)
  exited(widget, hyprland, proc, qt, widget.readMode)
  proc.running = false
  while (deferred.length) deferred.shift()()
}
const focus = id => { widget.monitor.activeWorkspace = { id }; widget.showActiveMode(); start() }

widget.refresh(); start()
finish('scrolling\n')
assertEqual(widget.activeMode, 'scrolling', 'the first read shows the focused layout')
focus(2); finish('floating\n')
focus(1)
assertEqual(widget.activeMode, 'scrolling', 'returning to a read workspace shows its cached layout')
assertDeepEqual(proc.runs, ['1', '2'], 'a cached workspace switch runs no script')

widget.refresh(); start()
assert(proc.running && proc.runs.length === 3, 'a refresh reads the focused layout again')
assertDeepEqual(widget.modeCache, {}, 'a refresh drops every cached layout')
widget.refresh()
assert(widget.modeStale, 'a refresh during a read marks it stale')
finish('dwindle\n')
assert(widget.modeCache[1] === undefined, 'a read that predates a refresh is not cached')
start()
assertDeepEqual(proc.runs, ['1', '2', '1', '1'], 'a stale read is retried once it exits')
finish('floating\n')
assertEqual(widget.activeMode, 'floating', 'the retried read shows the current layout')

widget.refresh(); start()
focus(2)
assert(widget.modeStale, 'switching to an uncached workspace during a read marks it pending')
finish('scrolling\n')
assertEqual(widget.modeCache[1], 'scrolling', 'the in-flight read still caches its own workspace')
assertEqual(widget.activeMode, 'floating', 'a read for a workspace no longer focused leaves the shown layout alone')
start()
assertEqual(proc.runs[proc.runs.length - 1], '2', 'the pending read follows the newly focused workspace')
finish('dwindle\n')
assertEqual(widget.activeMode, 'dwindle', 'the newly focused workspace shows its own layout')
JS

# --- Window snapping ----------------------------------------------------------

# A 2560x1440 monitor with a 30 px bar, Omarchy's gaps (10 out, 5 in), and the
# titlebars plugin's 30 px titlebar and 2 px border around every window.
snap_setup='
display = { name = "DP-1", x = 0, y = 0, width = 2560, height = 1440, scale = 1, transform = 0,
  reserved = { left = 0, top = 30, right = 0, bottom = 0 }, active_workspace = { id = 1 } }
displays = { display }
local settings = { ["general.gaps_out"] = { left = 10, top = 10, right = 10, bottom = 10 }, ["general.gaps_in"] = { left = 5 } }
local base_config = hl.get_config
hl.get_config = function(key) if settings[key] ~= nil then return settings[key] end return base_config(key) end
dispatched, minimum = {}, nil
local base_dispatch = hl.dispatch
hl.dispatch = function(action)
  table.insert(dispatched, action)
  if action.kind == "event" or action.kind == "focus" then return end
  if action.workspace then action.window.workspace = action.workspace return end
  base_dispatch(action)
end
hl.dsp.event = function(name) return { kind = "event", name = name } end
hl.dsp.focus = function(spec) spec.kind = "focus" return spec end
hl.dsp.exec_cmd = function(command) return { kind = "exec", command = command } end
hl.get_active_window = function() return focused end
-- Binds as Hyprland hands them out: one that was unbound answers nil.
binds = {}
hl.bind = function(keys, action, options)
  local bind = { keys = keys, action = action, description = options.description, enabled = true }
  function bind:remove()
    for index, held in ipairs(binds) do if held == self then table.remove(binds, index) end end
    self.enabled = nil
  end
  table.insert(binds, bind)
  return bind
end
hl.unbind = function(keys)
  for index = #binds, 1, -1 do if binds[index].keys == keys then binds[index]:remove() end end
end
function bound(keys)
  local found = {}
  for _, bind in ipairs(binds) do if bind.keys == keys then table.insert(found, bind) end end
  return found
end
-- The default bindings for windows, every dispatcher but focus standing in for itself.
function default_bindings()
  local dsp = hl.dsp
  local function stub() return setmetatable({}, { __index = function() return stub() end, __call = function() return {} end }) end
  hl.dsp = setmetatable({ focus = dsp.focus }, { __index = function() return stub() end })
  o.workspaces = stub()
  dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bindings/tiling.lua")
  hl.dsp = dsp
end
hl.get_monitors = function() return displays end
hl.get_monitor = function(name)
  for _, candidate in ipairs(displays) do if candidate.name == name then return candidate end end
end
hl.get_monitor_at = function(x, y)
  for _, candidate in ipairs(displays) do
    if x >= candidate.x and x < candidate.x + candidate.width and y >= candidate.y and y < candidate.y + candidate.height then return candidate end
  end
end
hl.get_workspace_windows = function(workspace)
  local found = {}
  for _, candidate in ipairs(hl.get_windows()) do
    if candidate.workspace and candidate.workspace.id == workspace.id then table.insert(found, candidate) end
  end
  return found
end
hl.plugin.hyprbars = {
  add_button = function() end,
  -- A closing window has lost its titlebar, as in Hyprland.
  extents = function(w) if w.closing then return { left = 0, top = 0, right = 0, bottom = 0 } end return { left = 2, top = 32, right = 2, bottom = 2 } end,
  limits = function() return minimum and { min = minimum } or {} end,
}
function snap_window(address, workspace)
  local created = window(address, workspace, { floating = true, at = { x = 500, y = 300 }, size = { x = 1100, y = 760 } })
  created.monitor, created.mapped, created.tags = display, true, { workspace == 1 and "omarchy-floating-workspace" or nil }
  return created
end
-- Super + each arrow in turn, on a window.
function press(target, ...)
  focused = target
  for _, arrow in ipairs({ ... }) do
    local held = bound("SUPER + " .. arrow)
    held[#held].action()
  end
  return target
end
function find(kind, geometry)
  for _, action in ipairs(dispatched) do
    if action.kind == kind and (not geometry or action.geometry == geometry) then return action end
  end
end
function previews()
  local found = {}
  for _, action in ipairs(dispatched) do if action.kind == "event" then table.insert(found, action.name) end end
  return found
end
function emit(event, ...)
  for _, callback in ipairs(state().subscriptions[event]) do callback(...) end
end
-- A whole drag: picked up at 1280,700 and let go at x,y.
function drag_to(target, x, y)
  emit("hyprbars.drag_start", target, 1280, 700, false, target.at.x, target.at.y)
  emit("hyprbars.drag_move", target, x, y, false)
  emit("hyprbars.drag_end", target, x, y, false)
end
-- A window the floating mode opened, and one closing.
function open_window(address, tags)
  local created = snap_window(address, 1)
  created.tags = tags or { "omarchy-floating-workspace", "omarchy-mode-opened*" }
  emit("window.open", created)
  return created
end
function close_window(target)
  target.closing = true
  emit("window.close", target)
  target.workspace, target.mapped = { id = 9 }, false
end
function has_restore_tag(target)
  for _, tag in ipairs(target.tags) do if tag:match("^snap%-restore:") then return tag end end
end
require("default.hypr.workspace-layouts")
require("default.hypr.window-snapping")
'
# Window Snapping turned on, the way its toggle does, over the default bindings.
snap_on="$snap_setup"'
default_bindings()
dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/toggles/window-snapping.lua")
'

rm -rf "$modes_dir"
mkdir -p "$modes_dir"
printf 'o.workspace_mode({ workspace = "1", mode = "floating" })\n' >"$modes_dir/1.lua"
printf 'o.workspace_mode({ workspace = "2", mode = "dwindle" })\n' >"$modes_dir/2.lua"

# Tiles that meet at the inner gap, where a drag snaps and an arrow takes a
# window, what opening and closing windows leave, and which monitor edges are
# shared.
if ! run_lua '
local G = require("default.hypr.window-snapping-geometry")
local area = { x = 0, y = 30, w = 2560, h = 1410 }
local gaps = { outer = { left = 10, top = 10, right = 10, bottom = 10 }, inner = 5 }
local left, right = G.tile_box(area, "left", gaps), G.tile_box(area, "right", gaps)
assert(left.x == 10 and left.y == 40 and left.w == 1265 and left.h == 1390, "the left half sits inside the outer gaps")
assert(right.x - (left.x + left.w) == 10, "two halves leave twice the inner gap between them")
local odd = G.tile_box({ x = 0, y = 26, w = 1366, h = 742 }, "top-left", gaps)
local next_to = G.tile_box({ x = 0, y = 26, w = 1366, h = 742 }, "top-right", gaps)
assert(next_to.x - (odd.x + odd.w) == 10, "quarters of an odd width still meet at the inner gap")
local whole = G.tile_box({ x = 0, y = 20.8, w = 1092.8, h = 593.6 }, "max", gaps)
assert(whole.x == 0 and whole.y == 21 and whole.w == 1093 and whole.h == 593, "a maximized window fills the usable area, in whole pixels")

-- 2560x1440 at scale 1.25 is 2048x1152, and stands 1152x2048 turned a quarter.
local turned = { x = 100, y = 0, width = 2560, height = 1440, scale = 1.25, transform = 1, reserved = { left = 0, top = 30, right = 0, bottom = 0 } }
local box, usable = G.box(turned), G.usable(turned)
assert(box.x == 100 and box.w == 1152 and box.h == 2048, "a scaled, turned monitor is measured as it is laid out")
assert(usable.y == 30 and usable.w == 1152 and usable.h == 2018, "the bar comes off the usable area")
turned.transform = 2
assert(G.box(turned).w == 2048, "a monitor turned upside down keeps its width")

-- The client area of the whole usable area, gaps and all: the screen below the bar.
local bounds = { x = 2, y = 62, w = 2556, h = 1376 }
local function same(a, b) return a and a.x == b.x and a.y == b.y and a.w == b.w and a.h == b.h end
assert(same(G.fit({ x = 12, y = 72, w = 1261, h = 1356 }, "left", {}, bounds), { x = 12, y = 72, w = 1261, h = 1356 }), "a window that takes the tile keeps it")
assert(same(G.fit({ x = 12, y = 72, w = 1261, h = 1356 }, "left", { min = { x = 1400 } }, bounds), { x = 12, y = 72, w = 1400, h = 1356 }), "a window too wide for the left half stays against the left edge")
assert(same(G.fit({ x = 1287, y = 72, w = 1261, h = 1356 }, "right", { min = { x = 1400 } }, bounds), { x = 1148, y = 72, w = 1400, h = 1356 }), "a window too wide for the right half stays against the right edge")
assert(same(G.fit({ x = 1287, y = 772, w = 1261, h = 656 }, "bottom-right", { min = { x = 1400, y = 700 } }, bounds), { x = 1148, y = 728, w = 1400, h = 700 }), "a window too large for a bottom quarter stays in that corner")
assert(same(G.fit({ x = 12, y = 72, w = 1261, h = 1356 }, "left", { max = { x = 900, y = 800 } }, bounds), { x = 12, y = 72, w = 900, h = 800 }), "a window that cannot grow to the tile stays in its corner")
assert(same(G.fit({ x = 12, y = 72, w = 1261, h = 1356 }, "left", { min = { x = 2550 } }, bounds), { x = 8, y = 72, w = 2550, h = 1356 }), "a window wider than a maximized one but not the screen did not give up just enough of the gap")
assert(same(G.fit({ x = 1287, y = 72, w = 1261, h = 1356 }, "right", { min = { x = 2550 } }, bounds), { x = 2, y = 72, w = 2550, h = 1356 }), "a window that wide on the right did not stay on the screen")
assert(same(G.fit({ x = 12, y = 72, w = 1261, h = 656 }, "top-left", { min = { y = 1370 } }, bounds), { x = 12, y = 68, w = 1261, h = 1370 }), "a window taller than a maximized one but not the screen did not give up just enough of the gap")
assert(same(G.fit({ x = 1287, y = 772, w = 1261, h = 656 }, "bottom-right", { min = { x = 1400.4, y = 700.2 } }, bounds), { x = 1147, y = 727, w = 1401, h = 701 }), "a fractional minimum did not round up to whole pixels")
assert(same(G.fit({ x = 1287, y = 772, w = 1261, h = 656 }, "bottom-right", { max = { x = 900.6, y = 600.6 } }, bounds), { x = 1648, y = 828, w = 900, h = 600 }), "a fractional maximum did not round down to whole pixels")
assert(G.fit({ x = 12, y = 72, w = 1261, h = 1356 }, "left", { min = { x = 2558 } }, bounds) == nil, "a window wider than the screen was fitted")
assert(G.fit({ x = 12, y = 72, w = 1261, h = 1356 }, "left", { min = { y = 1378 } }, bounds) == nil, "a window taller than the screen was fitted")
assert(G.zone({ x = 5, y = 700 }, area) == "left", "the side edge snaps to a half")
assert(G.zone({ x = 5, y = 60 }, area) == "top-left", "the top of a side edge snaps to a quarter")
assert(G.zone({ x = 2555, y = 1400 }, area) == "bottom-right", "the bottom of a side edge snaps to a quarter")
assert(G.zone({ x = 1280, y = 32 }, area) == "max", "the top edge maximizes")
assert(G.zone({ x = 1280, y = 700 }, area) == nil, "the middle does not snap")

local pair = { main = { x = 0, y = 0, w = 2560, h = 1440 }, side = { x = 2560, y = 0, w = 1920, h = 1080 } }
assert(G.shared_side("right", pair, "main", { x = 2559, y = 500 }), "an edge shared with another monitor is known")
assert(not G.shared_side("left", pair, "main", { x = 0, y = 500 }), "an outer edge is not shared")
-- A laptop (1280x720 logical) left of a 2560x1440 monitor shares only the top of the left edge of the larger one.
local desk = { big = { x = 1280, y = 0, w = 2560, h = 1440 }, laptop = { x = 0, y = 0, w = 1280, h = 720 } }
assert(G.shared_side("left", desk, "big", { x = 1285, y = 360 }), "the part of an edge across from a smaller monitor is shared")
assert(not G.shared_side("left", desk, "big", { x = 1285, y = 1000 }), "the part of an edge below a smaller monitor is not shared")
assert(G.shared_side("right", desk, "laptop", { x = 1279, y = 360 }), "the edge of a smaller monitor next to a larger one is shared")

local function keys(tile, ...)
  for _, direction in ipairs({ ... }) do tile = G.press(tile, direction) end
  return tile
end
assert(keys(nil, "left") == "left" and keys(nil, "left", "up") == "top-left", "an arrow is a half, and a second one across it a quarter")
assert(keys("left", "left") == "max" and keys("top-left", "up") == "max" and keys("top-left", "left") == "max", "towards an edge the window is against, an arrow maximizes")
assert(keys("left", "right") == "right" and keys("top-left", "right") == "top-right", "an arrow to the other side moves there, keeping top or bottom")
assert(keys("top-left", "down") == "left" and keys("bottom-right", "up") == "right", "an arrow back out of a quarter is its half again")
assert(keys("max", "right") == "right" and keys("max", "up") == nil and keys(nil, "down") == nil, "from maximized an arrow is that half, and there is no top or bottom half")
local extents = { left = 2, top = 32, right = 2, bottom = 2 }
assert(G.tile_of({ x = 12, y = 72, w = 1261, h = 656 }, extents, area, gaps) == "top-left", "a window is known by the tile it fills")
assert(G.tile_of({ x = 12, y = 72, w = 1261, h = 900 }, extents, area, gaps) == nil, "a window resized by hand fills no tile")
assert(G.tile_of({ x = 12, y = 42, w = 1261, h = 686 }, extents, area, gaps) == nil, "a window without a titlebar is not known by the tile of one with")
assert(G.tile_of({ x = 12, y = 42, w = 1261, h = 686 }, extents, area, gaps, 30) == "top-left", "a window with another titlebar is known within its height")

assert(G.free({ "left" }) == "right" and G.free({ "left", "top-right" }) == "bottom-right", "a new window takes the one tile left free")
assert(G.free({}) == nil and G.free({ "top-left" }) == nil and G.free({ "left", "left" }) == nil, "nothing snapped, no single tile free, or stacked windows leave a new one alone")
assert(G.full({ "left", "top-right", "bottom-right" }) and not G.full({ "left", "right", "top-left" }), "a layout is full with every quarter covered once")
local quarter, half = G.merge("bottom-right", { "left", "top-right" })
assert(quarter == "top-right" and half == "right", "a closed quarter goes to the window sharing its half")
assert(G.merge("right", { "left" }) == nil and G.merge("top-left", { "bottom-left", "bottom-left" }) == nil, "a closed half, or one with stacked windows, changes nothing")
assert(G.nearer({ x = 730, y = 300, w = 1100, h = 760 }, area) == "left" and G.nearer({ x = 838, y = 408, w = 1100, h = 760 }, area) == "left", "a window in the middle, or cascaded from it, goes to the left half")
assert(G.nearer({ x = 1400, y = 300, w = 1100, h = 760 }, area) == "right" and G.nearer({ x = 0, y = 300, w = 1100, h = 760 }, area) == "left", "a window goes to the half it is on")
local narrow = { x = 0, y = 0, w = 720, h = 1280 }
assert(G.nearer({ x = 238, y = 400, w = 460, h = 600 }, narrow) == "left" and G.nearer({ x = 400, y = 400, w = 300, h = 600 }, narrow) == "right", "on a narrow screen a window cascaded 108 px right of the middle still goes left, and one well to the right goes right")

local back = G.parse_tag(G.tag(1100, 760, 1261, 1356))
assert(back.w == 1100 and back.h == 760 and back.snapped_w == 1261 and back.snapped_h == 1356, "a restore tag reads back what it holds")
assert(not G.parse_tag("transparent-window") and not G.parse_tag("snap-restore:1100x760"), "another tag is no restore tag")
'; then
  fail "the snapping geometry: tiles that meet at the inner gap, arrow keys, arranging, drag zones and monitor edges"
fi
pass "the snapping geometry: tiles that meet at the inner gap, arrow keys, arranging, drag zones and monitor edges"

# Snapping follows no drag until its toggle turns it on, and none with a
# titlebars plugin too old to report drags and what it adds around a window.
if ! run_lua "$snap_setup"'
assert(not state().subscriptions["hyprbars.drag_move"], "drags are followed with window snapping off")
hl.plugin.hyprbars = { add_button = function() end }
dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/toggles/window-snapping.lua")
assert(not state().subscriptions["hyprbars.drag_move"], "drags are followed with a titlebars plugin that reports none")
'; then
  fail "snapping is off until its toggle turns it on, and with an older titlebars plugin"
fi
pass "snapping is off until its toggle turns it on, and with an older titlebars plugin"

# A drag to an edge shows the tile and snaps there on release, keeping the size
# to go back to; one let go elsewhere stays where it was dropped. A floating
# window snaps on a tiled workspace too; a tiled one, which Hyprland floats
# while it is dragged, never does.
if ! run_lua "$snap_on"'
local dragged = snap_window("0x1", 1)
emit("hyprbars.drag_start", dragged, 1280, 700, false, dragged.at.x, dragged.at.y)
emit("hyprbars.drag_move", dragged, 4, 700, false)
emit("hyprbars.drag_move", dragged, 3, 702, false)
local shown = previews()
assert(#shown == 1 and shown[1] == "snap-preview DP-1 10 40 1265 1390", "the left half is announced once: " .. table.concat(shown, ", "))
emit("hyprbars.drag_end", dragged, 3, 702, false)
assert(previews()[2] == "snap-preview none", "the outline is cleared at the drop")
assert(dragged.at.x == 12 and dragged.at.y == 72 and dragged.size.x == 1261 and dragged.size.y == 1356, "the window was not snapped to the left half, inside titlebar and border")
assert(has_restore_tag(dragged) == "snap-restore:1100x760/1261x1356", "the size to go back to was not kept")
for _, action in ipairs(dispatched) do assert(not action.workspace, "a window dropped on its own monitor changed workspace") end

-- Snapped again, to a quarter: it keeps the size from before the first snap.
drag_to(dragged, 4, 60)
assert(dragged.size.y == 656 and has_restore_tag(dragged) == "snap-restore:1100x760/1261x656", "a second snap lost the first size")
-- Resized by hand since: that size is the one to go back to.
dragged.size = { x = 900, y = 500 }
drag_to(dragged, 4, 700)
assert(has_restore_tag(dragged) == "snap-restore:900x500/1261x1356", "a window resized by hand went back to an older size")

dispatched = {}
drag_to(dragged, 1200, 700)
assert(#dispatched == 0, "a window let go in the middle was snapped")

local popped = snap_window("0x2", 2)
drag_to(popped, 2555, 700)
assert(popped.at.x == 1287 and popped.size.x == 1261, "a window floating on a tiled workspace did not snap")

dispatched = {}
local tiled = snap_window("0x3", 2)
emit("hyprbars.drag_start", tiled, 1280, 700, true, tiled.at.x, tiled.at.y)
emit("hyprbars.drag_move", tiled, 4, 700, true)
emit("hyprbars.drag_end", tiled, 4, 700, true)
assert(#dispatched == 0, "a tiled window was outlined or snapped")
'; then
  fail "a drag to an edge snaps a floating window there, and one let go elsewhere stays"
fi
pass "a drag to an edge snaps a floating window there, and one let go elsewhere stays"

# At a fractional scale the usable area is not whole pixels (1366 px at 1.25 is
# 1092.8): a window too wide for a half still lands, and is outlined, on whole
# pixels, against the screen edge with just enough of the gap given up.
if ! run_lua "$snap_on"'
display.width, display.height, display.scale = 1366, 768, 1.25
minimum = { x = 1080 }
local dragged = snap_window("0x1", 1)
emit("hyprbars.drag_start", dragged, 600, 300, false, dragged.at.x, dragged.at.y)
emit("hyprbars.drag_move", dragged, 3, 300, false)
local shown = previews()
assert(#shown == 1 and shown[1] == "snap-preview DP-1 9 40 1084 564", "the fitted window was not outlined on whole pixels: " .. table.concat(shown, ", "))
emit("hyprbars.drag_end", dragged, 3, 300, false)
assert(dragged.at.x == 11 and dragged.at.y == 72 and dragged.size.x == 1080 and dragged.size.y == 530, "the fitted window did not land on whole pixels: " .. dragged.at.x .. " " .. dragged.size.x)
'; then
  fail "at a fractional scale a fitted window lands and is outlined on whole pixels"
fi
pass "at a fractional scale a fitted window lands and is outlined on whole pixels"

# A drag to the top edge maximizes the window where its drag began, so it
# comes back there rather than against the top edge.
if ! run_lua "$snap_on"'
local dragged = snap_window("0x1", 1)
dragged.at = { x = 504, y = 302 } -- Hyprland has moved it by the first motion already
emit("hyprbars.drag_start", dragged, 1000, 320, false, 500, 300)
dragged.at = { x = 900, y = 40 } -- and moves it along with the pointer
emit("hyprbars.drag_move", dragged, 1400, 32, false)
assert(previews()[1] == "snap-preview DP-1 0 30 2560 1410", "the whole usable area is not outlined: " .. tostring(previews()[1]))
emit("hyprbars.drag_end", dragged, 1400, 32, false)
local maximize = find("fullscreen")
assert(maximize and maximize.mode == "maximized" and maximize.action == "set", "the top edge did not maximize")
assert(dragged.at.x == 500 and dragged.at.y == 300, "the window was not put back where its drag began: " .. dragged.at.x .. "," .. dragged.at.y)
'; then
  fail "the top edge maximizes, keeping where the drag began"
fi
pass "the top edge maximizes, keeping where the drag began"

# A drag that enters an edge where nothing is beside it, then slides along it to
# where another monitor is, still pauses there: a laptop (1280x720) to the left
# shares only the top of this monitor's left edge.
if ! run_lua "$snap_on"'
table.insert(displays, { name = "eDP-1", x = -1280, y = 0, width = 1280, height = 720, scale = 1, transform = 0,
  reserved = { left = 0, top = 30, right = 0, bottom = 0 }, active_workspace = { id = 3 } })
local queued = {}
hl.timer = function(callback) table.insert(queued, callback) end
local dragged = snap_window("0x1", 1)

emit("hyprbars.drag_start", dragged, 1280, 1000, false, dragged.at.x, dragged.at.y)
emit("hyprbars.drag_move", dragged, 4, 1000, false)
assert(previews()[1] == "snap-preview DP-1 10 40 1265 1390", "below the laptop the edge snaps at once")
emit("hyprbars.drag_move", dragged, 4, 500, false)
local shown = previews()
assert(#queued == 1 and shown[#shown] == "snap-preview none", "beside the laptop the outline waits for the pause: " .. table.concat(shown, ", "))
queued[1]()
shown = previews()
assert(shown[#shown] == "snap-preview DP-1 10 40 1265 1390", "rested beside the laptop, the edge did not snap")

-- Let go before the pause is over, the window stays where it was dropped.
emit("hyprbars.drag_move", dragged, 4, 1000, false)
emit("hyprbars.drag_move", dragged, 4, 500, false)
dispatched = {}
emit("hyprbars.drag_end", dragged, 4, 500, false)
queued[2]()
assert(#dispatched == 0, "let go beside the laptop before the pause, the window snapped or was outlined anyway")
'; then
  fail "sliding along an edge into the part another monitor shares still pauses"
fi
pass "sliding along an edge into the part another monitor shares still pauses"

# Dropped on another monitor's edge, a window joins the workspace shown there,
# a special one when that is in front, and takes that monitor's tile.
if ! run_lua "$snap_on"'
local side = { name = "HDMI-A-1", x = 2560, y = 0, width = 1920, height = 1080, scale = 1, transform = 0,
  reserved = { left = 0, top = 30, right = 0, bottom = 0 }, active_workspace = { id = 11 } }
table.insert(displays, side)
local dragged = snap_window("0x1", 1)
drag_to(dragged, 4475, 500)
assert(dragged.workspace == side.active_workspace, "the window stayed on the workspace it came from")
assert(dragged.at.x == 3527 and dragged.at.y == 72 and dragged.size.x == 941 and dragged.size.y == 996, "the window did not take the right half of the other monitor")

side.active_special_workspace = { id = -98, name = "special:scratchpad" }
local second = snap_window("0x2", 1)
drag_to(second, 4475, 500)
assert(second.workspace == side.active_special_workspace, "the window went under the special workspace shown there")
side.active_special_workspace = nil

-- Hyprland has carried the window over to the other monitor by the time it is
-- dropped on the top edge of that monitor: it maximizes there, and is not
-- first put back where the drag began on this one.
local carried = snap_window("0x3", 1)
emit("hyprbars.drag_start", carried, 1280, 700, false, carried.at.x, carried.at.y)
carried.monitor, carried.at = side, { x = 3200, y = 200 }
emit("hyprbars.drag_move", carried, 3520, 32, false)
dispatched = {}
emit("hyprbars.drag_end", carried, 3520, 32, false)
assert(carried.fullscreen == 1, "the window dropped on the top edge of the other monitor did not maximize")
assert(carried.monitor == side and carried.at.x == 3200 and carried.at.y == 200, "the window went back towards the monitor its drag began on before maximizing")

-- The same after a config reload in the middle of the drag: the plugin says
-- where it began, on the first monitor, and it still maximizes where it is.
local reloaded = snap_window("0x4", 1)
reloaded.monitor, reloaded.at = side, { x = 3200, y = 200 }
emit("hyprbars.drag_move", reloaded, 3520, 32, false, 400, 300)
dispatched = {}
emit("hyprbars.drag_end", reloaded, 3520, 32, false)
assert(reloaded.fullscreen == 1, "after a reload, the window dropped on the top edge of the other monitor did not maximize")
assert(reloaded.monitor == side and reloaded.at.x == 3200 and reloaded.at.y == 200, "after a reload, the window was put back on the monitor its drag began on before maximizing: " .. reloaded.at.x .. "," .. reloaded.at.y)
'; then
  fail "a drop on another monitor joins the workspace shown there"
fi
pass "a drop on another monitor joins the workspace shown there"

# A window wider than a half still snaps: against that side, at the smallest
# width its app takes, reaching past the middle, with the outline showing that,
# and the keys go on from there. One wider than the screen is left alone. So
# are a fullscreen or pinned window, a drop that Hyprland tiled, and a window
# that closed while it was dragged or just as it was dropped.
if ! run_lua "$snap_on"'
local wide = snap_window("0x1", 1)
minimum = { x = 1400, y = 300 }
drag_to(wide, 4, 700)
assert(wide.at.x == 12 and wide.at.y == 72 and wide.size.x == 1400 and wide.size.y == 1356, "a window wider than half the screen did not go against the left edge at its own width")
local shown = previews()
assert(shown[1] == "snap-preview DP-1 10 40 1404 1390", "the outline did not show where the wide window lands: " .. tostring(shown[1]))
assert(has_restore_tag(wide) == "snap-restore:1100x760/1400x1356", "the wide window lost the size to go back to")
drag_to(wide, 2556, 700)
assert(wide.at.x == 1148 and wide.size.x == 1400, "a window wider than half the screen did not go against the right edge")
press(wide, "UP")
assert(wide.at.x == 1148 and wide.at.y == 72 and wide.size.x == 1400 and wide.size.y == 656, "Up on a fitted half did not give the top quarter")
press(wide, "DOWN")
assert(wide.size.y == 1356 and wide.at.x == 1148, "Down out of a fitted quarter did not give the half back")
press(wide, "RIGHT")
assert(find("fullscreen"), "Right on a fitted right half did not maximize")
dispatched = {}
local huge = snap_window("0x2", 1)
minimum = { x = 3000, y = 300 }
drag_to(huge, 4, 700)
assert(not find("place") and huge.at.x == 500 and huge.at.y == 300 and huge.size.x == 1100 and huge.size.y == 760 and #previews() == 0, "a window wider than the screen was outlined or moved")
press(huge, "LEFT")
assert(not find("place") and huge.at.x == 500 and huge.at.y == 300 and huge.size.x == 1100 and huge.size.y == 760, "Left moved or resized a window wider than the screen")
minimum = nil
dispatched = {}

-- Fullscreen over a maximized size is 3 to Hyprland.
local full, pinned = snap_window("0x5", 1), snap_window("0x6", 1)
full.fullscreen, pinned.pinned = 3, true
drag_to(full, 4, 700)
drag_to(pinned, 4, 700)
assert(#dispatched == 0, "a fullscreen or pinned window was outlined or moved")

local landed = snap_window("0x2", 1)
emit("hyprbars.drag_start", landed, 1280, 700, false, landed.at.x, landed.at.y)
emit("hyprbars.drag_move", landed, 4, 700, false)
landed.floating = false
emit("hyprbars.drag_end", landed, 4, 700, false)
assert(not find("place"), "a window Hyprland tiled where it was dropped was snapped")

dispatched = {}
local closing = snap_window("0x3", 1)
emit("hyprbars.drag_start", closing, 1280, 700, false, closing.at.x, closing.at.y)
emit("hyprbars.drag_move", closing, 4, 700, false)
emit("hyprbars.drag_end", nil, 4, 700, false)
local shown = previews()
assert(shown[#shown] == "snap-preview none" and not find("place"), "a window closed in the middle of its drag left its outline, or was snapped")

-- Hyprland finishes the drop before the window is placed.
local queued = {}
hl.timer = function(callback) table.insert(queued, callback) end
local gone = snap_window("0x4", 1)
dispatched = {}
drag_to(gone, 4, 700)
assert(#queued == 1 and not find("place"), "the window was placed in the middle of the drop")
gone.mapped = false
queued[1]()
assert(not find("place"), "a window closed as it was dropped was snapped")
'; then
  fail "a window too wide for a half snaps against its side; one that can't fit, must not snap, or is gone is left alone"
fi
pass "a window too wide for a half snaps against its side; one that can't fit, must not snap, or is gone is left alone"

# A config reload forgets the drag in progress: its next motion picks it up.
if ! run_lua "$snap_on"'
local dragged = snap_window("0x1", 1)
emit("hyprbars.drag_move", dragged, 4, 700, false)
emit("hyprbars.drag_end", dragged, 4, 700, false)
assert(dragged.at.x == 12 and dragged.size.x == 1261, "a drag under way at a reload no longer snapped")
'; then
  fail "a drag goes on through a config reload"
fi
pass "a drag goes on through a config reload"

# Super + Arrow snaps a floating window on a floating workspace, from maximized
# too, and moves focus for any other: a tiled one, or one floated on a tiled
# workspace.
if ! run_lua "$snap_on"'
hl.timer = function() error("an arrow waited to place its window") end
local left = bound("SUPER + LEFT")[1]
assert(o.bind_expressions[left.action] == [[o.snap.key("left")]], "the keybindings menu cannot replay the bind")
local snapped = press(snap_window("0x1", 1), "LEFT")
assert(snapped.at.x == 12 and snapped.at.y == 72 and snapped.size.x == 1261 and snapped.size.y == 1356, "Left did not snap to the left half")
press(snapped, "UP")
assert(snapped.size.y == 656 and has_restore_tag(snapped) == "snap-restore:1100x760/1261x656", "Left then Up is the top-left quarter, keeping the first size")
press(snapped, "UP")
assert(snapped.fullscreen == 1, "Up on a top quarter did not maximize")
press(snapped, "RIGHT", "DOWN")
assert(snapped.fullscreen == 0 and snapped.at.x == 1287 and snapped.at.y == 772 and snapped.size.y == 656, "Right then Down on a maximized window did not end bottom-right")
assert(not find("focus"), "focus moved from a window that snapped")

minimum = { x = 1400, y = 300 }
local wide = snap_window("0x4", 1)
wide.fullscreen = 1
dispatched = {}
press(wide, "LEFT")
assert(wide.fullscreen == 0 and wide.at.x == 12 and wide.size.x == 1400 and not find("focus"), "Left on a maximized window too wide for a half did not put it against the left edge at its own width")
minimum = nil

-- An app that cannot be taller than 600: its left half and its top-left quarter
-- come out as the same box, and the arrows still go by the one it was put in.
local limits = hl.plugin.hyprbars.limits
hl.plugin.hyprbars.limits = function() return { max = { y = 600 } } end
local short = press(snap_window("0x6", 1), "LEFT", "UP")
assert(short.fullscreen == 0 and short.at.x == 12 and short.at.y == 72 and short.size.y == 600, "setup: Left then Up did not give the short window its corner")
press(short, "UP")
assert(short.fullscreen == 1, "Up on the top-left quarter of a window that fills it as it fills its half did not maximize")
press(short, "LEFT", "DOWN")
assert(short.fullscreen == 0 and short.at.y == 828 and short.size.y == 600, "Down after Left on the short window did not give the bottom-left quarter")
-- Moved and resized by hand, it is in no tile any more, whatever it was put in.
short.at, short.size = { x = 300, y = 300 }, { x = 800, y = 500 }
dispatched = {}
press(short, "UP")
assert(find("focus") and not find("place"), "Up on a window moved out of the tile it was put in did not just move focus")
hl.plugin.hyprbars.limits = limits

-- A window carried to the scratchpad from a floating workspace keeps the tag.
local scratch = snap_window("0x5", 1)
scratch.workspace = { id = -98, name = "special:scratchpad" }
for _, other in ipairs({ snap_window("0x2", 2), window("0x3", 1, { tags = { "omarchy-floating-workspace" } }), scratch }) do
  dispatched = {}
  press(other, "LEFT")
  local focus = find("focus")
  assert(focus and focus.direction == "l" and not find("place"), "Left did not just move focus from " .. other.address)
end
'; then
  fail "Super + Arrow snaps on a floating workspace and moves focus anywhere else"
fi
pass "Super + Arrow snaps on a floating workspace and moves focus anywhere else"

# There is no top or bottom half: Up and Down on a window that is on neither
# side, or maximized, move focus as they always did.
if ! run_lua "$snap_on"'
local free = snap_window("0x1", 1)
for arrow, direction in pairs({ UP = "u", DOWN = "d" }) do
  dispatched = {}
  press(free, arrow)
  local focus = find("focus")
  assert(focus and focus.direction == direction and #dispatched == 1, arrow .. " on a window on neither side did not just move focus")
end
free.fullscreen = 1
dispatched = {}
press(free, "DOWN")
assert(find("focus") and free.fullscreen == 1, "Down on a maximized window did not just move focus")
'; then
  fail "Up and Down move focus where they name no tile"
fi
pass "Up and Down move focus where they name no tile"

# Turned on, snapping takes the arrows that are still Omarchy's focus binds:
# one that bindings.lua rebound or unbound stays as the user has it, a bind
# added beside one stays too, and bindings.lua can put snapping on its own keys.
if ! run_lua "$snap_setup"'
default_bindings()
local focus_right = bound("SUPER + RIGHT")[1]
assert(#bound("SUPER + LEFT") == 1 and focus_right.description == "Focus on right window" and focus_right.action.direction == "r", "setup: the default arrows do not move focus")
-- As hypr/bindings.lua would, between the defaults and the toggles.
o.rebind("SUPER + UP", "Mine", "true")
hl.unbind("SUPER + DOWN")
o.bind("SUPER + LEFT", "Mine too", "true")
o.bind("SUPER + Y", "Snap left", o.snap.key("left"))
local own = press(snap_window("0x1", 1), "Y")
assert(own.at.x == 500 and find("focus").direction == "l", "with snapping off, a snap key did not move focus")

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/toggles/window-snapping.lua")
local right, up, left = bound("SUPER + RIGHT"), bound("SUPER + UP"), bound("SUPER + LEFT")
assert(#right == 1 and right[1].description == "Focus on right window, or snap right when floating", "the default Right bind was not taken over")
assert(#up == 1 and up[1].description == "Mine", "a rebound arrow was taken over")
assert(#bound("SUPER + DOWN") == 0, "an unbound arrow was bound again")
assert(#left == 2 and left[1].description == "Mine too" and left[2].description == "Focus on left window, or snap left when floating", "a bind added beside an arrow was lost")
press(own, "Y")
assert(own.at.x == 12 and own.size.x == 1261, "a snap key bound in bindings.lua did not snap")
'; then
  fail "snapping takes over only the arrows that are still the default binds"
fi
pass "snapping takes over only the arrows that are still the default binds"

# Without the default bindings no arrow is bound, and with a titlebars plugin
# too old for snapping the arrows stay the focus binds they were.
if ! run_lua "$snap_setup"'
dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/toggles/window-snapping.lua")
assert(#binds == 0, "omarchy_default_bindings = false still got " .. #binds .. " binds")

default_bindings()
hl.plugin.hyprbars = { add_button = function() end }
local before = #binds
dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/toggles/window-snapping.lua")
local left = bound("SUPER + LEFT")
assert(#binds == before and #left == 1 and left[1].description == "Focus on left window", "the arrows were taken over for a plugin that cannot snap")
'; then
  fail "no arrows are bound without the default bindings, or taken over without a plugin that snaps"
fi
pass "no arrows are bound without the default bindings, or taken over without a plugin that snaps"

# A window opening beside snapped ones takes the tile they leave free, keeping
# its own size for later, or shares the half used last; one that can't fit, a
# dialog, one gone again at once, and one opening onto stacked windows are left
# where they open.
if ! run_lua "$snap_on"'
local first = press(snap_window("0x1", 1), "LEFT")
local dialog = open_window("0x2", { "omarchy-floating-workspace" })
assert(dialog.at.x == 500 and not has_restore_tag(dialog), "a dialog was moved into the free half")
dialog.workspace = { id = 9 }
minimum = { x = 1400, y = 300 }
local wide = open_window("0x3")
assert(wide.at.x == 500 and wide.size.x == 1100, "a window too wide for the free half was moved")
wide.workspace, minimum = { id = 9 }, nil

-- Omarchy places a new window first: the tile follows once that is through.
local immediate, queued = hl.timer, {}
hl.timer = function(callback) table.insert(queued, callback) end
local brief = open_window("0x9")
assert(#queued == 1 and brief.at.x == 500, "a new window was moved before Omarchy placed it")
brief.mapped = false
queued[1]()
assert(brief.at.x == 500, "a window that closed as it opened was moved")
brief.workspace, hl.timer = { id = 9 }, immediate

local second = open_window("0x4")
assert(second.at.x == 1287 and second.at.y == 72 and second.size.x == 1261 and second.size.y == 1356, "the new window did not open in the right half")
assert(has_restore_tag(second) == "snap-restore:1100x760/1261x1356", "the new window lost its own size")

first.focus_history_id, second.focus_history_id = 2, 1
local third = open_window("0x5")
assert(second.at.y == 72 and second.size.y == 656, "the right half, used last, did not keep its top quarter")
assert(third.at.x == 1287 and third.at.y == 772 and third.size.y == 656, "the third window did not take the bottom-right quarter")
assert(first.size.y == 1356, "the left half was split instead")

for _, held in ipairs({ first, second, third }) do held.workspace = { id = 9 } end
local stacked = { press(snap_window("0x6", 1), "LEFT"), press(snap_window("0x7", 1), "LEFT") }
local another = open_window("0x8")
assert(another.at.x == 500 and stacked[1].size.y == 1356 and stacked[2].size.y == 1356, "two windows on the same half were rearranged")
'; then
  fail "a new window takes the tile left free, or shares the half used last"
fi
pass "a new window takes the tile left free, or shares the half used last"

# A window opening beside the only other one, which is not snapped, sends it to
# the half it is on and takes the other, each keeping its own size for later.
# Both stay as they are when either can't take a half, and when the other is
# pinned, tiled, maximized, floating on its own, or not the only one.
if ! run_lua "$snap_on"'
local function free_window(address, x)
  local created = snap_window(address, 1)
  created.tags, created.at.x = { "omarchy-floating-workspace", "omarchy-mode-floated" }, x or 500
  return created
end
local function untouched(target, x)
  return target.at.x == (x or 500) and target.at.y == 300 and target.size.x == 1100 and target.size.y == 760 and not has_restore_tag(target)
end
local function away(...)
  for _, held in ipairs({ ... }) do held.workspace = { id = 9 } end
end

local minimized = free_window("0x10")
minimized.workspace = { id = -98, name = "special:minimized" }
local first = free_window("0x1")
local second = open_window("0x2")
assert(first.at.x == 12 and first.at.y == 72 and first.size.x == 1261 and first.size.y == 1356, "the window already there did not take the left half")
assert(second.at.x == 1287 and second.at.y == 72 and second.size.x == 1261 and second.size.y == 1356, "the new window did not take the right half")
assert(has_restore_tag(first) == "snap-restore:1100x760/1261x1356" and has_restore_tag(second) == "snap-restore:1100x760/1261x1356", "a window lost its own size")
assert(untouched(minimized), "a minimized window was arranged")
away(first, second)

local right = free_window("0x3", 1400)
local beside = open_window("0x4")
assert(right.at.x == 1287 and right.size.x == 1261 and beside.at.x == 12 and beside.size.x == 1261, "a window on the right did not stay there, with the new one on the left")
away(right, beside)

-- Either of the two too wide for a half: neither moves.
local limits = hl.plugin.hyprbars.limits
for _, wide in ipairs({ "0x5", "0x6" }) do
  hl.plugin.hyprbars.limits = function(w) return w.address == wide and { min = { x = 1400, y = 300 } } or {} end
  local old, new = free_window("0x5"), open_window("0x6")
  assert(untouched(old) and untouched(new), "a half was given beside a window too wide for the other half")
  away(old, new)
end
hl.plugin.hyprbars.limits = limits

local one, two = free_window("0x7"), free_window("0x8", 900)
local third = open_window("0x9")
assert(untouched(one) and untouched(two, 900) and untouched(third), "two free windows were arranged")
away(two, third)

-- With `one` still there: a pinned window is on no workspace of its own.
local pinned = free_window("0xa", 900)
pinned.pinned = true
local joined = open_window("0xb")
assert(untouched(pinned, 900) and one.at.x == 12 and joined.at.x == 1287, "a pinned window kept the other two from their halves")
away(one, joined)
local alone = open_window("0xc")
assert(untouched(pinned, 900) and untouched(alone), "a pinned window was arranged")
away(pinned, alone)

for name, change in pairs({
  ["a window floating on its own"] = function(w) w.tags = { "omarchy-floating-workspace" } end,
  ["a tiled window"] = function(w) w.floating = false end,
  ["a maximized window"] = function(w) w.fullscreen = 1 end,
  ["a fullscreen window"] = function(w) w.fullscreen = 2 end,
}) do
  local other = free_window("0xd")
  change(other)
  local new = open_window("0xe")
  assert(other.at.x == 500 and other.size.x == 1100 and not has_restore_tag(other) and untouched(new), name .. " was arranged")
  away(other, new)
end
'; then
  fail "a new window and the one free window beside it take a half each"
fi
pass "a new window and the one free window beside it take a half each"

# Closing a window on a quarter gives its space back to the window sharing its
# half, also when only one of the two has a titlebar (a browser draws its own
# frame); closing a half leaves the other half as it is.
if ! run_lua "$snap_on"'
local base_config = hl.get_config
hl.get_config = function(key) if key == "plugin.hyprbars.bar_height" then return 30 end return base_config(key) end
local around = hl.plugin.hyprbars.extents
hl.plugin.hyprbars.extents = function(w)
  if w.class == "chromium" and not w.closing then return { left = 2, top = 2, right = 2, bottom = 2 } end
  return around(w)
end
local left, top, bottom, browser = snap_window("0x1", 1), snap_window("0x2", 1), snap_window("0x3", 1), snap_window("0x4", 1)
browser.class = "chromium"
press(left, "LEFT")
press(top, "RIGHT", "UP")
press(bottom, "RIGHT", "DOWN")
close_window(bottom)
assert(top.at.x == 1287 and top.at.y == 72 and top.size.y == 1356, "the top-right window did not grow back into the right half")
assert(has_restore_tag(top) == "snap-restore:1100x760/1261x1356", "the window that grew back lost its own size")
assert(left.at.x == 12 and left.size.y == 1356, "the left half moved")

press(top, "UP")
press(browser, "RIGHT", "DOWN")
assert(browser.at.y == 742 and browser.size.y == 686, "setup: the browser is not the bottom-right quarter")
close_window(top)
assert(browser.at.y == 42 and browser.size.y == 1386, "closing a window with a titlebar did not give its quarter to a browser without one")
press(browser, "DOWN")
local term = press(snap_window("0x5", 1), "RIGHT", "UP")
close_window(browser)
assert(term.at.y == 72 and term.size.y == 1356, "closing a browser without a titlebar did not give its quarter back")

close_window(term)
assert(left.at.x == 12 and left.size.x == 1261 and left.fullscreen == 0, "closing a half changed the other one")

-- Dragged to quarters on a tiling workspace, windows stay as they were put.
local upper, lower = snap_window("0x7", 2), snap_window("0x8", 2)
drag_to(upper, 2555, 60)
drag_to(lower, 2555, 1400)
assert(upper.size.y == 656 and lower.at.y == 772, "setup: the windows are not on the right quarters")
close_window(lower)
assert(upper.size.y == 656, "a window on a tiling workspace was arranged")

-- A window Hyprland has taken off its workspace already.
local orphan = press(snap_window("0x6", 1), "RIGHT", "UP")
orphan.workspace = nil
emit("window.close", orphan)

-- Two quarters minimized to the dock keep the floating workspace tag, and
-- quitting one from there leaves the other its size.
local upper2, lower2 = press(snap_window("0x9", 1), "RIGHT", "UP"), press(snap_window("0xa", 1), "RIGHT", "DOWN")
upper2.workspace = { id = -98, name = "special:minimized" }
lower2.workspace = { id = -98, name = "special:minimized" }
close_window(lower2)
assert(upper2.size.y == 656, "closing a minimized quarter resized another minimized window")
'; then
  fail "closing a quarter gives its space back to the window sharing its half"
fi
pass "closing a quarter gives its space back to the window sharing its half"

# A drag picked up after a reload maximizes where it began, as the plugin
# tells every motion; without that, where the window was at the reload.
if ! run_lua "$snap_on"'
local dragged = snap_window("0x1", 1)
dragged.at = { x = 900, y = 40 }
emit("hyprbars.drag_move", dragged, 1400, 32, false, -300, 300)
emit("hyprbars.drag_end", dragged, 1400, 32, false)
assert(find("fullscreen"), "the top edge did not maximize after a reload")
assert(dragged.at.x == -300 and dragged.at.y == 300, "a drag picked up after a reload lost where it began: " .. dragged.at.x .. "," .. dragged.at.y)
dispatched = {}
local older = snap_window("0x2", 1)
older.at = { x = 900, y = 40 }
emit("hyprbars.drag_move", older, 1400, 32, false)
emit("hyprbars.drag_end", older, 1400, 32, false)
assert(find("fullscreen") and older.at.x == 900 and older.at.y == 40, "without a start the window was not kept where it was at the reload")
'; then
  fail "a drag picked up after a reload keeps where it began"
fi
pass "a drag picked up after a reload keeps where it began"

# The outline reads only an exact, bounded snap-preview message: any client on
# Hyprland's socket can send a custom event.
ROOT="$ROOT" run_node_test <<'JS'
const preview = requireFromRoot('shell/plugins/snap-preview/SnapPreviewModel.js')

assertDeepEqual(preview.parse('snap-preview DP-1 10 40 1265 1390'), { monitor: 'DP-1', x: 10, y: 40, w: 1265, h: 1390 }, 'the outline reads a drop target')
assertEqual(preview.parse('snap-preview none'), null, 'none clears the outline')
assertEqual(preview.parse('something else'), undefined, 'another custom event leaves the outline alone')
for (const bad of ['snap-preview DP-1 1 2 3', 'snap-preview DP-1 1 2 0 5', 'snap-preview DP-1 1 2 9999999 5', 'snap-preview <b>x</b> 1 2 3 4', 'snap-preview DP-1 1.5 2 3 4'])
  assertEqual(preview.parse(bad), null, `a malformed message clears the outline: ${bad}`)
JS
