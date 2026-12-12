#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# The watcher half opens its event stream with {fd}> redirection.
(( BASH_VERSINFO[0] * 100 + BASH_VERSINFO[1] >= 401 )) || fail "this test runs under bash 4.1 or newer" "$BASH_VERSION"

lid_inhibit="$ROOT/bin/omarchy-system-lid-inhibit"

test_tmp=$(mktemp -d)
watch_pid=""
events_fd=""
logind_fd=""
hold_fd=""

# The watcher forks clamshell retries and a logind monitor; orphaning them would leave
# them syncing against a deleted test tree.
stop_watcher() {
  if [[ -n $watch_pid ]]; then
    # The watcher leads its own session (setsid), and its logind listener runs
    # in a dedicated process group inside that session, so signaling by session
    # reaches every worker and grandchild regardless of process group.
    pkill -KILL -s "$watch_pid" 2>/dev/null || true
    kill -KILL "$watch_pid" 2>/dev/null || true
    wait "$watch_pid" 2>/dev/null || true
    # A killed process can still finish the write it was in, into a log the
    # next scenario reuses; let the whole session go before moving on.
    for _ in {1..100}; do
      pgrep -s "$watch_pid" -r R,S,D,T,t >/dev/null || break
      sleep 0.02
    done
    watch_pid=""
  fi

  if [[ -n $events_fd ]]; then
    exec {events_fd}>&-
    events_fd=""
  fi

  if [[ -n ${logind_fd:-} ]]; then
    exec {logind_fd}>&-
    logind_fd=""
  fi

  if [[ -n ${hold_fd:-} ]]; then
    exec {hold_fd}>&-
    hold_fd=""
  fi

  return 0
}

cleanup() {
  stop_watcher
  rm -rf "$test_tmp"
}
trap cleanup EXIT

fake_bin="$test_tmp/bin"
drm_path="$test_tmp/drm"
unit_state="$test_tmp/unit-active"
call_log="$test_tmp/calls"
monitors="$test_tmp/monitors.json"
hyprctl_fail="$test_tmp/hyprctl-fails"
busctl_fail="$test_tmp/busctl-fails"
cgroup="$test_tmp/cgroup"
events="$test_tmp/events"
mkdir -p "$fake_bin"

# The user manager, reduced to the one unit. Like the real one, it refuses to
# start a unit name that is already loaded.
cat >"$fake_bin/systemd-run" <<'SH'
#!/bin/bash

if [[ -e $OMARCHY_TEST_UNIT_STATE ]]; then
  printf 'refused\n' >>"$OMARCHY_TEST_CALL_LOG"
  echo "Unit already loaded" >&2
  exit 1
fi

printf 'start %s\n' "$*" >>"$OMARCHY_TEST_CALL_LOG"
touch "$OMARCHY_TEST_UNIT_STATE"
SH

cat >"$fake_bin/systemctl" <<'SH'
#!/bin/bash

case "$*" in
  "--user is-active --quiet omarchy-lid-inhibit.service")
    [[ -e $OMARCHY_TEST_UNIT_STATE ]]
    ;;
  "--user stop omarchy-lid-inhibit.service")
    printf 'stop\n' >>"$OMARCHY_TEST_CALL_LOG"
    rm -f "$OMARCHY_TEST_UNIT_STATE"
    ;;
  *)
    exit 2
    ;;
esac
SH

cat >"$fake_bin/busctl" <<'SH'
#!/bin/bash

[[ $* == *" HandleLidSwitchDocked" ]] || exit 1
[[ -f $OMARCHY_TEST_BUSCTL_FAIL ]] && exit 1
printf 's "%s"\n' "$OMARCHY_TEST_DOCKED_ACTION"
SH

cat >"$fake_bin/omarchy-hw-laptop" <<'SH'
#!/bin/bash

[[ $OMARCHY_TEST_LAPTOP == 1 ]]
SH

cat >"$fake_bin/hyprctl" <<'SH'
#!/bin/bash

[[ $* == "monitors all -j" ]] || exit 0
[[ -f $OMARCHY_TEST_HYPRCTL_FAIL ]] && exit 1
cat "$OMARCHY_TEST_MONITORS"
SH

chmod +x "$fake_bin"/*

export OMARCHY_DRM_PATH="$drm_path"
export OMARCHY_TEST_UNIT_STATE="$unit_state"
export OMARCHY_TEST_CALL_LOG="$call_log"
export OMARCHY_TEST_MONITORS="$monitors"
export OMARCHY_TEST_HYPRCTL_FAIL="$hyprctl_fail"
export OMARCHY_TEST_BUSCTL_FAIL="$busctl_fail"
export OMARCHY_CGROUP_PATH="$cgroup"
export OMARCHY_TEST_DOCKED_ACTION=ignore
export OMARCHY_TEST_LAPTOP=1

# Arguments come in pairs: connector and status. The card itself sits beside
# its connectors, as in sysfs.
write_connectors() {
  rm -rf "$drm_path"
  mkdir -p "$drm_path/card2"

  while (( $# )); do
    mkdir -p "$drm_path/$1"
    printf '%s\n' "$2" >"$drm_path/$1/status"
    shift 2
  done
}

# What Hyprland reports: every output it knows, with whether it is disabled.
write_monitors() {
  printf '%s\n' "$1" >"$monitors"
}

reset_unit() {
  rm -f "$unit_state" "$hyprctl_fail" "$busctl_fail"
  : >"$call_log"
}

# Where the caller runs: an SSH login's session scope, outside the user manager.
printf '0::/user.slice/user-1000.slice/session-3.scope\n' >"$cgroup"

clamshell='[{"name":"eDP-1","disabled":true,"dpmsStatus":true},{"name":"USB-2","disabled":false,"dpmsStatus":true}]'

sync_inhibit() {
  PATH="$fake_bin:$PATH" "$lid_inhibit"
}

held() {
  [[ -e $unit_state ]]
}

count_calls() {
  grep -c "^$1" "$call_log" || true
}

# Apple Silicon in clamshell: the panel on eDP, a USB-C display on a "USB"
# connector that logind does not count as external.
reset_unit
write_connectors card2-eDP-1 connected card2-USB-2 connected
write_monitors "$clamshell"
sync_inhibit

held || fail "a USB-C display on a USB connector takes the lid inhibitor"
start=$(grep '^start' "$call_log")
for arg in --no-ask-password --what=handle-lid-switch --mode=block PartOf=graphical-session.target "sleep infinity"; do
  [[ $start == *"$arg"* ]] || fail "the inhibitor unit is started with $arg" "$start"
done
pass "a USB-C display on a USB connector takes a blocking lid inhibitor without prompting"

[[ $start != *BindsTo=* ]] || fail "a caller outside the user manager binds the inhibitor to nothing" "$start"
pass "a caller outside the user manager binds the inhibitor to nothing"

# The watcher runs in a scope of the user manager; the inhibitor stops with it.
reset_unit
watcher_scope='app-Hyprland-omarchy\x2dhyprland\x2dmonitor\x2dwatch-f1fda151.scope'
printf '0::/user.slice/user-1000.slice/user@1000.service/app.slice/app-graphical.slice/%s\n' "$watcher_scope" >"$cgroup"
sync_inhibit
start=$(grep '^start' "$call_log")
# systemd-run unquotes property values: a single backslash would name a unit
# that does not exist, and the inhibitor would never start.
bound_scope='app-Hyprland-omarchy\\x2dhyprland\\x2dmonitor\\x2dwatch-f1fda151.scope'
[[ $start == *"--property=BindsTo=$bound_scope --property=After=$bound_scope "* ]] ||
  fail "the inhibitor is bound to the watcher's unit" "$start"
printf '0::/user.slice/user-1000.slice/session-3.scope\n' >"$cgroup"
pass "the inhibitor is bound to the watcher's unit, so it cannot outlive it"

sync_inhibit
sync_inhibit
(( $(count_calls start) == 1 && $(count_calls stop) == 0 && $(count_calls refused) == 0 )) ||
  fail "repeated syncs keep a single inhibitor" "$(<"$call_log")"
pass "repeated syncs keep a single inhibitor"

# Some drivers report a connector disabled while DPMS blanks it; Hyprland keeps
# the monitor enabled. Releasing here would suspend a closed laptop the moment
# its external display went idle.
write_monitors '[{"name":"eDP-1","disabled":true,"dpmsStatus":false},{"name":"USB-2","disabled":false,"dpmsStatus":false}]'
sync_inhibit
held || fail "a USB-C display blanked by DPMS keeps the inhibitor" "$(<"$call_log")"
pass "a USB-C display blanked by DPMS keeps the inhibitor"

# Hyprland misses queries while it reconfigures outputs, which is exactly what
# a lid close sets off. Releasing on a missed answer would suspend the machine.
touch "$hyprctl_fail"
sync_inhibit || fail "an unanswered compositor query is not an error"
held || fail "an unanswered compositor query keeps the inhibitor"
rm -f "$hyprctl_fail"
write_monitors ''
sync_inhibit || fail "an empty compositor answer is not an error"
held || fail "an empty compositor answer keeps the inhibitor"
write_monitors 'HYPRLAND_INSTANCE_SIGNATURE not set!'
sync_inhibit || fail "a compositor answer that is not JSON is not an error"
held || fail "a compositor answer that is not JSON keeps the inhibitor"
write_monitors "$clamshell"
pass "a compositor that does not answer changes nothing"

# logind can miss a query too, and the release would suspend the machine just the same.
touch "$busctl_fail"
sync_inhibit || fail "an unanswered logind query is not an error"
held || fail "an unanswered logind query keeps the inhibitor"
rm -f "$busctl_fail"
pass "logind not answering changes nothing"

# Unplugging is read from the connector, so it releases even when the compositor
# cannot be asked.
write_connectors card2-eDP-1 connected card2-USB-2 disconnected
touch "$hyprctl_fail"
sync_inhibit
! held || fail "unplugging the USB-C display releases the inhibitor"
(( $(count_calls stop) == 1 )) || fail "the inhibitor is released once" "$(<"$call_log")"
pass "unplugging the USB-C display releases the inhibitor"

sync_inhibit
(( $(count_calls stop) == 1 && $(count_calls start) == 1 )) ||
  fail "a sync with nothing held changes nothing" "$(<"$call_log")"
pass "a sync with nothing held changes nothing"

reset_unit
write_connectors card2-eDP-1 connected card2-USB-2 connected
touch "$hyprctl_fail"
sync_inhibit || fail "an unanswered compositor query is not an error"
touch "$busctl_fail"
rm -f "$hyprctl_fail"
sync_inhibit || fail "an unanswered logind query is not an error"
[[ ! -s $call_log ]] || fail "an unanswered query takes no inhibitor" "$(<"$call_log")"
pass "an unanswered query takes no inhibitor either"

# A display left plugged in but switched off in the monitor config is not in use,
# and a closed lid should suspend as it would with that display on HDMI.
reset_unit
write_connectors card2-eDP-1 connected card2-USB-2 connected
write_monitors '[{"name":"eDP-1","disabled":false},{"name":"USB-2","disabled":true}]'
sync_inhibit
[[ ! -s $call_log ]] || fail "a display switched off in the monitor config takes no inhibitor" "$(<"$call_log")"
pass "a USB-C display switched off in the monitor config takes no inhibitor"

# Machines logind already handles must behave exactly as before.
reset_unit
write_connectors card2-eDP-1 connected
write_monitors '[{"name":"eDP-1","disabled":false}]'
sync_inhibit
[[ ! -s $call_log ]] || fail "the built-in panel alone takes no inhibitor" "$(<"$call_log")"
pass "the built-in panel alone takes no inhibitor"

reset_unit
write_connectors card0-eDP-1 connected card0-HDMI-A-1 connected card0-DP-1 connected
write_monitors '[{"name":"eDP-1","disabled":true},{"name":"HDMI-A-1","disabled":false},{"name":"DP-1","disabled":false}]'
sync_inhibit
[[ ! -s $call_log ]] || fail "displays logind counts take no inhibitor" "$(<"$call_log")"
pass "HDMI and DisplayPort displays, which logind counts, take no inhibitor"

reset_unit
write_connectors card2-USB-2 connected
write_monitors "$clamshell"
OMARCHY_TEST_LAPTOP=0 sync_inhibit
[[ ! -s $call_log ]] || fail "a machine without a lid takes no inhibitor" "$(<"$call_log")"
pass "a machine without a lid takes no inhibitor"

# Only where logind would ignore a docked lid is there anything to stand in for.
reset_unit
write_connectors card2-eDP-1 connected card2-USB-2 connected
write_monitors "$clamshell"
OMARCHY_TEST_DOCKED_ACTION=suspend sync_inhibit
[[ ! -s $call_log ]] || fail "a docked lid set to suspend takes no inhibitor" "$(<"$call_log")"
sync_inhibit
held || fail "the inhibitor is taken under the default docked action"
OMARCHY_TEST_DOCKED_ACTION=suspend sync_inhibit
! held || fail "changing the docked lid action away from ignore releases the inhibitor"
pass "the inhibitor follows logind's docked lid action"

# logind lists DVI-A and Composite, but a missing comma fuses them into one
# entry, so they are uncounted too. Unknown is a driver with no type for its
# USB-C connectors (nvidia-drm on the N1x before it reported DisplayPort).
for connector in DVI-A-1 Composite-1 Unknown-6; do
  reset_unit
  write_connectors card0-LVDS-1 connected "card0-$connector" connected
  write_monitors "[{\"name\":\"LVDS-1\",\"disabled\":true},{\"name\":\"$connector\",\"disabled\":false}]"
  sync_inhibit
  held || fail "$connector takes the inhibitor"
done
pass "every external connector type logind misses takes the inhibitor"

# A firmware framebuffer (simpledrm, efidrm, vesadrm) exposes the built-in panel
# as card0-Unknown-1 when no native KMS driver is bound. It is not an external
# display, so it must neither hold the lid inhibitor nor report external monitors.
external_monitors="$ROOT/bin/omarchy-hw-external-monitors"
for firmware in simple-framebuffer efi-framebuffer vesa-framebuffer; do
  reset_unit
  write_connectors card0-Unknown-1 connected
  mkdir -p "$drm_path/card0/device" "$test_tmp/drivers/$firmware"
  ln -s "$test_tmp/drivers/$firmware" "$drm_path/card0/device/driver"
  write_monitors '[{"name":"Unknown-1","disabled":false}]'
  sync_inhibit
  [[ ! -s $call_log ]] || fail "$firmware Unknown-1 takes no lid inhibitor" "$(<"$call_log")"
  ! "$external_monitors" || fail "$firmware Unknown-1 is not reported as an external monitor"
done
pass "firmware framebuffer Unknown-1 connectors are ignored by lid-inhibit and external-monitors"

# An Unknown connector on a real GPU driver beside a firmware framebuffer card
# still counts as external.
reset_unit
write_connectors card0-Unknown-1 connected card1-Unknown-6 connected
mkdir -p "$drm_path/card0/device" "$drm_path/card1/device" "$test_tmp/drivers/simple-framebuffer" "$test_tmp/drivers/nvidia"
ln -s "$test_tmp/drivers/simple-framebuffer" "$drm_path/card0/device/driver"
ln -s "$test_tmp/drivers/nvidia" "$drm_path/card1/device/driver"
write_monitors '[{"name":"Unknown-1","disabled":false},{"name":"Unknown-6","disabled":false}]'
sync_inhibit
held || fail "a native GPU Unknown connector still takes the inhibitor beside simple-framebuffer"
"$external_monitors" || fail "a native GPU Unknown connector is still reported as an external monitor"
pass "native GPU Unknown connectors still count beside a firmware framebuffer"

# Held alongside a counted display too, or unplugging that one would let logind
# suspend before the watcher could take over.
reset_unit
write_connectors card2-eDP-1 connected card2-HDMI-A-1 connected card2-USB-2 connected
write_monitors '[{"name":"eDP-1","disabled":true},{"name":"HDMI-A-1","disabled":false},{"name":"USB-2","disabled":false}]'
sync_inhibit
held || fail "a USB-C display beside an HDMI one still holds the inhibitor"
pass "a USB-C display beside an HDMI one still holds the inhibitor"

# The monitor watcher is what keeps the inhibitor in step as displays come and go.
cat >"$fake_bin/socat" <<'SH'
#!/bin/bash

exec cat "$OMARCHY_TEST_EVENTS"
SH

logind_events="$test_tmp/logind-events"
gdbus_pid_file="$test_tmp/gdbus.pid"
external_active="$test_tmp/external-active"
printf "0\n" >"$external_active"

cat >"$fake_bin/gdbus" <<'SH'
#!/bin/bash

printf '%s\n' "$$" >"$OMARCHY_TEST_GDBUS_PID"
exec cat "$OMARCHY_TEST_LOGIND_EVENTS"
SH

cat >"$fake_bin/sleep" <<'SH'
#!/bin/bash

if [[ -e ${OMARCHY_TEST_SLEEP_HOLD:-} ]]; then
  exec /usr/bin/sleep infinity
fi
exec /usr/bin/sleep "$(awk -v d="${1:-0}" 'BEGIN { printf "%g", d / 10 }')"
SH

cat >"$fake_bin/omarchy-hyprland-monitor-clamshell" <<'SH'
#!/bin/bash

if [[ -e ${OMARCHY_TEST_CLAMSHELL_HOLD:-} ]]; then
  /usr/bin/sleep infinity &
  printf '%s\n' "$!" >"$OMARCHY_TEST_CLAMSHELL_HOLD"
  wait "$!"
fi
exit 0
SH

cat >"$fake_bin/omarchy-hyprland-monitor-external-active" <<'SH'
#!/bin/bash

if [[ -e $OMARCHY_TEST_EXTERNAL_ACTIVE ]]; then
  exit "$(<"$OMARCHY_TEST_EXTERNAL_ACTIVE")"
fi
exit 1
SH

cat >"$fake_bin/omarchy-hyprland-monitor-modeless" <<'SH'
#!/bin/bash

exit 1
SH

# Each sync the watcher runs is logged, so the test can wait for its retries
# and logind events to have run rather than for a time.
cat >"$fake_bin/omarchy-system-lid-inhibit" <<'SH'
#!/bin/bash

printf 'sync\n' >>"$OMARCHY_TEST_SYNC_LOG"
exec "$OMARCHY_TEST_LID_INHIBIT" "$@"
SH

chmod +x "$fake_bin"/*
sync_log="$test_tmp/syncs"
: >"$sync_log"

start_watcher() {
  rm -f "$events" "$logind_events" "$gdbus_pid_file" "$test_tmp/sleep-hold" "$test_tmp/clamshell-hold"
  mkfifo "$events" "$logind_events"

  PATH="$fake_bin:$PATH" \
  XDG_RUNTIME_DIR="$test_tmp" \
  HYPRLAND_INSTANCE_SIGNATURE=test \
  OMARCHY_TEST_EVENTS="$events" \
  OMARCHY_TEST_LOGIND_EVENTS="$logind_events" \
  OMARCHY_TEST_GDBUS_PID="$gdbus_pid_file" \
  OMARCHY_TEST_EXTERNAL_ACTIVE="$external_active" \
  OMARCHY_TEST_SLEEP_HOLD="$test_tmp/sleep-hold" \
  OMARCHY_TEST_CLAMSHELL_HOLD="$test_tmp/clamshell-hold" \
  OMARCHY_TEST_SYNC_LOG="$sync_log" \
  OMARCHY_TEST_LID_INHIBIT="$lid_inhibit" \
    setsid "$ROOT/bin/omarchy-hyprland-monitor-watch" &
  watch_pid=$!

  exec {events_fd}<>"$events"
  exec {logind_fd}<>"$logind_events"
}

await() {
  local waited

  for (( waited = 0; waited < 200; waited++ )); do
    "$@" && return 0
    sleep 0.05
  done

  return 1
}

released() {
  ! held
}

syncs_since() {
  local count
  count=$(grep -c '^sync$' "$sync_log" || true)
  (( count >= $1 + $2 ))
}

lock_free() {
  flock -n "$test_tmp/omarchy-monitor-clamshell.lock" true
}

watcher_procs_at_most() {
  local count
  count=$(pgrep -s "$watch_pid" -f 'omarchy-hyprland-monitor-watch' | wc -l)
  (( count <= $1 ))
}

reset_unit
write_connectors card2-eDP-1 connected card2-USB-2 connected
write_monitors "$clamshell"
start_watcher

await held || fail "the watcher takes the inhibitor at startup with a USB-C display attached"
await syncs_since 0 4 || fail "startup sync and retries finish before removing the display" "$(<"$sync_log")"
await lock_free || fail "lock is free before removing the display"
pass "the watcher takes the inhibitor at startup with a USB-C display attached"

synced_before_remove=$(grep -c '^sync$' "$sync_log" || true)
write_connectors card2-eDP-1 connected card2-USB-2 disconnected
write_monitors '[{"name":"eDP-1","disabled":false}]'
printf 'monitorremovedv2>>1,USB-2,Display\n' >&"$events_fd"
await released || fail "the watcher releases the inhibitor when the USB-C display is removed"
await syncs_since "$synced_before_remove" 4 || fail "removal sync and retries finish before returning the display" "$(<"$sync_log")"
await lock_free || fail "lock is free before the USB-C display returns"
pass "the watcher releases the inhibitor when the USB-C display is removed"

write_connectors card2-eDP-1 connected card2-USB-2 connected
write_monitors "$clamshell"
synced_before_return=$(grep -c '^sync$' "$sync_log" || true)
printf 'monitoraddedv2>>2,USB-2,Display\n' >&"$events_fd"
await held || fail "the watcher takes the inhibitor again when the USB-C display returns"

# Across the delayed retries, one unit stays the only one. Retries from the
# hotplugs above overlap the fixture rewrites, so how many starts and stops
# those took is the scheduler's business. Once the display is back and held,
# the world is still: later syncs must leave the unit alone.
calls=$(wc -l <"$call_log")
await syncs_since "$synced_before_return" 4 || fail "the watcher keeps syncing through its delayed retries" "$(<"$sync_log")"
if ! held || [[ -n $(tail -n "+$(( calls + 1 ))" "$call_log") ]] || (( $(count_calls refused) != 0 )); then
  fail "the watcher never stacks inhibitors across its retries" "$(<"$call_log")"
fi
pass "the watcher keeps one inhibitor across hotplugs and retries"

stop_watcher

# Docked and idle, the watcher must not poll every 2s: outside the 60s backstop,
# syncs only fire for startup/retries and logind lid, resume, or restart events (#20570).
: >"$sync_log"
printf "0\n" >"$external_active"
start_watcher

# Startup runs 1 immediate sync + 3 delayed retries (1+3+7 scaled by 1/10 = 1.1s).
await syncs_since 0 4 || fail "the docked watcher completes its startup sync and retries" "$(<"$sync_log")"
await lock_free || fail "startup sync released the clamshell lock"
await test -s "$gdbus_pid_file" || fail "the docked watcher starts the logind event monitor"
gdbus_pid=$(<"$gdbus_pid_file")

# Initial gdbus header/owner lines and unrelated property changes (such as
# BlockInhibited from our own inhibitor) must not trigger syncs.
printf 'Monitoring signals on object /org/freedesktop/login1 owned by org.freedesktop.login1\n' >&"$logind_fd"
printf 'The name org.freedesktop.login1 is owned by :1.5\n' >&"$logind_fd"
printf "/org/freedesktop/login1: org.freedesktop.DBus.Properties.PropertiesChanged ('org.freedesktop.login1.Manager', {'BlockInhibited': <'handle-lid-switch'>, 'NCurrentInhibitors': <uint64 4>}, @as [])\n" >&"$logind_fd"
printf '/org/freedesktop/login1: org.freedesktop.login1.Manager.PrepareForSleep (true,)\n' >&"$logind_fd"

synced=$(grep -c '^sync$' "$sync_log" || true)
/usr/bin/sleep 0.9
(( $(grep -c '^sync$' "$sync_log" || true) == synced )) ||
  fail "the docked watcher runs no syncs while idle or on unrelated logind signals" "before=$synced after=$(grep -c '^sync$' "$sync_log" || true)"
pass "the docked watcher stays silent while idle and ignores unrelated logind signals"

# Docked monitor events (such as eDP-1 re-enabling on lid open) must keep the
# running gdbus listener alive rather than restarting it or killing its workers.
await lock_free || fail "lock is free before docked monitor event test"
synced=$(grep -c '^sync$' "$sync_log" || true)
printf 'monitoradded>>eDP-1\nmonitoraddedv2>>2,eDP-1,Panel\n' >&"$events_fd"
await syncs_since "$synced" 1 || fail "docked monitor events run clamshell sync" "$(<"$sync_log")"
await watcher_procs_at_most 2 || fail "docked monitor retries finish cleanly"
await lock_free || fail "docked monitor sync releases the clamshell lock"
if (( $(<"$gdbus_pid_file") != gdbus_pid )) || ! kill -0 "$gdbus_pid" 2>/dev/null; then
  fail "docked monitor events keep the logind monitor alive without restarting gdbus" "old=$gdbus_pid cur=$(<"$gdbus_pid_file")"
fi
pass "docked monitor events keep the logind monitor alive without restarting gdbus"

# A lid state change schedules delayed retries (leaving t=0 to the Hyprland lid bind).
await lock_free || fail "lock is free before LidClosed"
synced=$(grep -c '^sync$' "$sync_log" || true)
printf "/org/freedesktop/login1: org.freedesktop.DBus.Properties.PropertiesChanged ('org.freedesktop.login1.Manager', {'LidClosed': <true>}, @as [])\n" >&"$logind_fd"
await syncs_since "$synced" 3 || fail "a logind LidClosed signal triggers delayed clamshell sync retries" "$(<"$sync_log")"
pass "a logind LidClosed signal triggers delayed clamshell sync retries"

# Suspend resume (PrepareForSleep false) schedules delayed retries.
await lock_free || fail "lock is free before PrepareForSleep"
synced=$(grep -c '^sync$' "$sync_log" || true)
printf '/org/freedesktop/login1: org.freedesktop.login1.Manager.PrepareForSleep (false,)\n' >&"$logind_fd"
await syncs_since "$synced" 3 || fail "a logind PrepareForSleep(false) resume signal triggers delayed clamshell sync retries" "$(<"$sync_log")"
pass "a logind PrepareForSleep(false) resume signal triggers delayed clamshell sync retries"

# A logind restart (new bus owner) schedules delayed retries so HandleLidSwitchDocked edits take effect.
await lock_free || fail "lock is free before owner change"
synced=$(grep -c '^sync$' "$sync_log" || true)
printf 'The name org.freedesktop.login1 does not have an owner\n' >&"$logind_fd"
printf 'The name org.freedesktop.login1 is owned by :1.99\n' >&"$logind_fd"
await syncs_since "$synced" 3 || fail "a logind owner change triggers delayed clamshell sync retries" "$(<"$sync_log")"
pass "a logind owner change triggers delayed clamshell sync retries"

# If gdbus exits unexpectedly, the watcher respawns it and reconciles once logind is owned.
await lock_free || fail "lock is free before gdbus disconnect"
synced=$(grep -c '^sync$' "$sync_log" || true)
kill "$gdbus_pid" 2>/dev/null || true
gdbus_restarted() { [[ -s $gdbus_pid_file ]] && (( $(<"$gdbus_pid_file") != gdbus_pid )); }
await gdbus_restarted || fail "the docked watcher respawns gdbus after an unexpected exit" "old=$gdbus_pid cur=$(<"$gdbus_pid_file")"
gdbus_pid=$(<"$gdbus_pid_file")
await syncs_since "$synced" 1 || fail "reconnecting the logind monitor runs an initial reconcile" "$(<"$sync_log")"
await lock_free || fail "lock is free before reconnect owner announcement"
synced_owner=$(grep -c '^sync$' "$sync_log" || true)
printf 'The name org.freedesktop.login1 is owned by :1.101\n' >&"$logind_fd"
await syncs_since "$synced_owner" 3 || fail "announcing logind ownership after reconnect reconciles with retries" "$(<"$sync_log")"
pass "the docked watcher reconnects and reconciles after gdbus exits"

# A transient unanswered Hyprland query (exit 2, e.g. mid-reload) must not
# stop the logind monitor, whether or not a physical external connector is attached.
await lock_free || fail "lock is free before unanswered query test"
synced=$(grep -c '^sync$' "$sync_log" || true)
write_connectors card2-eDP-1 connected card2-USB-2 disconnected
printf '2\n' >"$external_active"
printf 'monitorremovedv2>>2,USB-2,Display\n' >&"$events_fd"
await syncs_since "$synced" 4 || fail "monitor event completed during unanswered query test" "$(<"$sync_log")"
kill -0 "$gdbus_pid" 2>/dev/null ||
  fail "an unanswered external-active query keeps the logind monitor alive" "pid=$gdbus_pid"
pass "an unanswered external-active query keeps the logind monitor alive"

# When Hyprland confirms no external display is active (exit 1), even if a
# connector is still physically attached, the watcher stops gdbus cleanly.
await lock_free || fail "lock is free before disabled-display test"
write_connectors card2-eDP-1 connected card2-USB-2 connected
rm -f "$external_active"
printf 'monitorremovedv2>>2,USB-2,Display\n' >&"$events_fd"
gdbus_gone() { ! kill -0 "$gdbus_pid" 2>/dev/null; }
await gdbus_gone || fail "a confirmed inactive external display stops the logind monitor" "pid=$gdbus_pid"
pass "a confirmed inactive external display stops the logind monitor"

# Re-starting when Hyprland cannot answer (exit 2) while a physical external
# connector is attached still brings the logind monitor back via DRM fallback.
await lock_free || fail "lock is free before DRM startup fallback test"
rm -f "$gdbus_pid_file"
printf '2\n' >"$external_active"
printf 'monitoraddedv2>>2,USB-2,Display\n' >&"$events_fd"
await test -s "$gdbus_pid_file" || fail "a connected external display starts the logind monitor when external-active exits 2"
gdbus_pid=$(<"$gdbus_pid_file")
pass "a connected external display starts the logind monitor across unanswered queries"

# Once Hyprland finishes reloading and confirms no external display is active,
# the pending recheck stops the fallback watcher cleanly.
rm -f "$external_active"
printf 'configreloaded>>\n' >&"$events_fd"
await gdbus_gone || fail "configreloaded rechecks and stops a fallback watcher once Hyprland confirms inactive" "pid=$gdbus_pid"
pass "configreloaded rechecks and stops a fallback watcher once Hyprland confirms inactive"

# Re-attach the USB-C display so the inhibitor is held before testing contended undock.
await watcher_procs_at_most 1 || fail "prior retries finish before re-attaching display for contended undock"
await lock_free || fail "lock is free before re-attaching display for contended undock"
synced=$(grep -c '^sync$' "$sync_log" || true)
rm -f "$gdbus_pid_file"
write_connectors card2-eDP-1 connected card2-USB-2 connected
write_monitors "$clamshell"
printf '0\n' >"$external_active"
printf 'monitoraddedv2>>2,USB-2,Display\n' >&"$events_fd"
await test -s "$gdbus_pid_file" || fail "re-attaching restarts the logind monitor before contended undock"
gdbus_pid=$(<"$gdbus_pid_file")
await held || fail "the inhibitor is held before testing contended undock"
await syncs_since "$synced" 4 || fail "re-attach retries finish before testing contended undock" "$(<"$sync_log")"
await lock_free || fail "lock is free before contended undock"
held || fail "the inhibitor is still held right before contended undock"

# Undocking while the clamshell lock stays busy past the entire 1/3/7s retry
# window must still stop gdbus promptly, keep one coalesced waiter beyond the
# retry window, and release the inhibitor as soon as the lock clears.
rm -f "$test_tmp/omarchy-monitor-clamshell.lock.wait"
exec {hold_fd}>"$test_tmp/omarchy-monitor-clamshell.lock"
flock "$hold_fd"
write_connectors card2-eDP-1 connected card2-USB-2 disconnected
write_monitors '[{"name":"eDP-1","disabled":false}]'
rm -f "$external_active"
printf 'monitorremovedv2>>2,USB-2,Display\n' >&"$events_fd"
await gdbus_gone || fail "undocking stops the logind monitor promptly even while the clamshell lock is busy" "pid=$gdbus_pid"
await test -e "$test_tmp/omarchy-monitor-clamshell.lock.wait" ||
  fail "contended undock queues one coalesced waiter beyond the retry window"
exec {hold_fd}>&-
hold_fd=""
await released || fail "coalesced undock waiter releases the lid inhibitor once the clamshell lock clears"
pass "undocking stops gdbus promptly and keeps one coalesced waiter past the retry window"

# Re-dock with retry sleep held open so SIGTERM deterministically proves the
# EXIT trap cleans up gdbus, socat, and active retry workers without leaving
# live or stopped processes in the watcher's process group.
await lock_free || fail "lock is free before the SIGTERM test"
touch "$test_tmp/sleep-hold"
write_connectors card2-eDP-1 connected card2-USB-2 connected
write_monitors "$clamshell"
printf '0\n' >"$external_active"
rm -f "$gdbus_pid_file"
printf 'monitoraddedv2>>2,USB-2,Display\n' >&"$events_fd"
await test -s "$gdbus_pid_file" || fail "re-docking restarts the logind monitor before SIGTERM test"
gdbus_pid=$(<"$gdbus_pid_file")
sleeper_held() { pgrep -s "$watch_pid" -f '^/usr/bin/sleep infinity' >/dev/null 2>&1; }
await sleeper_held || fail "a retry worker is sleeping before SIGTERM"
term_pgid=$watch_pid
kill -TERM "$term_pgid" 2>/dev/null || true
wait "$term_pgid" 2>/dev/null || true
watch_pid=""
group_empty() { ! pgrep -s "$term_pgid" -r R,S,D,T,t >/dev/null 2>&1; }
await gdbus_gone || fail "SIGTERM to the watcher cleans up gdbus via the EXIT trap" "pid=$gdbus_pid"
await group_empty || fail "SIGTERM leaves no live or stopped workers in the watcher process group" "$(ps -o pid=,ppid=,pgid=,stat=,cmd= -s "$term_pgid" 2>/dev/null || true)"
rm -f "$test_tmp/sleep-hold"
pass "SIGTERM to the watcher cleans up gdbus and workers via the EXIT trap"

# If a clamshell helper is stuck holding $LOCK when SIGTERM arrives, the watcher
# must stop and reap the helper tree and release $LOCK promptly.
stop_watcher
: >"$sync_log"
write_connectors card2-eDP-1 connected card2-USB-2 connected
write_monitors "$clamshell"
printf '0\n' >"$external_active"
start_watcher
await syncs_since 0 4 || fail "watcher finishes startup before stuck-helper SIGTERM test" "$(<"$sync_log")"
await lock_free || fail "lock is free before stuck-helper SIGTERM test"
: >"$test_tmp/clamshell-hold"
printf 'monitoraddedv2>>2,USB-2,Display\n' >&"$events_fd"
await test -s "$test_tmp/clamshell-hold" || fail "clamshell helper enters its stuck state holding the lock"
! lock_free || fail "clamshell lock is held while the helper is stuck"
stuck_pgid=$watch_pid
kill -TERM "$stuck_pgid" 2>/dev/null || true
stuck_leader_gone() { ! pgrep -s "$stuck_pgid" -r R,S,D,T,t >/dev/null 2>&1; }
await stuck_leader_gone || fail "SIGTERM stops and reaps a stuck clamshell helper tree" "$(ps -o pid=,ppid=,pgid=,stat=,cmd= -s "$stuck_pgid" 2>/dev/null || true)"
wait "$stuck_pgid" 2>/dev/null || true
watch_pid=""
await lock_free || fail "SIGTERM releases the clamshell lock held by a stuck helper"
rm -f "$test_tmp/clamshell-hold"
pass "SIGTERM stops a stuck clamshell helper tree and releases the lock"

# Verify the monotonic backstop timeout fires a reconciliation while docked and idle.
stop_watcher
: >"$sync_log"
write_connectors card2-eDP-1 connected card2-USB-2 connected
write_monitors "$clamshell"
printf '0\n' >"$external_active"
OMARCHY_CLAMSHELL_BACKSTOP_SECONDS=1 start_watcher
await syncs_since 0 4 || fail "backstop test finishes startup retries" "$(<"$sync_log")"
await watcher_procs_at_most 2 || fail "startup retries finish before backstop fires"
await lock_free || fail "lock is free before backstop fires"
synced=$(grep -c '^sync$' "$sync_log" || true)
await syncs_since "$synced" 1 || fail "monotonic backstop triggers a reconciliation when idle" "$(<"$sync_log")"
pass "monotonic backstop triggers a reconciliation when idle"

# If an undock event hit an IPC miss (exit 2) and no configreloaded followed,
# the backstop stops gdbus once Hyprland confirms inactive, and re-docking
# restarts it cleanly.
gdbus_pid=$(<"$gdbus_pid_file")
synced=$(grep -c '^sync$' "$sync_log" || true)
printf '2\n' >"$external_active"
printf 'monitorremovedv2>>2,USB-2,Display\n' >&"$events_fd"
await syncs_since "$synced" 1 || fail "missed undock completes its initial sync" "$(<"$sync_log")"
kill -0 "$gdbus_pid" 2>/dev/null || fail "gdbus stays alive after an exit-2 IPC miss" "pid=$gdbus_pid"
rm -f "$external_active"
await gdbus_gone || fail "backstop stops the logind monitor once Hyprland confirms inactive after an IPC miss" "pid=$gdbus_pid"
rm -f "$gdbus_pid_file"
printf '0\n' >"$external_active"
printf 'monitoraddedv2>>2,USB-2,Display\n' >&"$events_fd"
await test -s "$gdbus_pid_file" || fail "re-docking restarts the logind monitor after a backstop self-exit"
await watcher_procs_at_most 2 || fail "re-dock retries finish before stuck-logind-helper test"
pass "backstop stops gdbus after a missed undock and re-docking restarts it cleanly"

# Undocking must atomically stop watch_logind_events AND any stuck helper tree
# spawned inside its dedicated process group.
await lock_free || fail "lock is free before undock stuck-logind-helper test"
: >"$test_tmp/clamshell-hold"
printf "/org/freedesktop/login1: org.freedesktop.DBus.Properties.PropertiesChanged ('org.freedesktop.login1.Manager', {'LidClosed': <true>}, @as [])\n" >&"$logind_fd"
await test -s "$test_tmp/clamshell-hold" || fail "logind worker enters stuck clamshell helper before undock"
undock_grandchild=$(<"$test_tmp/clamshell-hold")
rm -f "$test_tmp/clamshell-hold"
write_connectors card2-eDP-1 connected card2-USB-2 disconnected
write_monitors '[{"name":"eDP-1","disabled":false}]'
rm -f "$external_active"
printf 'monitorremovedv2>>2,USB-2,Display\n' >&"$events_fd"
undock_grandchild_gone() {
  local stat=""
  read -r stat 2>/dev/null </proc/"$undock_grandchild"/stat || return 0
  stat=${stat##*) }
  [[ $stat == Z* || $stat == X* ]]
}
await undock_grandchild_gone || fail "undocking stops a stuck grandchild inside the logind watcher group" "pid=$undock_grandchild"
await lock_free || fail "undocking frees the clamshell lock after stopping the logind watcher group"
pass "undocking atomically stops a stuck helper tree inside the logind watcher"

# Non-leader launch (no setsid, matching uwsm-app production where the parent
# shares a PGID): the watcher self-promotes in-place to its own PGID/SID so
# SIGTERM still tears down the entire helper tree atomically and reaps it.
stop_watcher
: >"$sync_log"
rm -f "$events" "$logind_events" "$gdbus_pid_file" "$test_tmp/clamshell-hold"
mkfifo "$events" "$logind_events"
write_connectors card2-eDP-1 connected card2-USB-2 connected
write_monitors "$clamshell"
printf '0\n' >"$external_active"
PATH="$fake_bin:$PATH" \
XDG_RUNTIME_DIR="$test_tmp" \
HYPRLAND_INSTANCE_SIGNATURE=test \
OMARCHY_TEST_EVENTS="$events" \
OMARCHY_TEST_LOGIND_EVENTS="$logind_events" \
OMARCHY_TEST_GDBUS_PID="$gdbus_pid_file" \
OMARCHY_TEST_EXTERNAL_ACTIVE="$external_active" \
OMARCHY_TEST_SLEEP_HOLD="$test_tmp/sleep-hold" \
OMARCHY_TEST_CLAMSHELL_HOLD="$test_tmp/clamshell-hold" \
OMARCHY_TEST_SYNC_LOG="$sync_log" \
OMARCHY_TEST_LID_INHIBIT="$lid_inhibit" \
  "$ROOT/bin/omarchy-hyprland-monitor-watch" &
watch_pid=$!
exec {events_fd}<>"$events"
exec {logind_fd}<>"$logind_events"
await syncs_since 0 4 || fail "non-leader watcher finishes startup" "$(<"$sync_log")"
await test -s "$gdbus_pid_file" || fail "non-leader watcher starts gdbus"
(( $(ps -o pgid= -p "$watch_pid") == watch_pid )) ||
  fail "non-leader watcher self-promotes to its own process group" "$(ps -o pid=,pgid=,sid= -p "$watch_pid")"
await lock_free || fail "lock is free before non-leader stuck-helper SIGTERM test"
: >"$test_tmp/clamshell-hold"
printf 'monitoraddedv2>>2,USB-2,Display\n' >&"$events_fd"
await test -s "$test_tmp/clamshell-hold" || fail "non-leader watcher enters stuck clamshell helper"
nonleader_sid=$watch_pid
kill -TERM "$nonleader_sid" 2>/dev/null || true
nonleader_session_empty() { ! pgrep -s "$nonleader_sid" -r R,S,D,T,t >/dev/null 2>&1; }
await nonleader_session_empty || fail "non-leader SIGTERM stops and reaps the entire watcher tree" "$(ps -o pid=,ppid=,pgid=,stat=,cmd= -s "$nonleader_sid" 2>/dev/null || true)"
wait "$nonleader_sid" 2>/dev/null || true
watch_pid=""
await lock_free || fail "non-leader SIGTERM releases the clamshell lock"
rm -f "$test_tmp/clamshell-hold"
pass "non-leader watcher self-promotes and atomically stops its helper tree on SIGTERM"

stop_watcher
