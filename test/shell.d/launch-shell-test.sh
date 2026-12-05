#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
launch_pid=""

# A supervisor that fails to stop would hang the run instead of failing it.
cleanup() {
  if [[ -n $launch_pid ]]; then
    pkill -TERM -P "$launch_pid" 2>/dev/null || true
    kill -KILL "$launch_pid" 2>/dev/null || true
    wait "$launch_pid" 2>/dev/null || true
  fi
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
    # Renamed into place so a reader never sees the file truncated and empty.
    printf '%s\n' "$(( misses + 1 ))" >"$OMARCHY_TEST_HYPRCTL_MISS_COUNT.tmp"
    mv "$OMARCHY_TEST_HYPRCTL_MISS_COUNT.tmp" "$OMARCHY_TEST_HYPRCTL_MISS_COUNT"
    exit 4
  fi
fi

if (( ${OMARCHY_TEST_HYPRCTL_SIGNAL_ON_SUCCESS:-0} )); then
  kill -TERM "$PPID"
fi

printf '[]\n'
SH

cat >"$fake_bin/logger" <<'SH'
#!/bin/bash

shift 2
printf '%s\n' "$*" >>"$OMARCHY_TEST_LOGGER_LOG"
SH

chmod +x "$fake_bin/quickshell" "$fake_bin/systemd-cat" "$fake_bin/hyprctl" "$fake_bin/logger"

# A bound AF_UNIX socket is the only file that passes -S, and it is what a live
# compositor leaves in place while it is too busy to answer. Sandboxes that deny
# the bind get the fixture skipped rather than a failure.
runtime_dir="$test_tmp/run"
signature="test-instance"
mkdir -p "$runtime_dir/hypr/$signature"
socket_bound=1
if command -v python3 >/dev/null; then
  python3 -c 'import socket, sys; socket.socket(socket.AF_UNIX).bind(sys.argv[1])' \
    "$runtime_dir/hypr/$signature/.socket.sock" 2>/dev/null || socket_bound=0
else
  socket_bound=0
fi

qs_log="$test_tmp/quickshell.log"
qs_env_log="$test_tmp/quickshell-env.log"
logger_log="$test_tmp/logger.log"
qs_terminated="$test_tmp/quickshell-terminated"
hyprctl_misses="$test_tmp/hyprctl-misses"
cover_log="$test_tmp/cover.log"
cover_env_log="$test_tmp/cover-env.log"

launch_shell() {
  : >"$qs_log"
  : >"$qs_env_log"
  : >"$logger_log"
  : >"$cover_log"
  : >"$cover_env_log"

  PATH="$fake_bin:$PATH" \
  HOME="$launch_home" \
  XDG_RUNTIME_DIR="$launch_runtime" \
  OMARCHY_PATH="$shell_root" \
  OMARCHY_SESSION_ID=test-session \
  OMARCHY_TEST_COVER_LOG="$cover_log" \
  OMARCHY_TEST_COVER_ENV_LOG="$cover_env_log" \
  OMARCHY_TEST_QS_LOG="$qs_log" \
  OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
  OMARCHY_TEST_QS_STATUSES="$1" \
  OMARCHY_TEST_COMPOSITOR_GONE="${2:-0}" \
  OMARCHY_TEST_LOGGER_LOG="$logger_log" \
  OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
  OMARCHY_TEST_HYPRCTL_MISSES="${3:-0}" \
  OMARCHY_TEST_HYPRCTL_SIGNAL_ON_SUCCESS="${5:-0}" \
  OMARCHY_TEST_HYPRCTL_MISS_COUNT="$hyprctl_misses" \
  XDG_RUNTIME_DIR="$runtime_dir" \
  HYPRLAND_INSTANCE_SIGNATURE="${4:-}" \
    timeout 30 "$launch_shell_bin"
}

launches() {
  wc -l <"$qs_log" | tr -d ' '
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

# Resume from suspend keeps the outputs down for tens of seconds, and the shell
# holding the session lock is the one that dies there. The socket stays while the
# compositor cannot answer, so supervision has to outlast the blackout.
if (( socket_bound )); then
  rm -f "$hyprctl_misses"
  launch_shell $'255\n0' 0 62 "$signature" || fail "a shell survives a compositor that is slow to resume"
  [[ $(launches) == 2 ]] || fail "a slow resume does not end supervision" "$(<"$qs_log")"
  pass "a compositor slow to answer after resume is not mistaken for one that is gone"

  rm -f "$hyprctl_misses"
  launch_shell $'255\n0' 0 3 "$signature" 1 || fail "a teardown when the compositor answers exits cleanly"
  [[ $(launches) == 1 ]] || fail "a teardown when the compositor answers does not relaunch" "$(<"$qs_log")"
  [[ ! -s $logger_log ]] || fail "a teardown when the compositor answers is not logged as a relaunch" "$(<"$logger_log")"
  pass "a teardown when the compositor answers ends supervision without a relaunch"
else
  skip "cannot bind a Unix socket here; skipping the slow resume case"
fi

# Without a socket there is nothing to wait for, and the short budget decides.
rm -f "$hyprctl_misses"
launch_shell $'255\n0' 0 12 "no-socket-instance" || fail "a shell outliving the compositor exits cleanly"
[[ $(launches) == 1 ]] || fail "a compositor that left no socket ends supervision" "$(<"$qs_log")"
grep -F 'stopped answering' "$logger_log" >/dev/null || fail "standing down is recorded in the journal"
pass "a compositor that left no socket is not waited on"

# A session teardown during the socket wait ends supervision at once, and the
# journal does not blame the compositor for it.
if (( socket_bound )); then
  : >"$qs_log"
  : >"$qs_env_log"
  : >"$logger_log"
  rm -f "$hyprctl_misses"

  PATH="$fake_bin:$PATH" \
  HOME="$launch_home" \
  OMARCHY_PATH="$shell_root" \
  OMARCHY_TEST_QS_LOG="$qs_log" \
  OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
  OMARCHY_TEST_QS_STATUSES=$'255\n0' \
  OMARCHY_TEST_COMPOSITOR_GONE=0 \
  OMARCHY_TEST_LOGGER_LOG="$logger_log" \
  OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
  OMARCHY_TEST_HYPRCTL_MISSES=1000 \
  OMARCHY_TEST_HYPRCTL_MISS_COUNT="$hyprctl_misses" \
  XDG_RUNTIME_DIR="$runtime_dir" \
  HYPRLAND_INSTANCE_SIGNATURE="$signature" \
    "$launch_shell_bin" &
  launch_pid=$!

  # Past the three quick queries and inside the wait.
  for (( waited = 0; waited < 200; waited++ )); do
    (( $(cat "$hyprctl_misses" 2>/dev/null || printf '0') >= 5 )) && break
    sleep 0.05
  done

  # The scratch copy's wait is short enough to run out on its own, so count
  # the probes made after the signal, with room for a slow scheduler.
  signalled_at=$(<"$hyprctl_misses")
  kill -TERM "$launch_pid"
  wait "$launch_pid" || fail "a supervisor signalled during the wait exits cleanly"
  launch_pid=""
  (( $(<"$hyprctl_misses") - signalled_at <= 10 )) ||
    fail "a teardown during the wait stops probing the compositor" "$(( $(<"$hyprctl_misses") - signalled_at )) probes after the signal"
  [[ $(launches) == 1 ]] || fail "a supervisor signalled during the wait does not relaunch" "$(<"$qs_log")"
  grep -F 'stopped answering' "$logger_log" >/dev/null &&
    fail "a teardown during the wait is not logged as a compositor that stopped answering" "$(<"$logger_log")"
  pass "a teardown during the wait ends supervision without blaming the compositor"
else
  skip "cannot bind a Unix socket here; skipping the teardown during the wait case"
fi

# A signal mid-backoff only reaches the trap once the sleep is over.
: >"$qs_log"
: >"$qs_env_log"
: >"$logger_log"

PATH="$fake_bin:$PATH" \
OMARCHY_PATH="$shell_root" \
OMARCHY_TEST_QS_LOG="$qs_log" \
OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
OMARCHY_TEST_QS_STATUSES=$'255\n0' \
OMARCHY_TEST_COMPOSITOR_GONE=0 \
OMARCHY_TEST_LOGGER_LOG="$logger_log" \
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
: >"$logger_log"
rm -f "$qs_terminated"

PATH="$fake_bin:$PATH" \
OMARCHY_PATH="$shell_root" \
OMARCHY_TEST_QS_LOG="$qs_log" \
OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
OMARCHY_TEST_QS_STATUSES='run' \
OMARCHY_TEST_COMPOSITOR_GONE=0 \
OMARCHY_TEST_LOGGER_LOG="$logger_log" \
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
