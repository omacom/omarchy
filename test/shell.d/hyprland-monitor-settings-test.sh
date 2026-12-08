#!/bin/bash

# Each monitor's mode, position and scale, saved by the physical monitor, are
# applied whatever connector it turns up on. Runs default/hypr/monitor-settings.lua
# and the blank hold against a fake hl that records monitor rules.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mkdir -p "$tmpdir/state/omarchy/monitors"
settings="$tmpdir/state/omarchy/monitors/settings"
mkdir -p "$tmpdir/hypr/test-instance"
marker="$tmpdir/hypr/test-instance/omarchy-blank-hold"

cat >"$tmpdir/fake.lua" <<'LUA'
package.path = os.getenv("ROOT") .. "/?.lua;" .. package.path

applied, env, handlers, monitors, identities = {}, {}, {}, {}, {}
timers, commands = {}, {}

hl = {
  get_monitors = function() return monitors end,
  monitor = function(spec) applied[#applied + 1] = spec end,
  env = function(name, value) env[name] = value end,
  on = function(name, handler) handlers[name] = handler end,
  timer = function(callback) timers[#timers + 1] = callback end,
  exec_cmd = function(command) commands[#commands + 1] = command end,
}

o = { workspaces = { identities = function() return identities end } }

function plug(name, identity, fields)
  fields.name = name
  monitors[#monitors + 1] = fields
  identities[name] = identity
end

function load_module()
  applied, env = {}, {}
  package.loaded["default.hypr.monitor-settings"] = nil
  return require("default.hypr.monitor-settings")
end

function unplug(name)
  for i, monitor in ipairs(monitors) do
    if monitor.name == name then
      table.remove(monitors, i)
      break
    end
  end
  handlers["monitor.removed"]({ name = name })
end

function load_blank_hold()
  applied, timers = {}, {}
  package.loaded["default.hypr.monitor-blank-hold"] = nil
  require("default.hypr.monitor-blank-hold")
end

function tick()
  local pending = timers
  timers = {}
  for _, callback in ipairs(pending) do callback() end
end

function check(condition, message)
  if not condition then error(message, 2) end
end
LUA

run_lua() {
  ROOT="$ROOT" XDG_STATE_HOME="$tmpdir/state" XDG_RUNTIME_DIR="$tmpdir" HYPRLAND_INSTANCE_SIGNATURE="test-instance" MARKER="$marker" \
    lua -e "dofile('$tmpdir/fake.lua')" - <<<"$1"
}

# The Pro Display was set on DP-1 and comes back on DP-2 through a dock. It
# gets its settings there, and only the ones chosen: the laptop, with only a
# scale saved, keeps whatever mode and position monitors.lua gives it.
printf '%s\t%s\t%s\t%s\n' \
  "5120x2880@60" "0x0" "2" "Apple Computer Inc ProDisplayXDR 0x0A110A08" \
  "" "" "1.6" "LG Display 0x0804" >"$settings"
run_lua '
plug("DP-2", "Apple Computer Inc ProDisplayXDR 0x0A110A08", { width = 5120, height = 2880, refresh_rate = 60, scale = 2, x = 0, y = 0 })
plug("eDP-1", "LG Display 0x0804", { width = 2880, height = 1800, refresh_rate = 120, scale = 1.6, x = 2560, y = 0 })
load_module()
check(#applied == 2, "applies every saved monitor while the config loads, got " .. #applied)
check(applied[1].output == "DP-2" and applied[1].mode == "5120x2880@60" and applied[1].position == "0x0" and applied[1].scale == 2,
  "applies the monitor'"'"'s settings on its new connector")
check(applied[2].output == "eDP-1" and applied[2].scale == 1.6 and applied[2].mode == nil and applied[2].position == nil,
  "applies only the settings chosen")
' || fail "monitor settings follow the monitor and set only what was chosen"
pass "monitor settings follow the monitor and set only what was chosen"

# Plugged in again, a monitor already running as saved is left alone; one that
# isn't gets its settings.
run_lua '
plug("DP-2", "Apple Computer Inc ProDisplayXDR 0x0A110A08", { width = 5120, height = 2880, refresh_rate = 60, scale = 2, x = 0, y = 0 })
plug("eDP-1", "LG Display 0x0804", { width = 2880, height = 1800, refresh_rate = 120, scale = 2, x = 2560, y = 0 })
load_module()
applied = {}
handlers["monitor.added"]({ name = "DP-2" })
check(#applied == 0, "leaves a monitor already running as saved alone")
handlers["monitor.added"]({ name = "eDP-1" })
check(#applied == 1 and applied[1].output == "eDP-1" and applied[1].scale == 1.6, "applies a returning monitor'"'"'s settings")
' || fail "monitor settings reapply only what differs when a monitor arrives"
pass "monitor settings reapply only what differs when a monitor arrives"

# GDK_SCALE follows the lowest scale, saved or running, rounded to a whole
# number and never below 1.
run_lua '
plug("DP-2", "Apple Computer Inc ProDisplayXDR 0x0A110A08", { width = 5120, height = 2880, refresh_rate = 60, scale = 2, x = 0, y = 0 })
plug("eDP-1", "LG Display 0x0804", { width = 2880, height = 1800, refresh_rate = 120, scale = 1.6, x = 2560, y = 0 })
load_module()
check(env.GDK_SCALE == "2", "rounds the lowest scale, 1.6, to 2, got " .. tostring(env.GDK_SCALE))
' || fail "monitor settings set GDK_SCALE from the lowest scale"
printf '%s\t%s\t%s\t%s\n' "" "" "1.25" "LG Display 0x0804" >"$settings"
run_lua '
plug("DP-2", "Apple Computer Inc ProDisplayXDR 0x0A110A08", { width = 5120, height = 2880, refresh_rate = 60, scale = 2, x = 0, y = 0 })
plug("eDP-1", "LG Display 0x0804", { width = 2880, height = 1800, refresh_rate = 120, scale = 1.25, x = 2560, y = 0 })
load_module()
check(env.GDK_SCALE == "1", "rounds 1.25 down to 1, got " .. tostring(env.GDK_SCALE))
' || fail "monitor settings round GDK_SCALE down"
pass "monitor settings set GDK_SCALE from the lowest scale"

# After a save, GDK_SCALE follows without any monitor being touched: the command
# that saved has already applied the change in its own order.
printf '%s\t%s\t%s\t%s\n' "1920x1200@60" "0x0" "1" "LG Display 0x0804" >"$settings"
run_lua '
plug("eDP-1", "LG Display 0x0804", { width = 2880, height = 1800, refresh_rate = 120, scale = 2, x = 0, y = 0 })
load_module()
applied, env = {}, {}
o.monitor_settings.update_gdk_scale()
check(#applied == 0, "touches no monitor")
check(env.GDK_SCALE == "1", "sets GDK_SCALE from the saved scale, got " .. tostring(env.GDK_SCALE))
' || fail "monitor settings update GDK_SCALE without touching monitors"
pass "monitor settings update GDK_SCALE without touching monitors"

# A saved rotation goes with the rest, and a monitor already turned that way
# isn't turned again when it arrives.
printf '%s\t%s\t%s\t%s\t%s\n' "" "0x0" "1.5" "1" "Dell Inc. DELL U2723QE" >"$settings"
run_lua '
plug("DP-3", "Dell Inc. DELL U2723QE", { width = 3840, height = 2160, refresh_rate = 60, scale = 1.5, x = 0, y = 0, transform = 1 })
load_module()
check(#applied == 1 and applied[1].transform == 1, "applies the saved rotation")
applied = {}
handlers["monitor.added"]({ name = "DP-3" })
check(#applied == 0, "leaves a monitor already turned as saved alone")
' || fail "monitor settings apply a saved rotation"
pass "monitor settings apply a saved rotation"

# Switched off in monitors.lua, the saved settings are left alone entirely.
printf '%s\t%s\t%s\t%s\n' "1920x1200@60" "0x0" "1" "LG Display 0x0804" >"$settings"
run_lua '
plug("eDP-1", "LG Display 0x0804", { width = 2880, height = 1800, refresh_rate = 120, scale = 2, x = 0, y = 0 })
omarchy_monitor_panel_settings = false
load_module()
handlers["monitor.added"]({ name = "eDP-1" })
o.monitor_settings.update_gdk_scale()
check(#applied == 0 and env.GDK_SCALE == nil, "applies nothing with the panel'"'"'s choices off")
' || fail "monitor settings stay out of the way when switched off in monitors.lua"
pass "monitor settings stay out of the way when switched off in monitors.lua"

# Until something is saved, monitors.lua alone decides, GDK_SCALE included.
rm -f "$settings"
run_lua '
plug("eDP-1", "LG Display 0x0804", { width = 2880, height = 1800, refresh_rate = 120, scale = 2, x = 0, y = 0 })
load_module()
check(#applied == 0 and env.GDK_SCALE == nil, "applies nothing without saved settings")
' || fail "monitor settings leave monitors.lua alone until something is saved"
pass "monitor settings leave monitors.lua alone until something is saved"

# On Apple Silicon every monitor rule maps sRGB into the display's own gamut,
# the panel's port-named rules included, since a rule without cm puts the
# display back on sRGB. A color choice of a rule's own wins, and nothing changes
# on a PC, where the display does the mapping itself.
wide_gamut_rules='
o.shell_quote = function(value) return value end
o.shell_succeeds = function() return apple end
package.loaded["default.hypr.wide-gamut"] = nil
require("default.hypr.wide-gamut")
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "DP-2", scale = 2 })
hl.monitor({ output = "DP-3", scale = 2, cm = "srgb" })
'
run_lua "apple = true $wide_gamut_rules"'
check(applied[1].cm == "edid" and applied[2].cm == "edid" and applied[2].scale == 2, "gives every rule EDID color")
check(applied[3].cm == "srgb", "keeps a color choice of its own")
' || fail "monitors get EDID color on Apple Silicon"
# The panel'"'"'s port-named rules, loading after monitors.lua, keep a cm chosen
# there for the monitor'"'"'s description or for every monitor.
run_lua '
apple = true
plug("DP-2", "", { description = "Apple Computer Inc ProDisplayXDR 0x0A110A08" })
plug("DP-3", "", { description = "Dell Inc. DELL U2723QE" })
o.shell_quote = function(value) return value end
o.shell_succeeds = function() return apple end
require("default.hypr.wide-gamut")
hl.monitor({ output = "", cm = "srgb" })
hl.monitor({ output = "desc:Apple Computer Inc ProDisplayXDR", cm = "dcip3" })
hl.monitor({ output = "DP-2", scale = 2 })
hl.monitor({ output = "DP-3", scale = 2 })
check(applied[3].cm == "dcip3", "keeps the cm chosen for the monitor'"'"'s description, got " .. tostring(applied[3].cm))
check(applied[4].cm == "srgb", "keeps the cm chosen for every monitor, got " .. tostring(applied[4].cm))
' || fail "port rules keep a cm chosen in monitors.lua"
run_lua "apple = false $wide_gamut_rules"'
check(applied[1].cm == nil and applied[2].cm == nil, "changes no rule off Apple Silicon")
' || fail "monitors keep sRGB off Apple Silicon"
pass "monitors get EDID color only on Apple Silicon"

# Two external outputs drop HPD while a third display stays blanked.
run_lua '
plug("eDP-1", "", { dpms_status = false })
plug("DP-1", "", { dpms_status = false })
plug("HDMI-A-1", "", { dpms_status = false })
load_blank_hold()
unplug("DP-1")
unplug("HDMI-A-1")
check(#applied == 2 and applied[1].output == "DP-1" and applied[1].disabled
  and applied[2].output == "HDMI-A-1" and applied[2].disabled, "holds both outputs")
check(#timers == 1, "both outputs share the wake timer")
plug("DP-1", "", { dpms_status = true })
tick()
check(#commands == 0, "a held output is not a wake")
load_blank_hold()
check(#applied == 2 and applied[1].disabled and applied[2].disabled
  and applied[1].output ~= applied[2].output, "restores both holds after a reload")
monitors[1].dpms_status = true
tick()
check(#commands == 1, "waking the other display requests a reload")
check(io.open(os.getenv("MARKER")) == nil, "clears the hold on wake")
print(commands[1])
' >"$tmpdir/reload-command" || fail "both outputs stay held until another display wakes"

# Exercise the emitted command using the real guard's paused state.
mkdir -p "$tmpdir/bin" "$tmpdir/guard"
ln -s "$ROOT/bin/omarchy-hyprland-reload-guard" "$tmpdir/bin/omarchy-hyprland-reload-guard"
cat >"$tmpdir/bin/omarchy-restart-hyprctl" <<'SH'
#!/bin/bash
printf '%s\n' "$OMARCHY_RELOAD_SKIP_REPLACED" >"$RELOAD_CALL"
SH
chmod +x "$tmpdir/bin/omarchy-restart-hyprctl"
touch "$tmpdir/guard/test-instance"
export OMARCHY_HYPRLAND_RELOAD_GUARD_STATE_DIR="$tmpdir/guard" RELOAD_CALL="$tmpdir/reload-call"
PATH="$tmpdir/bin:$PATH" bash "$tmpdir/reload-command" || fail "wake respects the reload guard"
[[ ! -e $RELOAD_CALL ]] || fail "wake does not reload while the guard is paused"
rm -- "$tmpdir/guard/test-instance"
PATH="$tmpdir/bin:$PATH" bash "$tmpdir/reload-command" || fail "wake reloads when the guard is clear"
[[ -f $RELOAD_CALL && $(<"$RELOAD_CALL") == "1" ]] || fail "wake reload skips a replaced compositor"
pass "both outputs stay held until wake, and wake respects the reload guard"

run_lua '
plug("eDP-1", "", { dpms_status = true })
plug("DP-1", "", { dpms_status = false })
load_blank_hold()
unplug("DP-1")
check(#applied == 0, "an unplug at a lit desk does not create a hold")
monitors[1].dpms_status = false
plug("HDMI-A-1", "", { dpms_status = false })
unplug("eDP-1")
check(#applied == 0, "the internal panel is not held")
unplug("HDMI-A-1")
check(#applied == 0, "the only remaining output is not held")
' || fail "a hold needs another blanked display and an external output leaving"
pass "a hold needs another blanked display and an external output leaving"

printf '%s\n' DP-1 >"$marker"
run_lua '
load_blank_hold()
local file = io.open(os.getenv("MARKER"))
check(file and file:read("*l") == "DP-1", "the keybinding scan leaves the hold alone")
file:close()
plug("eDP-1", "", { dpms_status = true })
load_blank_hold()
check(#applied == 0 and io.open(os.getenv("MARKER")) == nil, "reload after wake clears the hold")
' || fail "a monitorless keybinding scan leaves the hold alone"
pass "a monitorless keybinding scan leaves the hold alone"
