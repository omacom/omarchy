#!/bin/bash
# Host tests for default/hypr/modes/mobile.lua, drive-automount autostart guard, and omarchy-toggle-mobile-mode.
set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

# 1. Execute default/hypr/modes/mobile.lua with a mock Hyprland Lua runtime.
lua - "$ROOT" <<'LUA'
local root = arg[1]
package.path = root .. "/?.lua;" .. package.path

local configs = {}
local envs = {}
local anims = {}
local unbinds = {}
local layer_rules = {}
local window_rules = {}
local listeners = {}
local active_mon = { width = 1080, height = 2340, scale = 3, transform = 0 } -- 360x780 compact portrait display

_G.omarchy_form_factor = "mobile"
_G.hl = {
  get_config = function(key)
    if key == "misc.disable_watchdog_warning" then return false end
    return nil
  end,
  config = function(tbl) configs[#configs + 1] = tbl end,
  env = function(k, v) envs[k] = v end,
  animation = function(tbl) anims[tbl.leaf] = tbl end,
  unbind = function(k) unbinds[k] = true end,
  layer_rule = function(rule)
    assert(type(rule) == "table" and type(rule.match) == "table", "hl.layer_rule expects a single rule table with match")
    layer_rules[rule.match.namespace] = rule
  end,
  window_rule = function(rule) window_rules[#window_rules + 1] = rule end,
  get_active_monitor = function() return active_mon end,
  on = function(ev, fn) listeners[ev] = fn end,
}

local M = require("default.hypr.modes.mobile")

-- Verify Hyprland layout, touch/DPMS, env, animations, and laptop key unbinds.
assert(#configs == 1, "expected 1 hl.config call")
local cfg = configs[1]
assert(cfg.general.gaps_in == 0 and cfg.general.gaps_out == 0 and cfg.general.border_size == 0)
assert(cfg.general.layout == "scrolling" and cfg.scrolling.column_width == 1.0)
assert(cfg.misc.disable_watchdog_warning == true)
assert(cfg.misc.key_press_enables_dpms == false and cfg.misc.mouse_move_enables_dpms == false)
assert(cfg.cursor.hide_on_touch == true)
assert(envs["GDK_SCALE"] == "1", "expected GDK_SCALE=1")
assert(anims["windows"].enabled == false and anims["layersIn"].enabled == true)
assert(not unbinds["switch:on:Lid Switch"] and not unbinds["switch:off:Lid Switch"], "lid switch must stay bound so laptops lock on AC")
assert(unbinds["XF86TouchpadToggle"] and unbinds["XF86TouchpadOn"] and unbinds["XF86TouchpadOff"])
assert(layer_rules["^omarchy-mobile-.*"] and layer_rules["^omarchy-mobile-.*"].no_anim == true and layer_rules["^omarchy-mobile-.*"].animation == "none")
assert(_G.omarchy_mobile_mode == true, "mobile mode must mark _G.omarchy_mobile_mode")

-- Verify floating dialogs are clamped inside a 360x780 logical compact display.
local lw, lh = M.logical_size(active_mon)
assert(lw == 360 and lh == 780, string.format("got %dx%d", lw, lh))
assert(M.is_compact_monitor(active_mon) == true)
local dw, dh = M.dialog_size(active_mon, 875, 600)
assert(dw <= 360 and dh <= 780 and dw == 338 and dh == 600, string.format("compact dialog %dx%d", dw, dh))

-- Verify named rules replace in place rather than stacking unnamed rules.
local found_floating_name, found_about_name = false, false
for _, r in ipairs(window_rules) do
  if r.name == "omarchy-mobile-floating-bounds" then found_floating_name = true end
  if r.name == "omarchy-mobile-about-bounds" then found_about_name = true end
end
assert(found_floating_name and found_about_name, "expected named floating/about dialog rules")

-- Verify taller compact display (1224x2700 @ scale 3 -> 408x900 logical).
local tall_compact = { width = 1224, height = 2700, scale = 3, transform = 0 }
local tdw, tdh = M.dialog_size(tall_compact, 875, 600)
assert(tdw == 383 and tdh == 600, string.format("tall compact dialog %dx%d", tdw, tdh))

-- Verify portrait-rotated monitor (transform=1 swaps 2340x1080 -> 360x780 logical).
local rot = { width = 2340, height = 1080, scale = 3, transform = 1 }
local rw, rh = M.logical_size(rot)
assert(rw == 360 and rh == 780, string.format("rotated logical %dx%d", rw, rh))

-- Verify docked 4K external monitor (3840x2160 @ scale 2 -> 1920x1080 logical) keeps desktop bounds.
local desk = { width = 3840, height = 2160, scale = 2, transform = 0 }
assert(M.is_compact_monitor(desk) == false)
local dkw, dkh = M.dialog_size(desk, 875, 600)
assert(dkw == 875 and dkh == 600, string.format("desktop dialog %dx%d", dkw, dkh))

-- Verify monitor.focused callback updates rules dynamically when docking (both with monitor arg and nil arg).
assert(type(listeners["monitor.focused"]) == "function")
local before_rules = #window_rules
listeners["monitor.focused"](desk)
assert(#window_rules > before_rules, "expected updated floating rules on dock")

-- Repeated callback with unchanged geometry is a no-op.
local after_dock = #window_rules
listeners["monitor.focused"](desk)
assert(#window_rules == after_dock, "unchanged monitor geometry should not rewrite rules")

-- Callback with no monitor argument falls back to hl.get_active_monitor().
active_mon = { width = 1080, height = 2340, scale = 3, transform = 0 }
listeners["monitor.focused"]()
assert(#window_rules > after_dock, "nil monitor.focused arg should query hl.get_active_monitor()")

-- Verify older Hyprland without misc.disable_watchdog_warning omits that key.
package.loaded["default.hypr.modes.mobile"] = nil
configs = {}
_G.hl.get_config = function() return nil end
require("default.hypr.modes.mobile")
assert(configs[1].misc.disable_watchdog_warning == nil, "must omit disable_watchdog_warning when unsupported")

-- Verify Tiny sessions and desktop toggle sessions keep DPMS wake & touchpad keys intact.
for _, case in ipairs({
  { name = "tiny", form_factor = "mobile", tiny = true },
  { name = "desktop-toggle", form_factor = nil, tiny = false },
}) do
  package.loaded["default.hypr.modes.mobile"] = nil
  configs = {}
  unbinds = {}
  _G.omarchy_form_factor = case.form_factor
  _G.o.tiny = function() return case.tiny end
  require("default.hypr.modes.mobile")
  assert(configs[1].misc.key_press_enables_dpms == nil, case.name .. " must not disable key_press_enables_dpms")
  assert(configs[1].misc.mouse_move_enables_dpms == nil, case.name .. " must not disable mouse_move_enables_dpms")
  assert(not unbinds["XF86TouchpadToggle"] and not unbinds["switch:on:Lid Switch"], case.name .. " must not unbind laptop keys")
end
LUA
pass "default/hypr/modes/mobile.lua configures scrolling mode, touch settings, and dynamic dialog clamping"

# 1a. Verify default/hypr/workspace-layouts.lua preserves mobile scrolling layout over saved dwindle default.
mkdir -p "$work/ws-home/.local/state/omarchy/workspace-layouts" "$work/ws-run"
cat > "$work/ws-home/.local/state/omarchy/workspace-layouts/default.lua" <<'EOF'
o.workspace_mode({ default = "dwindle" })
EOF
HOME="$work/ws-home" XDG_STATE_HOME="$work/ws-home/.local/state" XDG_RUNTIME_DIR="$work/ws-run" HYPRLAND_INSTANCE_SIGNATURE="test-ws-sig" lua - "$ROOT" <<'LUA'
local root = arg[1]
package.path = root .. "/?.lua;" .. package.path

local function run_layouts(mobile_mode)
  local layout_set = nil
  _G.omarchy_mobile_mode = mobile_mode
  _G.hl = {
    config = function(tbl)
      if tbl.general and tbl.general.layout then layout_set = tbl.general.layout end
    end,
    get_windows = function() return {} end,
    get_config = function() return nil end,
    window_rule = function() end,
    workspace_rule = function() end,
    on = function() end,
    dispatch = function() end,
    dsp = { window = { float = function() end, tag = function() end } },
  }
  package.loaded["default.hypr.paths"] = nil
  package.loaded["default.hypr.workspace-modes"] = nil
  package.loaded["default.hypr.workspace-layouts"] = nil
  package.loaded["omarchy.workspace-layouts.default"] = nil
  require("default.hypr.workspace-layouts")
  return layout_set
end

assert(run_layouts(true) == nil, "workspace-layouts must not overwrite general.layout when mobile mode is active")
assert(run_layouts(false) == "dwindle", "workspace-layouts must still apply saved default layout on desktop")
LUA
pass "default/hypr/workspace-layouts.lua preserves mobile scrolling layout over saved desktop layouts"

# 1a2. Verify omarchy-hyprland-workspace-layout-current reports scrolling in mobile mode even when saved default is floating.
mkdir -p "$work/layout-home/.local/state/omarchy/workspace-layouts" "$work/layout-home/.local/state/omarchy/toggles/hypr" "$work/layout-run" "$work/layout-stub"
cat > "$work/layout-home/.local/state/omarchy/workspace-layouts/default.lua" <<'EOF'
o.workspace_mode({ default = "floating" })
EOF
cat > "$work/layout-stub/hyprctl" <<'EOF'
#!/usr/bin/env bash
if [[ "${1:-}" == "activeworkspace" ]]; then
  echo '{"id":1,"tiledLayout":"scrolling"}'
else
  echo '[{"id":1,"tiledLayout":"scrolling"}]'
fi
EOF
chmod +x "$work/layout-stub/hyprctl"

layout_desktop=$(env HOME="$work/layout-home" XDG_STATE_HOME="$work/layout-home/.local/state" XDG_RUNTIME_DIR="$work/layout-run" HYPRLAND_INSTANCE_SIGNATURE="test-sig" PATH="$work/layout-stub:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-hyprland-workspace-layout-current")
[[ $layout_desktop == "floating" ]] || fail "saved floating default is reported when mobile mode is off (got: $layout_desktop)"

touch "$work/layout-home/.local/state/omarchy/toggles/hypr/mobile-mode.lua"
layout_toggle=$(env HOME="$work/layout-home" XDG_STATE_HOME="$work/layout-home/.local/state" XDG_RUNTIME_DIR="$work/layout-run" HYPRLAND_INSTANCE_SIGNATURE="test-sig" PATH="$work/layout-stub:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-hyprland-workspace-layout-current")
[[ $layout_toggle == "scrolling" ]] || fail "mobile-mode toggle reports scrolling instead of saved floating default (got: $layout_toggle)"

rm -f "$work/layout-home/.local/state/omarchy/toggles/hypr/mobile-mode.lua"
touch "$work/layout-run/omarchy-mobile-mode.test-sig"
layout_marker=$(env HOME="$work/layout-home" XDG_STATE_HOME="$work/layout-home/.local/state" XDG_RUNTIME_DIR="$work/layout-run" HYPRLAND_INSTANCE_SIGNATURE="test-sig" PATH="$work/layout-stub:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-hyprland-workspace-layout-current")
[[ $layout_marker == "scrolling" ]] || fail "form-factor mobile runtime marker reports scrolling instead of saved floating default (got: $layout_marker)"

# Verify Super+L cycling works through scrolling -> dwindle -> floating -> scrolling
# during mobile mode without mutating saved desktop workspace-layouts/1.lua.
cat > "$work/layout-stub/hyprctl" <<'EOF'
#!/usr/bin/env bash
state_file="$LAYOUT_TILED_STATE"
tiled=$(cat "$state_file" 2>/dev/null || echo scrolling)
case "${1:-}" in
  activeworkspace) echo "{\"id\":1,\"tiledLayout\":\"$tiled\"}" ;;
  workspaces) echo "[{\"id\":1,\"tiledLayout\":\"$tiled\",\"windows\":1}]" ;;
  clients) echo "[]" ;;
  eval)
    if [[ "${2:-}" == *'mode = "dwindle"'* ]]; then echo dwindle >"$state_file"
    elif [[ "${2:-}" == *'mode = "scrolling"'* ]]; then echo scrolling >"$state_file"
    fi
    exit 0 ;;
  plugin) echo '[{"name":"hyprbars"}]' ;;
  *) exit 0 ;;
esac
EOF
chmod +x "$work/layout-stub/hyprctl"
cat > "$work/layout-stub/omarchy-notification-send" <<'EOF'
#!/usr/bin/env bash
echo 1
EOF
cat > "$work/layout-stub/omarchy-restart-hyprctl" <<'EOF'
#!/usr/bin/env bash
exit 0
EOF
cat > "$work/layout-stub/omarchy-shell" <<'EOF'
#!/usr/bin/env bash
exit 0
EOF
chmod +x "$work/layout-stub/omarchy-notification-send" "$work/layout-stub/omarchy-restart-hyprctl" "$work/layout-stub/omarchy-shell"

echo scrolling >"$work/layout-tiled"
run_layout_env=(env HOME="$work/layout-home" XDG_STATE_HOME="$work/layout-home/.local/state" XDG_RUNTIME_DIR="$work/layout-run" HYPRLAND_INSTANCE_SIGNATURE="test-sig" LAYOUT_TILED_STATE="$work/layout-tiled" OMARCHY_PATH="$ROOT" PATH="$work/layout-stub:$ROOT/bin:$PATH")

# Cycle 1: scrolling -> dwindle
"${run_layout_env[@]}" "$ROOT/bin/omarchy-hyprland-workspace-layout-toggle"
cur1=$("${run_layout_env[@]}" "$ROOT/bin/omarchy-hyprland-workspace-layout-current")
[[ $cur1 == "dwindle" ]] || fail "first Super+L in mobile mode must advance to dwindle (got: $cur1)"
[[ ! -f "$work/layout-home/.local/state/omarchy/workspace-layouts/1.lua" ]] || fail "mobile Super+L must not write desktop 1.lua"

# Cycle 2: dwindle -> floating
"${run_layout_env[@]}" "$ROOT/bin/omarchy-hyprland-workspace-layout-toggle"
cur2=$("${run_layout_env[@]}" "$ROOT/bin/omarchy-hyprland-workspace-layout-current")
[[ $cur2 == "floating" ]] || fail "second Super+L in mobile mode must advance to floating (got: $cur2)"

# Cycle 3: floating -> scrolling
"${run_layout_env[@]}" "$ROOT/bin/omarchy-hyprland-workspace-layout-toggle"
cur3=$("${run_layout_env[@]}" "$ROOT/bin/omarchy-hyprland-workspace-layout-current")
[[ $cur3 == "scrolling" ]] || fail "third Super+L in mobile mode must advance back to scrolling (got: $cur3)"

# Changing desktop default during mobile mode must preserve prior desktop default (floating)
# on busy workspaces rather than saving mobile's temporary scrolling layout.
"${run_layout_env[@]}" "$ROOT/bin/omarchy-hyprland-workspace-layout-default" dwindle --quiet
saved_ws1=$(cat "$work/layout-home/.local/state/omarchy/workspace-layouts/1.lua" 2>/dev/null || true)
[[ $saved_ws1 == *'mode = "floating"'* ]] || fail "changing desktop default during mobile mode must preserve floating on busy ws 1 (got: $saved_ws1)"

# When default.lua does not exist yet during mobile mode, fall back to the configured
# looknfeel.lua layout (ignoring comments) rather than hardcoding dwindle.
rm -f "$work/layout-home/.local/state/omarchy/workspace-layouts/default.lua" "$work/layout-home/.local/state/omarchy/workspace-layouts/1.lua"
mkdir -p "$work/layout-home/.config/hypr"
cat > "$work/layout-home/.config/hypr/looknfeel.lua" <<'EOF'
o.general({
  layout = "scrolling",
  -- layout = "dwindle",
})
EOF
"${run_layout_env[@]}" "$ROOT/bin/omarchy-hyprland-workspace-layout-default" floating --quiet
saved_ws1_lnf=$(cat "$work/layout-home/.local/state/omarchy/workspace-layouts/1.lua" 2>/dev/null || true)
[[ $saved_ws1_lnf == *'mode = "scrolling"'* ]] || fail "when default.lua is absent in mobile mode, looknfeel.lua layout must be preserved on busy ws 1 (got: $saved_ws1_lnf)"
pass "omarchy-hyprland-workspace-layout-current/toggle/default stay consistent in mobile mode"

# 1b. Verify default/hypr/monitor-settings.lua preserves GDK_SCALE=1 when mobile mode is active.
mkdir -p "$work/mon-home/.local/state/omarchy/monitors"
printf '1080x2340@60\t0x0\t3\t0\tDSI-1\n' > "$work/mon-home/.local/state/omarchy/monitors/settings"
HOME="$work/mon-home" XDG_STATE_HOME="$work/mon-home/.local/state" lua - "$ROOT" <<'LUA'
local root = arg[1]
package.path = root .. "/?.lua;" .. package.path

local envs = {}
_G.omarchy_mobile_mode = true
_G.o = {
  workspaces = {
    identities = function() return { ["DSI-1"] = "DSI-1" } end,
  },
}
_G.hl = {
  get_monitors = function()
    return { { name = "DSI-1", scale = 3, is_mirror = false } }
  end,
  monitor = function() end,
  env = function(k, v) envs[k] = v end,
  on = function() end,
}

package.loaded["default.hypr.monitor-settings"] = nil
local ms = require("default.hypr.monitor-settings")
assert(envs["GDK_SCALE"] == "1", "startup monitor-settings must keep GDK_SCALE=1 in mobile mode (got " .. tostring(envs["GDK_SCALE"]) .. ")")
ms.update_gdk_scale()
assert(envs["GDK_SCALE"] == "1", "update_gdk_scale must keep GDK_SCALE=1 in mobile mode")

_G.omarchy_mobile_mode = false
_G.omarchy_form_factor = nil
ms.update_gdk_scale()
assert(envs["GDK_SCALE"] == "3", "desktop update_gdk_scale must still apply saved monitor scale")
LUA
pass "default/hypr/monitor-settings.lua preserves GDK_SCALE=1 in mobile mode and keeps desktop scaling unchanged"

# 2. Verify default/hypr/autostart.lua guards omarchy-drive-automount on mobile form factor.
lua - "$ROOT" <<'LUA'
local root = arg[1]
package.path = root .. "/?.lua;" .. package.path

local function run_autostart(form_factor)
  local cmds = {}
  local start_cb = nil
  _G.omarchy_form_factor = form_factor
  _G.hl = {
    on = function(ev, fn) if ev == "hyprland.start" then start_cb = fn end end,
    exec_cmd = function(cmd) cmds[#cmds + 1] = cmd end,
  }
  _G.o = {
    cloud = function() return false end,
    launch = function(cmd) return "omarchy-launch-app -- " .. cmd end,
  }
  package.loaded["default.hypr.autostart"] = nil
  require("default.hypr.autostart")
  assert(start_cb, "expected hyprland.start listener")
  start_cb()
  for _, c in ipairs(cmds) do
    if c:find("omarchy-drive-automount", 1, true) then return true end
  end
  return false
end

assert(run_autostart("mobile") == false, "drive automount must not launch on mobile form factor")
assert(run_autostart(nil) == true, "drive automount must still launch on desktop")
LUA
pass "default/hypr/autostart.lua guards omarchy-drive-automount on mobile form factor"

# 3. Verify omarchy-toggle-mobile-mode toggles ~/.local/state/omarchy/toggles/hypr/mobile-mode.lua.
mkdir -p "$work/home" "$work/stub"
cat > "$work/stub/hyprctl" <<'EOF'
#!/usr/bin/env bash
exit 0
EOF
chmod +x "$work/stub/hyprctl"

help_out=$(env HOME="$work/home" OMARCHY_PATH="$ROOT" PATH="$work/stub:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-toggle-mobile-mode" --help)
[[ $help_out == *"Usage: omarchy-toggle-mobile-mode"* ]] || fail "--help must print usage"
pass "omarchy-toggle-mobile-mode --help prints usage and exits 0"

env HOME="$work/home" OMARCHY_PATH="$ROOT" PATH="$work/stub:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-toggle-mobile-mode" on
flag="$work/home/.local/state/omarchy/toggles/hypr/mobile-mode.lua"
[ -f "$flag" ] || fail "mobile-mode on must create toggle flag"
grep -q 'default.hypr.modes.mobile' "$flag" || fail "toggle flag must require default.hypr.modes.mobile"
pass "omarchy-toggle-mobile-mode on installs mobile-mode.lua flag"

env HOME="$work/home" OMARCHY_PATH="$ROOT" PATH="$work/stub:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-toggle-mobile-mode" off
[ ! -e "$flag" ] || fail "mobile-mode off must remove toggle flag"
pass "omarchy-toggle-mobile-mode off removes mobile-mode.lua flag"

set +e
env HOME="$work/home" OMARCHY_PATH="$ROOT" PATH="$work/stub:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-toggle-mobile-mode" bogus 2>/dev/null
rc=$?
set -e
[ "$rc" -eq 1 ] || fail "invalid argument must exit 1 (got $rc)"
pass "omarchy-toggle-mobile-mode rejects invalid arguments"

set +e
env HOME="$work/home" OMARCHY_PATH="$ROOT" PATH="$work/stub:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-toggle-mobile-mode" on extra 2>/dev/null
rc=$?
set -e
[ "$rc" -eq 1 ] || fail "extra argument must exit 1 (got $rc)"
pass "omarchy-toggle-mobile-mode rejects extra arguments"
