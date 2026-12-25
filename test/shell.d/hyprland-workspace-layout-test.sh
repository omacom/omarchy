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
  bind = function() end,
  get_active_window = function() end,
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
  bind = function() end,
  -- The move handler waits for the move to land; here it lands at once.
  timer = function(callback) callback() end,
  get_active_window = function() end,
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

# A window drawn over a maximized one has to take the clicks on it. Hyprland
# draws the maximized window under every floating window it lets over it, but
# hands a click to the highest in the stacking order, so the two must agree.
stacking_script="$tmpdir/maximized-stacking.lua"

cat >"$stacking_script" <<'LUA'
local handlers, binds, timers = {}, {}, {}
local stack = {}
local active

local function window(address, options)
  local created = {
    address = address,
    floating = true,
    pinned = false,
    fullscreen = options and options.fullscreen or 0,
    allowed_over_fullscreen = true,
    tags = options and options.tags or {},
    class = options and options.class,
    pid = options and options.pid,
    workspace = { id = 3 },
  }
  table.insert(stack, created)
  return created
end

local function index_of(target)
  for index, candidate in ipairs(stack) do
    if candidate == target then
      return index
    end
  end
end

-- Hyprland's own restacking: raising lets a window over a maximized one,
-- lowering hides it behind.
local function move(target, top)
  table.remove(stack, index_of(target))
  table.insert(stack, top and #stack + 1 or 1, target)
  target.allowed_over_fullscreen = top
end

local function by_address(address)
  for _, candidate in ipairs(stack) do
    if "address:" .. candidate.address == address then
      return candidate
    end
  end
end

hl = {
  workspace_rule = function() end,
  window_rule = function() end,
  get_workspace_windows = function(selector)
    local found = {}
    for _, candidate in ipairs(stack) do
      if tostring(candidate.workspace.id) == tostring(selector) then
        table.insert(found, candidate)
      end
    end
    return found
  end,
  get_windows = function(filter)
    if not filter then
      return stack
    end
    local found = {}
    for _, candidate in ipairs(stack) do
      for _, tag in ipairs(candidate.tags) do
        if tag == filter.tag then
          table.insert(found, candidate)
        end
      end
    end
    return found
  end,
  get_window = function(selector) return by_address(selector) end,
  get_active_window = function() return active end,
  dispatch = function(action)
    if action.zorder then
      move(by_address(action.window), action.zorder == "top")
    elseif action.tag and action.tag:find("^%+omarchy%-chooser%-of%-") then
      table.insert(by_address(action.window).tags, action.tag:sub(2))
    end
  end,
  dsp = {
    window = {
      float = function(spec) return spec end,
      tag = function(spec) return spec end,
      alter_zorder = function(spec) return { zorder = spec.mode, window = spec.window } end,
    },
  },
  on = function(event, callback)
    handlers[event] = handlers[event] or {}
    table.insert(handlers[event], callback)
  end,
  bind = function(keys, callback, options)
    binds[keys] = { callback = callback, options = options }
  end,
  -- Hyprland runs a timer once the event that set it is handled.
  timer = function(callback) table.insert(timers, callback) end,
  get_active_workspace = function() return { id = 3 } end,
  get_config = function() end,
  config = function() end,
  plugin = { load = function() end },
}

local function emit(event, target, reason)
  for _, callback in ipairs(handlers[event] or {}) do
    callback(target, reason)
  end
end

local function settle()
  while #timers > 0 do
    table.remove(timers, 1)()
  end
end

local maximized, browser

-- What a click on a spot both windows cover reaches: the highest of the windows
-- let over the maximized one, the maximized one counting as one of them.
local function window_under_click()
  for index = #stack, 1, -1 do
    local candidate = stack[index]
    if candidate == maximized or candidate.allowed_over_fullscreen then
      return candidate
    end
  end
end

-- A click: binds first, then Hyprland focuses and raises the window it picked.
local function click(target)
  if binds["mouse:272"] then
    binds["mouse:272"].callback()
  end
  local picked = target or window_under_click()
  if active ~= picked then
    active = picked
    emit("window.active", picked)
  end
  move(picked, true)
  settle()
  return picked
end

-- An app asking for focus: Hyprland marks it urgent, raises it, then focuses it.
local function asks_for_focus(target)
  emit("window.urgent", target)
  move(target, true)
  active = target
  emit("window.active", target)
  settle()
end

-- A window opening: Hyprland creates it, fires window.open, then focuses it
-- (or focuses it first if active fires before open).
local function open(address, options)
  local created = window(address, options)
  if options and options.active_first then
    active = created
    emit("window.active", created)
    emit("window.open", created)
  else
    emit("window.open", created)
    active = created
    emit("window.active", created)
  end
  settle()
  return created
end

local function close(target)
  emit("window.close", target)
  table.remove(stack, index_of(target))
  if active == target then
    active = stack[#stack]
    emit("window.active", active, 16384)
    settle()
  end
end

-- The maximized window has the focus when the mode starts watching, as it does
-- after a reload.
maximized = window("0xA", { fullscreen = 1 })
active = maximized

dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
require("default.hypr.helpers")
require("default.hypr.workspace-layouts")
o.workspace_mode({ workspace = "3", mode = "floating" })
settle()

local bind = binds["mouse:272"]
assert(not bind or bind.options.non_consuming, "watching clicks kept them from the window under the pointer")

-- A link opened from it sends for the browser, and the app taking the focus
-- right back leaves the browser in front, though no focus change was seen
-- before that one.
browser = window("0xB", { tags = { "omarchy-mode-floated" } })
asks_for_focus(browser)
asks_for_focus(maximized)
assert(browser.allowed_over_fullscreen, "an app focused since before a reload hid the browser it opened by taking the focus back")

-- The browser brought up over the maximized window takes a click on itself.
assert(click() == browser, "a click on the window over the maximized one missed it")

-- A click beside it on the maximized window brings that one to the front, so
-- the browser is no longer drawn over a window that would take its clicks.
click(maximized)
assert(not browser.allowed_over_fullscreen, "the browser stayed drawn over the maximized window that was clicked")
assert(click() == maximized, "a click on the maximized window in front went elsewhere")

-- The browser brought back from the dock, then its maximized neighbour asking for
-- focus back, as an app does right after opening a link there: the browser stays
-- in front, and takes a click on itself, its titlebar buttons included.
asks_for_focus(browser)
asks_for_focus(maximized)
assert(browser.allowed_over_fullscreen, "an app asking for focus hid the browser over it")
assert(click() == browser, "a click on the browser went to the maximized window that asked for focus")

-- With the maximized window focused and the browser over it, a click on the
-- maximized window still brings it forward, though its focus does not change.
asks_for_focus(maximized)
click(maximized)
assert(not browser.allowed_over_fullscreen, "a click on the focused maximized window left the browser over it")

-- Focus passing through the maximized window on its way to the browser, as it
-- does when the browser comes back from the dock, leaves the browser in front.
asks_for_focus(browser)
active = maximized
emit("window.active", maximized)
active = browser
emit("window.active", browser)
settle()
assert(browser.allowed_over_fullscreen, "focus passing through the maximized window hid the browser")

-- However the maximized window got above the browser still drawn over it, a
-- click on the browser reaches it.
move(browser, true)
active = maximized
move(maximized, true)
browser.allowed_over_fullscreen = true
assert(click() == browser, "a click on a window drawn over the maximized one went through it")

-- With two windows drawn over it, one under it in click order and one above,
-- both go back above it in their own order, so where they overlap a click
-- still reaches the one drawn on top.
local editor = window("0xD", { tags = { "omarchy-mode-floated" } })
move(browser, true)
move(maximized, true)
move(editor, true)
browser.allowed_over_fullscreen = true
active = maximized
binds["mouse:272"].callback()
assert(index_of(maximized) < index_of(browser) and index_of(browser) < index_of(editor),
  "putting the windows drawn over the maximized one back above it reordered them")
table.remove(stack, index_of(editor))

-- A window maximized before its workspace turned floating is still tiled, and
-- a click on the browser drawn over it reaches the browser all the same.
maximized.floating = false
move(browser, true)
move(maximized, true)
browser.allowed_over_fullscreen = true
active = maximized
assert(click() == browser, "a click on a window drawn over a tiled maximized one went through it")
maximized.floating = true

-- A true fullscreen window clicked keeps the browser over it as it is.
maximized.fullscreen = 2
click(maximized)
assert(browser.allowed_over_fullscreen, "a click on a true fullscreen window restacked the windows over it")

-- The dock bringing forward the maximized window that has the focus already,
-- which Hyprland reports nothing for, still brings it in front of the browser.
maximized.fullscreen = 1
asks_for_focus(browser)

-- A dock request that arrives after the user has picked another window leaves
-- that window in front.
o.bring_forward("0xA")
assert(browser.allowed_over_fullscreen, "a late dock request hid the window the user picked after it")

asks_for_focus(maximized)
o.bring_forward("0xA")
assert(not browser.allowed_over_fullscreen, "the dock left the browser over the focused maximized window")

-- The portal's file picker the maximized window's app waits on belongs over
-- it: a click on the maximized window leaves it there, and a click on the
-- picker reaches it.
local picker = open("0xC", { class = "xdg-desktop-portal-gtk", pid = 2 })
click(maximized)
assert(picker.allowed_over_fullscreen, "a click on the maximized window hid the file picker over it")
assert(index_of(picker) > index_of(maximized), "the file picker drawn over the maximized window was left under it")
assert(click() == picker, "a click on the file picker over the maximized window went through it")
close(picker)

-- So does Omarchy's own file chooser, a process of its own, even when focus
-- reaches the chooser before Hyprland reports it opened.
local chooser = open("0x11", { class = "folio-chooser", pid = 4, active_first = true })
active = maximized
emit("window.active", maximized)
o.bring_forward("0xA")
settle()
assert(chooser.allowed_over_fullscreen, "selecting the maximized window from the dock hid its own file chooser")
click(maximized)
assert(chooser.allowed_over_fullscreen, "a click on the maximized window hid the file chooser over it")
close(chooser)

-- A chooser opened by another app over the maximized window does not belong to
-- the maximized window: selecting the maximized window from the dock or
-- clicking it sends both the other app and its chooser behind.
local over_editor = open("0x12", { tags = { "omarchy-mode-floated" }, pid = 5 })
local editor_chooser = open("0x13", { class = "folio-chooser", pid = 4 })
active = maximized
emit("window.active", maximized)
o.bring_forward("0xA")
settle()
assert(not editor_chooser.allowed_over_fullscreen, "selecting the maximized window left another app's file chooser above it")
assert(not over_editor.allowed_over_fullscreen, "selecting the maximized window left the other app above it")
close(editor_chooser)

-- Switching focus right before a chooser opens assigns it to the newly focused
-- window rather than the one that had focus moments before.
click(maximized)
click(over_editor)
local editor_portal = open("0x14", { class = "xdg-desktop-portal-gtk", pid = 2 })
click(maximized)
assert(not editor_portal.allowed_over_fullscreen, "clicking the maximized window left another app's portal picker above it")
close(editor_portal)

-- Even if the maximized window happens to share a PID with folio-chooser,
-- another app's chooser still does not belong over it.
maximized.pid = 4
click(over_editor)
local shared_pid_chooser = open("0x15", { class = "folio-chooser", pid = 4 })
click(maximized)
assert(not shared_pid_chooser.allowed_over_fullscreen, "a maximized window kept another app's chooser because of a matching pid")
close(shared_pid_chooser)
close(over_editor)
maximized.pid = nil

-- A chooser opened while nothing has focus, or reusing a closed chooser's
-- address without an owner, stays behind a maximized window too.
active = nil
emit("window.active", nil)
settle()
local unowned_chooser = open("0x11", { class = "folio-chooser", pid = 4 })
click(maximized)
assert(not unowned_chooser.allowed_over_fullscreen, "a chooser without an owner stayed above the maximized window")
close(unowned_chooser)

-- A reload starts this side afresh, but a chooser open across it still belongs
-- to the maximized window that opened it.
click(maximized)
local kept_chooser = open("0x16", { class = "folio-chooser", pid = 4 })
handlers, binds = {}, {}
for name in pairs(package.loaded) do
  if name:find("^default%.hypr") then
    package.loaded[name] = nil
  end
end
dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/bootstrap.lua")
require("default.hypr.helpers")
require("default.hypr.workspace-layouts")
o.workspace_mode({ workspace = "3", mode = "floating" })
settle()
click(maximized)
assert(kept_chooser.allowed_over_fullscreen, "a reload hid the file chooser of the maximized window behind it")
close(kept_chooser)

-- So does a dialog of its own process.
maximized.pid = 1
local dialog = window("0xE", { pid = 1 })
click(dialog)
click(maximized)
assert(dialog.allowed_over_fullscreen, "a click on the maximized window hid its own dialog")
table.remove(stack, index_of(dialog))

-- Another app floating by a rule of its own, as Steam does, is no dialog: it
-- waits behind the maximized window brought forward like any other.
local steam = window("0xF", { class = "steam", pid = 3 })
click(steam)
click(maximized)
assert(not steam.allowed_over_fullscreen, "an app floating on its own account stayed over the maximized window")

-- Nor is another window of the maximized window's own process that the mode
-- floated, such as a second browser window.
local sibling = window("0x10", { pid = 1, tags = { "omarchy-mode-floated" } })
click(sibling)
click(maximized)
assert(not sibling.allowed_over_fullscreen, "a second window of the same app stayed over the maximized window")

-- Focus left with the maximized window when another one closes is nobody
-- bringing it forward: what was over it stays there. 16384 is Hyprland's reason
-- for a floating window gone.
click(steam)
table.insert(maximized.tags, "omarchy-maximized")
active = maximized
emit("window.active", maximized, 16384)
settle()
assert(steam.allowed_over_fullscreen, "focus falling to the maximized window as another closed hid the window over it")

-- Nor is the pointer moving onto it, which focus following the mouse gives the
-- focus to; 1 is Hyprland's reason for that.
click(steam)
active = maximized
emit("window.active", maximized, 1)
settle()
assert(steam.allowed_over_fullscreen, "the pointer passing over the maximized window hid the window over it")

-- A maximized window another app sends for, as the browser is when a link is
-- opened from a chat, long after it last had the focus, comes forward as the
-- user asked.
click(steam)
local now = os.time()
os.time = function() return now + 60 end
asks_for_focus(maximized)
assert(not steam.allowed_over_fullscreen, "a maximized window another app sent for stayed behind the window over it")
LUA

if ! HOME="$home_dir" XDG_STATE_HOME="$home_dir/.local/state" OMARCHY_PATH="$ROOT" \
  lua "$stacking_script"; then
  fail "a window drawn over a maximized one takes the clicks on it"
fi
pass "a window drawn over a maximized one takes the clicks on it"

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
