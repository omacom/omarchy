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
elif [[ $1 == "clients" ]]; then
  if [[ -n $HYPRCTL_CLIENTS_FILE ]]; then
    cat "$HYPRCTL_CLIENTS_FILE"
  else
    printf '[]\n'
  fi
elif [[ $1 == "activewindow" ]]; then
  if [[ -n $HYPRCTL_ACTIVE_FILE && -f $HYPRCTL_ACTIVE_FILE ]]; then
    printf '{"address":"%s"}\n' "$(cat "$HYPRCTL_ACTIVE_FILE")"
  else
    printf '{"address":"%s"}\n' "${HYPRCTL_ACTIVE_ADDRESS:-0x0}"
  fi
else
  printf '%s\n' "$*" >>"$HYPRCTL_LOG"

  # A focus dispatch moves the stub's active window, unless the target is
  # listed in HYPRCTL_UNFOCUSABLE: Hyprland accepts the dispatch but focus
  # stays put, as with tray-bridge windows.
  if [[ $1 == "dispatch" && -n $HYPRCTL_ACTIVE_FILE && $* =~ address:(0x[0-9a-fA-F]+) ]]; then
    case ",${HYPRCTL_UNFOCUSABLE:-}," in
      *",${BASH_REMATCH[1]},"*) ;;
      *) printf '%s' "${BASH_REMATCH[1]}" >"$HYPRCTL_ACTIVE_FILE" ;;
    esac
  fi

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

# Expected notification wording comes from the catalog, never a literal:
# a wording change must not fail a test whose behavior is unchanged.
catalog_text() {
  "$ROOT/bin/omarchy-i18n" "$1"
}

# Nothing saved yet, so the cycle starts from the layout Hyprland reports.
: >"$notification_log"
toggle
[[ -f $layout_file ]] || fail "workspace layout toggle saves the selected mode"
[[ $(saved_mode) == "monocle" ]] || fail "dwindle cycles to monocle" "saved: $(cat "$layout_file")"
applied monocle || fail "monocle is applied immediately" "$(cat "$log_file")"
grep -Fq "$(catalog_text layout.workspaceMonocle)" "$notification_log" ||
  fail "the new mode is announced" "$(cat "$notification_log")"
grep -qx -- "-q omarchy.workspaces refresh" "$notification_log" ||
  fail "the bar is asked to show the new layout" "$(cat "$notification_log")"
grep -qx -- "-q omarchy.dock refresh" "$notification_log" ||
  fail "the dock is asked to follow the new layout" "$(cat "$notification_log")"
if grep -Fq "$(catalog_text layout.workspaceMonocleUnsaved)" "$notification_log"; then
  fail "a saved mode is announced as saved" "$(cat "$notification_log")"
fi
pass "dwindle cycles to monocle"

toggle
[[ $(saved_mode) == "floating" ]] || fail "monocle cycles to floating" "saved: $(cat "$layout_file")"
applied floating || fail "floating is applied immediately" "$(cat "$log_file")"
pass "monocle cycles to floating"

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
[[ $(saved_mode) == "monocle" ]] || fail "back from floating is monocle" "saved: $(cat "$layout_file")"
toggle_back back
[[ ! -e $layout_file ]] || fail "back from monocle is dwindle, the default" "saved: $(cat "$layout_file")"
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
printf 'o.workspace_mode({ workspace = "3", mode = "monocle" })\n' >"$layout_file"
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
grep -Fq "$(catalog_text layout.needsReload)" "$notification_log" ||
  fail "a mode that failed to apply says so" "$(cat "$notification_log")"
if grep -Fq "$(catalog_text layout.workspaceTiling)" "$notification_log"; then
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
applied monocle || fail "the mode is still applied when it cannot be saved" "$(cat "$log_file")"
grep -Fq "$(catalog_text layout.workspaceMonocleUnsaved)" "$notification_log" ||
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
# mode that silently never comes back. Three presses, past monocle and floating
# on to scrolling: a tiled layout the probe below reads back as a workspace rule.
state_home="$tmpdir/state"
toggle XDG_STATE_HOME="$state_home"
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

-- Monocle is a layout like dwindle and scrolling, and has to reach Hyprland as one.
o.workspace_mode({ workspace = "3", mode = "monocle" })
assert(workspace_rules[#workspace_rules].layout == "monocle", "monocle was not applied as a layout")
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
grep -Fq "$(catalog_text layout.workspaceTiling)" "$notification_log" ||
  fail "the notification calls dwindle tiling" "$(cat "$notification_log")"
pass "the notification calls dwindle tiling"

# Window cycling in a monocle workspace goes through the layout cycle,
# because the generic window cycle cannot reach the stacked tiled
# windows. A saved monocle mode wins over the layout Hyprland reports.
cycle_window() {
  local -a cycle_env=()
  while [[ ${1:-} == *=* ]]; do
    cycle_env+=("$1")
    shift
  done
  env HOME="$home_dir" XDG_STATE_HOME="$home_dir/.local/state" \
    HYPRCTL_LOG="$log_file" NOTIFICATION_LOG="$notification_log" \
    PATH="$stub_dir:$ROOT/bin:$PATH" "${cycle_env[@]}" \
    "$ROOT/bin/omarchy-hyprland-window-cycle" "$@"
}

# The raise must follow the cycle it belongs to: dispatching it first
# raises the window being left, not the newly selected one.
dispatched_after() {
  local first_line second_line
  first_line=$(grep -n -Fx "$1" "$log_file" | head -n 1 | cut -d: -f1)
  second_line=$(grep -n -Fx "$2" "$log_file" | head -n 1 | cut -d: -f1)
  [[ -n $first_line && -n $second_line && $second_line -gt $first_line ]]
}

printf 'o.workspace_mode({ workspace = "3", mode = "monocle" })\n' >"$layout_file"
: >"$log_file"
cycle_window
grep -Fxq 'dispatch hl.dsp.layout("cyclenext")' "$log_file" ||
  fail "a monocle workspace cycles through its layout" "$(cat "$log_file")"
dispatched_after 'dispatch hl.dsp.layout("cyclenext")' 'dispatch hl.dsp.window.bring_to_top()' ||
  fail "the raise follows the monocle cycle" "$(cat "$log_file")"
: >"$log_file"
cycle_window back
grep -Fxq 'dispatch hl.dsp.layout("cycleprev")' "$log_file" ||
  fail "a monocle workspace cycles back through its layout" "$(cat "$log_file")"
if grep -Fxq 'dispatch hl.dsp.window.bring_to_top()' "$log_file"; then
  fail "cycling back does not raise" "$(cat "$log_file")"
fi
pass "window cycling uses the layout cycle in a monocle workspace"

rm -f "$layout_file"
: >"$log_file"
cycle_window HYPRCTL_TILED_LAYOUT=monocle
grep -Fxq 'dispatch hl.dsp.layout("cyclenext")' "$log_file" ||
  fail "a workspace Hyprland reports as monocle cycles through its layout" "$(cat "$log_file")"
dispatched_after 'dispatch hl.dsp.layout("cyclenext")' 'dispatch hl.dsp.window.bring_to_top()' ||
  fail "the raise follows the reported-monocle cycle" "$(cat "$log_file")"
pass "window cycling uses the layout cycle when Hyprland reports monocle"

# The layout cycle visits tiled windows only, so with a floating window on
# the workspace the cycle walks every window on it instead: forwards from
# the last tiled window reaches the floating one, and wraps from it back
# to the first tiled window (and the reverse going backwards).
clients_file="$tmpdir/clients-floating.json"
cat >"$clients_file" <<'EOF'
[
  {"address":"0xc","pid":103,"floating":false,"workspace":{"id":3}},
  {"address":"0xa","pid":101,"floating":false,"workspace":{"id":3}},
  {"address":"0xd","pid":104,"floating":true,"workspace":{"id":3}},
  {"address":"0xb","pid":102,"floating":false,"workspace":{"id":3}},
  {"address":"0xe","pid":105,"floating":true,"workspace":{"id":4}}
]
EOF
: >"$log_file"
printf '0xc\n' >"$tmpdir/active-address"
cycle_window HYPRCTL_TILED_LAYOUT=monocle HYPRCTL_CLIENTS_FILE="$clients_file" HYPRCTL_ACTIVE_FILE="$tmpdir/active-address"
grep -Fxq 'dispatch hl.dsp.focus({ window = "address:0xd" })' "$log_file" ||
  fail "a monocle workspace with a floating window cycles onto it" "$(cat "$log_file")"
dispatched_after 'dispatch hl.dsp.focus({ window = "address:0xd" })' 'dispatch hl.dsp.window.bring_to_top()' ||
  fail "the raise follows the cycle onto the floating window" "$(cat "$log_file")"
: >"$log_file"
printf '0xd\n' >"$tmpdir/active-address"
cycle_window HYPRCTL_TILED_LAYOUT=monocle HYPRCTL_CLIENTS_FILE="$clients_file" HYPRCTL_ACTIVE_FILE="$tmpdir/active-address"
grep -Fxq 'dispatch hl.dsp.focus({ window = "address:0xa" })' "$log_file" ||
  fail "cycling forwards from the floating window wraps to the first tiled window" "$(cat "$log_file")"
: >"$log_file"
printf '0xd\n' >"$tmpdir/active-address"
cycle_window HYPRCTL_TILED_LAYOUT=monocle HYPRCTL_CLIENTS_FILE="$clients_file" HYPRCTL_ACTIVE_FILE="$tmpdir/active-address" back
grep -Fxq 'dispatch hl.dsp.focus({ window = "address:0xc" })' "$log_file" ||
  fail "cycling back from the floating window reaches the last tiled window" "$(cat "$log_file")"
if grep -Fxq 'dispatch hl.dsp.window.bring_to_top()' "$log_file"; then
  fail "cycling back onto a tiled window does not raise" "$(cat "$log_file")"
fi
: >"$log_file"
printf '0xa\n' >"$tmpdir/active-address"
cycle_window HYPRCTL_TILED_LAYOUT=monocle HYPRCTL_CLIENTS_FILE="$clients_file" HYPRCTL_ACTIVE_FILE="$tmpdir/active-address" back
grep -Fxq 'dispatch hl.dsp.focus({ window = "address:0xd" })' "$log_file" ||
  fail "cycling back from the first window wraps to the floating window, not another workspace" "$(cat "$log_file")"
pass "window cycling includes floating windows in a monocle workspace"

# Windows sharing a process (two Firefox windows) tie on pid; the ring
# order must not fall back to clients order, which follows focus history
# and would skip one of them. Address breaks the tie deterministically.
cat >"$clients_file" <<'EOF'
[
  {"address":"0xd1","pid":200,"floating":true,"workspace":{"id":3}},
  {"address":"0xb2","pid":100,"floating":false,"workspace":{"id":3}},
  {"address":"0xa1","pid":100,"floating":false,"workspace":{"id":3}}
]
EOF
: >"$log_file"
printf '0xa1\n' >"$tmpdir/active-address"
cycle_window HYPRCTL_TILED_LAYOUT=monocle HYPRCTL_CLIENTS_FILE="$clients_file" HYPRCTL_ACTIVE_FILE="$tmpdir/active-address"
grep -Fxq 'dispatch hl.dsp.focus({ window = "address:0xb2" })' "$log_file" ||
  fail "shared-pid windows keep a stable ring order" "$(cat "$log_file")"
: >"$log_file"
printf '0xd1\n' >"$tmpdir/active-address"
cycle_window HYPRCTL_TILED_LAYOUT=monocle HYPRCTL_CLIENTS_FILE="$clients_file" HYPRCTL_ACTIVE_FILE="$tmpdir/active-address"
grep -Fxq 'dispatch hl.dsp.focus({ window = "address:0xa1" })' "$log_file" ||
  fail "cycling from the floating window wraps to the first shared-pid window" "$(cat "$log_file")"
pass "window cycling keeps a stable order for shared-pid windows"

# A listed window that cannot take focus (a tray bridge) must not park the
# ring on the window being left: the cycle skips it in both directions.
cat >"$clients_file" <<'EOF'
[
  {"address":"0xc","pid":103,"floating":false,"workspace":{"id":3}},
  {"address":"0xa","pid":101,"floating":false,"workspace":{"id":3}},
  {"address":"0xd","pid":104,"floating":true,"workspace":{"id":3}},
  {"address":"0xb","pid":102,"floating":false,"workspace":{"id":3}}
]
EOF
printf '0xc\n' >"$tmpdir/active-address"
: >"$log_file"
cycle_window HYPRCTL_TILED_LAYOUT=monocle HYPRCTL_CLIENTS_FILE="$clients_file" \
  HYPRCTL_ACTIVE_FILE="$tmpdir/active-address" HYPRCTL_UNFOCUSABLE=0xd
grep -Fxq 'dispatch hl.dsp.focus({ window = "address:0xd" })' "$log_file" ||
  fail "the cycle tries the floating window first" "$(cat "$log_file")"
grep -Fxq 'dispatch hl.dsp.focus({ window = "address:0xa" })' "$log_file" ||
  fail "a window that cannot take focus is skipped forwards" "$(cat "$log_file")"
dispatched_after 'dispatch hl.dsp.focus({ window = "address:0xa" })' 'dispatch hl.dsp.window.bring_to_top()' ||
  fail "the raise follows the window the cycle lands on" "$(cat "$log_file")"
printf '0xa\n' >"$tmpdir/active-address"
: >"$log_file"
cycle_window HYPRCTL_TILED_LAYOUT=monocle HYPRCTL_CLIENTS_FILE="$clients_file" \
  HYPRCTL_ACTIVE_FILE="$tmpdir/active-address" HYPRCTL_UNFOCUSABLE=0xd back
grep -Fxq 'dispatch hl.dsp.focus({ window = "address:0xc" })' "$log_file" ||
  fail "a window that cannot take focus is skipped backwards" "$(cat "$log_file")"
pass "window cycling skips windows that cannot take focus"

: >"$log_file"
cycle_window HYPRCTL_TILED_LAYOUT=dwindle
grep -Fxq 'dispatch hl.dsp.window.cycle_next()' "$log_file" ||
  fail "a dwindle workspace cycles windows generically" "$(cat "$log_file")"
dispatched_after 'dispatch hl.dsp.window.cycle_next()' 'dispatch hl.dsp.window.bring_to_top()' ||
  fail "the raise follows the generic cycle" "$(cat "$log_file")"
: >"$log_file"
cycle_window HYPRCTL_TILED_LAYOUT=dwindle back
grep -Fxq 'dispatch hl.dsp.window.cycle_next({ next = false })' "$log_file" ||
  fail "a dwindle workspace cycles windows back generically" "$(cat "$log_file")"
if grep -Fxq 'dispatch hl.dsp.window.bring_to_top()' "$log_file"; then
  fail "cycling back generically does not raise" "$(cat "$log_file")"
fi
pass "window cycling stays generic outside monocle"

: >"$log_file"
if cycle_window sideways 2>/dev/null; then
  fail "an unknown window-cycle direction is refused"
fi
if grep -q "^dispatch" "$log_file"; then
  fail "a refused window-cycle direction dispatches nothing" "$(cat "$log_file")"
fi
pass "an unknown window-cycle direction is refused"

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
