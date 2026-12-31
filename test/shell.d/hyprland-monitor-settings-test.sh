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

applied, commands, env, handlers, monitors, identities, timers = {}, {}, {}, {}, {}, {}, {}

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
  exec_cmd = function(command) commands[#commands + 1] = command end,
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

# Hyprland keeps a port's rule after its monitor is gone, so a different one
# plugged in there would come up turned and scaled like the first. Only a reload
# drops the rule, and one is enough however many monitors changed ports.
run_lua '
plug("DP-2", "Apple Computer Inc ProDisplayXDR 0x0A110A08", { width = 5120, height = 2880, refresh_rate = 60, scale = 2, x = 0, y = 0 })
plug("DP-3", "LG Display 0x0804", { scale = 1.6 })
plug("DP-4", "Unsaved", { scale = 1 })
load_module()
handlers["monitor.added"]({ name = "DP-2" })
identities["DP-2"] = "DP-2"
handlers["monitor.added"]({ name = "DP-2" })
identities["DP-4"] = "Other"
handlers["monitor.added"]({ name = "DP-4" })
check(#commands == 0, "keeps the rule for the same monitor, one that cannot say what it is, and an unsaved one")
identities["DP-2"] = "Projector"
handlers["monitor.added"]({ name = "DP-2" })
check(#commands == 1, "remembers the saved monitor through a missing description")
identities["DP-3"] = "TV"
handlers["monitor.added"]({ name = "DP-3" })
check(#commands == 1 and commands[1]:find("omarchy-restart-hyprctl", 1, true), "reloads once for a different monitor, got " .. #commands)
load_module()
check(#applied == 0 and #commands == 1, "neither restores the old rules nor reloads again")
identities["DP-3"] = "LG Display 0x0804"
handlers["monitor.added"]({ name = "DP-3" })
identities["DP-3"] = "TV"
handlers["monitor.added"]({ name = "DP-3" })
check(#commands == 2, "a later swap can reload again")
' || fail "monitor replacements request one reload per group of swaps"
pass "monitor replacements request one reload per group of swaps"

printf '\t\t1.25\t1\tDP-5\n' >>"$settings"
run_lua '
plug("DP-5", "DP-5", { scale = 1 })
load_module()
check(#applied == 1 and #commands == 0, "applies the anonymous monitor settings without reloading")
identities["DP-5"] = "Projector"
handlers["monitor.added"]({ name = "DP-5" })
check(#commands == 1, "drops the rule saved under the connector name")
' || fail "a projector replaces a monitor with no description"
pass "a projector replaces a monitor with no description"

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

# Monitors coming and going on a stand-in for Hyprland, which lays them out with
# its next frame: at the position in the rule for their port, or else to the
# right of the others, at the top. It tells only when that changed anything. A
# port's first rule starts from Hyprland's defaults, so one without a scale gives
# the monitor another scale.
arrangements="$tmpdir/state/omarchy/monitors/arrangements"
desk='
size = { Laptop = { 2880, 1800, 2 }, Dell = { 2560, 1440, 1 }, LG = { 1920, 1080, 1 }, Projector = { 1280, 720, 1 }, TV = { 1920, 1080, 1 } }
rules = {}

function frame(passes)
  for _, rule in ipairs(applied) do
    rules[rule.output] = rules[rule.output] or { scale = 3 }
    for key, value in pairs(rule) do rules[rule.output][key] = value end
  end
  applied = {}

  local edge, changed = 0, false
  for _, explicit in ipairs({ true, false }) do
    for _, monitor in ipairs(monitors) do
      local rule = rules[monitor.name] or {}
      if (rule.position ~= nil) == explicit then
        local was = ("%sx%s %s"):format(monitor.x, monitor.y, monitor.scale)
        local x, y = (rule.position or edge .. "x0"):match("(.+)x(.+)")
        monitor.x, monitor.y, monitor.scale = tonumber(x), tonumber(y), rule.scale or monitor.scale
        edge = math.max(edge, monitor.x + monitor.width // monitor.scale)
        changed = changed or was ~= ("%sx%s %s"):format(monitor.x, monitor.y, monitor.scale)
      end
    end
  end
  if changed then
    passes = (passes or 0) + 1
    check(passes < 20, "the monitors never come to rest")
    handlers["monitor.layout_changed"]()
    frame(passes)
  end
end

function settle()
  frame()
  while #timers > 0 do
    table.remove(timers, 1).callback()
    frame()
  end
end

function arrive(name, identity)
  plug(name, identity, { width = size[identity][1], height = size[identity][2], scale = size[identity][3] })
  frame()
  handlers["monitor.added"]({ name = name })
  settle()
end

function leave(name)
  handlers["monitor.removed"]({ name = name })
  for index, monitor in ipairs(monitors) do
    if monitor.name == name then table.remove(monitors, index) break end
  end
  identities[name] = nil
  settle()
end

-- As the display panel does it: move them, save each, then the arrangement.
function arrange(positions, scale)
  for name, position in pairs(positions) do
    local identity = identities[name]
    size[identity][3] = scale or size[identity][3]
    hl.monitor({ output = name, position = position, scale = size[identity][3] })
  end
  settle()

  local file = io.open(os.getenv("XDG_STATE_HOME") .. "/omarchy/monitors/settings", "a")
  for name, position in pairs(positions) do
    file:write(("\t%s\t%s\t\t%s\n"):format(position, size[identities[name]][3], identities[name]))
  end
  file:close()
  o.monitor_settings.remember(positions)
end

function reload()
  rules = {}
  load_module()
  settle()
end

function expect(wanted, message)
  local layout = {}
  for _, monitor in ipairs(monitors) do
    layout[#layout + 1] = ("%s %dx%d"):format(identities[monitor.name], monitor.x, monitor.y)
  end
  table.sort(layout)
  layout = table.concat(layout, ", ")
  check(layout == wanted, message .. ": wanted " .. wanted .. ", got " .. layout)
end
'

# Two desks: one with the Dell above the laptop, one with the LG to its right.
rm -f "$settings"
run_lua "$desk"'
load_module()
arrive("eDP-1", "Laptop")
arrive("DP-1", "Dell")
arrange({ ["DP-1"] = "0x0", ["eDP-1"] = "560x1440" })
leave("DP-1")
arrive("DP-2", "LG")
arrange({ ["eDP-1"] = "0x0", ["DP-2"] = "1440x0" })
leave("DP-2")

arrive("DP-5", "Dell")
expect("Dell 0x0, Laptop 560x1440", "the first desk comes back, on another port")
reload()
expect("Dell 0x0, Laptop 560x1440", "a reload changes nothing")
arrive("DP-2", "LG")
expect("Dell 0x0, LG 2560x0, Laptop 560x1440", "a third monitor moves none of the two in place")
arrange({ ["DP-5"] = "0x0", ["DP-2"] = "0x1440", ["eDP-1"] = "1920x1440" })
leave("DP-5")
expect("LG 1440x0, Laptop 0x0", "two of three go back to their own arrangement")
arrive("DP-5", "Dell")
expect("Dell 0x0, LG 0x1440, Laptop 1920x1440", "and the three to theirs")

leave("eDP-1")
arrange({ ["DP-2"] = "0x1440" }, 1.5)
arrive("eDP-1", "Laptop")
expect("Dell 0x0, LG 0x1440, Laptop 1280x1440", "the laptop moves over to the LG, scaled up while its lid was closed")
leave("DP-2")

leave("eDP-1")
arrange({ ["DP-5"] = "0x0" }, 1.25)
arrive("eDP-1", "Laptop")
expect("Dell 0x0, Laptop 560x1152", "and up to the Dell")

arrange({ ["DP-5"] = "0x0", ["eDP-1"] = "3000x0" })
reload()
expect("Dell 0x0, Laptop 3000x0", "a gap left between two monitors stays")
' || fail "each set of monitors goes back to its own arrangement"
[[ $(wc -l <"$arrangements") == 4 ]] || fail "each set of monitors keeps one arrangement" "$(<"$arrangements")"
pass "each set of monitors goes back to its own arrangement"

# Another scale for the laptop, chosen while it was alone, moves the monitors past
# its edges along. Where that would tear them apart, they go only one way or stay.
rm -f "$settings" "$arrangements"
run_lua "$desk"'
size.Laptop = { 1920, 1080, 1 }
load_module()
arrive("eDP-1", "Laptop")
arrive("DP-1", "TV")
arrive("DP-2", "LG")
arrive("DP-3", "Dell")

function rescale(scale, ...)
  local others = { ... }
  for _, name in ipairs(others) do
    others[name] = identities[name]
    leave(name)
  end
  arrange({ ["eDP-1"] = "0x0" }, scale)
  for _, name in ipairs(others) do arrive(name, others[name]) end
end

arrange({ ["eDP-1"] = "0x0", ["DP-1"] = "1920x0", ["DP-2"] = "0x1080", ["DP-3"] = "1920x1080" })
rescale(1.25, "DP-1", "DP-2", "DP-3")
expect("Dell 1920x1080, LG 0x864, Laptop 0x0, TV 1920x0", "a grid of four keeps its shape around a smaller one")
rescale(0.75, "DP-3", "DP-2", "DP-1")
expect("Dell 2560x1080, LG 0x1440, Laptop 0x0, TV 2560x0", "and around a larger one")
reload()
expect("Dell 2560x1080, LG 0x1440, Laptop 0x0, TV 2560x0", "a reload changes nothing")

leave("DP-3")
arrange({ ["eDP-1"] = "0x0", ["DP-1"] = "0x1080", ["DP-2"] = "1920x1080" }, 1)
rescale(1.25, "DP-1", "DP-2")
expect("LG 1920x864, Laptop 0x0, TV 0x864", "a row of two below the laptop stays level")

arrange({ ["eDP-1"] = "0x0", ["DP-1"] = "-1920x400", ["DP-2"] = "-2400x1480" })
rescale(0.5, "DP-1", "DP-2")
expect("LG -2400x1480, Laptop 0x0, TV -1920x400", "one below the TV stays there, though the laptop now reaches further down")
' || fail "an arrangement keeps its shape around a monitor with a new size"
pass "an arrangement keeps its shape around a monitor with a new size"

# Without an arrangement of their own, no monitor covers another or ends up where
# the pointer can't get to it.
rm -f "$arrangements"
printf '\t%s\t%s\t\t%s\n' 0x0 2 Laptop 1440x0 1 Dell 1440x0 1 LG >"$settings"
run_lua "$desk"'
load_module()
arrive("eDP-1", "Laptop")
arrive("DP-1", "Dell")
arrive("DP-2", "LG")
expect("Dell 1440x0, LG 4000x0, Laptop 0x0", "saved in one spot at two desks, two monitors stand side by side")

arrange({ ["DP-1"] = "0x0", ["eDP-1"] = "2560x540", ["DP-2"] = "4000x360" })
leave("eDP-1")
expect("Dell 0x0, LG 2560x360", "two monitors close up around the laptop, its lid closed")
arrive("eDP-1", "Laptop")
expect("Dell 0x0, LG 4000x360, Laptop 2560x540", "and make room for it again")
leave("DP-1")
leave("DP-2")

arrange({ ["eDP-1"] = "560x1440" })
arrive("HDMI-A-1", "Projector")
expect("Laptop 560x0, Projector 2000x0", "the laptop, saved below a monitor at home, meets a new projector")
reload()
expect("Laptop 560x0, Projector 2000x0", "a reload changes nothing")
leave("eDP-1")
reload()
arrive("eDP-1", "Laptop")
expect("Laptop 560x0, Projector 2000x0", "they meet when the lid opens too")
leave("HDMI-A-1")
expect("Laptop 560x0", "on its own, the laptop stays where it is")

arrange({ ["eDP-1"] = "-2000x-900" })
arrive("HDMI-A-1", "Projector")
expect("Laptop -1440x0, Projector 0x0", "the laptop, saved above and left of one, meets it as well")

arrive("DP-1", "TV")
arrange({ ["eDP-1"] = "0x500" })
leave("DP-1")
arrange({ ["eDP-1"] = "0x1200" })
expect("Laptop 0x1200, Projector 1440x0", "the laptop goes where it is moved, even out of reach")
reload()
expect("Laptop 0x1200, Projector 1440x0", "and stays there")
' || fail "monitors never arranged together stay apart and within reach"
pass "monitors never arranged together stay apart and within reach"

# The laptop and the LG were arranged with the Dell and with the TV, so with a
# projector both arrangements fit equally well. The monitors settle on one.
rm -f "$settings" "$arrangements"
run_lua "$desk"'
load_module()
arrive("eDP-1", "Laptop")
arrive("DP-1", "LG")
arrive("DP-2", "Dell")
arrange({ ["eDP-1"] = "0x0", ["DP-1"] = "0x900", ["DP-2"] = "1920x900" })
leave("DP-2")
arrive("DP-2", "TV")
arrange({ ["DP-2"] = "0x0", ["eDP-1"] = "0x1080", ["DP-1"] = "1440x1080" })
leave("DP-2")
arrive("HDMI-A-1", "Projector")
expect("LG 1440x0, Laptop 0x0, Projector 3360x0", "they stay beside each other as at the TV")
reload()
expect("LG 1440x0, Laptop 0x0, Projector 3360x0", "a reload changes nothing")
' || fail "monitors come to rest between two arrangements"
pass "monitors come to rest between two arrangements"

# Hyprland can place an arriving monitor right where it belongs. It still gets
# its position, since the next one would move it, and its other settings.
rm -f "$arrangements"
printf '\t%s\t%s\t\t%s\n' 0x0 2 Laptop 1440x0 1.25 Dell 1440x-1080 1 LG >"$settings"
run_lua "$desk"'
size.Dell[3] = 1.25
load_module()
arrive("eDP-1", "Laptop")
arrive("DP-1", "Dell")
arrive("DP-2", "LG")
expect("Dell 1440x0, LG 1440x-1080, Laptop 0x0", "monitors that arrived in place stay there")
check(monitors[2].scale == 1.25, "keeps its scale, got " .. monitors[2].scale)
' || fail "a monitor that arrives in place keeps its position and scale"
pass "a monitor that arrives in place keeps its position and scale"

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
