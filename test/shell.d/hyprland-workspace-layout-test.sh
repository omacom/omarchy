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
  printf '{"id":%s,"tiledLayout":"%s"}\n' "${HYPRCTL_WS_ID:-3}" "${HYPRCTL_TILED_LAYOUT:-dwindle}"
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

cycle() {
  env HOME="$home_dir" XDG_STATE_HOME="$home_dir/.local/state" \
    HYPRCTL_LOG="$log_file" NOTIFICATION_LOG="$notification_log" \
    PATH="$stub_dir:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-hyprland-workspace-layout-cycle" "$@"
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

# Super + L, Super + Alt + L, and a click on the bar's mark all move through the
# layouts the cycle names, so leaving one out takes it out of reach of all three.
[[ $(cycle) == "dwindle floating scrolling" ]] ||
  fail "the cycle names every layout until it is set" "$(cycle)"
cycle dwindle scrolling >/dev/null
[[ $(cycle) == "dwindle scrolling" ]] ||
  fail "the cycle keeps the layouts it is given" "$(cycle)"
grep -qx -- "-q omarchy.workspaces refreshCycle" "$notification_log" ||
  fail "the bar is asked to read the cycle again" "$(cat "$notification_log")"

# dwindle is the default here, so cycling on to it forgets the workspace's own
# layout and the mode file goes away: that is what wrapping looks like.
printf 'o.workspace_mode({ workspace = "3", mode = "dwindle" })\n' >"$layout_file"
: >"$log_file"
toggle
[[ $(saved_mode) == "scrolling" ]] ||
  fail "a two-layout cycle goes on to the next layout it names" "saved: $(cat "$layout_file")"
: >"$log_file"
toggle
[[ ! -e $layout_file ]] ||
  fail "a two-layout cycle wraps round to the first" "saved: $(cat "$layout_file")"
applied dwindle || fail "the layout wrapped round to is applied" "$(cat "$log_file")"
toggle_back back
[[ $(saved_mode) == "scrolling" ]] ||
  fail "going back from the first layout wraps to the last" "saved: $(cat "$layout_file")"
pass "the cycle follows the layouts it names"

# One layout in the cycle is nowhere to go, so the press leaves the workspace as
# it is rather than re-applying the layout already on screen. The bar's mark for
# the workspace you are on stops being a button for the same reason.
cycle dwindle >/dev/null
rm -f "$layout_file"
: >"$log_file"
: >"$notification_log"
toggle
if grep -q "workspace_mode" "$log_file"; then
  fail "a cycle of one layout applies nothing" "$(cat "$log_file")"
fi
if grep -q "set to" "$notification_log"; then
  fail "a cycle of one layout announces nothing" "$(cat "$notification_log")"
fi
[[ ! -e $layout_file ]] || fail "a cycle of one layout saves nothing" "$(cat "$layout_file")"
pass "a cycle of one layout does nothing"

# A cycle of one layout must not strand a workspace on a layout it no longer
# holds: that press brings it into the cycle, and is the only one that does
# anything then.
printf 'o.workspace_mode({ workspace = "3", mode = "floating" })\n' >"$layout_file"
: >"$log_file"
: >"$notification_log"
toggle
[[ ! -e $layout_file ]] ||
  fail "a one-layout cycle brings a workspace it leaves out into it" "saved: $(cat "$layout_file")"
applied dwindle || fail "the layout the one-layout cycle names is applied" "$(cat "$log_file")"
grep -q "set to tiling" "$notification_log" ||
  fail "the layout a workspace is brought into is announced" "$(cat "$notification_log")"
pass "a one-layout cycle brings a workspace it leaves out into it"

# A workspace already on a layout the cycle no longer names, such as one left
# floating before floating was taken out of it, takes the first layout going on
# and the last going back.
cycle dwindle scrolling >/dev/null
printf 'o.workspace_mode({ workspace = "3", mode = "floating" })\n' >"$layout_file"
: >"$log_file"
toggle
[[ ! -e $layout_file ]] ||
  fail "a layout left out of the cycle is cycled out of" "saved: $(cat "$layout_file")"
applied dwindle || fail "the first layout in the cycle is applied" "$(cat "$log_file")"

printf 'o.workspace_mode({ workspace = "3", mode = "floating" })\n' >"$layout_file"
toggle_back back
[[ $(saved_mode) == "scrolling" ]] ||
  fail "going back from a layout left out of the cycle takes the last" "saved: $(cat "$layout_file")"
pass "a workspace on a layout the cycle leaves out moves into it"

# A file edited by hand can name a layout the cycle cannot hold, name one twice,
# or name nothing. Repeat a mode and the cycle would stop on it twice, so what is
# read back is what the command would accept.
printf 'dwindle sideways\ndwindle\n' >"$home_dir/.local/state/omarchy/workspace-layout-cycle"
[[ $(cycle) == "dwindle" ]] || fail "a layout the cycle cannot hold is ignored" "$(cycle)"

# Only a whole name counts, in lower case, however the file spaces them out.
printf 'Dwindle\tscrolling\n  scrolling  \n\n' >"$home_dir/.local/state/omarchy/workspace-layout-cycle"
[[ $(cycle) == "scrolling" ]] || fail "a whole layout name is read whatever the spacing" "$(cycle)"

# A hand-edited file often ends without a newline, and losing the last layout to
# that would leave the commands on every layout while the bar reads one: the two
# would disagree about whether a press can change anything.
printf 'dwindle' >"$home_dir/.local/state/omarchy/workspace-layout-cycle"
[[ $(cycle) == "dwindle" ]] ||
  fail "a cycle file with no final newline still names its last layout" "$(cycle)"
printf 'dwindle scrolling' >"$home_dir/.local/state/omarchy/workspace-layout-cycle"
[[ $(cycle) == "dwindle scrolling" ]] ||
  fail "a cycle file with no final newline names every layout it holds" "$(cycle)"

printf 'sideways\nnonsense\n' >"$home_dir/.local/state/omarchy/workspace-layout-cycle"
[[ $(cycle) == "dwindle floating scrolling" ]] ||
  fail "a cycle file with no layout to hold means every layout" "$(cycle)"

: >"$home_dir/.local/state/omarchy/workspace-layout-cycle"
[[ $(cycle) == "dwindle floating scrolling" ]] ||
  fail "an empty cycle file means every layout" "$(cycle)"

# A cycle path that is not a file at all reads as no cycle rather than breaking
# the command the bar and the keys depend on.
rm -f "$home_dir/.local/state/omarchy/workspace-layout-cycle"
mkdir -p "$home_dir/.local/state/omarchy/workspace-layout-cycle"
[[ $(cycle) == "dwindle floating scrolling" ]] ||
  fail "a cycle that is not a file means every layout" "$(cycle)"

# Saving over that must fail rather than move the scratch file into the
# directory and report a cycle that was never saved.
if cycle dwindle 2>/dev/null; then
  fail "the cycle refuses to save over something that is not a file"
fi
[[ -z $(find "$home_dir/.local/state/omarchy/workspace-layout-cycle" -mindepth 1 -print -quit) ]] ||
  fail "a refused save leaves nothing in the way"
[[ -z $(find "$home_dir/.local/state/omarchy" -name ".workspace-layout-cycle.*" -print -quit) ]] ||
  fail "a refused save leaves no scratch file"
rmdir "$home_dir/.local/state/omarchy/workspace-layout-cycle"
pass "a hand-edited cycle file is read back"

if cycle sideways 2>/dev/null; then
  fail "the cycle refuses a layout it cannot hold"
fi
[[ $(cycle) == "dwindle floating scrolling" ]] ||
  fail "a refused layout leaves the cycle as it was" "$(cycle)"
cycle dwindle dwindle scrolling >/dev/null
[[ $(cycle) == "dwindle scrolling" ]] || fail "a repeated layout is kept once" "$(cycle)"
pass "the cycle refuses a layout it cannot hold"

# A state directory that cannot be made leaves the cycle unsaved and says so by
# failing, rather than reporting a choice that will not survive.
blocked="$tmpdir/cycle-blocked"
printf 'not a directory\n' >"$blocked"
if env HOME="$home_dir" XDG_STATE_HOME="$blocked" PATH="$stub_dir:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-hyprland-workspace-layout-cycle" floating 2>/dev/null; then
  fail "the cycle refuses to save where there is nowhere to save"
fi
pass "the cycle refuses to save where there is nowhere to save"

# A save that fails must not take the saved cycle with it: an empty file would
# read as every layout, putting the excluded ones back within reach.
cycle dwindle scrolling >/dev/null
layout_state="$home_dir/.local/state/omarchy"
if (( EUID != 0 )); then
  chmod 500 "$layout_state"
  if cycle dwindle 2>/dev/null; then
    chmod 700 "$layout_state"
    fail "the cycle refuses to save where it cannot write"
  fi
  chmod 700 "$layout_state"
  [[ $(cycle) == "dwindle scrolling" ]] ||
    fail "a failed save leaves the saved cycle as it was" "$(cycle)"
  [[ -s $layout_state/workspace-layout-cycle ]] ||
    fail "a failed save leaves no empty cycle file"
  [[ -z $(find "$layout_state" -name ".workspace-layout-cycle.*" -print -quit) ]] ||
    fail "a failed save leaves no scratch file"
  pass "a failed save leaves the saved cycle as it was"
else
  skip "a failed save leaves the saved cycle as it was"
fi

# The cycle lives under the same state home as the saved modes, so a session that
# moves XDG_STATE_HOME keeps the choice with the layouts it applies to.
cycle_state="$tmpdir/cycle-state"
env HOME="$home_dir" XDG_STATE_HOME="$cycle_state" NOTIFICATION_LOG="$notification_log" \
  PATH="$stub_dir:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-hyprland-workspace-layout-cycle" floating
[[ $(cat "$cycle_state/omarchy/workspace-layout-cycle") == "floating" ]] ||
  fail "the cycle is saved under XDG_STATE_HOME"
pass "the cycle is saved under XDG_STATE_HOME"

# The bar reads the same file to decide whether the mark for the workspace it
# shows can do anything, so a file it cannot make sense of must read as every
# layout rather than as a cycle the commands would not follow.
run_node_test <<'JS'
const model = requireFromRoot('shell/plugins/bar/widgets/WorkspacesModel.js')

const everyLayout = ['dwindle', 'floating', 'scrolling']

assertDeepEqual(model.parseCycle(''), everyLayout, 'no cycle file means every layout')
assertDeepEqual(model.parseCycle(' \n\t '), everyLayout, 'a blank cycle file means every layout')
assertDeepEqual(model.parseCycle(undefined), everyLayout, 'a missing file text means every layout')
assertDeepEqual(model.parseCycle(null), everyLayout, 'a file read as null means every layout')
assertDeepEqual(model.parseCycle(42), everyLayout, 'a file read as something else means every layout')
assertDeepEqual(model.parseCycle('dwindle'), ['dwindle'], 'a cycle names the one layout it holds')
assertDeepEqual(model.parseCycle('dwindle scrolling'), ['dwindle', 'scrolling'], 'a cycle keeps the layouts it names, in order')
assertDeepEqual(model.parseCycle('scrolling\ndwindle'), ['scrolling', 'dwindle'], 'a cycle keeps the order it was written in')
assertDeepEqual(model.parseCycle('dwindle\tfloating\n\nscrolling'), everyLayout, 'any spacing separates the layouts')
assertDeepEqual(model.parseCycle('dwindle dwindle scrolling'), ['dwindle', 'scrolling'], 'a layout named twice is kept once')
assertDeepEqual(model.parseCycle('Dwindle'), everyLayout, 'a layout name in the wrong case is not a layout')
assertDeepEqual(model.parseCycle('dwin'), everyLayout, 'part of a layout name is not a layout')
assertDeepEqual(model.parseCycle('sideways nonsense'), everyLayout, 'a file naming no layout to hold means every layout')
assertDeepEqual(model.parseCycle('sideways floating'), ['floating'], 'a layout the cycle cannot hold is ignored')
assertDeepEqual(model.parseCycle('floating sideways floating'), ['floating'], 'ignored and repeated layouts leave the ones that count once')

// A cycle the widget holds is its own: defaulting must not hand back the
// module's list itself, or changing one widget's cycle would change the default.
model.parseCycle('dwindle').push('floating')
assertDeepEqual(model.parseCycle(''), everyLayout, 'a cycle the widget changed leaves the default alone')

// Whether a press on the shown workspace's mark would change anything, which is
// what decides if it is a button. A cycle of one layout is a readout on that
// layout and a way back out of any other.
assertEqual(model.canChange(everyLayout, 'dwindle'), true, 'a cycle of every layout can move on')
assertEqual(model.canChange(['dwindle', 'scrolling'], 'scrolling'), true, 'a two-layout cycle can move on')
assertEqual(model.canChange(['dwindle'], 'dwindle'), false, 'a one-layout cycle does nothing on its own layout')
assertEqual(model.canChange(['dwindle'], 'floating'), true, 'a one-layout cycle moves a workspace on another layout into it')
assertEqual(model.canChange(['dwindle'], 'scrolling'), true, 'a one-layout cycle moves a workspace on any other layout into it')
assertEqual(model.canChange([], 'dwindle'), false, 'an empty cycle cannot move anything')
assertEqual(model.canChange(undefined, 'dwindle'), false, 'a missing cycle cannot move anything')
JS
