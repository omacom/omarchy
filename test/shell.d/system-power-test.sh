#!/bin/bash

source "$(dirname "$0")/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
call_log="$test_tmp/calls.log"
mkdir -p "$mock_bin"
export PATH="$mock_bin:$PATH" CALL_LOG="$call_log" OMARCHY_PATH="$ROOT"
export HYPRLAND_INSTANCE_SIGNATURE="test-session"
unset OMARCHY_TINY
export EXPECTED_PATH="$PATH" EXPECTED_OMARCHY_PATH="$OMARCHY_PATH"

cat >"$mock_bin/systemd-run" <<'SH'
#!/bin/bash

printf 'systemd-run %s\n' "$*" >>"$CALL_LOG"
[[ ${FAIL_SYSTEMD_RUN:-false} == "true" ]] && exit 1
forwarded=()
wait_for_exit=false
while [[ $1 == --* ]]; do
  [[ $1 == "--wait" ]] && wait_for_exit=true
  if [[ $1 == --setenv=* ]]; then
    name=${1#--setenv=}
    forwarded+=("$name=${!name}")
  fi
  shift
done
# Capture the service command so its exit status is tested separately.
printf '%q ' /usr/bin/env "${forwarded[@]}" "$@" >"$CALL_LOG.worker"
if [[ $wait_for_exit == true ]]; then
  "$@"
fi
SH

cat >"$mock_bin/systemd-inhibit" <<'SH'
#!/bin/bash

printf 'systemd-inhibit %s\n' "$*" >>"$CALL_LOG"
[[ ${FAIL_INHIBIT:-false} == "true" ]] && exit 17
while [[ $1 == --* ]]; do shift; done
touch "$CALL_LOG.inhibited"
trap 'rm -f "$CALL_LOG.inhibited"' EXIT
"$@"
SH

for command in omarchy-system-session omarchy-state omarchy-hook omarchy-hyprland-window-close-all omarchy-osd omarchy-shell omarchy-notification-send sleep timeout systemctl sudo; do
  cat >"$mock_bin/$command" <<'SH'
#!/bin/bash

command=${0##*/}
printf '%s %s\n' "$command" "$*" >>"$CALL_LOG"
case $command in
  omarchy-hook)
    if [[ $1 == "pre-exit" ]]; then
      [[ $PATH == "$EXPECTED_PATH" && $OMARCHY_PATH == "$EXPECTED_OMARCHY_PATH" && $HYPRLAND_INSTANCE_SIGNATURE == "test-session" ]] || exit 39
      touch "$CALL_LOG.hook_env"
      if [[ ${BLOCK_PRE_EXIT:-false} == "true" ]]; then
        /usr/bin/sleep 10
      fi
      [[ ${FAIL_PRE_EXIT:-false} != "true" ]] || exit 7
    fi
    ;;
  omarchy-osd)
    [[ $PATH == "$EXPECTED_PATH" && $OMARCHY_PATH == "$EXPECTED_OMARCHY_PATH" && $HYPRLAND_INSTANCE_SIGNATURE == "test-session" ]] || exit 38
    touch "$CALL_LOG.environment"
    ;;
  omarchy-hyprland-window-close-all)
    if [[ ${BLOCK_WINDOW_CLOSE:-false} == "true" ]]; then
      /usr/bin/sleep 10
    fi
    ;;
  sleep)
    if [[ $1 == "0.500" ]]; then
      /usr/bin/sleep 0.05
      touch "$CALL_LOG.fade"
    else
      /usr/bin/sleep 0.3
    fi
    ;;
  omarchy-shell)
    if [[ $1 == "shell" && $2 == "showShutdownCover" && -n ${SHUTDOWN_COVER_MS:-} ]]; then
      echo "$SHUTDOWN_COVER_MS"
    fi
    ;;
  omarchy-notification-send)
    [[ ${FAIL_NOTIFICATION:-false} != "true" ]] || exit 42
    ;;
  timeout)
    [[ $1 == "2s" || $1 == "10s" ]] || exit 2
    duration=$1
    shift
    limit=5s
    if [[ $duration == "2s" && ${BLOCK_WINDOW_CLOSE:-false} == "true" ]]; then
      limit=0.2s
    elif [[ $duration == "10s" && ${BLOCK_PRE_EXIT:-false} == "true" ]]; then
      limit=1s
    fi
    /usr/bin/timeout "$limit" "$@"
    status=$?
    if [[ $duration == "2s" ]]; then
      touch "$CALL_LOG.grace"
    elif [[ $duration == "10s" ]] && (( status == 124 )); then
      touch "$CALL_LOG.hook_timeout"
    fi
    exit "$status"
    ;;
  omarchy-system-session | systemctl)
    if [[ $* == "--user show-environment" ]]; then
      echo "HYPRLAND_INSTANCE_SIGNATURE=${MANAGER_SIGNATURE:-}"
      exit 0
    fi
    if [[ $1 != "suspend" && $1 != "hibernate" && -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
      [[ -f $CALL_LOG.grace ]] || exit 2
      if [[ ${SHUTDOWN_COVER_MS:-0} =~ ^[1-9][0-9]*$ ]]; then
        [[ -f $CALL_LOG.fade ]] || exit 2
      fi
    fi
    if [[ $1 == "poweroff" && -n ${HYPRLAND_INSTANCE_SIGNATURE:-} && ! -f $XDG_RUNTIME_DIR/omarchy-cloud-headless ]]; then
      [[ -f $CALL_LOG.inhibited ]] || exit 2
    fi
    touch "$CALL_LOG.poweroff"
    [[ ${FAIL_POWEROFF:-false} != "true" && ${FAIL_EXIT:-false} != "true" ]]
    ;;
  sudo)
    if [[ ${EXPECT_INTERACTIVE_SUDO:-false} == "true" ]]; then
      [[ $1 != "-n" ]] || exit 2
    else
      [[ $1 == "-n" ]] || exit 2
    fi
    [[ ${ALLOW_SUDO_FALLBACK:-false} == "true" ]]
    ;;
esac
SH
done
chmod +x "$mock_bin"/*

run_power_command() {
  local action="$1"

  : >"$call_log"
  rm -f "$CALL_LOG.grace" "$CALL_LOG.worker" "$CALL_LOG.environment" "$CALL_LOG.hook_env" "$CALL_LOG.hook_timeout"
  "$ROOT/bin/omarchy-system" "$action"
}

# The OSD waits so a quick exit doesn't flash it, and the exit never waits for the OSD.
assert_delayed_osd() {
  local label="$1" exit_line osd_line
  exit_line=$(grep -n -m1 -E '^(systemctl|omarchy-system-session) ' "$CALL_LOG" | cut -d: -f1)
  osd_line=$(grep -n -m1 '^omarchy-osd ' "$CALL_LOG" | cut -d: -f1)
  grep -q '^sleep 2$' "$CALL_LOG" && (( exit_line < osd_line )) || fail "$label shows its OSD only after the exit request"
}

for action in reboot logout; do
  run_power_command "$action" || fail "$action service is scheduled"
  (( $(wc -l <"$call_log") == 1 )) || fail "$action preparation runs outside the launching terminal"
  [[ -s $CALL_LOG.worker ]] || fail "$action schedules its worker"
  grep -q -- '--property=RuntimeMaxSec=30s' "$CALL_LOG" || fail "$action bounds the worker lifetime"
  PATH=/stale/bin OMARCHY_PATH=/stale/checkout HYPRLAND_INSTANCE_SIGNATURE=stale /bin/bash "$CALL_LOG.worker" || fail "$action worker succeeds"
  [[ -f $CALL_LOG.environment ]] || fail "$action forwards the caller environment over stale manager values"
  [[ -f $CALL_LOG.hook_env ]] || fail "$action forwards the caller environment to pre-exit hooks"
  grep -q "^timeout 10s omarchy-hook pre-exit $action$" "$CALL_LOG" || fail "$action bounds pre-exit hooks with a deadline"
  grep -q "^omarchy-hook pre-exit $action$" "$CALL_LOG" || fail "$action executes pre-exit hooks"
  hook_line=$(grep -n -m1 "^omarchy-hook pre-exit $action$" "$CALL_LOG" | cut -d: -f1)
  close_line=$(grep -n -m1 '^omarchy-hyprland-window-close-all --wait$' "$CALL_LOG" | cut -d: -f1)
  (( hook_line < close_line )) || fail "$action runs pre-exit hooks before closing windows"
  grep -q '^timeout 2s omarchy-hyprland-window-close-all --wait$' "$CALL_LOG" || fail "$action waits for application exit with a deadline"
  assert_delayed_osd "$action"
  rm -f "$CALL_LOG.grace"
  BLOCK_WINDOW_CLOSE=true bash "$CALL_LOG.worker" || fail "$action proceeds after the close deadline"
  ! grep -q '^omarchy-notification-send ' "$CALL_LOG" || fail "$action does not report a close timeout as failure"
  : >"$call_log"
  rm -f "$CALL_LOG.grace"
  if FAIL_EXIT=true bash "$CALL_LOG.worker"; then
    fail "$action propagates a rejected exit request"
  fi
  grep -q "^omarchy-notification-send -u critical ${action^} failed " "$CALL_LOG" || fail "$action reports a rejected exit request"
  ! grep -q '^omarchy-osd ' "$CALL_LOG" || fail "$action shows no OSD when the exit is rejected quickly"
  grep -q '^omarchy-shell -q osd close$' "$CALL_LOG" || fail "$action closes its OSD when the exit is rejected"
  if [[ $action == "logout" ]]; then
    ! grep -q 'showShutdownCover\|hideShutdownCover' "$CALL_LOG" || fail "logout does not show or hide the shutdown cover"
  else
    grep -q '^omarchy-shell shell showShutdownCover$' "$CALL_LOG" || fail "$action shows the shutdown cover"
    ! grep -q '^omarchy-shell -q shell hideShutdownCover$' "$CALL_LOG" || fail "$action skips hiding the cover when the shell did not show one"
  fi
  pass "$action waits outside the launching terminal and delays its OSD"
done

OMARCHY_TINY=1 run_power_command logout || fail "Tiny logout service is scheduled"
grep -q -- '--setenv=OMARCHY_TINY' "$call_log" || fail "Tiny logout forwards OMARCHY_TINY to its worker"
: >"$call_log"
rm -f "$CALL_LOG.grace"
OMARCHY_TINY=0 bash "$CALL_LOG.worker" || fail "Tiny logout worker succeeds"
! grep -q 'omarchy-hook pre-exit' "$call_log" || fail "Tiny logout skips pre-exit hooks to stay within the sleep-lock budget"
OMARCHY_TINY=1 run_power_command reboot || fail "Tiny reboot service is scheduled"
: >"$call_log"
rm -f "$CALL_LOG.grace" "$CALL_LOG.hook_env"
OMARCHY_TINY=0 bash "$CALL_LOG.worker" || fail "Tiny reboot worker succeeds"
[[ -f $CALL_LOG.hook_env ]] || fail "Tiny reboot forwards caller environment to pre-exit hooks"
grep -q '^omarchy-hook pre-exit reboot$' "$call_log" || fail "Tiny reboot still runs pre-exit hooks"
pass "Tiny logout skips pre-exit hooks while Tiny reboot keeps them"

run_power_command shutdown || fail "shutdown service is scheduled"
grep -q '^systemd-run --user --collect --quiet --property=Type=exec --property=RuntimeMaxSec=30s .* shutdown --execute$' "$CALL_LOG" || fail "shutdown uses a bounded service outside the launching terminal"
# The worker must leave wildcard expansion to omarchy-state even in a directory with a matching file.
touch "$test_tmp/reboot-required"
(cd "$test_tmp" && PATH=/stale/bin OMARCHY_PATH=/stale/checkout HYPRLAND_INSTANCE_SIGNATURE=stale /bin/bash "$CALL_LOG.worker") || fail "protected shutdown succeeds"
[[ -f $CALL_LOG.environment ]] || fail "shutdown forwards the caller environment over stale manager values"
grep -q '^systemd-inhibit --what=sleep:idle:handle-lid-switch .* --mode=block .* --inhibited$' "$CALL_LOG" || fail "shutdown blocks sleep and lid handling"
inhibit_line=$(grep -n '^systemd-inhibit ' "$CALL_LOG" | cut -d: -f1)
osd_line=$(grep -n '^omarchy-osd ' "$CALL_LOG" | cut -d: -f1)
(( inhibit_line < osd_line )) || fail "inhibition precedes preparation"
grep -q '^omarchy-state clear re\*-required$' "$CALL_LOG" || fail "shutdown clears restart state"
grep -q '^timeout 2s omarchy-hyprland-window-close-all --wait$' "$CALL_LOG" || fail "shutdown waits for applications with a deadline"
assert_delayed_osd shutdown
grep -q '^systemctl poweroff --no-wall$' "$CALL_LOG" || fail "poweroff runs after the grace period while inhibited"
[[ ! -f $CALL_LOG.inhibited ]] || fail "accepted poweroff releases inhibition"
! grep -q '^omarchy-notification-send ' "$CALL_LOG" || fail "successful shutdown sends no failure notification"
pass "shutdown stays inhibited through preparation and the poweroff request"

: >"$call_log"
rm -f "$CALL_LOG.grace" "$CALL_LOG.poweroff"
# Dev link/unlink can leave the user manager pointing at a removed checkout.
OMARCHY_PATH="$test_tmp/removed-checkout" bash "$CALL_LOG.worker" || fail "shutdown uses its own script when the service environment is stale"
[[ -f $CALL_LOG.poweroff ]] || fail "shutdown reaches poweroff with a stale service environment"
[[ ! -f $CALL_LOG.inhibited ]] || fail "shutdown releases inhibition with a stale service environment"
! grep -q '^omarchy-notification-send ' "$CALL_LOG" || fail "stale service environment sends no failure notification"
pass "shutdown uses its own script when the service environment is stale"

: >"$call_log"
rm -f "$CALL_LOG.grace" "$CALL_LOG.poweroff"
BLOCK_WINDOW_CLOSE=true bash "$CALL_LOG.worker" || fail "shutdown proceeds while window closing is blocked"
[[ -f $CALL_LOG.poweroff ]] || fail "poweroff follows the window-close deadline"
! grep -q '^omarchy-notification-send ' "$CALL_LOG" || fail "shutdown does not report a close timeout as failure"
pass "blocked window closing cannot prevent poweroff"

: >"$call_log"
rm -f "$CALL_LOG.grace" "$CALL_LOG.poweroff" "$CALL_LOG.hook_env" "$CALL_LOG.hook_timeout"
BLOCK_PRE_EXIT=true bash "$CALL_LOG.worker" || fail "shutdown proceeds when a pre-exit hook hangs"
[[ -f $CALL_LOG.hook_env && -f $CALL_LOG.hook_timeout ]] || fail "hung pre-exit hook runs and hits its deadline"
[[ -f $CALL_LOG.poweroff ]] || fail "poweroff follows a timed-out pre-exit hook"
! grep -q '^omarchy-notification-send ' "$CALL_LOG" || fail "shutdown does not report a pre-exit hook timeout as failure"
: >"$call_log"
rm -f "$CALL_LOG.grace" "$CALL_LOG.poweroff" "$CALL_LOG.hook_env"
FAIL_PRE_EXIT=true bash "$CALL_LOG.worker" || fail "shutdown proceeds when a pre-exit hook fails"
grep -q '^omarchy-hook pre-exit shutdown$' "$CALL_LOG" || fail "failing pre-exit hook actually executes"
[[ -f $CALL_LOG.poweroff ]] || fail "poweroff follows a failed pre-exit hook"
! grep -q '^omarchy-notification-send ' "$CALL_LOG" || fail "shutdown does not report a pre-exit hook failure"
pass "hung or failing pre-exit hooks cannot prevent poweroff"

for action in reboot shutdown logout; do
  : >"$call_log"
  if FAIL_SYSTEMD_RUN=true "$ROOT/bin/omarchy-system" "$action"; then
    fail "$action aborts when scheduling fails"
  fi

  if (( $(wc -l <"$call_log") != 1 )); then
    fail "$action leaves state and windows alone when scheduling fails"
  fi
  pass "$action leaves state and windows alone when scheduling fails"
done

for failure in FAIL_INHIBIT FAIL_POWEROFF; do
  : >"$call_log"
  rm -f "$CALL_LOG.grace"
  env "$failure=true" bash "$CALL_LOG.worker"
  status=$?
  expected_status=1
  [[ $failure == "FAIL_INHIBIT" ]] && expected_status=17
  if (( status != expected_status )); then
    fail "$failure propagates to the service"
  fi
  grep -q '^omarchy-notification-send -u critical Shutdown failed Could not complete shutdown. Please try again.$' "$CALL_LOG" || fail "$failure notifies the user"
  [[ ! -f $CALL_LOG.inhibited ]] || fail "$failure releases inhibition"
  if [[ $failure == "FAIL_INHIBIT" ]]; then
    (( $(wc -l <"$call_log") == 2 )) || fail "inhibitor failure leaves applications alone"
  else
    grep -q '^systemctl poweroff --no-wall$' "$CALL_LOG" || fail "rejection test reaches poweroff"
  fi
  pass "$failure notifies the user and leaves no inhibitor behind"
done

: >"$call_log"
FAIL_INHIBIT=true FAIL_NOTIFICATION=true bash "$CALL_LOG.worker"
[[ $? == 17 ]] || fail "notification failure preserves the shutdown error"
pass "notification failure preserves the shutdown error"

for action in logout reboot shutdown; do
  for route in "$action" "system $action"; do
    : >"$call_log"
    read -ra args <<<"$route"
    "$ROOT/bin/omarchy" "${args[@]}" || fail "$route dispatches"
    grep -q "omarchy-system $action --execute$" "$call_log" || fail "$route forwards the action"
    : >"$call_log"
    "$ROOT/bin/omarchy" "${args[@]}" --help >/dev/null || fail "$route help succeeds"
    [[ ! -s $call_log ]] || fail "$route help never schedules a session exit"
  done
  pass "$action aliases and system routes forward the action safely"
done

for action in logout reboot shutdown; do
  : >"$call_log"
  "$ROOT/bin/omarchy-system" "$action" --help >/dev/null || fail "direct $action help succeeds"
  if "$ROOT/bin/omarchy-system" "$action" --typo >/dev/null 2>&1; then
    fail "direct $action rejects an unknown mode"
  fi
  if "$ROOT/bin/omarchy-system" "$action" --execute unexpected >/dev/null 2>&1; then
    fail "direct $action rejects extra arguments"
  fi
  [[ ! -s $call_log ]] || fail "direct $action help and invalid arguments never schedule an exit"
  pass "direct $action help and invalid arguments are safe"
done
"$ROOT/bin/omarchy" system lock --help | grep -q 'omarchy-system-lock' || fail "system lock remains routed to its own command"
pass "existing system subcommands keep their routes"

for action in suspend hibernate; do
  for route in "$action" "system $action"; do
    : >"$call_log"
    read -ra args <<<"$route"
    "$ROOT/bin/omarchy" "${args[@]}" || fail "$route dispatches"
    [[ $(<"$call_log") == "systemctl $action" ]] || fail "$route runs systemctl $action directly without closing windows" "$(<"$call_log")"
    : >"$call_log"
    "$ROOT/bin/omarchy" "${args[@]}" --help >/dev/null || fail "$route help succeeds"
    [[ ! -s $call_log ]] || fail "$route help never suspends or hibernates"
  done
  : >"$call_log"
  if "$ROOT/bin/omarchy-system" "$action" unexpected >/dev/null 2>&1; then
    fail "direct $action rejects extra arguments"
  fi
  [[ ! -s $call_log ]] || fail "invalid $action arguments never call systemctl"
  pass "$action runs systemctl directly and handles help and extra args safely"
done

cat >"$mock_bin/busctl" <<'SH'
#!/bin/bash

printf 'busctl %s\n' "$*" >>"$CALL_LOG"
printf 's "%s"\n' "${FIRMWARE_SETUP:-yes}"
SH
chmod +x "$mock_bin/busctl"
run_power_command firmware || fail "firmware reboot service is scheduled"
if FIRMWARE_SETUP=no bash "$CALL_LOG.worker"; then
  fail "firmware reboot fails without firmware setup support"
fi
! grep -q 'omarchy-hook pre-exit' "$CALL_LOG" || fail "unsupported firmware reboot never runs pre-exit hooks"
! grep -q 'omarchy-hyprland-window-close-all' "$CALL_LOG" || fail "unsupported firmware reboot leaves applications open"
! grep -q 'showShutdownCover' "$CALL_LOG" || fail "unsupported firmware reboot never shows the shutdown cover"
grep -q '^omarchy-notification-send -u critical Reboot to BIOS failed ' "$CALL_LOG" || fail "unsupported firmware reboot is reported"
: >"$call_log"
rm -f "$CALL_LOG.fade" "$CALL_LOG.grace" "$CALL_LOG.hook_env"
FIRMWARE_SETUP=yes SHUTDOWN_COVER_MS=400 bash "$CALL_LOG.worker" || fail "supported firmware reboot waits for the shutdown cover fade before rebooting"
[[ -f $CALL_LOG.hook_env ]] || fail "supported firmware reboot runs pre-exit hooks with caller environment"
grep -q '^omarchy-hook pre-exit firmware$' "$CALL_LOG" || fail "supported firmware reboot executes pre-exit hooks"
hook_line=$(grep -n -m1 '^omarchy-hook pre-exit firmware$' "$CALL_LOG" | cut -d: -f1)
cover_line=$(grep -n -m1 '^omarchy-shell shell showShutdownCover$' "$CALL_LOG" | cut -d: -f1)
(( hook_line < cover_line )) || fail "firmware reboot runs pre-exit hooks before showing the shutdown cover"
grep -q '^omarchy-shell shell showShutdownCover$' "$CALL_LOG" || fail "firmware reboot shows the shutdown cover"
! grep -q '^sleep 2$' "$CALL_LOG" && ! grep -q '^omarchy-osd ' "$CALL_LOG" || fail "firmware reboot skips the delayed OSD when the shutdown cover is shown"
grep -q '^systemctl reboot --firmware-setup --no-wall$' "$CALL_LOG" || fail "firmware reboot asks for the firmware setup"
: >"$call_log"
rm -f "$CALL_LOG.fade" "$CALL_LOG.grace"
if FIRMWARE_SETUP=yes SHUTDOWN_COVER_MS=400 FAIL_EXIT=true bash "$CALL_LOG.worker"; then
  fail "rejected firmware reboot with cover propagates failure"
fi
grep -q '^omarchy-shell -q shell hideShutdownCover$' "$CALL_LOG" || fail "rejected exit hides the shutdown cover when shown"
pass "firmware reboot checks support before closing applications"

require_command script
for action in reboot shutdown; do
  run_power_command "$action" || fail "$action schedules worker for sudo fallback"
  : >"$call_log"
  rm -f "$CALL_LOG.grace" "$CALL_LOG.poweroff"
  if ! FAIL_EXIT=true ALLOW_SUDO_FALLBACK=true bash "$CALL_LOG.worker" </dev/null; then
    fail "$action falls back to sudo -n when systemctl is denied without a local seat"
  fi
  expected_cmd="systemctl reboot --no-wall"
  [[ $action == "shutdown" ]] && expected_cmd="systemctl poweroff --no-wall"
  grep -qx "sudo -n $expected_cmd" "$CALL_LOG" || fail "$action retries via sudo -n $expected_cmd" "$(<"$CALL_LOG")"
  ! grep -q '^omarchy-notification-send ' "$CALL_LOG" || fail "$action sudo fallback sends no failure notification"
  pass "$action falls back to sudo -n when polkit denies unprivileged systemctl"

  # Outside Hyprland (SSH / headless shell), stay attached instead of detaching
  # via systemd-run so non-interactive sessions use sudo -n and TTY sessions can
  # prompt for a password via sudo.
  : >"$call_log"
  if HYPRLAND_INSTANCE_SIGNATURE="" FAIL_EXIT=true ALLOW_SUDO_FALLBACK=false "$ROOT/bin/omarchy-system" "$action" </dev/null; then
    fail "headless $action fails when both systemctl and sudo fail"
  fi
  ! grep -q '^omarchy-state clear ' "$call_log" || fail "failed headless $action keeps reboot-required state intact"

  : >"$call_log"
  if ! HYPRLAND_INSTANCE_SIGNATURE="" FAIL_EXIT=true ALLOW_SUDO_FALLBACK=true "$ROOT/bin/omarchy-system" "$action" </dev/null; then
    fail "headless $action falls back to sudo -n without detaching"
  fi
  ! grep -q '^systemd-run ' "$CALL_LOG" || fail "headless $action runs directly without systemd-run"
  grep -qx "sudo -n $expected_cmd" "$CALL_LOG" || fail "headless non-TTY $action retries via sudo -n" "$(<"$CALL_LOG")"
  grep -qx 'omarchy-state clear re\*-required' "$CALL_LOG" || fail "successful headless $action clears reboot-required state"

  : >"$call_log"
  if ! HYPRLAND_INSTANCE_SIGNATURE="" FAIL_EXIT=true ALLOW_SUDO_FALLBACK=true EXPECT_INTERACTIVE_SUDO=true \
    script -qec "$ROOT/bin/omarchy-system $action" /dev/null >/dev/null; then
    fail "interactive SSH $action falls back to interactive sudo"
  fi
  ! grep -q '^systemd-run ' "$CALL_LOG" || fail "interactive SSH $action runs directly without systemd-run"
  grep -qx "sudo $expected_cmd" "$CALL_LOG" || fail "interactive SSH $action retries via interactive sudo" "$(<"$CALL_LOG")"
  pass "outside Hyprland, $action runs directly and uses interactive sudo on a TTY"
done

HYPRLAND_INSTANCE_SIGNATURE="" MANAGER_SIGNATURE=test-session run_power_command shutdown </dev/null || fail "SSH finds the active desktop"
[[ -f $CALL_LOG.environment ]] || fail "SSH shutdown forwards the desktop signature"
grep -qx 'timeout 2s omarchy-hyprland-window-close-all --wait' "$CALL_LOG" || fail "SSH shutdown waits for desktop applications"
grep -q '^systemd-inhibit ' "$CALL_LOG" || fail "SSH shutdown protects the desktop against lid closure"
pass "SSH shutdown prepares an active desktop before poweroff"

if HYPRLAND_INSTANCE_SIGNATURE="" MANAGER_SIGNATURE=test-session FAIL_EXIT=true run_power_command reboot </dev/null; then
  fail "SSH reports a rejected desktop reboot"
fi
! grep -q '^omarchy-state clear ' "$CALL_LOG" || fail "rejected desktop reboot keeps the reminder"
: >"$call_log"
HYPRLAND_INSTANCE_SIGNATURE="" MANAGER_SIGNATURE=test-session FAIL_EXIT=true ALLOW_SUDO_FALLBACK=true EXPECT_INTERACTIVE_SUDO=true \
  script -qec "$ROOT/bin/omarchy-system reboot" /dev/null >/dev/null || fail "SSH desktop reboot can prompt for sudo"
grep -q '^systemd-run .* --pty ' "$CALL_LOG" || fail "SSH forwards the terminal to the desktop worker"
grep -qx 'sudo systemctl reboot --no-wall' "$CALL_LOG" || fail "SSH desktop reboot uses interactive sudo"
pass "SSH waits for desktop power actions and can answer sudo"

run_power_command shutdown || fail "Cloud shutdown schedules its worker"
touch "$test_tmp/omarchy-cloud-headless"
XDG_RUNTIME_DIR="$test_tmp" FAIL_INHIBIT=true FAIL_EXIT=true ALLOW_SUDO_FALLBACK=true bash "$CALL_LOG.worker" </dev/null ||
  fail "headless Cloud shutdown reaches poweroff without a local seat"
grep -qx 'sudo -n systemctl poweroff --no-wall' "$CALL_LOG" || fail "Cloud shutdown retries poweroff through sudo"
pass "headless Cloud shutdown reaches sudo even when logind denies lid inhibition"

XDG_RUNTIME_DIR="$test_tmp" HYPRLAND_INSTANCE_SIGNATURE="" MANAGER_SIGNATURE=test-session FAIL_EXIT=true ALLOW_SUDO_FALLBACK=true \
  run_power_command shutdown </dev/null || fail "SSH into Cloud keeps the caller attached"
[[ ! -e $CALL_LOG.worker ]] || fail "SSH into Cloud must not detach into the headless compositor"
grep -qx 'sudo -n systemctl poweroff --no-wall' "$CALL_LOG" || fail "SSH into Cloud retries poweroff directly"
pass "SSH into Cloud stays attached even with a running headless compositor"
