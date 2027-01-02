#!/bin/bash

# Each monitor's mode, position and scale, saved by the physical monitor, are
# applied whatever connector it turns up on. Runs default/hypr/monitor-settings.lua
# against a fake hl that records what the module asks of it.

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mkdir -p "$tmpdir/state/omarchy/monitors"
settings="$tmpdir/state/omarchy/monitors/settings"

cat >"$tmpdir/fake.lua" <<'LUA'
package.path = os.getenv("ROOT") .. "/?.lua;" .. package.path

applied, env, handlers, monitors, identities, timers = {}, {}, {}, {}, {}, {}

local getenv = os.getenv
os.getenv = function(name)
  if name == "GDK_SCALE" then return env[name] end
  return getenv(name)
end

hl = {
  get_monitors = function() return monitors end,
  monitor = function(spec) applied[#applied + 1] = spec end,
  env = function(name, value, export)
    env[name] = value
    if export and name == "GDK_SCALE" then activation_scale = value end
  end,
  on = function(name, handler) handlers[name] = handler end,
  timer = function(callback, options)
    timers[#timers + 1] = { callback = callback, options = options }
  end,
}

o = { workspaces = { identities = function() return identities end } }

function plug(name, identity, fields)
  fields.name = name
  monitors[#monitors + 1] = fields
  identities[name] = identity
end

function load_module(manual_scale)
  dofile(os.getenv("ROOT") .. "/default/hypr/monitors.lua")
  if manual_scale then hl.env("GDK_SCALE", manual_scale) end
  applied = {}
  package.loaded["default.hypr.monitor-settings"] = nil
  return require("default.hypr.monitor-settings")
end

function check(condition, message)
  if not condition then error(message, 2) end
end
LUA

run_lua() {
  ROOT="$ROOT" XDG_STATE_HOME="$tmpdir/state" lua -e "dofile('$tmpdir/fake.lua')" - <<<"$1"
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

run_lua '
plug("eDP-1", "Laptop", { scale = 1 })
plug("DP-2", "Apple Computer Inc ProDisplayXDR 0x0A110A08", { scale = 2 })
load_module("3")
check(env.GDK_SCALE == "1", "a connected saved scale takes precedence")
handlers["monitor.removed"]({ name = "DP-2" })
table.remove(monitors, 2)
timers[1].callback()
check(env.GDK_SCALE == "3" and activation_scale == "3", "restores the explicit scale for new apps")
' || fail "monitor settings restore the explicit GTK scale after unplugging the saved display"
pass "monitor settings restore the explicit GTK scale after unplugging the saved display"

# The external output still reports itself as mirrored during the reload that
# removes its mirror rule. Restore its saved layout when Extend takes effect.
run_lua '
plug("DP-2", "Apple Computer Inc ProDisplayXDR 0x0A110A08", { is_mirror = true, scale = 1, x = 2560, y = 0 })
load_module()
check(#applied == 0, "leaves the mirror settings alone while loading")
monitors[1].is_mirror = false
if handlers["config.reloaded"] then handlers["config.reloaded"]() end
check(#applied == 1 and applied[1].output == "DP-2" and applied[1].position == "0x0" and applied[1].scale == 2,
  "restores the saved layout when the mirror becomes an extended output")
' || fail "monitor settings restore the extended layout after leaving Mirror"
pass "monitor settings restore the extended layout after leaving Mirror"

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
load_module("3")
check(env.GDK_SCALE == "1", "a saved scale overrides explicit 3x and rounds 1.25 down to 1")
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
check(#applied == 0 and env.GDK_SCALE == "2", "applies only the default scale with the panel'"'"'s choices off")
' || fail "monitor settings stay out of the way when switched off in monitors.lua"
pass "monitor settings stay out of the way when switched off in monitors.lua"

# Fresh installs follow the running scale without requiring a panel choice.
rm -f "$settings"
run_lua '
plug("eDP-1", "Chromebook", { width = 1366, height = 768, scale = 1 })
load_module()
check(#applied == 0 and env.GDK_SCALE == "1", "uses 1x without changing the monitor")
monitors[1].scale = 2
handlers["hyprland.start"]()
check(env.GDK_SCALE == "2", "uses the actual scale once Hyprland starts")
monitors[1].scale = 3
if handlers["config.reloaded"] then handlers["config.reloaded"]() end
check(activation_scale == "3", "exports the new scale after a config reload")
plug("DP-1", "External", { scale = 1.25 })
handlers["monitor.added"]({ name = "DP-1" })
check(env.GDK_SCALE == "1", "uses the lowest scale when an unsaved monitor arrives")
' || fail "monitor settings set initial GTK scale from running monitors"
pass "monitor settings set initial GTK scale from running monitors"

run_lua '
plug("eDP-1", "Chromebook", { scale = 1 })
load_module("2")
handlers["hyprland.start"]()
check(env.GDK_SCALE == "2", "keeps an explicit 2x on a 1x display")
load_module()
check(env.GDK_SCALE == "1", "resumes automatic scaling after the explicit value is removed")
' || fail "monitor settings honor explicit GTK scale until a panel scale is saved"
pass "monitor settings honor explicit GTK scale until a panel scale is saved"

# Removal updates only the environment, after the teardown timer fires.
run_lua '
plug("eDP-1", "Retina", { scale = 2 })
plug("DP-1", "External", { scale = 1 })
load_module()
check(env.GDK_SCALE == "1", "uses the lowest connected scale before removal")
handlers["monitor.removed"]({ name = "DP-1" })
check(env.GDK_SCALE == "1", "waits for teardown before recomputing scale")
check(#timers == 1 and timers[1].options.type == "oneshot" and timers[1].options.timeout == 1,
  "queues a one-second teardown timer")
-- Removal completes after teardown returns, before the queued callback reads state.
table.remove(monitors, 2)
timers[1].callback()
check(env.GDK_SCALE == "2", "uses the remaining monitor scale after removal")
check(activation_scale == "2", "exports the remaining scale for activated apps")
check(#applied == 0, "applies no rules to the removed or remaining monitor")
' || fail "monitor settings update GTK scale after monitor removal"
pass "monitor settings update GTK scale after monitor removal"

run_lua '
load_module()
check(env.GDK_SCALE == "2", "keeps the default until a monitor exists")
plug("eDP-1", "Retina", { scale = 2 })
plug("DP-1", "Mirror", { scale = 1, is_mirror = true })
handlers["hyprland.start"]()
check(env.GDK_SCALE == "2", "ignores a mirror when choosing the initial scale")
' || fail "monitor settings handle startup without monitors and mirrored displays"
pass "monitor settings handle startup without monitors and mirrored displays"

# On Apple Silicon the built-in panel and Apple's wide-gamut displays map sRGB
# into their own gamut, whatever port they're on and whenever they're plugged
# in; every other monitor gets Hyprland's default sRGB. A rule's own cm wins.
# rule_for picks a monitor's rule the way Hyprland does: a call merges into the
# output's existing rule, and the latest rule naming the port or matching the
# description wins, else the latest rule for every monitor. Like Hyprland, it
# trims the description a rule matches.
wide_gamut='
o.shell_quote = function(value) return value end
o.shell_succeeds = function() return apple end
package.loaded["default.hypr.wide-gamut"] = nil
require("default.hypr.wide-gamut")
function rule_for(name, description)
  local rules = {}
  for _, call in ipairs(applied) do
    local output, merged = call.output or "", {}
    for i, rule in ipairs(rules) do
      if rule.output == output then merged = table.remove(rules, i) break end
    end
    for key, value in pairs(call) do merged[key] = value end
    merged.output = output
    rules[#rules + 1] = merged
  end
  for i = #rules, 1, -1 do
    local desc = rules[i].output:match("^desc:%s*(.-)%s*$")
    if rules[i].output == name or (desc and description:sub(1, #desc) == desc) then return rules[i] end
  end
  for i = #rules, 1, -1 do
    if rules[i].output == "" then return rules[i] end
  end
end
xdr = "Apple Computer Inc ProDisplayXDR 0x0A110A08"
studio = "Apple Computer Inc StudioDisplay 0x1114"
lg = "LG Electronics LG HDR 4K 209NTUWDD710"
panel = "Apple Computer Inc Apple Panel 9201b950"
plug("eDP-1", "", { description = panel })
'
run_lua "apple = true $wide_gamut"'
hl.monitor({ ouptut = "DP-2", disabled = true })
check(#applied == 1 and applied[1].output == nil and applied[1].ouptut == "DP-2",
  "lets Hyprland reject a rule with a missing output")
' || fail "monitor rules require an explicit output on Apple Silicon"
pass "monitor rules require an explicit output on Apple Silicon"

run_lua "apple = true $wide_gamut"'
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
-- Plugged in after the rules loaded, on any port.
check(rule_for("eDP-1", panel).cm == "edid", "gives the built-in panel EDID color")
check(rule_for("DP-1", xdr).cm == "edid" and rule_for("DP-1", xdr).scale == "auto", "gives a Pro Display XDR EDID color and the shared settings")
check(rule_for("DP-4", studio).cm == "edid", "gives a Studio Display EDID color")
check(rule_for("DP-5", "Apple Computer Inc Studio XDR 0x1234").cm == "edid" and rule_for("DP-6", "Apple Inc Studio XDR 0x1234").cm == "edid",
  "gives a Studio XDR EDID color")
check(rule_for("DP-2", lg).cm ~= "edid", "leaves another monitor on sRGB")
' || fail "Apple displays get EDID color, other monitors keep sRGB"
pass "Apple displays get EDID color, other monitors keep sRGB"

# The panel's port-named rules carry no cm: they get EDID color only on an
# Apple display, and keep a cm chosen in monitors.lua for the description or
# for every monitor. Port rules still beat the copies of a later "" rule.
run_lua "apple = true $wide_gamut"'
plug("DP-2", "", { description = xdr })
plug("DP-3", "", { description = lg })
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "DP-2", scale = 2 })
hl.monitor({ output = "DP-3", scale = 2 })
check(rule_for("DP-2", xdr).cm == "edid" and rule_for("DP-2", xdr).scale == 2, "gives an Apple display'"'"'s port rule EDID color")
check(rule_for("DP-3", lg).cm == "srgb", "leaves another monitor'"'"'s port rule on sRGB")
hl.monitor({ output = "", scale = 1.5 })
check(rule_for("DP-2", xdr).scale == 2, "keeps a port rule ahead of a later rule for every monitor")
check(rule_for("DP-1", studio).scale == 1.5 and rule_for("DP-1", studio).cm == "edid", "copies a later rule for every monitor to the Apple displays")
hl.monitor({ output = "DP-3", scale = 2, cm = "edid" })
check(rule_for("DP-3", lg).cm == "edid", "keeps a color choice of its own")
hl.monitor({ output = "desc:Apple Computer Inc ProDisplayXDR", cm = "dcip3" })
hl.monitor({ output = "DP-2", scale = 2 })
check(rule_for("DP-2", xdr).cm == "dcip3", "keeps the cm chosen for the description, got " .. tostring(rule_for("DP-2", xdr).cm))
hl.monitor({ output = "", cm = "srgb" })
check(rule_for("DP-1", studio).cm == "srgb" and rule_for("eDP-1", panel).cm == "srgb", "keeps the cm chosen for every monitor")
hl.monitor({ output = "", scale = 1.5 })
check(rule_for("DP-1", studio).cm == "srgb", "keeps the cm chosen for every monitor through a later shared rule")
' || fail "port rules get EDID color only on Apple displays"
pass "port rules get EDID color only on Apple displays"

# A port rule loaded before its Apple display was plugged in gets EDID color
# once the display arrives.
run_lua "apple = true $wide_gamut"'
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "DP-2", scale = 2 })
check(rule_for("DP-2", xdr).cm == "srgb", "has no display to check before it is plugged in")
plug("DP-2", "", { description = xdr })
handlers["monitor.added"](monitors[#monitors])
check(rule_for("DP-2", xdr).cm == "edid" and rule_for("DP-2", xdr).scale == 2, "gives the port rule EDID color once the display arrives")
local count = #applied
handlers["monitor.added"](monitors[#monitors])
check(#applied == count, "leaves the rule alone when nothing changed")
-- Swapped for another monitor on the same port: the merged rule must not keep edid.
monitors[#monitors].description = lg
handlers["monitor.added"](monitors[#monitors])
check(rule_for("DP-2", lg).cm == "srgb" and rule_for("DP-2", lg).scale == 2, "puts the port back on sRGB for another monitor")
' || fail "port rules wait for their monitor"
pass "port rules wait for their monitor"

# Description rules get EDID color for the monitors they match, connected now
# or plugged in later.
run_lua "apple = true $wide_gamut"'
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "desc:Apple Computer Inc Apple Panel", scale = 2 })
check(rule_for("eDP-1", panel).cm == "edid" and rule_for("eDP-1", panel).scale == 2,
  "gives a description rule for the built-in panel EDID color")
hl.monitor({ output = "desc:LG Electronics", scale = 1 })
check(rule_for("DP-3", lg).cm == "srgb", "leaves a description rule for another monitor on sRGB")
hl.monitor({ output = "desc:Apple Computer Inc", scale = 2 })
plug("DP-2", "", { description = xdr })
handlers["monitor.added"](monitors[#monitors])
check(rule_for("DP-2", xdr).cm == "edid", "gives a broad description rule EDID color once an XDR arrives")
' || fail "description rules get EDID color on Apple displays"
pass "description rules get EDID color on Apple displays"

# A description rule that matches no connected display gets EDID color once an
# Apple display it matches arrives (DP-5 has no rule of its own). A port rule
# with its own cm still wins over a description rule loaded before it.
run_lua "apple = true $wide_gamut"'
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "desc:Apple Computer Inc Pro", scale = 2 })
hl.monitor({ output = "DP-2", scale = 1.5, cm = "srgb" })
plug("DP-2", "", { description = xdr })
handlers["monitor.added"](monitors[#monitors])
check(rule_for("DP-2", xdr).cm == "srgb" and rule_for("DP-2", xdr).scale == 1.5, "keeps a later port rule ahead of a rechecked description rule")
check(rule_for("DP-5", xdr).cm == "edid", "gives a rechecked description rule EDID color")
hl.monitor({ output = "desc:Apple Computer Inc ProDisplayXDR", cm = "srgb" })
plug("DP-4", "", { description = studio })
hl.monitor({ output = "desc:Apple Computer Inc", scale = 2 })
check(rule_for("DP-4", studio).cm == "edid", "keeps one display'"'"'s cm off a broader description rule")
' || fail "description rules are rechecked on hotplug and yield to port rules"
pass "description rules are rechecked on hotplug and yield to port rules"

# A description rule matching an Apple display and another monitor is one
# rule, so both get EDID color; a later rule for the other monitor's port
# puts it back on sRGB.
run_lua "apple = true $wide_gamut"'
thunderbolt = "Apple Computer Inc Thunderbolt Display 0x9227"
plug("DP-2", "", { description = xdr })
plug("DP-3", "", { description = thunderbolt })
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "desc:Apple Computer Inc", scale = 2 })
check(rule_for("DP-2", xdr).cm == "edid" and rule_for("DP-2", xdr).supports_wide_color == -1, "gives the Apple display EDID color")
check(rule_for("DP-3", thunderbolt).cm == "edid" and rule_for("DP-3", thunderbolt).supports_wide_color == -1,
  "gives the other monitor the same rule")
hl.monitor({ output = "DP-3", scale = 2 })
check(rule_for("DP-3", thunderbolt).cm == "srgb" and rule_for("DP-3", thunderbolt).supports_wide_color == 0,
  "puts the other monitor back on sRGB with a rule of its own")
check(rule_for("DP-2", xdr).cm == "edid", "keeps the Apple display on EDID color")
' || fail "a description rule matching mixed monitors gives them all EDID color"
pass "a description rule matching mixed monitors gives them all EDID color"

# A description rule written with a space after "desc:" is read the way
# Hyprland reads it, which trims the space.
run_lua "apple = true $wide_gamut"'
plug("DP-2", "", { description = xdr })
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "desc: Apple Computer Inc Pro", scale = 2 })
check(rule_for("DP-2", xdr).cm == "edid" and rule_for("DP-2", xdr).scale == 2, "gives a spaced description rule EDID color")
hl.monitor({ output = "desc: Apple Computer Inc ProDisplay", cm = "srgb" })
hl.monitor({ output = "DP-2", scale = 2 })
check(rule_for("DP-2", xdr).cm == "srgb", "keeps the cm chosen for a spaced description")
' || fail "spaced description rules are read as Hyprland reads them"
pass "spaced description rules are read as Hyprland reads them"

# The replay keeps every field of a port rule, as Hyprland merges them.
run_lua "apple = true $wide_gamut"'
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "eDP-1", mode = "3456x2234@120" })
hl.monitor({ output = "eDP-1", scale = 2 })
hl.monitor({ output = "", mode = "preferred", scale = 1.5 })
local rule = rule_for("eDP-1", panel)
check(rule.mode == "3456x2234@120" and rule.scale == 2 and rule.cm == "edid", "keeps an earlier mode through a later rule for every monitor")
' || fail "replayed port rules keep every field"
pass "replayed port rules keep every field"

# A rule for every monitor stays a fallback for the panel and the Apple
# displays: their own rules stand alone, in either order, as Hyprland keeps
# them, and still get EDID color. A panel connected after the rules loaded
# gets the copy then, ahead of its own rule: at startup every panel does,
# since Hyprland loads the config before it adds any output.
run_lua "apple = true $wide_gamut"'
hl.monitor({ output = "", disabled = true })
hl.monitor({ output = "eDP-1", mode = "preferred", scale = 2 })
check(not rule_for("eDP-1", panel).disabled and rule_for("eDP-1", panel).cm == "edid", "keeps the panel on with its own rule loaded after")
hl.monitor({ output = "desc:Apple Computer Inc ProDisplayXDR", scale = 2 })
hl.monitor({ output = "", transform = 1 })
check(rule_for("eDP-1", panel).transform == nil and rule_for("eDP-1", panel).scale == 2, "keeps a later rule for every monitor off the panel'"'"'s rule")
check(not rule_for("DP-2", xdr).disabled and rule_for("DP-2", xdr).transform == nil and rule_for("DP-2", xdr).cm == "edid",
  "keeps an Apple display'"'"'s description rule standing alone")
check(rule_for("DP-1", studio).disabled and rule_for("DP-1", studio).cm == "edid", "still copies the rule for every monitor to the Apple displays")
' || fail "a rule for every monitor stays a fallback for Apple displays"
run_lua "apple = true $wide_gamut"'
monitors = {}
hl.monitor({ output = "", mode = "preferred", scale = 1.5, transform = 1 })
hl.monitor({ output = "eDP-1", scale = 2 })
plug("eDP-1", "", { description = panel })
handlers["monitor.added"](monitors[#monitors])
check(rule_for("eDP-1", panel).transform == nil and rule_for("eDP-1", panel).scale == 2 and rule_for("eDP-1", panel).cm == "edid",
  "keeps the panel'"'"'s own rule ahead of a copy made when it arrives")
' || fail "a panel connected later keeps its own rule standing alone"
run_lua "apple = true $wide_gamut"'
monitors = {}
hl.monitor({ output = "", mode = "preferred", scale = 1.5 })
plug("eDP-1", "", { description = panel })
handlers["monitor.added"](monitors[#monitors])
check(rule_for("eDP-1", panel).scale == 1.5 and rule_for("eDP-1", panel).cm == "edid", "gives a panel connected later the copy with EDID color")
' || fail "a panel connected later gets EDID color"
pass "a rule for every monitor stays a fallback for Apple displays"

# A rule of the user's never shares a name with a copy, so neither merges into
# the other: not one named exactly as a copy would be, in either order, nor
# one with the space after "desc:".
for output in "desc:Apple Computer Inc ProDisplayXDR" "desc: Apple Computer Inc ProDisplayXDR"; do
  run_lua "apple = true $wide_gamut"'
hl.monitor({ output = "", disabled = true })
hl.monitor({ output = "'"$output"'", scale = 2 })
hl.monitor({ output = "", transform = 1 })
check(not rule_for("DP-2", xdr).disabled and rule_for("DP-2", xdr).transform == nil and rule_for("DP-2", xdr).scale == 2,
  "keeps a rule loaded after the copy standing alone")
check(rule_for("DP-1", studio).disabled and rule_for("DP-1", studio).transform == 1, "still copies the rule for every monitor")
' || fail "a rule named like a copy stands alone when loaded after it ($output)"
  run_lua "apple = true $wide_gamut"'
hl.monitor({ output = "'"$output"'", scale = 2 })
hl.monitor({ output = "", disabled = true, transform = 1 })
check(not rule_for("DP-2", xdr).disabled and rule_for("DP-2", xdr).transform == nil and rule_for("DP-2", xdr).scale == 2,
  "keeps a rule loaded before the copy standing alone")
' || fail "a rule named like a copy stands alone when loaded before it ($output)"
done
pass "a rule of the user's never shares a name with a copy"

# EDID color the wrapper gives maps sRGB into the display's gamut without
# turning on wide-gamut signalling: Hyprland labels the edid preset BT.2020.
# A cm or supports_wide_color set in monitors.lua is left as chosen, and a
# display swapped off a port doesn't leave its setting on the port's rule.
run_lua "apple = true $wide_gamut"'
plug("DP-2", "", { description = xdr })
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "DP-2", scale = 2 })
check(rule_for("eDP-1", panel).supports_wide_color == -1, "turns off wide-gamut signalling for the panel'"'"'s EDID color")
check(rule_for("DP-2", xdr).supports_wide_color == -1, "turns it off for an Apple display'"'"'s port rule")
check(rule_for("DP-1", studio).supports_wide_color == -1, "turns it off for an Apple display'"'"'s copy")
check(rule_for("DP-3", lg).supports_wide_color ~= -1, "leaves it alone for another monitor")
hl.monitor({ output = "eDP-1", scale = 2, cm = "edid" })
check(rule_for("eDP-1", panel).supports_wide_color ~= -1, "leaves it alone for a cm chosen for the port")
hl.monitor({ output = "DP-2", supports_wide_color = 1 })
check(rule_for("DP-2", xdr).cm == "edid" and rule_for("DP-2", xdr).supports_wide_color == 1, "keeps a supports_wide_color chosen in monitors.lua")
hl.monitor({ output = "", cm = "edid" })
check(rule_for("DP-1", studio).cm == "edid" and rule_for("DP-1", studio).supports_wide_color ~= -1, "leaves it alone for a cm chosen for every monitor")
' || fail "EDID color the wrapper gives keeps wide-gamut signalling off"
run_lua "apple = true $wide_gamut"'
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "DP-2", scale = 2 })
plug("DP-2", "", { description = xdr })
handlers["monitor.added"](monitors[#monitors])
check(rule_for("DP-2", xdr).supports_wide_color == -1, "turns it off once an Apple display arrives")
monitors[#monitors].description = lg
handlers["monitor.added"](monitors[#monitors])
check(rule_for("DP-2", lg).cm == "srgb" and rule_for("DP-2", lg).supports_wide_color ~= -1, "puts it back for another monitor on the port")
' || fail "EDID color the wrapper gives keeps wide-gamut signalling off"
pass "EDID color the wrapper gives keeps wide-gamut signalling off"

# Reapply the broader rule in the same Lua process to change precedence while
# keeping the chosen presets and their hash-table order unchanged.
run_lua "apple = true $wide_gamut"'
plug("DP-2", "", { description = xdr })
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "desc:Apple Computer Inc", cm = "srgb" })
hl.monitor({ output = "desc:Apple Computer Inc ProDisplayXDR", cm = "dcip3" })
hl.monitor({ output = "DP-2", scale = 2 })
check(rule_for("DP-2", xdr).cm == "dcip3", "takes cm from the later narrower description rule, got " .. tostring(rule_for("DP-2", xdr).cm))
hl.monitor({ output = "desc:Apple Computer Inc", cm = "srgb" })
hl.monitor({ output = "DP-2", scale = 2 })
check(rule_for("DP-2", xdr).cm == "srgb", "takes cm from the later broader description rule, got " .. tostring(rule_for("DP-2", xdr).cm))
' || fail "port rule inherits cm from the last matching description rule"
pass "port rule inherits cm from the last matching description rule"

run_lua "apple = false $wide_gamut"'
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
hl.monitor({ output = "DP-2", scale = 2 })
check(#applied == 2 and applied[1].cm == nil and applied[2].cm == nil, "changes no rule off Apple Silicon")
' || fail "monitors keep sRGB off Apple Silicon"
pass "monitors keep sRGB off Apple Silicon"

# A built-in panel its platform package names in displays.conf with a panel
# line gets those settings in every rule for it, and nothing else changes.
# Runs default/hypr/panel-defaults.lua, rewritten to read a fixture in place of
# /usr/share/omarchy-platform/displays.conf, against a fake hl of its own.
panel_tmp="$tmpdir/panel"

mkdir -p "$panel_tmp/default/hypr"
displays_conf="$panel_tmp/displays.conf"
sed "s|/usr/share/omarchy-platform/displays.conf|$displays_conf|" \
  "$ROOT/default/hypr/panel-defaults.lua" >"$panel_tmp/default/hypr/panel-defaults.lua"
grep -Fq "$displays_conf" "$panel_tmp/default/hypr/panel-defaults.lua" || fail "the module reads the platform's displays.conf"

cat >"$panel_tmp/fake.lua" <<'LUA'
package.path = os.getenv("TMPROOT") .. "/?.lua;" .. os.getenv("ROOT") .. "/?.lua;" .. package.path

applied, handlers, monitors = {}, {}, {}

hl = {
  get_monitors = function() return monitors end,
  monitor = function(spec) applied[#applied + 1] = spec end,
  on = function(name, handler)
    handlers[name] = handlers[name] or {}
    handlers[name][#handlers[name] + 1] = handler
  end,
}

function fire(name, arg)
  for _, handler in ipairs(handlers[name] or {}) do
    handler(arg)
  end
end

function plug(name, fields)
  fields.name = name
  monitors[#monitors + 1] = fields
end

function load_module()
  package.loaded["default.hypr.panel-defaults"] = nil
  require("default.hypr.panel-defaults")
end

-- The rules given for an exact output name, in order.
function for_output(name)
  local found = {}
  for _, spec in ipairs(applied) do
    if spec.output == name then found[#found + 1] = spec end
  end
  return found
end

function last_for(name)
  local found = for_output(name)
  return found[#found]
end

-- The effective rule Hyprland picks for a monitor: calls with the same output
-- merge and move to the end, and the latest matching port or trimmed desc:
-- rule wins over the catch-all.
function rule_for(name, description)
  description = description or ""
  local rules = {}
  for _, call in ipairs(applied) do
    if type(call) == "table" and type(call.output) == "string" then
      local output, merged = call.output, {}
      for i, rule in ipairs(rules) do
        if rule.output == output then merged = table.remove(rules, i) break end
      end
      for key, value in pairs(call) do merged[key] = value end
      merged.output = output
      rules[#rules + 1] = merged
    end
  end
  for i = #rules, 1, -1 do
    local desc = rules[i].output:match("^desc:%s*(.-)%s*$")
    if rules[i].output == name or (desc and desc ~= "" and description:sub(1, #desc) == desc) then
      return rules[i]
    end
  end
  for i = #rules, 1, -1 do
    if rules[i].output == "" then return rules[i] end
  end
end

function check(condition, message)
  if not condition then error(message, 2) end
end
LUA

run_panel_lua() {
  ROOT="$ROOT" TMPROOT="$panel_tmp" lua -e "dofile('$panel_tmp/fake.lua')" - <<<"$1"
}

panel='
panel_desc = "Apple Computer Inc J604"
dell_desc = "Dell Inc. DELL U2723QE"
plug("eDP-1", { width = 3024, height = 1964, description = panel_desc })
plug("DP-1", { width = 3840, height = 2160, description = dell_desc })
'

cat >"$displays_conf" <<'CONF'
# The Retina panel; Apple Silicon has no GPU backlight
backlight-prefer apple-panel-bl
# The 14-inch MacBook Pro panel: 10 bits per channel, Display P3
panel eDP 3024x1964 bitdepth=10 cm=dp3
CONF

# Omarchy's catch-all reaches the panel as a rule of its own with the settings,
# and the catch-all itself, which also covers external monitors, has none.
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
check(applied[1].output == "" and applied[1].bitdepth == nil and applied[1].cm == nil, "leaves the catch-all without the settings")
local own = rule_for("eDP-1", panel_desc)
check(own and own.bitdepth == 10 and own.cm == "dp3", "gives the panel 10 bits and Display P3")
check(own.mode == "preferred" and own.position == "auto" and own.scale == "auto", "keeps the catch-all'"'"'s mode, position and scale")
local ext = rule_for("DP-1", dell_desc)
check(ext and ext.bitdepth == nil and ext.cm == nil and #for_output("DP-1") == 0, "gives an external monitor no rule")
' || fail "the catch-all gives the named panel its settings"
pass "the catch-all gives the named panel its settings"

# A rule naming the panel, from monitors.lua, the display panel or a command's
# hyprctl eval, keeps the settings; one naming an external monitor gets none.
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
hl.monitor({ output = "eDP-1", mode = "3024x1964@120", position = "auto", scale = 2 })
hl.monitor({ output = "DP-1", scale = 1.5 })
local own = rule_for("eDP-1", panel_desc)
check(own.bitdepth == 10 and own.cm == "dp3" and own.scale == 2 and own.mode == "3024x1964@120", "a scale change keeps 10 bits and Display P3")
check(rule_for("DP-1", dell_desc).bitdepth == nil and rule_for("DP-1", dell_desc).cm == nil, "an external monitor gets neither")
' || fail "rules naming the panel keep its settings"
pass "rules naming the panel keep its settings"

# A setting chosen in monitors.lua wins: for the port, for the monitor's
# description or for every monitor, later rules without one keep it, and the
# other setting still comes from the platform.
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "", scale = "auto" })
hl.monitor({ output = "eDP-1", scale = 2, bitdepth = 8 })
hl.monitor({ output = "eDP-1", scale = 1.6 })
check(rule_for("eDP-1", panel_desc).bitdepth == 8, "keeps 8 chosen for the port, got " .. tostring(rule_for("eDP-1", panel_desc).bitdepth))
check(rule_for("eDP-1", panel_desc).cm == "dp3", "still gives Display P3")
' || fail "a depth chosen for the port wins"
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "", scale = "auto" })
hl.monitor({ output = "desc:Apple Computer Inc J604", cm = "srgb" })
hl.monitor({ output = "eDP-1", scale = 2 })
check(rule_for("eDP-1", panel_desc).cm == "srgb", "keeps srgb chosen for the description, got " .. tostring(rule_for("eDP-1", panel_desc).cm))
check(rule_for("eDP-1", panel_desc).bitdepth == 10, "still gives 10 bits")
' || fail "a color preset chosen for the description wins"
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "", scale = "auto" })
hl.monitor({ output = "", scale = "auto", bitdepth = 8, cm = "srgb" })
check(rule_for("eDP-1", panel_desc).bitdepth == 8 and rule_for("eDP-1", panel_desc).cm == "srgb", "follows the settings chosen for every monitor")
hl.monitor({ output = "eDP-1", scale = 2 })
check(rule_for("eDP-1", panel_desc).bitdepth == 8 and rule_for("eDP-1", panel_desc).cm == "srgb", "keeps the settings chosen for every monitor")
' || fail "settings chosen for every monitor win"
pass "settings chosen in monitors.lua win, each on its own"

# A rule naming the panel by its description goes on unchanged, and the panel
# gets its own rule after it with the settings: an external display the same
# description matches is left alone, and a preset chosen in the rule still wins.
run_panel_lua "$panel"'
load_module()
studio_desc = "Apple Computer Inc StudioDisplay"
plug("DP-2", { width = 5120, height = 2880, description = studio_desc })
hl.monitor({ output = "", scale = "auto" })
hl.monitor({ output = "desc:Apple Computer Inc", scale = 2 })
local shared = rule_for("DP-2", studio_desc)
check(shared.bitdepth == nil and shared.cm == nil and shared.scale == 2, "leaves the shared description rule without the settings, got " .. tostring(shared.bitdepth) .. " " .. tostring(shared.cm))
local own = rule_for("eDP-1", panel_desc)
check(own and own.bitdepth == 10 and own.cm == "dp3" and own.scale == 2, "gives the panel its own rule with 10 bits, Display P3 and the scale")
check(#for_output("DP-2") == 0 and #for_output("DP-1") == 0, "gives the external displays no rule of their own")
hl.monitor({ output = "desc:Apple Computer Inc J604", scale = 2, cm = "srgb" })
check(rule_for("DP-2", studio_desc).cm == nil, "keeps the panel-specific description off the external display")
check(rule_for("eDP-1", panel_desc).cm == "srgb" and rule_for("eDP-1", panel_desc).bitdepth == 10, "keeps srgb chosen in the description rule and still gives 10 bits")
' || fail "a description rule for the panel keeps its settings and leaves external displays alone"
pass "a description rule for the panel keeps its settings and leaves external displays alone"

# Generated panel copies never share an output name with user rules or with
# one another: a disabled catch-all or a transformed description rule does not
# bleed into a later explicit port or description rule during reload.
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "", disabled = true })
hl.monitor({ output = "eDP-1", mode = "preferred", scale = 2 })
local own = rule_for("eDP-1", panel_desc)
check(not own.disabled and own.mode == "preferred" and own.scale == 2 and own.bitdepth == 10 and own.cm == "dp3",
  "keeps the panel enabled with its explicit port rule after a disabled catch-all, got disabled=" .. tostring(own.disabled))
' || fail "a disabled catch-all does not keep an explicit panel port rule disabled"
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "", disabled = true })
hl.monitor({ output = "desc:Apple Computer Inc", mode = "preferred", scale = 2 })
local own = rule_for("eDP-1", panel_desc)
check(not own.disabled and own.mode == "preferred" and own.scale == 2 and own.bitdepth == 10 and own.cm == "dp3",
  "keeps the panel enabled with a later description rule after a disabled catch-all, got disabled=" .. tostring(own.disabled))
' || fail "a disabled catch-all does not keep a later description rule disabled"
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "desc:Apple Computer Inc", transform = 1 })
hl.monitor({ output = "eDP-1", mode = "preferred", scale = 2 })
local own = rule_for("eDP-1", panel_desc)
check(own.transform == nil and own.mode == "preferred" and own.scale == 2 and own.bitdepth == 10 and own.cm == "dp3",
  "keeps an earlier description transform off a later explicit port rule, got transform=" .. tostring(own.transform))
' || fail "a description copy does not leak fields into a later explicit port rule"
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "", disabled = true })
hl.monitor({ output = "desc:Apple Computer Inc J604", scale = 2 })
hl.monitor({ output = "", transform = 1 })
local own = rule_for("eDP-1", panel_desc)
check(not own.disabled and own.transform == nil and own.scale == 2 and own.bitdepth == 10 and own.cm == "dp3",
  "keeps a user description rule matching the full panel description separate from generated copies")
' || fail "a user description rule matching the panel description stands alone"
pass "generated panel copies stay separate from user rules and from each other"

# Repeated calls for the same description, catch-all or port merge their
# fields before a panel arrives at cold startup, as Hyprland merges them.
run_panel_lua '
load_module()
panel_desc = "Apple Computer Inc J604"
hl.monitor({ output = "desc:Apple Computer Inc J604", scale = 2 })
hl.monitor({ output = "desc:Apple Computer Inc J604", transform = 1 })
plug("eDP-1", { width = 3024, height = 1964, description = panel_desc })
fire("monitor.added", { name = "eDP-1" })
local own = rule_for("eDP-1", panel_desc)
check(own.scale == 2 and own.transform == 1 and own.bitdepth == 10 and own.cm == "dp3",
  "merges repeated description calls before the panel arrives, got scale=" .. tostring(own.scale) .. " transform=" .. tostring(own.transform))
' || fail "repeated description calls retain earlier fields when the panel arrives"
run_panel_lua '
load_module()
panel_desc = "Apple Computer Inc J604"
hl.monitor({ output = "", mode = "preferred", scale = 1.5 })
hl.monitor({ output = "", transform = 1 })
plug("eDP-1", { width = 3024, height = 1964, description = panel_desc })
fire("monitor.added", { name = "eDP-1" })
local own = rule_for("eDP-1", panel_desc)
check(own.mode == "preferred" and own.scale == 1.5 and own.transform == 1 and own.bitdepth == 10 and own.cm == "dp3",
  "merges repeated catch-all calls before the panel arrives, got mode=" .. tostring(own.mode) .. " scale=" .. tostring(own.scale))
' || fail "repeated catch-all calls retain earlier fields when the panel arrives"
run_panel_lua '
load_module()
panel_desc = "Apple Computer Inc J604"
hl.monitor({ output = "eDP-1", mode = "3024x1964@120" })
hl.monitor({ output = "eDP-1", scale = 2 })
plug("eDP-1", { width = 3024, height = 1964, description = panel_desc })
fire("monitor.added", { name = "eDP-1" })
local own = rule_for("eDP-1", panel_desc)
check(own.mode == "3024x1964@120" and own.scale == 2 and own.bitdepth == 10 and own.cm == "dp3",
  "merges repeated port calls before the panel arrives, got mode=" .. tostring(own.mode) .. " scale=" .. tostring(own.scale))
' || fail "repeated port calls retain earlier fields when the panel arrives"
pass "repeated calls merge their fields before the panel arrives"

# Hyprland takes the latest rule naming a monitor, by port or by description,
# with the prefix trimmed. A description rule after the panel's port rule takes
# over, and the panel's own rule then follows it, also when the panel turns up
# later.
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "eDP-1", scale = 2 })
hl.monitor({ output = "", scale = "auto" })
hl.monitor({ output = "desc:Apple Computer Inc", scale = 1.5 })
local own = rule_for("eDP-1", panel_desc)
check(own and own.bitdepth == 10 and own.cm == "dp3" and own.scale == 1.5, "gives the panel its own rule after the description rule, got " .. tostring(own and own.scale))
' || fail "a description rule after the panel's port rule takes over"
run_panel_lua '
load_module()
panel_desc = "Apple Computer Inc J604"
hl.monitor({ output = "eDP-1", scale = 2 })
hl.monitor({ output = "desc:Apple Computer Inc", scale = 1.5 })
plug("eDP-1", { width = 3024, height = 1964, description = panel_desc })
fire("monitor.added", { name = "eDP-1" })
local own = rule_for("eDP-1", panel_desc)
check(own.scale == 1.5 and own.bitdepth == 10 and own.cm == "dp3", "follows the later description rule, got scale " .. tostring(own.scale))
' || fail "a panel arriving later follows the latest rule naming it"
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "desc: Apple Computer Inc ", scale = 2 })
local own = rule_for("eDP-1", panel_desc)
check(own and own.bitdepth == 10 and own.scale == 2, "matches the trimmed prefix")
' || fail "a description prefix is trimmed as Hyprland trims it"
run_panel_lua "$panel"'
load_module()
local presets = { "srgb", "dp3", "dcip3", "adobe", "wide", "edid" }
for i, cm in ipairs(presets) do
  hl.monitor({ output = "desc:" .. ("Apple Computer Inc J604"):sub(1, 17 + i), cm = cm })
end
hl.monitor({ output = "desc:Apple Computer Inc J604", scale = 2 })
hl.monitor({ output = "", scale = "auto" })
check(rule_for("eDP-1", panel_desc).cm == "edid", "keeps the preset chosen last, got " .. tostring(rule_for("eDP-1", panel_desc).cm))
' || fail "of several description rules choosing a preset, the latest wins"
pass "the latest rule naming the panel, by port or description, is the one it follows"

# The panel's own rule from monitors.lua isn't replaced by a later catch-all.
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "eDP-1", scale = 2 })
local before = #applied
hl.monitor({ output = "", scale = "auto" })
check(#applied == before + 1, "adds no panel copy over the panel'"'"'s own rule")
local own = rule_for("eDP-1", panel_desc)
check(own.bitdepth == 10 and own.cm == "dp3" and own.scale == 2, "the panel'"'"'s own rule has the settings")
' || fail "the panel's own rule stays in charge"
pass "the panel's own rule stays in charge"

# A rule with no output passes through untouched so Hyprland can reject it.
run_panel_lua "$panel"'
load_module()
hl.monitor({ ouptut = "DP-2", disabled = true })
check(#applied == 1 and applied[1].output == nil and applied[1].ouptut == "DP-2",
  "passes a malformed rule without output through unchanged")
' || fail "malformed rules without an output pass through unchanged"
pass "malformed rules without an output pass through unchanged"

# A panel at another mode, or one the file doesn't name, gets nothing: both
# the width and the height have to match.
for size in 'width = 2880, height = 1864' 'width = 2560, height = 1964' 'width = 3024, height = 1890'; do
  run_panel_lua '
plug("eDP-1", { '"$size"' })
load_module()
hl.monitor({ output = "", scale = "auto" })
hl.monitor({ output = "eDP-1", scale = 2 })
check(last_for("eDP-1").bitdepth == nil and last_for("eDP-1").cm == nil and #for_output("eDP-1") == 1, "leaves another panel alone")
' || fail "an unnamed panel gets nothing ($size)"
done
run_panel_lua '
plug("HDMI-A-1", { width = 3024, height = 1964 })
load_module()
hl.monitor({ output = "", scale = "auto" })
hl.monitor({ output = "HDMI-A-1", scale = 2 })
check(last_for("HDMI-A-1").bitdepth == nil and last_for("HDMI-A-1").cm == nil, "matches the connector too")
' || fail "a monitor on another connector gets nothing"
pass "only the named panel at its mode gets the settings"

# A panel that turns up after the config has loaded gets its rule then, once.
run_panel_lua '
load_module()
hl.monitor({ output = "", mode = "preferred", scale = "auto" })
check(#applied == 1, "no panel yet")
plug("eDP-1", { width = 3024, height = 1964, description = "Apple Computer Inc J604" })
fire("hyprland.start")
fire("monitor.added", { name = "eDP-1" })
check(#applied == 2, "one generated rule for the panel, got " .. #applied)
local own = rule_for("eDP-1", "Apple Computer Inc J604")
check(own.bitdepth == 10 and own.cm == "dp3" and own.scale == "auto", "the catch-all'"'"'s rule with the settings")
' || fail "a panel arriving later gets its settings"
run_panel_lua '
load_module()
hl.monitor({ output = "eDP-1", scale = 2 })
check(last_for("eDP-1").bitdepth == nil, "unknown until the panel is there")
plug("eDP-1", { width = 3024, height = 1964, description = "Apple Computer Inc J604" })
fire("monitor.added", { name = "eDP-1" })
local own = rule_for("eDP-1", "Apple Computer Inc J604")
check(own.bitdepth == 10 and own.cm == "dp3" and own.scale == 2, "its own rule again, with the settings")
' || fail "a named panel arriving later gets its settings"
pass "a panel arriving later gets its settings"

# A key this Omarchy doesn't know is skipped, and the ones it knows still apply.
printf 'panel eDP 3024x1964 bitdepth=10 sharpness=3\n' >"$displays_conf"
run_panel_lua "$panel"'
load_module()
hl.monitor({ output = "", scale = "auto" })
local own = rule_for("eDP-1", panel_desc)
check(own.bitdepth == 10 and own.sharpness == nil and own.cm == nil, "applies the known key only")
' || fail "an unknown key is skipped"
pass "an unknown key is skipped"

# Without a well-formed panel line, or without the file, hl.monitor isn't wrapped.
for content in missing 'backlight-prefer apple-panel-bl' 'panel eDP 3024x1964' 'panel eDP 3024x1964 sharpness=3' \
  'panel eDP 3024x1964 bitdepth=12' 'panel eDP 3024x1964 cm=hdr' 'panel eDP 3024x1964 cm=bogus bitdepth=10' \
  'panel eDP 3024x1964 bitdepth' 'panel eDP 3024-1964 bitdepth=10' 'panel ../eDP 3024x1964 bitdepth=10' \
  'panel-bitdepth eDP 3024x1964 10'; do
  if [[ $content == missing ]]; then
    rm -f "$displays_conf"
  else
    printf '%s\n' "$content" >"$displays_conf"
  fi
  run_panel_lua "$panel"'
local original = hl.monitor
load_module()
check(hl.monitor == original, "leaves hl.monitor alone")
' || fail "no well-formed panel line changes nothing ($content)"
done
pass "without a well-formed panel line nothing changes"

# With wide-gamut.lua in front on Apple Silicon, the panel takes the platform's
# preset over wide-gamut's EDID one, Apple external displays keep wide-gamut's
# EDID preset while non-Apple external monitors keep sRGB, and a preset chosen
# for the panel still wins.
if [[ -f $ROOT/default/hypr/wide-gamut.lua ]]; then
  printf 'panel eDP 3024x1964 bitdepth=10 cm=dp3\r\n' >"$displays_conf"
  run_panel_lua "$panel"'
studio_desc = "Apple Computer Inc StudioDisplay"
plug("DP-2", { width = 5120, height = 2880, description = studio_desc })
o = { shell_quote = function(value) return value end, shell_succeeds = function() return true end }
require("default.hypr.wide-gamut")
load_module()
hl.monitor({ output = "", scale = "auto" })
hl.monitor({ output = "eDP-1", scale = 2 })
hl.monitor({ output = "DP-1", scale = 1.5 })
hl.monitor({ output = "DP-2", scale = 2 })
check(rule_for("eDP-1", panel_desc).bitdepth == 10 and rule_for("eDP-1", panel_desc).cm == "dp3", "the panel gets 10 bits and Display P3, got " .. tostring(rule_for("eDP-1", panel_desc).cm))
check(rule_for("DP-1", dell_desc).cm == "srgb" and rule_for("DP-1", dell_desc).bitdepth == nil, "a non-Apple external monitor keeps sRGB, got " .. tostring(rule_for("DP-1", dell_desc).cm))
check(rule_for("DP-2", studio_desc).cm == "edid" and rule_for("DP-2", studio_desc).bitdepth == nil, "an Apple external display keeps EDID color, got " .. tostring(rule_for("DP-2", studio_desc).cm))
hl.monitor({ output = "eDP-1", cm = "srgb" })
hl.monitor({ output = "eDP-1", scale = 2 })
check(rule_for("eDP-1", panel_desc).cm == "srgb", "a preset chosen for the panel wins")
' || fail "panel settings compose with wide-gamut"
  run_panel_lua "$panel"'
studio_desc = "Apple Computer Inc StudioDisplay"
plug("DP-2", { width = 5120, height = 2880, description = studio_desc })
o = { shell_quote = function(value) return value end, shell_succeeds = function() return true end }
require("default.hypr.wide-gamut")
load_module()
hl.monitor({ output = "", disabled = true })
hl.monitor({ output = "eDP-1", mode = "preferred", scale = 2 })
local own = rule_for("eDP-1", panel_desc)
check(not own.disabled and own.mode == "preferred" and own.scale == 2 and own.bitdepth == 10 and own.cm == "dp3",
  "keeps the panel enabled with wide-gamut after a disabled catch-all")
check(rule_for("DP-2", studio_desc).disabled and rule_for("DP-2", studio_desc).cm == "edid",
  "still disables unmatched Apple displays via the catch-all")
' || fail "panel settings stay enabled after a disabled catch-all with wide-gamut"
  run_panel_lua '
panel_desc = "Apple Computer Inc J604"
o = { shell_quote = function(value) return value end, shell_succeeds = function() return true end }
require("default.hypr.wide-gamut")
load_module()
hl.monitor({ output = "", disabled = true })
hl.monitor({ output = "desc:Apple Computer Inc J604", scale = 2 })
hl.monitor({ output = "desc:Apple Computer Inc J604", transform = 1 })
plug("eDP-1", { width = 3024, height = 1964, description = panel_desc })
fire("monitor.added", monitors[#monitors])
local own = rule_for("eDP-1", panel_desc)
check(not own.disabled and own.scale == 2 and own.transform == 1 and own.bitdepth == 10 and own.cm == "dp3",
  "preserves merged description fields and stays enabled on cold startup with wide-gamut")
' || fail "cold startup merged description rules compose with wide-gamut"
  pass "panel settings compose with wide-gamut"
fi
