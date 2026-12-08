#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq
require_command lua

external_tmp=$(mktemp -d)
trap 'rm -rf "$external_tmp"' EXIT
cat >"$external_tmp/hyprctl" <<'SH'
#!/bin/bash
if [[ -n ${OMARCHY_TEST_HYPRCTL_FAIL:-} ]]; then
  exit 1
fi
if [[ $1 == "eval" ]]; then
  touch "$XDG_RUNTIME_DIR/monitor-eval"
  exit 0
fi
printf '%s\n' "$OMARCHY_TEST_MONITORS"
SH
chmod +x "$external_tmp/hyprctl"

external_active() {
  PATH="$external_tmp:$PATH" OMARCHY_TEST_MONITORS="$1" "$ROOT/bin/omarchy-hyprland-monitor-external-active"
}

external_active '[{"name":"eDP-1","disabled":true},{"name":"HDMI-A-1","disabled":false,"width":1920,"height":1080,"hardwareDetails":{"backend":"drm"}}]' ||
  fail "active external monitor helper sees a connected external monitor"

# Unplugging the last external monitor while the panel is off leaves Hyprland's
# FALLBACK placeholder behind, which must exit 1 (confirmed undocked).
rc=0
external_active '[{"name":"eDP-1","disabled":true},{"name":"FALLBACK","disabled":false},
  {"name":"stream","disabled":false,"width":1920,"height":1080,"hardwareDetails":{"backend":"headless"}},
  {"name":"DP-1","disabled":false,"width":0,"height":0,"hardwareDetails":{"backend":"drm"}}]' || rc=$?
(( rc == 1 )) || fail "only usable physical outputs keep the laptop off" "got=$rc"
pass "fallback, headless and modeless outputs do not prevent laptop recovery"

# Unanswered, non-array, or malformed compositor replies exit 2 so callers can
# distinguish a transient Hyprland IPC miss from a genuinely undocked session.
for bad in 'not-json' '[] trailing-garbage' '{}'; do
  rc=0
  external_active "$bad" || rc=$?
  (( rc == 2 )) || fail "malformed monitor payload exits 2: $bad" "got=$rc"
done

rc=0
OMARCHY_TEST_HYPRCTL_FAIL=1 external_active '' || rc=$?
(( rc == 2 )) || fail "unreachable hyprctl exits 2" "got=$rc"
pass "active external monitor helper exits 2 on unanswered or malformed queries"

recovery_home="$external_tmp/home"
flag="$recovery_home/.local/state/omarchy/toggles/hypr/internal-monitor-disable.lua"
mkdir -p "${flag%/*}"
touch "$flag"
printf '#!/bin/bash\nexit 0\n' >"$external_tmp/omarchy-restart-hyprctl"
chmod +x "$external_tmp/omarchy-restart-hyprctl"

internal_monitor() {
  HOME="$recovery_home" XDG_RUNTIME_DIR="$external_tmp" PATH="$external_tmp:$ROOT/bin:$PATH" OMARCHY_TEST_MONITORS="$1" \
    "$ROOT/bin/omarchy-hyprland-monitor-internal" "$2"
}
internal_monitor '[{"name":"eDP-1","disabled":true},{"name":"DP-1","disabled":false,"width":1920,"height":1080,"hardwareDetails":{"backend":"drm"}}]' recover
[[ -f $flag ]] || fail "a live external display preserves manual laptop disable"
internal_monitor '[{"name":"eDP-1","disabled":true},{"name":"stream","disabled":false,"width":1920,"height":1080,"hardwareDetails":{"backend":"headless"}}]' recover
[[ ! -e $flag ]] || fail "headless streaming alone does not prevent laptop recovery"
pass "undocking restores the laptop even if a headless output stays active"

mirror_flag="${flag%/*}/internal-monitor-mirror.lua"
printf 'hl.monitor({ output = "DP-1", mirror = "eDP-1" })\n' >"$mirror_flag"
printf '#!/bin/bash\nexit 0\n' >"$external_tmp/omarchy-notification-send"
chmod +x "$external_tmp/omarchy-notification-send"
internal_monitor '[
  {"name":"eDP-1","disabled":false,"width":1920,"height":1080,"hardwareDetails":{"backend":"drm"}},
  {"name":"DP-1","disabled":true,"width":0,"height":0,"hardwareDetails":{"backend":"drm"}},
  {"name":"DP-2","disabled":false,"width":1920,"height":1080,"hardwareDetails":{"backend":"drm"}}
]' off
[[ -f $flag && -f $external_tmp/monitor-eval ]] || fail "a saved mirror rule alone does not block the laptop power command"
[[ -f $mirror_flag ]] || fail "turning off a display keeps its saved mirror arrangement"
pass "internal off reaches the live guard with the mirror target off and a third display active"

laptop=$("$ROOT/bin/omarchy-hyprland-monitor-laptop" --stdin <<'JSON'
[
  {"name":"eDP-1","width":0,"availableModes":[],"hardwareDetails":{"backend":"drm"}},
  {"name":"eDP-2","width":0,"disabled":true,"availableModes":["1920x1080@60.00Hz"],"hardwareDetails":{"backend":"drm"}}
]
JSON
)
[[ $laptop == "eDP-2" ]] || fail "the laptop resolver prefers the real disabled panel over a ghost connector"
pass "a modeless connector does not override the real built-in panel"

lua - <<'LUA' || fail "the compositor guard protects the last display and mirror source at action time"
local function display(name, backend, width)
  return { name = name, enabled = true, width = width, height = width, hardware_details = { backend = backend }, mirrors = {} }
end
local internal = display("eDP-1", "drm", 1080)
local external = display("DP-1", "drm", 1440)
external.description = "Test panel"
local stream = display("stream", "headless", 1080)
local modeless = display("DP-2", "drm", 0)
local independent = display("DP-3", "drm", 1080)
local monitors, changed = { internal, external, stream, modeless }, {}
hl = {
  get_monitors = function(options)
    assert(options.all, "mirror targets must be included")
    return monitors
  end,
  monitor = function(rule) changed[#changed + 1] = rule end,
}
local disable = dofile(os.getenv("ROOT") .. "/default/hypr/monitor-power.lua")

-- The external output disappeared between the menu's check and the action.
monitors = { internal, stream, modeless }
assert(not disable(internal.name) and #changed == 0)
assert(not disable(external.name) and #changed == 0)
assert(not disable(external.name, false) and #changed == 0)
monitors = { internal, external, independent }
internal.mirrors = { external }
assert(not disable(internal.name) and #changed == 0)
assert(disable(external.name) and #changed == 1 and changed[1].output == external.name and changed[1].disabled)
external.enabled = false
assert(disable(internal.name) and #changed == 2 and changed[2].output == internal.name and changed[2].disabled)
assert(not disable(external.name, false, "A different panel") and #changed == 2)
assert(disable(external.name, false, external.description) and #changed == 3 and not changed[3].disabled)
LUA
pass "the compositor guard checks current peers and disables only the requested display"
