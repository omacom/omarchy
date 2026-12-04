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

applied, env, handlers, monitors, identities = {}, {}, {}, {}, {}

hl = {
  get_monitors = function() return monitors end,
  monitor = function(spec) applied[#applied + 1] = spec end,
  env = function(name, value) env[name] = value end,
  on = function(name, handler) handlers[name] = handler end,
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
run_lua '
apple = false
local open = io.open
io.open = function(path, mode)
  if not path:match("^/sys/class/dmi/id/") then
    return open(path, mode)
  end
end
'"$wide_gamut_rules"'
check(#applied == 3 and applied[1].cm == nil and applied[2].cm == nil, "changes no rule on a non-Apple PC")
' || fail "monitors keep sRGB on non-Apple PCs"
pass "monitors get EDID color on Apple Silicon and keep sRGB on non-Apple PCs"

# The reported MacBookPro14,3 EDID; an eDP output without usable primaries
# must not get the same default.
mkdir -p "$tmpdir/drm/card1-eDP-1" "$tmpdir/drm/card1-eDP-2"
printf '%s\n' 'MacBookPro14,3' >"$tmpdir/product_name"
printf 'APP\tApple Computer Inc\n' >"$tmpdir/pnp.ids"
printf '%b' \
  '\x00\xff\xff\xff\xff\xff\xff\x00\x06\x10\x30\xa0\x00\x00\x00\x00' \
  '\x26\x19\x01\x04\xb5\x21\x15\x78\x02\x0f\x55\xae\x52\x43\xb0\x26' \
  '\x0e\x4f\x54\x00\x00\x00\x01\x01\x01\x01\x01\x01\x01\x01\x01\x01' \
  '\x01\x01\x01\x01\x01\x01\x7c\x80\x40\x50\xb0\x08\x34\x70\x08\x20' \
  '\x68\x08\x4b\xcf\x10\x00\x00\x1a\x00\x00\x00\x10\x00\x00\x00\x00' \
  '\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\xfc\x00\x43' \
  '\x6f\x6c\x6f\x72\x20\x4c\x43\x44\x0a\x20\x20\x20\x00\x00\x00\x10' \
  '\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\x00\xfd' >"$tmpdir/drm/card1-eDP-1/edid"
cp "$tmpdir/drm/card1-eDP-1/edid" "$tmpdir/drm/card1-eDP-2/edid"
printf '\x00%.0s' {1..10} | dd of="$tmpdir/drm/card1-eDP-2/edid" bs=1 seek=25 conv=notrunc status=none
run_lua '
local fixtures = os.getenv("XDG_STATE_HOME") .. "/.."
local open = io.open
io.open = function(path, mode)
  path = path:gsub("^/sys/class/drm/", fixtures .. "/drm/")
    :gsub("^/sys/class/dmi/id/", fixtures .. "/")
    :gsub("^/usr/share/hwdata/", fixtures .. "/")
  return open(path, mode)
end
io.popen = function() error("Intel panel detection must not wait on a subprocess") end
os.execute = io.popen
o.shell_quote = function(value) return value end
o.shell_succeeds = function(command)
  check(command:match("/bin/omarchy%-hw%-aarch64%-apple$"), "only the existing Apple Silicon probe may use the shell")
  return false
end
local monitor = hl.monitor
require("default.hypr.wide-gamut")
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
check(applied[1].output == "" and applied[1].cm == nil, "leaves the catch-all rule unchanged")
check(#applied == 2 and applied[2].output == "eDP-1" and applied[2].cm == "edid"
  and applied[2].mode == "preferred" and applied[2].bitdepth == nil, "defaults only the internal P3 panel to EDID color")
hl.monitor({ output = "DP-1", scale = 2 })
hl.monitor({ output = "eDP-2", scale = 2 })
hl.monitor({ output = "eDP-1", scale = 2 })
check(applied[3].cm == nil and applied[4].cm == nil and applied[5].cm == "edid",
  "keeps EDID for panel settings without changing other outputs")
plug("eDP-1", "", { description = "Apple Computer Inc Color LCD" })
hl.monitor({ output = "desc:Apple Computer Inc Color LCD", cm = "srgb" })
hl.monitor({ output = "eDP-1", scale = 1.5 })
check(applied[#applied].cm == "srgb", "keeps a user color choice when applying panel settings")

applied, monitors = {}, {}
hl.monitor = monitor
package.loaded["default.hypr.wide-gamut"] = nil
require("default.hypr.wide-gamut")
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
hl.monitor({ output = "desc:Apple Computer Inc Color LCD", scale = 1.5, cm = "srgb" })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })
plug("eDP-1", "", { description = "Apple Computer Inc Color LCD" })
local function effective_panel_rule()
  local effective
  for _, rule in ipairs(applied) do
    -- Hyprland takes the last matching named rule before falling back to "".
    if rule.output == "eDP-1" or rule.output == "desc:" .. monitors[1].description then
      effective = rule
    end
  end
  return effective
end
local effective = effective_panel_rule()
check(effective and effective.scale == 1.5 and effective.cm == "srgb",
  "keeps the description rule ahead of a later catch-all on cold startup")

applied, monitors = {}, {}
hl.monitor = monitor
package.loaded["default.hypr.wide-gamut"] = nil
require("default.hypr.wide-gamut")
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
hl.monitor({ output = "desc:Dell Inc. DELL U2723QE", scale = 1.5, cm = "srgb" })
hl.monitor({ output = "", scale = 2 })
plug("eDP-1", "", { description = "Apple Computer Inc Color LCD" })
effective = effective_panel_rule()
check(effective and effective.scale == 2 and effective.cm == "edid",
  "applies a later catch-all to the panel when the description rule is for an external display")

local panel = "Apple Computer Inc Color LCD"
local function effective_rule(port, description, full)
  local fallback
  for i = #applied, 1, -1 do
    local rule = applied[i]
    local prefix = rule.output:match("^desc:%s*(.-)%s*$")
    if rule.output == port or (prefix and
      (description:sub(1, #prefix) == prefix or full:sub(1, #prefix) == prefix)) then
      return rule
    end
    if rule.output == "" then fallback = fallback or rule end
  end
  return fallback
end

local errors = {}
for _, discovered in ipairs({ false, true }) do
  for _, case in ipairs({
    { selector = panel, expected = "edid", scale = 1.5, name = "implicit panel description" },
    { selector = panel, cm = "srgb", port = true, expected = "srgb", scale = 2, name = "explicit description then port" },
    { selector = "Apple Computer Inc", cm = "srgb", then_description = true, expected = "srgb", scale = 2, name = "explicit description then narrower description" },
    { selector = "Apple Computer Inc", expected = "edid", scale = 1.5, shared = true, name = "shared description" },
  }) do
    applied, monitors = {}, {}
    hl.monitor = monitor
    package.loaded["default.hypr.wide-gamut"] = nil
    if discovered then
      plug("eDP-1", "", { description = panel })
      if case.shared then plug("DP-1", "", { description = "Apple Computer Inc StudioDisplay" }) end
    end
    require("default.hypr.wide-gamut")
    hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
    hl.monitor({ output = "desc:" .. case.selector, scale = 1.5, cm = case.cm })
    if case.port then
      hl.monitor({ output = "eDP-1", scale = 2 })
    elseif case.then_description then
      hl.monitor({ output = "desc:" .. panel, scale = 2 })
    end
    local rule = effective_rule("eDP-1", panel, panel .. "  (eDP-1)")
    if rule.cm ~= case.expected or rule.scale ~= case.scale then
      errors[#errors + 1] = case.name .. " (discovered=" .. tostring(discovered) .. "): got " ..
        tostring(rule.cm) .. " at scale " .. tostring(rule.scale)
    end
    if case.shared then
      local external = "Apple Computer Inc StudioDisplay"
      local external_rule = effective_rule("DP-1", external, external .. "  (DP-1)")
      check(external_rule.cm == nil and external_rule.scale == 1.5, "does not give an external display the panel default")
    end
  end
end
check(#errors == 0, table.concat(errors, "\n"))
' || fail "Intel MacBook Pro P3 panels get EDID color"
pass "Intel MacBook Pro P3 panels get EDID color"
