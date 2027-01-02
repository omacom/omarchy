#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=""

export PATH="$ROOT/bin:$PATH"

cleanup() {
  if [[ -n $TMPDIR && -d $TMPDIR ]]; then
    rm -rf "$TMPDIR"
  fi
}
trap cleanup EXIT

TMPDIR=$(mktemp -d)
test_home="$TMPDIR/home"
flag="$test_home/.local/state/omarchy/toggles/example"
bar_flag="$test_home/.local/state/omarchy/toggles/bar-off"

# Check the wrapper's status and refresh ordering without a desktop session.
bar_stubs="$TMPDIR/bar-stubs"
mkdir -p "$bar_stubs"
cat >"$bar_stubs/omarchy-shell" <<'SH'
#!/bin/bash
echo "$*" >>"${BAR_REFRESH_LOG:?}"
exit 9
SH
chmod +x "$bar_stubs/omarchy-shell"

assert_rejected() {
  local usage=$1 status=0
  shift
  HOME="$test_home" PATH="$bar_stubs:$PATH" BAR_REFRESH_LOG="$TMPDIR/refresh" \
    "$@" >"$TMPDIR/out" 2>"$TMPDIR/err" || status=$?
  (( status == 1 )) && [[ ! -s $TMPDIR/out && $(<"$TMPDIR/err") == "Usage: $usage" ]] ||
    fail "$* reports a usage error"
  [[ ! -e $TMPDIR/refresh ]] || fail "$* refreshed the bar"
}

bar_usage="omarchy-toggle-bar [toggle|on|off]"
assert_rejected "$bar_usage" omarchy-toggle-bar on extra
assert_rejected "$bar_usage" omarchy-toggle-bar bogus
[[ ! -e $bar_flag ]] || fail "invalid arguments hid the bar"
HOME="$test_home" omarchy-toggle bar-off on
assert_rejected "$bar_usage" omarchy-toggle-bar off extra
assert_rejected "$bar_usage" omarchy-toggle-bar toggle extra
assert_rejected "omarchy-toggle <flag-name> [toggle|on|off]" omarchy-toggle bar-off off extra
[[ -f $bar_flag ]] || fail "extra arguments showed the bar"
HOME="$test_home" omarchy-toggle bar-off off
pass "bar and generic toggles reject invalid arguments without changing state"

cat >"$bar_stubs/omarchy-toggle" <<'SH'
#!/bin/bash
[[ $* == "bar-off toggle" ]] || exit 99
exit "${BAR_UPDATE_STATUS:?}"
SH
chmod +x "$bar_stubs/omarchy-toggle"
status=0
PATH="$bar_stubs:$PATH" BAR_UPDATE_STATUS=7 BAR_REFRESH_LOG="$TMPDIR/refresh" \
  "$ROOT/bin/omarchy-toggle-bar" || status=$?
(( status == 7 )) && [[ ! -e $TMPDIR/refresh ]] || fail "bar reports an update failure without refreshing"
PATH="$bar_stubs:$PATH" BAR_UPDATE_STATUS=0 BAR_REFRESH_LOG="$TMPDIR/refresh" \
  "$ROOT/bin/omarchy-toggle-bar" || fail "failed refresh does not fail a successful update"
[[ $(<"$TMPDIR/refresh") == "-q omarchy.bar syncHidden" ]] || fail "a successful bar update requests exactly one refresh"
pass "bar preserves update failures and treats refresh as best effort"

HOME="$test_home" omarchy-toggle example on
[[ -f $flag ]] || fail "generic toggle enables explicit on state"
pass "generic toggle enables explicit on state"

HOME="$test_home" omarchy-toggle example on
[[ -f $flag ]] || fail "generic toggle on is idempotent"
pass "generic toggle on is idempotent"

HOME="$test_home" omarchy-toggle example off
[[ ! -f $flag ]] || fail "generic toggle disables explicit off state"
pass "generic toggle disables explicit off state"

HOME="$test_home" omarchy-toggle example
[[ -f $flag ]] || fail "generic toggle flips disabled state on"
pass "generic toggle flips disabled state on"

HOME="$test_home" omarchy-toggle example toggle
[[ ! -f $flag ]] || fail "generic toggle flips enabled state off"
pass "generic toggle flips enabled state off"

HOME="$test_home" omarchy-toggle-bar on
[[ -f $bar_flag ]] || fail "bar on enables bar-off toggle"
pass "bar on enables bar-off toggle"

HOME="$test_home" omarchy-toggle-bar on
[[ -f $bar_flag ]] || fail "bar on is idempotent"
pass "bar on is idempotent"

HOME="$test_home" omarchy-toggle-bar off
[[ ! -f $bar_flag ]] || fail "bar off disables bar-off toggle"
pass "bar off disables bar-off toggle"

# The gaps half of full screen copies a flag file in and reloads Hyprland, so
# give it this checkout to copy from and a hyprctl that answers without a
# compositor.
export OMARCHY_PATH="$ROOT"
stub_bin="$TMPDIR/bin"
mkdir -p "$stub_bin"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/hyprctl"
chmod +x "$stub_bin/hyprctl"
export PATH="$stub_bin:$PATH"

gaps_flag="$test_home/.local/state/omarchy/toggles/hypr/window-no-gaps.lua"

HOME="$test_home" omarchy-toggle-fullscreen-desktop
[[ -f $bar_flag && -f $gaps_flag ]] || fail "fullscreen toggle hides the bar and the gaps together"
pass "fullscreen toggle hides the bar and the gaps together"

HOME="$test_home" omarchy-toggle-fullscreen-desktop
[[ ! -f $bar_flag && ! -f $gaps_flag ]] || fail "fullscreen toggle restores the bar and the gaps together"
pass "fullscreen toggle restores the bar and the gaps together"

HOME="$test_home" omarchy-toggle-bar on
HOME="$test_home" omarchy-toggle-fullscreen-desktop
[[ -f $bar_flag && -f $gaps_flag ]] || fail "fullscreen toggle pulls a half-hidden desktop into full screen"
pass "fullscreen toggle pulls a half-hidden desktop into full screen"

HOME="$test_home" omarchy-toggle-fullscreen-desktop off
[[ ! -f $bar_flag && ! -f $gaps_flag ]] || fail "fullscreen off leaves full screen"
pass "fullscreen off leaves full screen"

HOME="$test_home" omarchy-toggle-fullscreen-desktop on
[[ -f $bar_flag && -f $gaps_flag ]] || fail "fullscreen on enters full screen"
pass "fullscreen on enters full screen"

rm -f "$gaps_flag"

gaps_state=$(HOME="$test_home" omarchy-hyprland-window-gaps-toggle)
[[ -f $gaps_flag && $gaps_state == "off" ]] ||
  fail "window gaps toggle reports off when disabling gaps" "state=$gaps_state"
pass "window gaps toggle reports off when disabling gaps"

gaps_state=$(HOME="$test_home" omarchy-hyprland-window-gaps-toggle)
[[ ! -f $gaps_flag && $gaps_state == "on" ]] ||
  fail "window gaps toggle reports on when restoring gaps" "state=$gaps_state"
pass "window gaps toggle reports on when restoring gaps"

status=0
gaps_state=$(HOME="$test_home" OMARCHY_PATH="$TMPDIR/missing" omarchy-hyprland-window-gaps-toggle 2>/dev/null) || status=$?
(( status != 0 )) && [[ -z $gaps_state && ! -f $gaps_flag ]] ||
  fail "window gaps toggle propagates failure without reporting a state" "status=$status state=$gaps_state"
pass "window gaps toggle propagates failure without reporting a state"

# The flag records animations being off, so on and off are the other way round.
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/omarchy-notification-send"
chmod +x "$stub_bin/omarchy-notification-send"
animations_flag="$test_home/.local/state/omarchy/toggles/hypr/no-animations.lua"

HOME="$test_home" omarchy-toggle-animations off
[[ -f $animations_flag ]] || fail "animations off places the no-animations flag"
HOME="$test_home" omarchy-toggle-animations on
[[ ! -f $animations_flag ]] || fail "animations on removes the no-animations flag"
HOME="$test_home" omarchy-toggle-animations
[[ -f $animations_flag ]] || fail "toggling animations flips the flag"
pass "animations toggle turns the no-animations flag the right way round"

# A session that renders on the CPU has animations off without the flag;
# turning them on there is remembered, and turning them off forgets it.
cpu_runtime="$TMPDIR/run"
mkdir -p "$cpu_runtime/hypr/cpu"
touch "$cpu_runtime/hypr/cpu/omarchy-software-rendering"
without_gpu="$test_home/.local/state/omarchy/toggles/animations-without-gpu"
cpu_session() {
  HOME="$test_home" XDG_RUNTIME_DIR="$cpu_runtime" HYPRLAND_INSTANCE_SIGNATURE=cpu "$@"
}
rm -f "$animations_flag"
cpu_session omarchy-hyprland-animations-off || fail "a CPU session counts animations as off without the flag"
cpu_session omarchy-toggle-animations
[[ -f $without_gpu && ! -f $animations_flag ]] || fail "turning animations on in a CPU session is remembered"
! cpu_session omarchy-hyprland-animations-off || fail "animations turned on in a CPU session count as on"
cpu_session omarchy-toggle-animations
[[ ! -f $without_gpu && -f $animations_flag ]] || fail "turning animations off again forgets the choice"
rm -f "$animations_flag"
printf '#!/bin/bash\necho %s\n' "'{\"bool\": true}'" >"$stub_bin/hyprctl"
! cpu_session omarchy-hyprland-animations-off || fail "animations the user's looknfeel.lua kept on in a CPU session count as on"
printf '#!/bin/bash\nexit 0\n' >"$stub_bin/hyprctl"
pass "the animations toggle works in a session that renders on the CPU"

# A VM install starts without animations; other machines keep them.
for virt in vm none; do
  rm -rf "$test_home/.local/state/omarchy/toggles/hypr"
  printf '#!/bin/bash\n[[ %s == vm ]]\n' "$virt" >"$stub_bin/omarchy-hw-vm"
  chmod +x "$stub_bin/omarchy-hw-vm"
  HOME="$test_home" OMARCHY_PATH="$ROOT" bash "$ROOT/install/user/hardware/vm-no-animations.sh" >/dev/null
  if [[ $virt == "vm" ]]; then
    [[ -f $animations_flag ]] || fail "a VM install turns animations off"
    [[ -f ${animations_flag%/*}/window-opaque.lua ]] || fail "a VM install starts with opaque windows"
  else
    [[ ! -f $animations_flag ]] || fail "a machine that is not a VM keeps its animations"
    [[ ! -f ${animations_flag%/*}/window-opaque.lua ]] || fail "a machine that is not a VM keeps transparent windows"
  fi
done
pass "a VM install starts without animations and with opaque windows"

# Help and invalid arguments must stop before a command changes state,
# queries the network, opens a panel or sends a notification.
guard_home="$TMPDIR/guard-home"
guard_bin="$TMPDIR/guard-bin"
side_effects="$TMPDIR/guard-side-effects"
mkdir -p "$guard_home" "$guard_bin"
: >"$side_effects"

for helper in systemctl omarchy-shell omarchy-notification-send omarchy-battery-status omarchy-language omarchy-weather-location curl; do
  cat >"$guard_bin/$helper" <<'SH'
#!/bin/bash
printf '%s %s\n' "$(basename -- "$0")" "$*" >>"$GUARD_SIDE_EFFECTS"
SH
  chmod +x "$guard_bin/$helper"
done

assert_toggle_help() {
  local cmd=$1
  local expected_usage=$2
  local help_arg status

  for help_arg in -h --help; do
    status=0
    HOME="$guard_home" OMARCHY_SLEEP_CONFIG_DIR="$TMPDIR/no-sleep-config" \
      GUARD_SIDE_EFFECTS="$side_effects" PATH="$guard_bin:$ROOT/bin:$PATH" \
      "$ROOT/bin/$cmd" "$help_arg" >"$TMPDIR/out" 2>"$TMPDIR/err" || status=$?
    (( status == 0 )) || fail "$cmd $help_arg exits 0" "exit $status"
    [[ $(<"$TMPDIR/out") == "$expected_usage" ]] ||
      fail "$cmd $help_arg prints usage to stdout" "$(<"$TMPDIR/out")"
    [[ ! -s $TMPDIR/err ]] || fail "$cmd $help_arg writes nothing to stderr" "$(<"$TMPDIR/err")"
    [[ ! -e $guard_home/.local/state && ! -s $side_effects ]] ||
      fail "$cmd $help_arg leaves state unchanged"
  done
}

assert_toggle_rejected() {
  local cmd=$1
  local expected_usage=$2
  shift 2
  local status=0

  HOME="$guard_home" OMARCHY_SLEEP_CONFIG_DIR="$TMPDIR/no-sleep-config" \
    GUARD_SIDE_EFFECTS="$side_effects" PATH="$guard_bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/$cmd" "$@" >"$TMPDIR/out" 2>"$TMPDIR/err" || status=$?
  (( status == 1 )) || fail "$cmd $* exits 1" "exit $status"
  [[ ! -s $TMPDIR/out ]] || fail "$cmd $* writes nothing to stdout" "$(<"$TMPDIR/out")"
  [[ $(<"$TMPDIR/err") == "$expected_usage" ]] ||
    fail "$cmd $* prints usage to stderr" "$(<"$TMPDIR/err")"
  [[ ! -e $guard_home/.local/state && ! -s $side_effects ]] ||
    fail "$cmd $* leaves state unchanged"
}

for cmd in \
  omarchy-notification-battery \
  omarchy-notification-time \
  omarchy-notification-weather \
  omarchy-weather-icon \
  omarchy-weather-status \
  omarchy-toggle-crash-capture \
  omarchy-toggle-notification-silencing \
  omarchy-toggle-screensaver \
  omarchy-toggle-suspend \
  omarchy-toggle-theme-sync; do
  assert_toggle_help "$cmd" "Usage: $cmd"
  assert_toggle_rejected "$cmd" "Usage: $cmd" bogus
  assert_toggle_rejected "$cmd" "Usage: $cmd" --bogus
  assert_toggle_rejected "$cmd" "Usage: $cmd" --help bogus
done
pass "argument-less commands handle help and reject bogus arguments without changing state"

mkdir -p "$guard_home/.local/state/omarchy"
touch "$guard_home/.local/state/omarchy/toggles"
if HOME="$guard_home" GUARD_SIDE_EFFECTS="$side_effects" PATH="$guard_bin:$ROOT/bin:$PATH" omarchy-toggle-theme-sync 2>"$TMPDIR/err"; then
  fail "a failed theme sync toggle returned success"
fi
[[ ! -s $side_effects ]] || fail "a failed theme sync toggle sent a notification"
pass "theme sync only announces a successful toggle"
