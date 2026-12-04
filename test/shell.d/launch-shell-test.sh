#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
launch_pid=""
wait_pids="$test_tmp/wait.pids"
send_pids="$test_tmp/send.pids"

# A supervisor that fails to stop would hang the run instead of failing it.
cleanup() {
  if [[ -n $launch_pid ]]; then
    pkill -TERM -P "$launch_pid" 2>/dev/null || true
    kill -KILL "$launch_pid" 2>/dev/null || true
    wait "$launch_pid" 2>/dev/null || true
  fi
  local pid_file pid
  for pid_file in "$wait_pids" "$send_pids"; do
    if [[ -f $pid_file ]]; then
      while IFS= read -r pid; do
        [[ $pid =~ ^[0-9]+$ ]] && kill -TERM "$pid" 2>/dev/null || true
      done <"$pid_file"
    fi
  done
  rm -rf "$test_tmp"
}
trap cleanup EXIT

fake_bin="$test_tmp/bin"
shell_root="$test_tmp/root"
launch_home="$test_tmp/home"
launch_runtime="$test_tmp/runtime"
startup_wallpaper="$test_tmp/Selected wallpaper.webp"
mkdir -p "$fake_bin" "$shell_root/shell" "$launch_home/.local/state/omarchy/current" "$launch_runtime"
touch "$startup_wallpaper"
ln -s "$startup_wallpaper" "$launch_home/.local/state/omarchy/current/background"

# Run a scratch copy of the supervisor with its 1s relaunch backoff and
# 0.5s compositor probe shortened; the scenarios only need the waiting
# to happen, not its real duration. The backoff stays well above the
# 0.05s launch poll below so the signal case lands inside it.
launch_shell_bin="$test_tmp/omarchy-launch-shell"
provision_run="$test_tmp/provision-run"
sed -e 's/^  sleep 1$/  sleep 0.3/' -e 's/sleep 0.5$/sleep 0.05/' -e "s|/run/omarchy-provision-owner|$provision_run|" \
  "$ROOT/bin/omarchy-launch-shell" >"$launch_shell_bin"
chmod +x "$launch_shell_bin"

# Each launch consumes the next status from OMARCHY_TEST_QS_STATUSES; "run"
# stands in for a healthy shell that keeps going until stopped.
cat >"$fake_bin/quickshell" <<'SH'
#!/bin/bash

# The startup cover the launcher starts beside the shell, which it doesn't
# supervise.
if [[ $* == *"/startup-cover.qml" ]]; then
  printf '%s\n' "$*" >>"${OMARCHY_TEST_COVER_LOG:-/dev/null}"
  printf 'image=%s\n' "${OMARCHY_STARTUP_COVER_IMAGE-unset}" >>"${OMARCHY_TEST_COVER_ENV_LOG:-/dev/null}"
  exit 0
fi

printf '%s\n' "$*" >>"$OMARCHY_TEST_QS_LOG"
printf 'watcher=%s popup=%s crash-handler-off=%s background=%s\n' \
  "${QS_DISABLE_FILE_WATCHER:-unset}" "${QS_NO_RELOAD_POPUP:-unset}" \
  "${QS_DISABLE_CRASH_HANDLER:-unset}" "${OMARCHY_STARTUP_BACKGROUND:-unset}" >>"$OMARCHY_TEST_QS_ENV_LOG"
printf '%s\n' "${OMARCHY_SHELL_SAFE_MODE-unset}" >>"${OMARCHY_TEST_QS_SAFE_MODE_LOG:-/dev/null}"
[[ -z ${OMARCHY_STARTUP_COVER_IMAGE+set} ]] || printf 'image=%s\n' "$OMARCHY_STARTUP_COVER_IMAGE" >>"$OMARCHY_TEST_QS_ENV_LOG"

launches=$(wc -l <"$OMARCHY_TEST_QS_LOG")
status=$(awk -v n="$launches" 'NR == n { print; found = 1 } END { if (!found) print "0" }' <<<"$OMARCHY_TEST_QS_STATUSES")

if [[ $status == "run" ]]; then
  trap 'touch "$OMARCHY_TEST_QS_TERMINATED"; exit 143' TERM
  while true; do sleep 0.05; done
fi

exit "${status:-0}"
SH

cat >"$fake_bin/systemd-cat" <<'SH'
#!/bin/bash

while (( $# > 0 )); do
  [[ $1 == "--" ]] && { shift; break; }
  shift
done
exec "$@"
SH

cat >"$fake_bin/hyprctl" <<'SH'
#!/bin/bash

[[ ${OMARCHY_TEST_COMPOSITOR_GONE:-0} == 1 ]] && exit 4

# Refuse the first OMARCHY_TEST_HYPRCTL_MISSES queries, then answer.
if (( ${OMARCHY_TEST_HYPRCTL_MISSES:-0} > 0 )); then
  misses=$(cat "$OMARCHY_TEST_HYPRCTL_MISS_COUNT" 2>/dev/null || printf '0')
  if (( misses < OMARCHY_TEST_HYPRCTL_MISSES )); then
    printf '%s\n' "$(( misses + 1 ))" >"$OMARCHY_TEST_HYPRCTL_MISS_COUNT"
    exit 4
  fi
fi

printf '[]\n'
SH

cat >"$fake_bin/logger" <<'SH'
#!/bin/bash

shift 2
printf '%s\n' "$*" >>"$OMARCHY_TEST_LOGGER_LOG"
if [[ ${OMARCHY_TEST_TERM_ON_FALLBACK:-0} == "1" && $* == *"safe mode"* ]]; then
  kill -TERM "$PPID"
fi
SH

cat >"$fake_bin/omarchy-notification-wait" <<'SH'
#!/bin/bash

printf '%s\n' "$*" >>"${OMARCHY_TEST_WAIT_LOG:-/dev/null}"
[[ -n ${OMARCHY_TEST_ANNOUNCE_ORDER_LOG:-} ]] && printf 'wait\n' >>"$OMARCHY_TEST_ANNOUNCE_ORDER_LOG"
[[ -n ${OMARCHY_TEST_WAIT_PIDS:-} ]] && printf '%s\n' "$$" >>"$OMARCHY_TEST_WAIT_PIDS"

if [[ -n ${OMARCHY_TEST_WAIT_GATE:-} ]]; then
  deadline=$((SECONDS + 10))
  while (( SECONDS < deadline )) && [[ ! -e $OMARCHY_TEST_WAIT_GATE ]]; do
    sleep 0.05
  done
fi

exit "${OMARCHY_TEST_WAIT_STATUS:-0}"
SH

cat >"$fake_bin/omarchy-notification-send" <<'SH'
#!/bin/bash

if [[ -n ${OMARCHY_TEST_SEND_GATE:-} ]]; then
  [[ -n ${OMARCHY_TEST_SEND_PIDS:-} ]] && printf '%s\n' "$$" >>"$OMARCHY_TEST_SEND_PIDS"
  deadline=$((SECONDS + 10))
  while (( SECONDS < deadline )) && [[ ! -e $OMARCHY_TEST_SEND_GATE ]]; do
    sleep 0.05
  done
fi

printf '%s\n' "$*" >>"${OMARCHY_TEST_SEND_LOG:-/dev/null}"
[[ -n ${OMARCHY_TEST_ANNOUNCE_ORDER_LOG:-} ]] && printf 'send\n' >>"$OMARCHY_TEST_ANNOUNCE_ORDER_LOG"
exit "${OMARCHY_TEST_SEND_STATUS:-0}"
SH

cat >"$fake_bin/omarchy-i18n" <<'SH'
#!/bin/bash

printf 'i18n:%s' "$1"
SH

chmod +x "$fake_bin/quickshell" "$fake_bin/systemd-cat" "$fake_bin/hyprctl" "$fake_bin/logger" \
  "$fake_bin/omarchy-notification-wait" "$fake_bin/omarchy-notification-send" "$fake_bin/omarchy-i18n"

qs_log="$test_tmp/quickshell.log"
qs_env_log="$test_tmp/quickshell-env.log"
qs_safe_mode_log="$test_tmp/quickshell-safe-mode.log"
logger_log="$test_tmp/logger.log"
wait_log="$test_tmp/wait.log"
send_log="$test_tmp/send.log"
announce_order_log="$test_tmp/announce-order.log"
qs_terminated="$test_tmp/quickshell-terminated"
hyprctl_misses="$test_tmp/hyprctl-misses"
cover_log="$test_tmp/cover.log"
cover_env_log="$test_tmp/cover-env.log"

launch_shell() {
  local statuses="$1"
  local compositor_gone="${2:-0}"
  local misses="${3:-0}"
  shift $(( $# < 3 ? $# : 3 ))

  : >"$qs_log"
  : >"$qs_env_log"
  : >"$qs_safe_mode_log"
  : >"$logger_log"
  : >"$wait_log"
  : >"$send_log"
  : >"$announce_order_log"
  : >"$cover_log"
  : >"$cover_env_log"

  env -u OMARCHY_SHELL_SAFE_MODE \
    PATH="$fake_bin:$PATH" \
    HOME="$launch_home" \
    XDG_RUNTIME_DIR="$launch_runtime" \
    OMARCHY_PATH="$shell_root" \
    OMARCHY_SESSION_ID=test-session \
    OMARCHY_TEST_COVER_LOG="$cover_log" \
    OMARCHY_TEST_COVER_ENV_LOG="$cover_env_log" \
    OMARCHY_TEST_QS_LOG="$qs_log" \
    OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
    OMARCHY_TEST_QS_SAFE_MODE_LOG="$qs_safe_mode_log" \
    OMARCHY_TEST_QS_STATUSES="$statuses" \
    OMARCHY_TEST_COMPOSITOR_GONE="$compositor_gone" \
    OMARCHY_TEST_LOGGER_LOG="$logger_log" \
    OMARCHY_TEST_WAIT_LOG="$wait_log" \
    OMARCHY_TEST_SEND_LOG="$send_log" \
    OMARCHY_TEST_ANNOUNCE_ORDER_LOG="$announce_order_log" \
    OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
    OMARCHY_TEST_HYPRCTL_MISSES="$misses" \
    OMARCHY_TEST_HYPRCTL_MISS_COUNT="$hyprctl_misses" \
    timeout 30 "$launch_shell_bin" "$@"
}

launches() {
  wc -l <"$qs_log" | tr -d ' '
}

safe_mode_values() {
  tr '\n' ' ' <"$qs_safe_mode_log" | sed 's/ $//'
}

wait_for_nonempty() {
  local file="$1"
  local timeout_ms="${2:-5000}"
  local deadline=$(( ${EPOCHREALTIME//[!0-9]/} + timeout_ms * 1000 ))

  while (( ${EPOCHREALTIME//[!0-9]/} < deadline )); do
    [[ -s $file ]] && return 0
    sleep 0.05
  done

  [[ -s $file ]]
}

wait_for_launches() {
  local expected="$1"
  local timeout_ms="${2:-5000}"
  local deadline=$(( ${EPOCHREALTIME//[!0-9]/} + timeout_ms * 1000 ))

  while (( ${EPOCHREALTIME//[!0-9]/} < deadline )); do
    (( $(launches) == expected )) && return 0
    sleep 0.05
  done

  (( $(launches) == expected ))
}

wait_for_pid_exit() {
  local pid="$1"
  local timeout_ms="${2:-2000}"
  local deadline=$(( ${EPOCHREALTIME//[!0-9]/} + timeout_ms * 1000 ))

  while (( ${EPOCHREALTIME//[!0-9]/} < deadline )); do
    kill -0 "$pid" 2>/dev/null || return 0
    sleep 0.05
  done

  ! kill -0 "$pid" 2>/dev/null
}

start_launcher_bg() {
  local statuses="$1"
  shift

  rm -f "$qs_terminated"
  : >"$qs_log"
  : >"$qs_env_log"
  : >"$qs_safe_mode_log"
  : >"$logger_log"
  : >"$wait_log"
  : >"$send_log"
  : >"$announce_order_log"

  env -u OMARCHY_SHELL_SAFE_MODE \
    PATH="$fake_bin:$PATH" \
    HOME="$launch_home" \
    XDG_RUNTIME_DIR="$launch_runtime" \
    OMARCHY_PATH="$shell_root" \
    OMARCHY_SESSION_ID=test-session \
    OMARCHY_TEST_COVER_LOG="$cover_log" \
    OMARCHY_TEST_COVER_ENV_LOG="$cover_env_log" \
    OMARCHY_TEST_QS_LOG="$qs_log" \
    OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
    OMARCHY_TEST_QS_SAFE_MODE_LOG="$qs_safe_mode_log" \
    OMARCHY_TEST_QS_STATUSES="$statuses" \
    OMARCHY_TEST_COMPOSITOR_GONE=0 \
    OMARCHY_TEST_LOGGER_LOG="$logger_log" \
    OMARCHY_TEST_WAIT_LOG="$wait_log" \
    OMARCHY_TEST_SEND_LOG="$send_log" \
    OMARCHY_TEST_ANNOUNCE_ORDER_LOG="$announce_order_log" \
    OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
    "$@" \
    "$launch_shell_bin" &
  launch_pid=$!
}

stop_launcher_term() {
  local label="$1"

  kill -0 "$launch_pid" 2>/dev/null || fail "$label: supervisor stayed alive until TERM"
  kill -TERM "$launch_pid"
  wait_for_pid_exit "$launch_pid" 5000 || fail "$label: supervisor exited on TERM"
  wait "$launch_pid" || fail "$label: supervisor exited 0 on TERM"
  launch_pid=""
}

install_plugin_fixture() {
  mkdir -p "$launch_home/.config/omarchy/plugins/crashy"
  printf '{}\n' >"$launch_home/.config/omarchy/plugins/crashy/manifest.json"
}

remove_plugin_fixture() {
  rm -rf "$launch_home/.config/omarchy/plugins"
}

launch_shell '0' || fail "a clean launch succeeds"
[[ $(launches) == 1 ]] || fail "a shell that exits cleanly is not relaunched" "$(<"$qs_log")"
grep -F -- "-n -p $shell_root/shell" "$qs_log" >/dev/null || fail "the shell launches from OMARCHY_PATH"
pass "a shell that exits cleanly is left alone"

# A misspelled variable would leave Quickshell hot-reloading the tree pacman
# rewrites underneath it, which is what crashes the restart that follows.
[[ $(<"$qs_env_log") == "watcher=1 popup=1 crash-handler-off=1 "* ]] ||
  fail "the shell launches with Quickshell's own reloading and crash handler off" "$(<"$qs_env_log")"
pass "the shell launches with Quickshell's config watcher, reload popup and crash handler off"
[[ $(<"$qs_env_log") == *"background=$startup_wallpaper" ]] || fail "the shell receives the resolved wallpaper path before startup" "$(<"$qs_env_log")"
pass "the selected wallpaper can decode as soon as Quickshell starts"

# The startup cover goes in the background, so it gets a moment to show up.
cover_started() {
  for _ in {1..10}; do
    [[ -s $cover_log ]] && return 0
    sleep 0.05
  done
  return 1
}

# A session's first shell starts with the startup cover. Its intro then marks
# the session as started, and a shell started again in it has no startup to
# cover.
cover_started && grep -Fx -- "-n -p $shell_root/shell/startup-cover.qml" "$cover_log" >/dev/null ||
  fail "a session's first shell starts with the startup cover" "$(<"$cover_log")"
session_marker="$launch_home/.local/state/omarchy/background-intro.session-id"
echo test-session >"$session_marker"
launch_shell '0' || fail "a restarted shell launches"
cover_started && fail "a restarted shell starts no startup cover" "$(<"$cover_log")"
rm "$session_marker"
pass "only a session's first shell starts with the startup cover"

# A login with nothing from setup gets the ordinary cover.
launch_shell '0' || fail "a first shell launches"
cover_started && grep -Fx 'image=' "$cover_env_log" >/dev/null ||
  fail "an ordinary login's cover is shown no picture from setup" "$(<"$cover_env_log")"
pass "an ordinary login's cover draws the boot logo"

# The first login after first-boot setup covers it with the picture setup left,
# once: the next login, and a shell started again, get the ordinary cover.
setup_cover="$launch_home/.local/state/omarchy/setup-cover.png"
taken="$launch_runtime/omarchy-setup-cover.png"
# Left from a boot whose first login never got this far, it is no longer what
# was on screen: taken, and not shown.
echo picture >"$setup_cover"
launch_shell '0' || fail "a first shell launches"
cover_started && grep -Fx 'image=' "$cover_env_log" >/dev/null && [[ ! -e $setup_cover ]] ||
  fail "a picture from an earlier boot is taken and not shown" "$(<"$cover_env_log")"
mkdir -p "$provision_run"
echo picture >"$setup_cover"
launch_shell '0' || fail "the first shell after setup launches"
cover_started && grep -Fx "image=$taken" "$cover_env_log" >/dev/null && [[ $(<"$taken") == "picture" ]] ||
  fail "the first cover after setup shows the picture setup left" "$(<"$cover_env_log")"
[[ ! -e $setup_cover ]] || fail "the picture is taken by the first login"
grep -F "image=" "$qs_env_log" >/dev/null && fail "the shell itself is not shown the picture"
launch_shell '0' || fail "the next first shell launches"
cover_started && grep -Fx 'image=' "$cover_env_log" >/dev/null ||
  fail "the next login's cover is the ordinary one" "$(<"$cover_env_log")"
echo picture >"$setup_cover"
echo test-session >"$session_marker"
launch_shell '0' || fail "a restarted shell launches"
[[ ! -e $setup_cover ]] || fail "a restarted shell takes the picture too, so no later login shows it"
rm "$session_marker"
pass "only the first login after setup covers it with setup's picture"

# Qt leaves through _exit(), so no signal is raised at all.
launch_shell $'255\n0' || fail "a shell that died on a Wayland error is relaunched"
[[ $(launches) == 2 ]] || fail "the dead shell is relaunched exactly once" "$(<"$qs_log")"
grep -F 'exited with status 255' "$logger_log" >/dev/null || fail "the relaunch is recorded in the journal"
pass "a shell that dies without a signal is relaunched"

launch_shell $'255\n255\n255\n255\n255\n255\n255\n255' && fail "a shell that keeps dying is given up on"
[[ $(launches) == 6 ]] || fail "relaunches stop after the attempt budget" "$(<"$qs_log")"
grep -F 'Giving up' "$logger_log" >/dev/null || fail "giving up is recorded in the journal"
pass "a shell that keeps dying is not relaunched forever"

# The compositor takes the shell with it, and the session is already going.
launch_shell $'255\n0' 1 || fail "a shell outliving the compositor exits cleanly"
[[ $(launches) == 1 ]] || fail "the shell is not relaunched into a dead session" "$(<"$qs_log")"
pass "the shell is not relaunched once the compositor is gone"

# A compositor mid-modeset can miss a query without being gone.
rm -f "$hyprctl_misses"
launch_shell $'255\n0' 0 2 || fail "a shell survives a compositor that misses a query"
[[ $(launches) == 2 ]] || fail "a missed compositor query does not end supervision" "$(<"$qs_log")"
pass "a compositor too busy to answer is not mistaken for one that is gone"

# A signal mid-backoff only reaches the trap once the sleep is over.
: >"$qs_log"
: >"$qs_env_log"
: >"$qs_safe_mode_log"
: >"$logger_log"

env -u OMARCHY_SHELL_SAFE_MODE \
  PATH="$fake_bin:$PATH" \
  HOME="$launch_home" \
  XDG_RUNTIME_DIR="$launch_runtime" \
  OMARCHY_PATH="$shell_root" \
  OMARCHY_SESSION_ID=test-session \
  OMARCHY_TEST_QS_LOG="$qs_log" \
  OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
  OMARCHY_TEST_QS_SAFE_MODE_LOG="$qs_safe_mode_log" \
  OMARCHY_TEST_QS_STATUSES=$'255\n0' \
  OMARCHY_TEST_COMPOSITOR_GONE=0 \
  OMARCHY_TEST_LOGGER_LOG="$logger_log" \
  OMARCHY_TEST_WAIT_LOG="$wait_log" \
  OMARCHY_TEST_SEND_LOG="$send_log" \
  OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
  "$launch_shell_bin" &
launch_pid=$!

for (( waited = 0; waited < 100; waited++ )); do
  [[ $(launches) == 1 ]] && break
  sleep 0.05
done
[[ $(launches) == 1 ]] || fail "the supervised shell launched before the signal" "$(<"$qs_log")"

kill -TERM "$launch_pid"
wait "$launch_pid" || fail "a signalled supervisor exits cleanly"
launch_pid=""
[[ $(launches) == 1 ]] || fail "the shell is not relaunched after the session asked to stop" "$(<"$qs_log")"
pass "a signal during backoff stops the supervisor before it relaunches"

# Stopping the launcher used to stop the shell, back when it exec'd Quickshell.
: >"$qs_log"
: >"$qs_env_log"
: >"$qs_safe_mode_log"
: >"$logger_log"
rm -f "$qs_terminated"

env -u OMARCHY_SHELL_SAFE_MODE \
  PATH="$fake_bin:$PATH" \
  HOME="$launch_home" \
  XDG_RUNTIME_DIR="$launch_runtime" \
  OMARCHY_PATH="$shell_root" \
  OMARCHY_SESSION_ID=test-session \
  OMARCHY_TEST_QS_LOG="$qs_log" \
  OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
  OMARCHY_TEST_QS_SAFE_MODE_LOG="$qs_safe_mode_log" \
  OMARCHY_TEST_QS_STATUSES='run' \
  OMARCHY_TEST_COMPOSITOR_GONE=0 \
  OMARCHY_TEST_LOGGER_LOG="$logger_log" \
  OMARCHY_TEST_WAIT_LOG="$wait_log" \
  OMARCHY_TEST_SEND_LOG="$send_log" \
  OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
  "$launch_shell_bin" &
launch_pid=$!

for (( waited = 0; waited < 100; waited++ )); do
  [[ $(launches) == 1 ]] && break
  sleep 0.05
done
[[ $(launches) == 1 ]] || fail "the healthy shell launched before the signal" "$(<"$qs_log")"

kill -TERM "$launch_pid"
for (( waited = 0; waited < 100; waited++ )); do
  kill -0 "$launch_pid" 2>/dev/null || break
  sleep 0.05
done
kill -0 "$launch_pid" 2>/dev/null && fail "a signalled supervisor stops instead of waiting on a live shell"
wait "$launch_pid" 2>/dev/null || true
launch_pid=""

[[ -f $qs_terminated ]] || fail "the running shell is signalled when the supervisor is"
[[ $(launches) == 1 ]] || fail "the signalled shell is not relaunched" "$(<"$qs_log")"
pass "stopping the supervisor stops the shell it is watching"

# Two crashes are below the threshold even when plugins are installed.
install_plugin_fixture
launch_shell $'255\n255\n0' || fail "two crashes recover without safe mode"
[[ $(launches) == 3 ]] || fail "two crashes take three launches" "$(<"$qs_log")"
[[ $(safe_mode_values) == "0 0 0" ]] || fail "two crashes stay out of safe mode" "$(safe_mode_values)"
wait_for_nonempty "$send_log" 500 && fail "two crashes send no safe mode announcement" "$(<"$send_log")"
pass "two crashes with third-party plugins installed stay out of safe mode"

# Safe mode: three crashes with a third-party plugin installed switch to safe
# mode and announce it once.
start_launcher_bg $'255\n255\n255\nrun'
wait_for_launches 4 5000 || fail "safe mode triggers on the fourth launch after three crashes" "$(<"$qs_log")"
[[ $(launches) == 4 ]] || fail "safe mode triggers on the fourth launch after three crashes" "$(<"$qs_log")"
[[ $(safe_mode_values) == "0 0 0 1" ]] || fail "safe mode turns on only for the fourth launch" "$(safe_mode_values)"
grep -F 'safe mode' "$logger_log" >/dev/null || fail "entering safe mode is recorded in the journal" "$(<"$logger_log")"
pass "a crash loop with third-party plugins installed falls back to safe mode"

wait_for_nonempty "$send_log" 5000 || fail "safe mode sends a notification" "$(<"$wait_log")"
[[ $(wc -l <"$send_log" | tr -d ' ') == 1 ]] || fail "safe mode sends exactly one notification" "$(<"$send_log")"
send_line=$(<"$send_log")
[[ $send_line == *"--sticky"* ]] || fail "safe mode notification is sticky" "$send_line"
[[ $send_line == *"--transient"* ]] || fail "safe mode notification is transient" "$send_line"
[[ $send_line == *"i18n:safeMode.title"* ]] || fail "safe mode notification uses translated title" "$send_line"
[[ $send_line == *"i18n:safeMode.body"* ]] || fail "safe mode notification uses translated body" "$send_line"
[[ $send_line == *"--action i18n:safeMode.disablePlugin omarchy-menu-plugin disable"* ]] || fail "safe mode notification offers disabling a plugin" "$send_line"
[[ $send_line == *"--action i18n:safeMode.removePlugin omarchy-menu-plugin remove"* ]] || fail "safe mode notification offers removing a plugin" "$send_line"
[[ $send_line != *"Shell started in safe mode"* ]] || fail "safe mode notification does not embed English title" "$send_line"
[[ $send_line != *"Third-party plugins are off"* ]] || fail "safe mode notification does not embed English body" "$send_line"
[[ $send_line != *"Disable a plugin"* ]] || fail "safe mode notification does not embed English disable label" "$send_line"
[[ $send_line != *"Remove a plugin"* ]] || fail "safe mode notification does not embed English remove label" "$send_line"
[[ -s $wait_log ]] || fail "safe mode waits for the notification server"
[[ $(tr '\n' ' ' <"$announce_order_log" | sed 's/ $//') == "wait send" ]] ||
  fail "safe mode waits for notifications before sending" "$(<"$announce_order_log")"
stop_launcher_term "safe mode announcement"
pass "safe mode is announced once"

# A shell that keeps crashing even in safe mode exhausts the safe-mode budget.
launch_shell $'255\n255\n255\n255\n255\n255\n255\n255\n255\n255\n255\n255' && fail "a shell that keeps dying in safe mode must exit non-zero"
[[ $(launches) == 9 ]] || fail "safe mode gets its own five-relaunch budget" "$(<"$qs_log")"
[[ $(safe_mode_values) == "0 0 0 1 1 1 1 1 1" ]] || fail "launches 4 through 9 run in safe mode" "$(safe_mode_values)"
grep -F 'Giving up' "$logger_log" >/dev/null || fail "giving up in safe mode is recorded in the journal" "$(<"$logger_log")"
wait_for_nonempty "$send_log" 2000 || true
(( $(wc -l <"$send_log") <= 1 )) || fail "safe mode is announced at most once even if it keeps dying" "$(<"$send_log")"
pass "a shell that keeps dying in safe mode is given up on"
remove_plugin_fixture

# Without a valid third-party manifest, safe mode never engages.
assert_no_safe_mode_fallback() {
  local label="$1"
  launch_shell $'255\n255\n255\n255\n255\n255\n255\n255' && fail "$label: keeps dying must exit non-zero"
  [[ $(launches) == 6 ]] || fail "$label: stops after 6 launches" "$(<"$qs_log")"
  [[ $(safe_mode_values) == "0 0 0 0 0 0" ]] || fail "$label: every launch stays out of safe mode" "$(safe_mode_values)"
  [[ ! -s $send_log ]] || fail "$label: sends no safe mode notification" "$(<"$send_log")"
  ! grep -F 'safe mode' "$logger_log" >/dev/null || fail "$label: logs no safe mode transition" "$(<"$logger_log")"
}

remove_plugin_fixture
assert_no_safe_mode_fallback "no plugin dir"

mkdir -p "$launch_home/.config/omarchy/plugins/.staging"
printf '{}\n' >"$launch_home/.config/omarchy/plugins/.staging/manifest.json"
assert_no_safe_mode_fallback "hidden plugin dir"

remove_plugin_fixture
mkdir -p "$launch_home/.config/omarchy/plugins/broken/manifest.json"
assert_no_safe_mode_fallback "directory manifest.json"
remove_plugin_fixture
pass "a crash loop without third-party plugins never enters safe mode"

# Explicit --safe-mode or OMARCHY_SHELL_SAFE_MODE=1 starts in safe mode without
# announcing; any other inherited value stays at 0.
remove_plugin_fixture
launch_shell '0' 0 0 --safe-mode || fail "--safe-mode launch succeeds"
[[ $(launches) == 1 ]] || fail "--safe-mode launches once" "$(<"$qs_log")"
[[ $(safe_mode_values) == "1" ]] || fail "--safe-mode passes OMARCHY_SHELL_SAFE_MODE=1" "$(safe_mode_values)"
wait_for_nonempty "$send_log" 500 && fail "--safe-mode must not send an announcement" "$(<"$send_log")"

run_with_inherited_safe_mode() {
  local inherited="$1"
  : >"$qs_log"
  : >"$qs_env_log"
  : >"$qs_safe_mode_log"
  : >"$logger_log"
  : >"$wait_log"
  : >"$send_log"
  : >"$announce_order_log"

  OMARCHY_SHELL_SAFE_MODE="$inherited" \
    PATH="$fake_bin:$PATH" \
    HOME="$launch_home" \
    XDG_RUNTIME_DIR="$launch_runtime" \
    OMARCHY_PATH="$shell_root" \
    OMARCHY_SESSION_ID=test-session \
    OMARCHY_TEST_COVER_LOG="$cover_log" \
    OMARCHY_TEST_COVER_ENV_LOG="$cover_env_log" \
    OMARCHY_TEST_QS_LOG="$qs_log" \
    OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
    OMARCHY_TEST_QS_SAFE_MODE_LOG="$qs_safe_mode_log" \
    OMARCHY_TEST_QS_STATUSES='0' \
    OMARCHY_TEST_COMPOSITOR_GONE=0 \
    OMARCHY_TEST_LOGGER_LOG="$logger_log" \
    OMARCHY_TEST_WAIT_LOG="$wait_log" \
    OMARCHY_TEST_SEND_LOG="$send_log" \
    OMARCHY_TEST_ANNOUNCE_ORDER_LOG="$announce_order_log" \
    OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
    timeout 30 "$launch_shell_bin"
}

run_with_inherited_safe_mode "1" || fail "inherited OMARCHY_SHELL_SAFE_MODE=1 succeeds"
[[ $(launches) == 1 ]] || fail "inherited 1 launches once" "$(<"$qs_log")"
[[ $(safe_mode_values) == "1" ]] || fail "inherited OMARCHY_SHELL_SAFE_MODE=1 enables safe mode" "$(safe_mode_values)"
wait_for_nonempty "$send_log" 500 && fail "inherited OMARCHY_SHELL_SAFE_MODE=1 must not send an announcement" "$(<"$send_log")"

for non_one in "0" "true" "" " "; do
  run_with_inherited_safe_mode "$non_one" || fail "inherited OMARCHY_SHELL_SAFE_MODE='$non_one' succeeds"
  [[ $(launches) == 1 ]] || fail "inherited '$non_one' launches once" "$(<"$qs_log")"
  [[ $(safe_mode_values) == "0" ]] || fail "inherited OMARCHY_SHELL_SAFE_MODE='$non_one' stays out of safe mode" "$(safe_mode_values)"
done
pass "--safe-mode starts the shell in safe mode without an announcement"

# The background announcement never delays or fails the supervisor.
install_plugin_fixture
wait_gate_7a="$test_tmp/wait-gate-7a"
rm -f "$wait_gate_7a"
: >"$wait_pids"
start_launcher_bg $'255\n255\n255\nrun' \
  OMARCHY_TEST_WAIT_GATE="$wait_gate_7a" \
  OMARCHY_TEST_WAIT_PIDS="$wait_pids"
wait_for_launches 4 5000 || fail "blocked waiter must not stop relaunches" "$(<"$qs_log")"
wait_for_nonempty "$wait_pids" 5000 || fail "blocked waiter started"
[[ ! -s $send_log ]] || fail "send waits for the waiter gate" "$(<"$send_log")"
touch "$wait_gate_7a"
wait_for_nonempty "$send_log" 5000 || fail "unblocked waiter delivers the announcement" "$(<"$wait_log")"
[[ $(wc -l <"$send_log" | tr -d ' ') == 1 ]] || fail "unblocked waiter sends one line" "$(<"$send_log")"
stop_launcher_term "blocked waiter"

start_launcher_bg $'255\n255\n255\nrun' \
  OMARCHY_TEST_WAIT_STATUS=1
wait_for_launches 4 5000 || fail "failed waiter still completes 4 launches" "$(<"$qs_log")"
wait_for_nonempty "$wait_log" 5000 || fail "failed waiter was invoked"
wait_for_nonempty "$send_log" 500 && fail "failed waiter must send nothing" "$(<"$send_log")"
stop_launcher_term "failed waiter"

start_launcher_bg $'255\n255\n255\nrun' \
  OMARCHY_TEST_SEND_STATUS=1
wait_for_launches 4 5000 || fail "failed notification send still completes 4 launches" "$(<"$qs_log")"
wait_for_nonempty "$send_log" 5000 || fail "failed notification send was attempted"
[[ $(wc -l <"$send_log" | tr -d ' ') == 1 ]] || fail "failed notification send logged one attempt" "$(<"$send_log")"
stop_launcher_term "failed notification send"
pass "the safe mode announcement never holds up or fails the supervisor"

# Stopping the supervisor cancels a pending announcement and stops its waiter.
wait_gate_8="$test_tmp/wait-gate-8"
rm -f "$wait_gate_8" "$qs_terminated"
: >"$qs_log"
: >"$qs_env_log"
: >"$qs_safe_mode_log"
: >"$logger_log"
: >"$wait_log"
: >"$send_log"
: >"$announce_order_log"
: >"$wait_pids"

env -u OMARCHY_SHELL_SAFE_MODE \
  PATH="$fake_bin:$PATH" \
  HOME="$launch_home" \
  XDG_RUNTIME_DIR="$launch_runtime" \
  OMARCHY_PATH="$shell_root" \
  OMARCHY_SESSION_ID=test-session \
  OMARCHY_TEST_QS_LOG="$qs_log" \
  OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
  OMARCHY_TEST_QS_SAFE_MODE_LOG="$qs_safe_mode_log" \
  OMARCHY_TEST_QS_STATUSES=$'255\n255\n255\nrun' \
  OMARCHY_TEST_COMPOSITOR_GONE=0 \
  OMARCHY_TEST_LOGGER_LOG="$logger_log" \
  OMARCHY_TEST_WAIT_LOG="$wait_log" \
  OMARCHY_TEST_WAIT_PIDS="$wait_pids" \
  OMARCHY_TEST_WAIT_GATE="$wait_gate_8" \
  OMARCHY_TEST_SEND_LOG="$send_log" \
  OMARCHY_TEST_ANNOUNCE_ORDER_LOG="$announce_order_log" \
  OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
  "$launch_shell_bin" &
launch_pid=$!

for (( waited = 0; waited < 100; waited++ )); do
  [[ $(launches) == 4 ]] && break
  sleep 0.05
done
[[ $(launches) == 4 ]] || fail "safe mode shell launched before TERM" "$(<"$qs_log")"

wait_for_nonempty "$wait_pids" 5000 || fail "notification waiter recorded its pid before TERM"
waiter_pid=$(tail -n 1 "$wait_pids")

kill -TERM "$launch_pid"
for (( waited = 0; waited < 100; waited++ )); do
  kill -0 "$launch_pid" 2>/dev/null || break
  sleep 0.05
done
kill -0 "$launch_pid" 2>/dev/null && fail "signalled supervisor exited promptly with a pending announcement"
wait "$launch_pid" 2>/dev/null || true
launch_pid=""

for (( waited = 0; waited < 40; waited++ )); do
  kill -0 "$waiter_pid" 2>/dev/null || break
  sleep 0.05
done
kill -0 "$waiter_pid" 2>/dev/null && fail "stopping the supervisor stops its pending notification waiter"

touch "$wait_gate_8"
wait_for_nonempty "$send_log" 1000 && fail "cancelled announcement must not send after gate opens" "$(<"$send_log")"
remove_plugin_fixture
pass "stopping the supervisor cancels a pending safe mode announcement"

# A stop arriving during the fallback transition does not leave an uncancelled
# announcement behind.
install_plugin_fixture
wait_gate_9="$test_tmp/wait-gate-9"
rm -f "$wait_gate_9" "$qs_terminated"
: >"$qs_log"
: >"$qs_env_log"
: >"$qs_safe_mode_log"
: >"$logger_log"
: >"$wait_log"
: >"$send_log"
: >"$announce_order_log"
: >"$wait_pids"

env -u OMARCHY_SHELL_SAFE_MODE \
  PATH="$fake_bin:$PATH" \
  HOME="$launch_home" \
  XDG_RUNTIME_DIR="$launch_runtime" \
  OMARCHY_PATH="$shell_root" \
  OMARCHY_SESSION_ID=test-session \
  OMARCHY_TEST_QS_LOG="$qs_log" \
  OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
  OMARCHY_TEST_QS_SAFE_MODE_LOG="$qs_safe_mode_log" \
  OMARCHY_TEST_QS_STATUSES=$'255\n255\n255\nrun' \
  OMARCHY_TEST_COMPOSITOR_GONE=0 \
  OMARCHY_TEST_LOGGER_LOG="$logger_log" \
  OMARCHY_TEST_TERM_ON_FALLBACK=1 \
  OMARCHY_TEST_WAIT_LOG="$wait_log" \
  OMARCHY_TEST_WAIT_PIDS="$wait_pids" \
  OMARCHY_TEST_WAIT_GATE="$wait_gate_9" \
  OMARCHY_TEST_SEND_LOG="$send_log" \
  OMARCHY_TEST_ANNOUNCE_ORDER_LOG="$announce_order_log" \
  OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
  "$launch_shell_bin" &
launch_pid=$!

for (( waited = 0; waited < 60; waited++ )); do
  kill -0 "$launch_pid" 2>/dev/null || break
  sleep 0.05
done
kill -0 "$launch_pid" 2>/dev/null && fail "stop during fallback exits within deadline"
wait "$launch_pid" || fail "stop during fallback exits cleanly"
launch_pid=""

[[ $(launches) == 3 ]] || fail "stop during fallback does not launch a fourth shell" "$(<"$qs_log")"
[[ $(safe_mode_values) == "0 0 0" ]] || fail "stop during fallback never launches safe mode" "$(safe_mode_values)"

touch "$wait_gate_9"
wait_for_nonempty "$send_log" 1000 && fail "stop during fallback sends no announcement" "$(<"$send_log")"
while IFS= read -r pid; do
  [[ $pid =~ ^[0-9]+$ ]] || continue
  kill -0 "$pid" 2>/dev/null && fail "stop during fallback leaves no waiter running"
done <"$wait_pids"
remove_plugin_fixture
pass "a stop during the fallback starts no announcement"

# A second stop signal while reaping the announcement must not leave the
# announcement running after the supervisor exits.
install_plugin_fixture
send_gate_10="$test_tmp/send-gate-10"
rm -f "$send_gate_10" "$qs_terminated"
: >"$qs_log"
: >"$qs_env_log"
: >"$qs_safe_mode_log"
: >"$logger_log"
: >"$wait_log"
: >"$send_log"
: >"$announce_order_log"
: >"$send_pids"

env -u OMARCHY_SHELL_SAFE_MODE \
  PATH="$fake_bin:$PATH" \
  HOME="$launch_home" \
  XDG_RUNTIME_DIR="$launch_runtime" \
  OMARCHY_PATH="$shell_root" \
  OMARCHY_SESSION_ID=test-session \
  OMARCHY_TEST_QS_LOG="$qs_log" \
  OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
  OMARCHY_TEST_QS_SAFE_MODE_LOG="$qs_safe_mode_log" \
  OMARCHY_TEST_QS_STATUSES=$'255\n255\n255\nrun' \
  OMARCHY_TEST_COMPOSITOR_GONE=0 \
  OMARCHY_TEST_LOGGER_LOG="$logger_log" \
  OMARCHY_TEST_WAIT_LOG="$wait_log" \
  OMARCHY_TEST_SEND_LOG="$send_log" \
  OMARCHY_TEST_SEND_PIDS="$send_pids" \
  OMARCHY_TEST_SEND_GATE="$send_gate_10" \
  OMARCHY_TEST_ANNOUNCE_ORDER_LOG="$announce_order_log" \
  OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
  "$launch_shell_bin" &
launch_pid=$!

for (( waited = 0; waited < 100; waited++ )); do
  [[ $(launches) == 4 ]] && break
  sleep 0.05
done
[[ $(launches) == 4 ]] || fail "safe mode shell launched before double TERM" "$(<"$qs_log")"

wait_for_nonempty "$send_pids" 5000 || fail "notification sender recorded its pid before double TERM"
sender_pid=$(tail -n 1 "$send_pids")

kill -TERM "$launch_pid"
sleep 0.2
kill -TERM "$launch_pid" 2>/dev/null || true

for (( waited = 0; waited < 60; waited++ )); do
  kill -0 "$launch_pid" 2>/dev/null || break
  sleep 0.05
done
kill -0 "$launch_pid" 2>/dev/null && fail "double TERM exits supervisor within deadline"
wait "$launch_pid" 2>/dev/null || true
launch_pid=""

for (( waited = 0; waited < 40; waited++ )); do
  kill -0 "$sender_pid" 2>/dev/null || break
  sleep 0.05
done
kill -0 "$sender_pid" 2>/dev/null && fail "double TERM stops the pending notification sender"
[[ ! -s $send_log ]] || fail "double TERM cancels notification before send" "$(<"$send_log")"

touch "$send_gate_10"
wait_for_nonempty "$send_log" 1000 && fail "cancelled sender must not send after gate opens" "$(<"$send_log")"
remove_plugin_fixture
pass "a second stop signal still reaps the announcement"

# A clean exit cancels a pending safe mode announcement so it cannot appear
# in a shell started normally afterwards.
install_plugin_fixture
wait_gate_clean="$test_tmp/wait-gate-clean"
rm -f "$wait_gate_clean"
: >"$wait_pids"
OMARCHY_TEST_WAIT_GATE="$wait_gate_clean" OMARCHY_TEST_WAIT_PIDS="$wait_pids" \
  launch_shell $'255\n255\n255\n0' || fail "clean exit with a pending announcement succeeds"
[[ $(launches) == 4 ]] || fail "clean exit after fallback completes 4 launches" "$(<"$qs_log")"
[[ -s $wait_pids ]] || fail "notification waiter recorded its pid before clean exit"
waiter_pid=$(tail -n 1 "$wait_pids")
wait_for_pid_exit "$waiter_pid" 2000 || fail "clean exit stops its pending notification waiter"
touch "$wait_gate_clean"
wait_for_nonempty "$send_log" 1000 && fail "clean exit cancels announcement before gate opens" "$(<"$send_log")"
remove_plugin_fixture
pass "a clean exit cancels a pending safe mode announcement"

# Giving up cancels a pending safe mode announcement too.
install_plugin_fixture
wait_gate_giveup="$test_tmp/wait-gate-giveup"
rm -f "$wait_gate_giveup"
: >"$wait_pids"
OMARCHY_TEST_WAIT_GATE="$wait_gate_giveup" OMARCHY_TEST_WAIT_PIDS="$wait_pids" \
  launch_shell $'255\n255\n255\n255\n255\n255\n255\n255\n255\n255\n255\n255' && fail "giving up with a pending announcement must exit non-zero"
[[ $(launches) == 9 ]] || fail "giving up after fallback completes 9 launches" "$(<"$qs_log")"
[[ -s $wait_pids ]] || fail "notification waiter recorded its pid before giving up"
waiter_pid=$(tail -n 1 "$wait_pids")
wait_for_pid_exit "$waiter_pid" 2000 || fail "giving up stops its pending notification waiter"
touch "$wait_gate_giveup"
wait_for_nonempty "$send_log" 1000 && fail "giving up cancels announcement before gate opens" "$(<"$send_log")"
remove_plugin_fixture
pass "giving up cancels a pending safe mode announcement"
