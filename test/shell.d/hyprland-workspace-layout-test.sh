#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

stub_dir="$tmpdir/bin"
home_dir="$tmpdir/home"
log_file="$tmpdir/hyprctl.log"
mkdir -p "$stub_dir" "$home_dir"

cat >"$stub_dir/hyprctl" <<'EOF'
#!/bin/bash

if [[ $1 == "activeworkspace" && -n $HYPRCTL_BROKEN ]]; then
  printf '{}\n'
elif [[ $1 == "activeworkspace" ]]; then
  jq -nc --argjson id "${HYPRCTL_WS_ID:-3}" --arg name "${HYPRCTL_WS_NAME:-}" \
    --arg mode "${HYPRCTL_TILED_LAYOUT:-dwindle}" '{id:$id,name:$name,tiledLayout:$mode}'
elif [[ $1 == "workspaces" ]]; then
  jq -nc --arg name "${HYPRCTL_WS_NAME:-}" --arg mode "${HYPRCTL_APPLIED_LAYOUT:-}" \
    '[{name:"different workspace",tiledLayout:"dwindle"},{name:$name,tiledLayout:$mode}]'
else
  printf '%s\n' "$*" >>"$HYPRCTL_LOG"

  if [[ $1 == "eval" && -n $HYPRCTL_EVAL_FAILS ]]; then
    exit 7
  fi
fi
EOF
chmod +x "$stub_dir/hyprctl"

cat >"$stub_dir/omarchy-notification-send" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$NOTIFICATION_LOG"
[[ " $* " == *" -p "* ]] && echo 42
exit 0
EOF
chmod +x "$stub_dir/omarchy-notification-send"

# The toggle asks the bar to show the new layout; never reach a live shell.
cat >"$stub_dir/omarchy-shell" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$NOTIFICATION_LOG"
EOF
chmod +x "$stub_dir/omarchy-shell"

layout_file="$home_dir/.local/state/omarchy/workspace-layouts/3.lua"
notification_log="$tmpdir/notifications.log"

# XDG_STATE_HOME is named explicitly rather than left to be inherited: a machine
# that sets it would otherwise have its real saved layouts written over by these
# runs. It is the value the command would derive from this HOME anyway, and a
# case that needs another one passes its own, which env applies last.
toggle() {
  env HOME="$home_dir" XDG_STATE_HOME="$home_dir/.local/state" \
    HYPRCTL_LOG="$log_file" NOTIFICATION_LOG="$notification_log" \
    PATH="$stub_dir:$ROOT/bin:$PATH" "$@" "$ROOT/bin/omarchy-hyprland-workspace-layout-toggle"
}

toggle_back() {
  env HOME="$home_dir" XDG_STATE_HOME="$home_dir/.local/state" \
    HYPRCTL_LOG="$log_file" NOTIFICATION_LOG="$notification_log" \
    PATH="$stub_dir:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-hyprland-workspace-layout-toggle" "$@"
}

saved_mode() {
  sed -n 's/.*mode = "\([a-z]*\)".*/\1/p' "$layout_file" 2>/dev/null
}

applied() {
  grep -Fx "eval o.workspace_mode({ workspace = \"3\", mode = \"$1\" })" "$log_file" >/dev/null
}

# Nothing saved yet, so the cycle starts from the layout Hyprland reports.
: >"$notification_log"
toggle
[[ -f $layout_file ]] || fail "workspace layout toggle saves the selected mode"
[[ $(saved_mode) == "floating" ]] || fail "dwindle cycles to floating" "saved: $(cat "$layout_file")"
applied floating || fail "floating is applied immediately" "$(cat "$log_file")"
grep -q "set to floating" "$notification_log" ||
  fail "the new mode is announced" "$(cat "$notification_log")"
grep -qx -- "-q omarchy.workspaces refresh" "$notification_log" ||
  fail "the bar is asked to show the new layout" "$(cat "$notification_log")"
grep -qx -- "-q omarchy.dock refresh" "$notification_log" ||
  fail "the dock is asked to follow the new layout" "$(cat "$notification_log")"
if grep -q "could not be saved" "$notification_log"; then
  fail "a saved mode is announced as saved" "$(cat "$notification_log")"
fi
pass "dwindle cycles to floating"

# The saved file is what carries the mode from here: floating is not a tiled
# layout, so Hyprland could never report it back. It still reports a tiled
# layout underneath a floating workspace, so a toggle that trusted the
# compositor here would cycle to floating again and never reach scrolling.
toggle
[[ $(saved_mode) == "scrolling" ]] || fail "floating cycles to scrolling" "saved: $(cat "$layout_file")"
applied scrolling || fail "scrolling is applied immediately" "$(cat "$log_file")"
pass "floating cycles to scrolling"

# The apply matters as much as the file: without it the saved mode says dwindle
# while the screen stays scrolling.
toggle
[[ ! -e $layout_file ]] || fail "scrolling cycles back to dwindle, the default, which the workspace follows again" "saved: $(cat "$layout_file")"
applied dwindle || fail "dwindle is applied immediately" "$(cat "$log_file")"
pass "scrolling cycles back to dwindle"

# Super + Alt + L walks the same cycle the other way.
toggle_back back
[[ $(saved_mode) == "scrolling" ]] || fail "back from dwindle is scrolling" "saved: $(cat "$layout_file")"
toggle_back back
[[ $(saved_mode) == "floating" ]] || fail "back from scrolling is floating" "saved: $(cat "$layout_file")"
toggle_back back
[[ ! -e $layout_file ]] || fail "back from floating is dwindle, the default" "saved: $(cat "$layout_file")"
if toggle_back sideways 2>/dev/null; then
  fail "an unknown direction is refused"
fi
[[ ! -e $layout_file ]] || fail "a refused direction changes nothing" "saved: $(cat "$layout_file")"
pass "the layout cycles backwards too"

# A named layout is gone to directly, as the dock's Layout menu asks, and one
# the workspace already has applies nothing.
toggle_back floating
[[ $(saved_mode) == "floating" ]] || fail "a named layout is set directly" "saved: $(cat "$layout_file")"
: >"$log_file"
toggle_back floating
if grep -q "eval o.workspace_mode" "$log_file"; then
  fail "the layout a workspace already has is not applied again" "$(cat "$log_file")"
fi
toggle_back dwindle
[[ ! -e $layout_file ]] || fail "a named layout that is the default is followed, not saved" "saved: $(cat "$layout_file")"
pass "a named layout is set directly"

# Cycling onto the default forgets the workspace's own layout, so it follows a
# later change of the default too; any other layout is saved as its own.
printf 'o.workspace_mode({ default = "floating" })\n' >"${layout_file%/*}/default.lua"
printf 'o.workspace_mode({ workspace = "3", mode = "dwindle" })\n' >"$layout_file"
: >"$log_file"
toggle
[[ ! -e $layout_file ]] || fail "cycling onto the default forgets the workspace's own layout" "saved: $(cat "$layout_file")"
applied floating || fail "the default layout is still applied at once" "$(cat "$log_file")"
toggle
[[ $(saved_mode) == "scrolling" ]] || fail "cycling on from the default saves the next layout" "saved: $(cat "$layout_file" 2>&1)"
rm -f "${layout_file%/*}/default.lua"
pass "a workspace cycled onto the default follows it again"

# Files written before floating existed name a layout rather than a mode.
: >"$log_file"
printf 'hl.workspace_rule({ workspace = "3", layout = "scrolling" })\n' >"$layout_file"
toggle HYPRCTL_TILED_LAYOUT=scrolling
[[ ! -e $layout_file ]] ||
  fail "a saved layout from before floating cycles on from the layout it named" "saved: $(cat "$layout_file")"
applied dwindle || fail "the mode after a legacy layout is applied" "$(cat "$log_file")"
pass "a saved layout from before floating cycles on from the layout it named"

# A mode that did not apply must not be restored at the next login, and must not
# be announced as though it had been.
printf 'o.workspace_mode({ workspace = "3", mode = "scrolling" })\n' >"$layout_file"
: >"$notification_log"
toggle HYPRCTL_EVAL_FAILS=1
[[ $(saved_mode) == "scrolling" ]] ||
  fail "a mode that failed to apply is not saved" "saved: $(cat "$layout_file")"
grep -q "needs a Hyprland reload" "$notification_log" ||
  fail "a mode that failed to apply says so" "$(cat "$notification_log")"
if grep -q "set to" "$notification_log"; then
  fail "a mode that failed to apply is announced as set" "$(cat "$notification_log")"
fi
pass "a mode that failed to apply is neither saved nor announced as set"

# The mode is on screen but nothing will bring it back, and the next press reads
# the mode from the file that was not written, so it cannot count as set. A
# regular file where the state directory belongs fails mkdir for any user,
# including root.
blocked="$tmpdir/blocked"
printf 'not a directory\n' >"$blocked"
: >"$log_file"
: >"$notification_log"
toggle XDG_STATE_HOME="$blocked" 2>/dev/null
applied floating || fail "the mode is still applied when it cannot be saved" "$(cat "$log_file")"
grep -q "could not be saved" "$notification_log" ||
  fail "a mode that could not be saved says so" "$(cat "$notification_log")"
pass "a mode that applied but could not be saved says so"

# A named workspace reports a negative id, and Hyprland reads a leading "-" as a
# selector relative to the current workspace: acting on one reconfigures
# workspace 1 rather than the workspace the user is looking at.
: >"$log_file"
if toggle HYPRCTL_WS_ID=-1337 2>/dev/null; then
  fail "workspace layout toggle exits nonzero on a named workspace"
fi
if grep -q "workspace_mode" "$log_file"; then
  fail "workspace layout toggle applies nothing for a named workspace" "$(cat "$log_file")"
fi
if [[ -f $home_dir/.local/state/omarchy/workspace-layouts/-1337.lua ]]; then
  fail "workspace layout toggle does not persist a mode for a named workspace"
fi
pass "workspace layout toggle leaves a named workspace alone"

if toggle HYPRCTL_BROKEN=1 2>/dev/null; then
  fail "workspace layout toggle exits nonzero without a workspace id"
fi
if [[ -f $home_dir/.local/state/omarchy/workspace-layouts/null.lua ]]; then
  fail "workspace layout toggle does not persist a mode without a workspace id"
fi
pass "workspace layout toggle ignores broken hyprctl output"

# A state home somewhere else has to work end to end: the shell writes there and
# Hyprland loads from there. Saving to one place and restoring from another is a
# mode that silently never comes back. Two presses, past floating and on to
# scrolling: a tiled layout the probe below reads back as a workspace rule.
state_home="$tmpdir/state"
toggle XDG_STATE_HOME="$state_home"
toggle XDG_STATE_HOME="$state_home"
[[ -f $state_home/omarchy/workspace-layouts/3.lua ]] ||
  fail "workspace layout toggle honours XDG_STATE_HOME"

# A decoy of the same name under the home directory, saying something else. The
# loader lists the custom state home but loads by module name, so without the
# search path it finds this one and the mode restored is the wrong one.
printf 'hl.workspace_rule({ workspace = "3", layout = "dwindle" })\n' >"$layout_file"

xdg_probe="$tmpdir/xdg-probe.lua"
cat >"$xdg_probe" <<'LUA'
local applied = {}

hl = {
  workspace_rule = function(rule)
    table.insert(applied, rule)
  end,
  get_workspace_windows = function()
    return {}
  end,
  get_windows = function()
    return {}
  end,
  dispatch = function() end,
  dsp = { window = { float = function(spec) return spec end, tag = function(spec) return spec end } },
  on = function() end,
  get_active_workspace = function() return { id = 3 } end,
  get_config = function() end,
  config = function() end,
  plugin = { load = function() end },
}

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
require("default.hypr.helpers")
require("default.hypr.workspace-layouts")

assert(#applied == 1, "a mode saved under XDG_STATE_HOME was not restored")
assert(applied[1].workspace == "3", "the restored mode named the wrong workspace")
assert(applied[1].layout == "scrolling", "the restored mode was not the one saved")
LUA

if ! HOME="$home_dir" XDG_STATE_HOME="$state_home" OMARCHY_PATH="$ROOT" lua "$xdg_probe"; then
  fail "a mode saved under XDG_STATE_HOME is restored from there"
fi
pass "workspace layout toggle saves and restores through XDG_STATE_HOME"

printf 'o.workspace_mode({ workspace = "3", mode = "floating" })\n' >"$layout_file"

lua_script="$tmpdir/workspace-modes.lua"

cat >"$lua_script" <<'LUA'
local workspace_rules = {}
local subscriptions = {}
local queried = {}
local all = {}
local placed = {}
local config = { ["general.resize_on_border"] = false, ["decoration.shadow.enabled"] = true }

local function window(address, options)
  options = options or {}

  local created = {
    address = address,
    floating = options.floating or false,
    pinned = options.pinned or false,
    group = options.group,
    tags = {},
    at = { x = 0, y = 0 },
    size = { x = 1280, y = 720 },
    workspace = { id = options.workspace or 3 },
  }

  table.insert(all, created)

  return created
end

local function has_tag(target, tag)
  for _, held in ipairs(target.tags) do
    if held == tag then
      return true
    end
  end

  return false
end

-- Two plain windows, one already floating on its own account, and a group whose
-- members float together the way Hyprland floats a group target.
local tiled = window("0xA")
local already = window("0xB", { floating = true })
local grouped = window("0xC", { group = "g" })
local partner = window("0xD", { group = "g" })
local pinned = window("0x12")

hl = {
  workspace_rule = function(rule)
    table.insert(workspace_rules, rule)
  end,
  get_workspace_windows = function(selector)
    table.insert(queried, tostring(selector))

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
      if filter and filter.tag and has_tag(candidate, filter.tag) then
        table.insert(found, candidate)
      end
    end

    return found
  end,
  dispatch = function(action)
    local target = action.window

    if action.kind == "place" then
      table.insert(placed, target)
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
      -- Floating a grouped window takes the rest of its group with it.
      for _, candidate in ipairs(all) do
        if candidate == target or (target.group and candidate.group == target.group) then
          candidate.floating = action.action == "on"
        end
      end
    end
  end,
  dsp = {
    window = {
      float = function(spec) return spec end,
      tag = function(spec) return spec end,
      resize = function(spec) spec.kind = "place" return spec end,
      center = function(spec) spec.kind = "place" return spec end,
      move = function(spec) spec.kind = "place" return spec end,
    },
  },
  on = function(event, callback)
    subscriptions[event] = subscriptions[event] or {}
    table.insert(subscriptions[event], callback)
  end,
  -- The move handler waits for the move to land; here it lands at once.
  timer = function(callback) callback() end,
  get_active_workspace = function() return { id = 3 } end,
  get_config = function(key) return config[key] end,
  config = function(values)
    for section, options in pairs(values) do
      for key, value in pairs(options) do
        config[section .. "." .. key] = value
      end
    end
  end,
  window_rule = function() end,
  plugin = { load = function() end },
}

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
require("default.hypr.helpers")
require("default.hypr.workspace-layouts")

local CLAIMED = "omarchy-mode-floated"

-- Floating is not a layout, so the saved file must not have asked Hyprland for
-- one by that name: Hyprland takes an unknown layout in silence and falls back
-- to dwindle.
assert(#workspace_rules == 0, "floating asked Hyprland for a layout")

-- The windows of the workspace the file named, not of some other one.
assert(#queried == 1 and queried[1] == "3", "the wrong workspace was queried: " .. table.concat(queried, ","))

assert(tiled.floating == true, "the tiled window was not floated")
assert(has_tag(tiled, CLAIMED), "the window the mode floated was not claimed")
assert(already.floating == true, "the already floating window changed")
assert(not has_tag(already, CLAIMED), "a window floating on its own account was claimed")

-- Every member of a group is claimed. Floating one floats them all, so claiming
-- as it goes would find the rest already floating and leave them unclaimed.
assert(grouped.floating == true and partner.floating == true, "the group was not floated")
assert(has_tag(grouped, CLAIMED) and has_tag(partner, CLAIMED), "a group member went unclaimed")

-- One handler each: subscribing on every call would float a window as many
-- times as the mode has ever been set.
assert(#subscriptions["window.open"] == 1, "window.open subscribed more than once")
assert(#subscriptions["window.move_to_workspace"] == 1, "moves subscribed more than once")

local opened = subscriptions["window.open"][1]
local moved = subscriptions["window.move_to_workspace"][1]

-- A window opening on a floating workspace floats; one that arrives floating
-- already is left alone, so the mode never claims it.
local fresh = window("0xE")
opened(fresh)
assert(fresh.floating == true, "a window opened on a floating workspace stayed tiled")
assert(has_tag(fresh, CLAIMED), "a window opened into the mode was not claimed")

local own_rule = window("0xF", { floating = true })
opened(own_rule)
assert(not has_tag(own_rule, CLAIMED), "a window with its own float rule was claimed")

-- A window carried onto a floating workspace never had that workspace's mode
-- applied to it.
local carried = window("0x10", { workspace = 4 })
moved(carried, { id = 3 })
assert(carried.floating == true, "a window carried onto a floating workspace stayed tiled")

-- Carried on to a tiled workspace, the mode gives back what it took.
carried.workspace.id = 5
moved(carried, { id = 5 })
assert(carried.floating == false, "a window the mode floated stayed floating on a tiled workspace")
assert(not has_tag(carried, CLAIMED), "a window the mode gave back is still claimed")

-- A window floating on its own account keeps floating wherever it goes.
moved(own_rule, { id = 5 })
assert(own_rule.floating == true, "a window floating on its own account was tiled by a move")

-- Carried between two floating workspaces it stays claimed, so the workspace it
-- ends on can still give it back.
o.workspace_mode({ workspace = "6", mode = "floating" })
tiled.workspace.id = 6
moved(tiled, { id = 6 })
assert(tiled.floating == true, "a window moved between floating workspaces was tiled")
assert(has_tag(tiled, CLAIMED), "a window moved between floating workspaces lost its claim")

o.workspace_mode({ workspace = "6", mode = "dwindle" })
assert(tiled.floating == false, "the workspace a claimed window moved to could not give it back")

-- A pinned window was put above everything on purpose, and tiling it would unpin
-- it too, so the mode leaves it where the user put it.
assert(has_tag(pinned, CLAIMED), "the window to be pinned was never claimed")
pinned.pinned = true

-- Ending the mode tiles what the mode claimed, and only that.
o.workspace_mode({ workspace = "3", mode = "dwindle" })
assert(#workspace_rules == 2, "leaving floating did not set a layout")
assert(workspace_rules[2].layout == "dwindle")
assert(workspace_rules[2].workspace == "3", "the layout was applied to the wrong workspace")
assert(grouped.floating == false, "the window the mode floated was left floating")
assert(already.floating == true, "a window floating on its own account was tiled by the mode ending")
assert(partner.floating == false, "a group member the mode floated was left floating")
assert(pinned.floating == true, "a pinned window was tiled by the mode ending")
assert(has_tag(pinned, CLAIMED), "a pinned window lost the claim that returns it once unpinned")

-- Still one handler each after a second mode: the count above was taken before
-- this call, so only a check on this side catches subscribing every time.
assert(#subscriptions["window.open"] == 1, "window.open subscribed again on the next mode")
assert(#subscriptions["window.move_to_workspace"] == 1, "moves subscribed again on the next mode")

-- The workspace is tiled now, so nothing opening on it should float.
local after = window("0x11")
opened(after)
assert(after.floating == false, "a window opened after the mode ended was floated")

-- Scrolling is a layout like dwindle, and has to reach Hyprland as one.
o.workspace_mode({ workspace = "3", mode = "scrolling" })
assert(workspace_rules[#workspace_rules].layout == "scrolling", "scrolling was not applied as a layout")
assert(workspace_rules[#workspace_rules].workspace == "3")
LUA

# Lua 5.5 exits 0 when a script that failed came in on stdin, so a heredoc piped
# straight into lua reports every assertion above as passing. Run it as a file.
# XDG_STATE_HOME is named here for the same reason the toggle helper names it:
# the loader reads the saved modes from paths.state_home, so a machine that
# exports it would load its own saved layouts instead of the fixture below.
if ! HOME="$home_dir" XDG_STATE_HOME="$home_dir/.local/state" OMARCHY_PATH="$ROOT" \
  lua "$lua_script"; then
  fail "a saved floating mode floats the workspace without inventing a layout"
fi
pass "a saved floating mode floats the workspace without inventing a layout"

# A layout change replaces the last layout notification rather than stacking
# another under it.
: >"$notification_log"
toggle
toggle
[[ $(grep -c -- "-r 42 " "$notification_log") -ge 1 ]] ||
  fail "a layout change replaces the last layout notification" "$(cat "$notification_log")"
pass "layout changes replace a single notification"

# The notification calls dwindle tiling, as the menu and the bar do.
printf 'o.workspace_mode({ workspace = "3", mode = "scrolling" })\n' >"$layout_file"
: >"$notification_log"
toggle
grep -q "set to tiling" "$notification_log" && ! grep -q "dwindle" "$notification_log" ||
  fail "the notification calls dwindle tiling" "$(cat "$notification_log")"
pass "the notification calls dwindle tiling"

# A fresh process reads the live workspace by name after applying, even when a
# different workspace has become active, and persists a stable rule for reload.
named_layouts="$home_dir/.local/state/omarchy/workspace-layouts"
toggle HYPRCTL_WS_ID=-1337 HYPRCTL_WS_NAME=dev.foo HYPRCTL_APPLIED_LAYOUT=scrolling
toggle HYPRCTL_WS_ID=-1338 HYPRCTL_WS_NAME=dev_foo HYPRCTL_APPLIED_LAYOUT=scrolling
grep -Fx 'hl.workspace_rule({ workspace = "name:dev.foo", layout = "scrolling" })' \
  "$named_layouts/name-6465762e666f6f.lua" >/dev/null || fail "named workspace rule is saved by name"
grep -Fx 'hl.workspace_rule({ workspace = "name:dev_foo", layout = "scrolling" })' \
  "$named_layouts/name-6465765f666f6f.lua" >/dev/null || fail "distinct names have distinct saved rules"
if toggle HYPRCTL_WS_ID=-1339 HYPRCTL_WS_NAME=untouched HYPRCTL_APPLIED_LAYOUT=dwindle; then
  fail "an unmatched named workspace rule does not report success"
fi
[[ ! -e $named_layouts/name-756e746f7563686564.lua ]] || fail "unapplied named layout is not persisted"
pass "named workspace changes are verified and persisted by name"

# The dock passes the layout the user picked. A named workspace already on
# dwindle must stay there when Tiling is chosen, not flip to scrolling.
named_dev_key=$(printf '%s' "dev" | od -An -v -tx1 | tr -d ' \n')
named_dev_file="$named_layouts/name-$named_dev_key.lua"
rm -f "$named_dev_file"
: >"$log_file"
HYPRCTL_WS_ID=-1350 HYPRCTL_WS_NAME=dev HYPRCTL_TILED_LAYOUT=dwindle HYPRCTL_APPLIED_LAYOUT=dwindle \
  toggle_back dwindle
if grep -q 'layout = "scrolling"' "$log_file"; then
  fail "picking tiling on a named workspace already in dwindle switched it to scrolling" "$(cat "$log_file")"
fi
[[ ! -e $named_dev_file ]] ||
  fail "picking the layout a named workspace already has saved a change" "$(cat "$named_dev_file")"
HYPRCTL_WS_ID=-1350 HYPRCTL_WS_NAME=dev HYPRCTL_TILED_LAYOUT=dwindle HYPRCTL_APPLIED_LAYOUT=scrolling \
  toggle_back scrolling
grep -Fx 'hl.workspace_rule({ workspace = "name:dev", layout = "scrolling" })' \
  "$named_dev_file" >/dev/null || fail "picking scrolling on a named workspace saves scrolling"
HYPRCTL_WS_ID=-1350 HYPRCTL_WS_NAME=dev HYPRCTL_TILED_LAYOUT=scrolling HYPRCTL_APPLIED_LAYOUT=dwindle \
  toggle_back dwindle
grep -Fx 'hl.workspace_rule({ workspace = "name:dev", layout = "dwindle" })' \
  "$named_dev_file" >/dev/null || fail "picking tiling on a named workspace saves dwindle"
unset HYPRCTL_WS_ID HYPRCTL_WS_NAME HYPRCTL_TILED_LAYOUT HYPRCTL_APPLIED_LAYOUT
pass "named workspaces honor the requested layout"

# A named change made while a theme layout is on has to land in the user's
# backup too, or restoring that backup after the theme drops the change.
named_own_home="$tmpdir/named-own-home"
named_own_layouts="$named_own_home/.local/state/omarchy/workspace-layouts"
named_own_dir="$named_own_home/.local/state/omarchy/theme-layout/own"
mkdir -p "$named_own_layouts" "$named_own_dir"
: >"$log_file"
HOME="$named_own_home" XDG_STATE_HOME="$named_own_home/.local/state" \
  HYPRCTL_LOG="$log_file" NOTIFICATION_LOG="$notification_log" \
  PATH="$stub_dir:$ROOT/bin:$PATH" \
  HYPRCTL_WS_ID=-1351 HYPRCTL_WS_NAME=chat HYPRCTL_TILED_LAYOUT=dwindle HYPRCTL_APPLIED_LAYOUT=scrolling \
  "$ROOT/bin/omarchy-hyprland-workspace-layout-toggle"
named_chat_key=$(printf '%s' "chat" | od -An -v -tx1 | tr -d ' \n')
grep -Fx 'hl.workspace_rule({ workspace = "name:chat", layout = "scrolling" })' \
  "$named_own_layouts/name-$named_chat_key.lua" >/dev/null ||
  fail "named workspace layout is saved in the live directory"
grep -Fx 'hl.workspace_rule({ workspace = "name:chat", layout = "scrolling" })' \
  "$named_own_dir/name-$named_chat_key.lua" >/dev/null ||
  fail "named workspace layout is saved in the theme-layout backup"
rm -rf "$named_own_layouts"
mv "$named_own_dir" "$named_own_layouts"
grep -Fx 'hl.workspace_rule({ workspace = "name:chat", layout = "scrolling" })' \
  "$named_own_layouts/name-$named_chat_key.lua" >/dev/null ||
  fail "restoring the theme-layout backup keeps the named workspace change"
pass "named workspace layout changes survive a theme-layout restore"

# od normally folds repeated blocks into '*'; both rules must survive a reload.
short_name=$(printf 'a%.0s' {1..32})
long_name=$(printf 'a%.0s' {1..48})
toggle HYPRCTL_WS_ID=-1340 HYPRCTL_WS_NAME="$short_name" HYPRCTL_APPLIED_LAYOUT=scrolling
toggle HYPRCTL_WS_ID=-1341 HYPRCTL_WS_NAME="$long_name" HYPRCTL_TILED_LAYOUT=scrolling HYPRCTL_APPLIED_LAYOUT=dwindle
if ! NAMED_LAYOUTS="$named_layouts" lua - <<'LUA'
local restored = {}
hl = { workspace_rule = function(rule) restored[rule.workspace] = rule.layout end }
for path in io.popen('find "' .. os.getenv("NAMED_LAYOUTS") .. '" -name "name-*.lua"'):lines() do
  dofile(path)
end
assert(restored["name:" .. string.rep("a", 32)] == "scrolling", "the first repeated name lost its layout")
assert(restored["name:" .. string.rep("a", 48)] == "dwindle", "the second repeated name lost its layout")
LUA
then
  fail "repeated blocks in workspace names keep independent layouts across reload"
fi
pass "repeated blocks in workspace names keep independent layouts across reload"

# A theme's default layout, over the user's while it is on.
theme_home="$tmpdir/theme-home"
theme_state="$theme_home/.local/state/omarchy"
default_file="$theme_state/workspace-layouts/default.lua"
mkdir -p "$theme_state/current/theme/unpacked" "$theme_state/workspace-layouts" "$tmpdir/theme-bin"
cat >"$tmpdir/theme-bin/omarchy-hyprland-workspace-layout-default" <<'EOF'
#!/bin/bash
echo "$*" >>"$HOME/calls"
# As the real one does for empty workspaces, which here is all but the first.
rm -f "$HOME/.local/state/omarchy/workspace-layouts"/[2-9].lua
[[ -z ${BUSY:-} ]] || echo "$BUSY busy" >"$HOME/.local/state/omarchy/workspace-layouts/$BUSY.lua"
printf 'o.workspace_mode({ default = "%s" })\n' "$1" >"$HOME/.local/state/omarchy/workspace-layouts/default.lua"
EOF
printf '#!/bin/bash\n' >"$tmpdir/theme-bin/omarchy-restart-hyprctl"
chmod +x "$tmpdir/theme-bin"/*

theme_layout() {
  rm -f "$theme_state/current/theme/unpacked/layout"
  [[ -z $1 ]] || echo "$1" >"$theme_state/current/theme/unpacked/layout"
  HOME="$theme_home" XDG_STATE_HOME="$theme_home/.local/state" PATH="$tmpdir/theme-bin:$PATH" bash "$ROOT/bin/omarchy-theme-set-layout"
}
default_is() { [[ $(sed -n 's/.*default = "\([a-z]*\)".*/\1/p' "$default_file" 2>/dev/null) == "$1" ]]; }
pick() { printf 'o.workspace_mode({ default = "%s" })\n' "$1" >"$default_file"; }

theme_layout "" && [[ ! -e $theme_home/calls ]] || fail "a theme without a layout changes nothing"
theme_layout floating && default_is floating && [[ $(<"$theme_home/calls") == "floating --quiet" ]] || fail "a theme sets its layout"
theme_layout floating && [[ $(wc -l <"$theme_home/calls") == 1 ]] || fail "refreshing a theme leaves the layout alone"
theme_layout "" && [[ ! -e $default_file ]] || fail "no default comes back as none"
layouts=${default_file%/*}
echo busy >"$layouts/1.lua"; echo empty >"$layouts/3.lua"
theme_layout floating && [[ ! -e $layouts/3.lua ]] && echo now >"$layouts/1.lua" && theme_layout tiling && theme_layout "" || fail "themes with layouts follow each other"
[[ $(<"$layouts/3.lua") == "empty" && $(<"$layouts/1.lua") == "busy" && ! -e $theme_state/theme-layout ]] || fail "layouts saved for empty workspaces come back"
theme_layout floating && BUSY=3 theme_layout tiling && theme_layout floating && BUSY=3 theme_layout "" && [[ $(<"$layouts/3.lua") == "empty" ]] || fail "a saved layout comes back to a workspace in use too"
toggle_layout() {
  NOTIFICATION_LOG="$notification_log" HYPRCTL_LOG="$log_file" HOME="$theme_home" XDG_STATE_HOME="$theme_home/.local/state" PATH="$stub_dir:$ROOT/bin:$PATH" bash "$ROOT/bin/omarchy-hyprland-workspace-layout-toggle" "$1"
}
theme_layout floating && toggle_layout dwindle
theme_layout "" && grep -q dwindle "$layouts/3.lua" || fail "a layout picked for a workspace under a theme stays"
theme_layout floating && toggle_layout scrolling && [[ -e $layouts/3.lua ]] && toggle_layout floating && theme_layout "" && [[ ! -e $layouts/3.lua ]] || fail "a workspace put back on the default under a theme keeps following it"
theme_layout floating && echo held >"$layouts/5.lua" && theme_layout "" && [[ ! -e $layouts/5.lua ]] || fail "a layout a busy workspace got from a theme goes with it"
rm "$layouts/1.lua"
pick scrolling && theme_layout tiling && default_is dwindle && theme_layout floating && default_is floating && theme_layout "" && default_is scrolling || fail "the user's default comes back after several themes"
theme_layout floating && pick dwindle && theme_layout floating && default_is dwindle && theme_layout "" && default_is dwindle || fail "a default picked under a theme stays"

pass "a theme's default layout stands in for the user's"
