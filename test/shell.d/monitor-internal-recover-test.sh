#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

home="$test_tmp/home"
flag_dir="$home/.local/state/omarchy/toggles/hypr"
mkdir -p "$flag_dir" "$test_tmp/bin"
flag="$flag_dir/internal-monitor-disable.lua"
printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$flag"

cat >"$test_tmp/bin/hyprctl" <<'SH'
#!/bin/bash
if [[ $1 == "monitors" ]]; then
  cat "$OMARCHY_TEST_MONITORS_FILE"
  exit 0
fi
exit 0
SH
cat >"$test_tmp/bin/omarchy-hyprland-toggle-enabled" <<'SH'
#!/bin/bash
[[ -f ${HOME}/.local/state/omarchy/toggles/hypr/${1}.lua ]]
SH
cat >"$test_tmp/bin/omarchy-hyprland-toggle" <<'SH'
#!/bin/bash
if [[ ${2:-} == "off" ]]; then
  rm -f "${HOME}/.local/state/omarchy/toggles/hypr/${1}.lua"
fi
SH
chmod +x "$test_tmp/bin"/*

monitors_file="$test_tmp/monitors.json"
printf '%s\n' '[{"name":"eDP-1","disabled":true},{"name":"FALLBACK","disabled":false}]' >"$monitors_file"

# A transient HDMI dropout that comes back during the wait keeps the laptop
# panel off.
(
  sleep 0.2
  printf '%s\n' '[{"name":"eDP-1","disabled":true},{"name":"HDMI-A-1","disabled":false}]' >"$monitors_file"
) &
HOME="$home" PATH="$test_tmp/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_MONITORS_FILE="$monitors_file" OMARCHY_MONITOR_RECOVER_WAIT=1 \
  "$ROOT/bin/omarchy-hyprland-monitor-internal" recover
wait
[[ -f $flag ]] || fail "a transient HDMI dropout cleared Laptop Display Off"
pass "a transient HDMI dropout keeps Laptop Display Off"

# A real unplug that stays gone still turns the laptop panel back on.
printf 'hl.monitor({ output = "eDP-1", disabled = true })\n' >"$flag"
printf '%s\n' '[{"name":"eDP-1","disabled":true},{"name":"FALLBACK","disabled":false}]' >"$monitors_file"
HOME="$home" PATH="$test_tmp/bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
  OMARCHY_TEST_MONITORS_FILE="$monitors_file" OMARCHY_MONITOR_RECOVER_WAIT=0 \
  "$ROOT/bin/omarchy-hyprland-monitor-internal" recover
[[ ! -f $flag ]] || fail "a real unplug left the laptop panel off"
pass "a real unplug turns the laptop panel back on"
