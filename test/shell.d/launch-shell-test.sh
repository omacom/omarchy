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
startup_wallpaper="$test_tmp/Selected wallpaper.webp"
mkdir -p "$fake_bin" "$shell_root/shell" "$launch_home/.local/state/omarchy/current"
touch "$startup_wallpaper"
ln -s "$startup_wallpaper" "$launch_home/.local/state/omarchy/current/background"

# Run a scratch copy of the supervisor with its 1s relaunch backoff and
# 0.5s compositor probe shortened; the scenarios only need the waiting
# to happen, not its real duration. The backoff stays well above the
# 0.05s launch poll below so the signal case lands inside it.
launch_shell_bin="$test_tmp/omarchy-launch-shell"
sed -e 's/^  sleep 1$/  sleep 0.3/' -e 's/sleep 0.5$/sleep 0.05/' -e 's/waited < 100/waited < 4/' \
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
  exit 0
fi

printf '%s\n' "$*" >>"$OMARCHY_TEST_QS_LOG"
printf 'watcher=%s popup=%s crash-handler-off=%s background=%s\n' \
  "${QS_DISABLE_FILE_WATCHER:-unset}" "${QS_NO_RELOAD_POPUP:-unset}" \
  "${QS_DISABLE_CRASH_HANDLER:-unset}" "${OMARCHY_STARTUP_BACKGROUND:-unset}" >>"$OMARCHY_TEST_QS_ENV_LOG"
printf 'oom=%s app=%s\n' "$(</proc/self/oom_score_adj)" "${OMARCHY_APP_OOM_SCORE_ADJ:-unset}" >>"${OMARCHY_TEST_QS_OOM_LOG:-/dev/null}"
cat /proc/self/cgroup >>"${OMARCHY_TEST_QS_CGROUP_LOG:-/dev/null}"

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

cat >"$fake_bin/systemd-run" <<'SH'
#!/bin/bash

[[ ${OMARCHY_TEST_SCOPE_MODE:-} == "real" ]] && exec /usr/bin/systemd-run "$@"
[[ ${OMARCHY_TEST_SCOPE_MODE:-} == "fail" ]] && { printf 'refused\n' >>"$OMARCHY_TEST_SCOPE_LOG"; exit 1; }
[[ ${OMARCHY_TEST_SCOPE_MODE:-} == "slow-fail" ]] && { sleep 0.5; printf 'refused\n' >>"$OMARCHY_TEST_SCOPE_LOG"; exit 1; }
args=()
while (( $# > 0 )); do
  [[ $1 == "--" ]] && { shift; break; }
  args+=("$1")
  shift
done
printf '%s\n' "${args[*]}" >>"$OMARCHY_TEST_SCOPE_LOG"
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
SH

chmod +x "$fake_bin/quickshell" "$fake_bin/systemd-cat" "$fake_bin/systemd-run" "$fake_bin/hyprctl" "$fake_bin/logger"

qs_log="$test_tmp/quickshell.log"
qs_env_log="$test_tmp/quickshell-env.log"
logger_log="$test_tmp/logger.log"
qs_terminated="$test_tmp/quickshell-terminated"
hyprctl_misses="$test_tmp/hyprctl-misses"
cover_log="$test_tmp/cover.log"
scope_log="$test_tmp/scope.log"
runtime_dir="$test_tmp/runtime"
mkdir -p "$runtime_dir"

launch_shell() {
  : >"$qs_log"
  : >"$qs_env_log"
  : >"$logger_log"
  : >"$cover_log"
  : >"$scope_log"

  PATH="$fake_bin:$PATH" \
  XDG_RUNTIME_DIR="$runtime_dir" \
  OMARCHY_TEST_SCOPE_LOG="$scope_log" \
  HOME="$launch_home" \
  OMARCHY_PATH="$shell_root" \
  OMARCHY_SESSION_ID=test-session \
  OMARCHY_TEST_COVER_LOG="$cover_log" \
  OMARCHY_TEST_QS_LOG="$qs_log" \
  OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
  OMARCHY_TEST_QS_STATUSES="$1" \
  OMARCHY_TEST_COMPOSITOR_GONE="${2:-0}" \
  OMARCHY_TEST_LOGGER_LOG="$logger_log" \
  OMARCHY_TEST_QS_TERMINATED="$qs_terminated" \
  OMARCHY_TEST_HYPRCTL_MISSES="${3:-0}" \
  OMARCHY_TEST_HYPRCTL_MISS_COUNT="$hyprctl_misses" \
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
: >"$logger_log"

PATH="$fake_bin:$PATH" \
XDG_RUNTIME_DIR="$runtime_dir" \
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
XDG_RUNTIME_DIR="$runtime_dir" \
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

# The shell drops its OOM score to the floor a user process may set, so the
# kernel takes an app before it, and hands the score it had to what it launches.
qs_oom_log="$test_tmp/quickshell-oom.log"
oom_launch() {
  : >"$qs_oom_log"
  (
    echo "$1" >/proc/self/oom_score_adj || exit 90
    export OMARCHY_TEST_QS_OOM_LOG="$qs_oom_log"
    launch_shell '0'
  )
}
status=0
oom_launch 300 2>/dev/null || status=$?
if (( status == 0 )); then
  [[ $(<"$qs_oom_log") == "oom=100 app=300" ]] || fail "the shell lowers its OOM score below the apps it launches" "$(<"$qs_oom_log")"
elif (( status != 90 )); then
  fail "a shell started at a higher OOM score launches" "exit $status"
fi
# Only possible where the session may go below 100, as in CI; a desktop session
# is floored at 100 by user@.service.
status=0
oom_launch 50 2>/dev/null || status=$?
if (( status == 0 )); then
  [[ $(<"$qs_oom_log") == "oom=50 app=50" ]] || fail "a shell already below the floor keeps its OOM score" "$(<"$qs_oom_log")"
elif (( status != 90 )); then
  fail "a shell started below the floor launches" "exit $status"
fi
pass "the shell lowers its OOM score and passes the original to what it launches"

# What the shell launches through Util runs this first, read from Util.qml so the
# test runs the code that ships.
restore=$(sed -n "s/^  readonly property string restoreAppOomScore: '\(.*\)'$/\1/p" "$ROOT/shell/Commons/Util.qml")
[[ -n $restore ]] || fail "Util.qml defines the OOM score restore"
launched() {
  (
    echo 100 >/proc/self/oom_score_adj || exit 90
    bash -c "$restore"'exec "$@"' bash bash -c 'printf "%s %s|%s" "$(</proc/self/oom_score_adj)" "$1" "$2"' launched 'a b' '$(id)'
  )
}
[[ $(OMARCHY_APP_OOM_SCORE_ADJ=300 launched) == '300 a b|$(id)' ]] || fail "a launched app gets the shell's original OOM score back, its arguments untouched"
[[ $(OMARCHY_APP_OOM_SCORE_ADJ=nonsense launched) == '100 a b|$(id)' ]] || fail "a bad recorded score still launches the app"
[[ $(unset OMARCHY_APP_OOM_SCORE_ADJ; launched) == '100 a b|$(id)' ]] || fail "with nothing recorded the app launches unchanged"
pass "apps the shell launches get its original OOM score back"

# The shell's scope is bound to the compositor's unit, and only to that.
python3 -c 'import socket, sys; socket.socket(socket.AF_UNIX).bind(sys.argv[1])' "$runtime_dir/bus"
cgroup_file="$test_tmp/cgroup"
scope_for() {
  printf '%s\n' "$1" >"$cgroup_file"
  (export OMARCHY_CGROUP_PATH="$cgroup_file"; launch_shell '0') || fail "a shell launches in its own scope" "$1"
  [[ $(launches) == 1 ]] || fail "a shell in its own scope launches once" "$(<"$qs_log")"
  cat "$scope_log"
}
manager=/user.slice/user-1000.slice/user@1000.service
scoped="--user --scope --quiet --collect --slice=session.slice --property=OOMPolicy=continue"
[[ $(scope_for "0::$manager/session.slice/wayland-wm@hyprland.desktop.service") == "$scoped --property=BindsTo=wayland-wm@hyprland.desktop.service --property=Before=wayland-wm@hyprland.desktop.service" ]] ||
  fail "launched by the compositor, the shell's scope stops right after it" "$(<"$scope_log")"
[[ $(scope_for '0::'"$manager"'/session.slice/wayland-wm@hyprland\x2dtest.desktop.service') == *'BindsTo=wayland-wm@hyprland\\x2dtest.desktop.service '* ]] ||
  fail "an escaped compositor unit name keeps its backslash" "$(<"$scope_log")"
[[ $(scope_for "0::$manager/app.slice/app-graphical.slice/app-foot-1.scope") == "$scoped" ]] ||
  fail "launched from a terminal, the shell's scope is bound to nothing" "$(<"$scope_log")"
[[ $(scope_for "0::/user.slice/user-1000.slice/session-2.scope") == "$scoped" ]] ||
  fail "launched outside the user manager, the shell's scope is bound to nothing" "$(<"$scope_log")"
pass "the shell's scope is bound to the compositor's unit and nothing else"

# A refused scope is no crash: the shell launches directly at once, and says so.
(export OMARCHY_TEST_SCOPE_MODE=fail; launch_shell '0') || fail "a shell launches when its scope is refused"
[[ $(launches) == 1 && $(<"$scope_log") == "refused" ]] ||
  fail "a refused scope is tried once, then the shell launches directly" "$(<"$scope_log")"
grep -q "No scope of its own" "$logger_log" && ! grep -q relaunching "$logger_log" ||
  fail "a refused scope is logged once and spends no relaunch" "$(<"$logger_log")"
(export OMARCHY_TEST_SCOPE_MODE=slow-fail; launch_shell '0') || fail "a shell launches when its scope is refused late"
[[ $(launches) == 1 && $(<"$scope_log") == "refused" ]] ||
  fail "a scope refused after the wait still falls back to a direct launch" "$(<"$scope_log")"
grep -q "No scope of its own" "$logger_log" && ! grep -q relaunching "$logger_log" ||
  fail "a scope refused late is logged once and spends no relaunch" "$(<"$logger_log")"
rm "$runtime_dir/bus"
launch_shell '0' || fail "a shell launches without a user bus"
[[ ! -s $scope_log ]] || fail "without a user bus the shell launches directly" "$(<"$scope_log")"
pass "the shell launches directly when it cannot have a scope of its own"

# With a user manager, the shell runs in a scope of its own in session.slice,
# apart from the compositor's unit.
if systemctl --user show-environment >/dev/null 2>&1 && [[ -S ${XDG_RUNTIME_DIR:-}/bus ]]; then
  qs_cgroup_log="$test_tmp/quickshell-cgroup.log"
  (
    export OMARCHY_TEST_SCOPE_MODE=real OMARCHY_TEST_QS_CGROUP_LOG="$qs_cgroup_log"
    runtime_dir=$XDG_RUNTIME_DIR
    launch_shell '0'
  ) || fail "a shell launches in its own scope"
  [[ $(<"$qs_cgroup_log") == 0::*/session.slice/run-*.scope ]] || fail "the shell runs in its own scope in session.slice" "$(<"$qs_cgroup_log")"
  pass "the shell runs in a scope of its own"
else
  skip "no user manager; skipping the shell's scope"
fi
