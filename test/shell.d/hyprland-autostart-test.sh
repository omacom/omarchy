#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
mkdir -p "$mock_bin"
log="$tmpdir/commands.log"

# Stub every startup command: log the invocation and exit 0. sleep is stubbed
# so the deferred commands (sleep 1.5/sleep 2) run without delaying the test.
for cmd in omarchy-launch-shell omarchy-system-session omarchy-provision-first-run \
  omarchy-theme-set-cursors omarchy-hyprland-software-rendering omarchy-launch-app \
  omarchy-camera-privacy omarchy-provision-next-boot omarchy-powerprofiles-init \
  omarchy-toggle-enabled omarchy-theme-startup-sound omarchy-hook systemctl sleep; do
  printf '#!/bin/bash\necho "%s $*"\n' "$cmd" >"$mock_bin/$cmd"
  chmod +x "$mock_bin/$cmd"
done

# The shell can be running on this display before it answers IPC.
cat >"$mock_bin/quickshell" <<'SH'
#!/bin/bash
[[ $* == "list -p $OMARCHY_PATH/shell -j" && -f $XDG_RUNTIME_DIR/$WAYLAND_DISPLAY ]] || exit 1
[[ $(locale charmap) == "UTF-8" ]] || echo 'WARN: Detected non-UTF-8 locale'
echo '[{"pid":123}]'
SH
chmod +x "$mock_bin/quickshell"

run_event() {
  local event="$1" instance="$2"
  shift 2
  mkdir -p "$tmpdir/runtime/hypr/$instance"
  # Collect stdout until the last background command closes the pipe.
  env -i PATH="$mock_bin:$ROOT/bin:/usr/bin:/bin" \
    HOME="$tmpdir/home" \
    XDG_RUNTIME_DIR="$tmpdir/runtime" \
    HYPRLAND_INSTANCE_SIGNATURE="$instance" \
    OMARCHY_PATH="$ROOT" \
    "$@" \
    lua - "$event" <<'LUA' | cat >"$log"
local handlers = {}
hl = {
  on = function(event, fn) handlers[event] = fn end,
  exec_cmd = function(command) assert(os.execute(command)) end,
}
dofile(os.getenv("OMARCHY_PATH") .. "/default/hypr/autostart.lua")
assert(handlers[arg[1]], "missing handler for " .. arg[1])()
LUA
}

log_contains() {
  grep -qF -- "$1" "$log"
}

# No WAYLAND_DISPLAY: the session is not graphical yet, nothing runs.
run_event config.reloaded no-display
[[ ! -s $log ]] || fail "reload ran commands without WAYLAND_DISPLAY" "$(cat "$log")"
[[ ! -e $tmpdir/runtime/hypr/no-display/omarchy-autostart ]] || fail "helper claimed without WAYLAND_DISPLAY"
pass "reload does nothing without WAYLAND_DISPLAY"

# Fresh session: claims the marker and runs startup exactly once.
run_event hyprland.start fresh WAYLAND_DISPLAY=wayland-1
[[ -s $log ]] || fail "fresh session did not run startup"
log_contains "omarchy-launch-shell" || fail "fresh session did not launch the shell" "$(cat "$log")"
log_contains "omarchy-hook post-boot" || fail "fresh session did not run post-boot hooks" "$(cat "$log")"
[[ -d $tmpdir/runtime/hypr/fresh/omarchy-autostart ]] || fail "fresh session did not create the marker"
pass "fresh session claims the marker and runs startup"

# Config reload after startup: the marker exists, nothing runs again.
run_event config.reloaded fresh WAYLAND_DISPLAY=wayland-1
[[ ! -s $log ]] || fail "a config reload repeated startup" "$(cat "$log")"
pass "a config reload after startup does not repeat it"

# Safe-mode recovery: no marker, shell not running, startup runs on reload.
run_event config.reloaded safe-mode WAYLAND_DISPLAY=wayland-1
[[ -s $log ]] || fail "safe-mode recovery did not run startup"
log_contains "omarchy-launch-shell" || fail "safe-mode recovery did not restore the shell" "$(cat "$log")"
log_contains "omarchy-hook post-boot" || fail "safe-mode recovery did not run post-boot hooks" "$(cat "$log")"
pass "safe-mode recovery runs startup once"

# Existing session from before this helper existed: no marker, but the shell
# is running. Adopt it without repeating startup.
touch "$tmpdir/runtime/wayland-1"
run_event config.reloaded existing WAYLAND_DISPLAY=wayland-1 LC_ALL=C
[[ ! -s $log ]] || fail "an already-running session repeated startup" "$(cat "$log")"
[[ -d $tmpdir/runtime/hypr/existing/omarchy-autostart ]] || fail "existing session was not adopted (no marker created)"
pass "an already-running session is adopted without repeating startup"

# After adoption the marker exists, so later reloads also skip startup.
run_event config.reloaded existing WAYLAND_DISPLAY=wayland-1
[[ ! -s $log ]] || fail "a reload after adoption repeated startup" "$(cat "$log")"
pass "a reload after adoption does not repeat startup"
rm -f "$tmpdir/runtime/wayland-1"

# Cloud mode: only omarchy-provision-next-boot runs; desktop power, drive,
# prewarm, and startup-sound commands are skipped.
run_event hyprland.start cloud WAYLAND_DISPLAY=wayland-1 OMARCHY_CLOUD=1
[[ -s $log ]] || fail "cloud session did not run startup"
log_contains "omarchy-provision-next-boot" || fail "cloud session did not run next-boot provisioning" "$(cat "$log")"
log_contains "omarchy-launch-shell" || fail "cloud session did not launch the shell" "$(cat "$log")"
! log_contains "omarchy-powerprofiles-init" || fail "cloud session ran powerprofiles-init" "$(cat "$log")"
! log_contains "omarchy-drive-automount" || fail "cloud session ran drive-automount" "$(cat "$log")"
! log_contains "omarchy-browser-prewarm" || fail "cloud session ran browser-prewarm" "$(cat "$log")"
! log_contains "omarchy-theme-startup-sound" || fail "cloud session ran startup-sound" "$(cat "$log")"
pass "cloud session skips desktop power, drive, prewarm, and startup-sound"

# Desktop mode (no OMARCHY_CLOUD): the full command set runs.
run_event hyprland.start desktop WAYLAND_DISPLAY=wayland-1
log_contains "omarchy-powerprofiles-init" || fail "desktop session skipped powerprofiles-init" "$(cat "$log")"
log_contains "omarchy-drive-automount" || fail "desktop session skipped drive-automount" "$(cat "$log")"
log_contains "omarchy-browser-prewarm" || fail "desktop session skipped browser-prewarm" "$(cat "$log")"
pass "desktop session runs the full startup command set"

# Race separate processes against the same unclaimed instance.
log="$tmpdir/login.log" run_event hyprland.start race WAYLAND_DISPLAY=wayland-1 &
login=$!
run_event config.reloaded race WAYLAND_DISPLAY=wayland-1
wait "$login"
[[ -d $tmpdir/runtime/hypr/race/omarchy-autostart ]] || fail "the first Hyprland autostart claim failed"
pass "the first Hyprland autostart claim succeeds"
launches=$(awk '$1 == "omarchy-launch-shell" { count++ } END { print count + 0 }' "$tmpdir/login.log" "$log")
(( launches == 1 )) || fail "expected one shell launch across processes" "$launches"
pass "a repeated Hyprland autostart claim is rejected across processes"
