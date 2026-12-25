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

if [[ $* == *"/startup-cover.qml" ]]; then
  printf '%s\n' "$*" >>"${OMARCHY_TEST_COVER_LOG:-/dev/null}"
  exit 0
fi

# Stand in for Quickshell's instance registry: list reports the instances of the
# config it is asked about and marks the dead ones when --show-dead is passed.
if [[ $1 == "list" ]]; then
  if [[ -n ${OMARCHY_TEST_QS_LIST_FAILS:-} ]]; then
    printf 'Instance running (dead):\n'
    exit 1
  fi

  printf 'WARN: Detected a non-UTF-8 locale.\n'
  dead_color=''
  [[ -n ${NO_COLOR:-} ]] || dead_color=$'\033[90m'

  for lock in "${OMARCHY_TEST_QS_RUNTIME:-}"/quickshell/by-id/*/instance.lock; do
    read -r config pid 2>/dev/null <"$lock" || continue
    [[ " $* " == *" -p $config "* ]] || continue
    id=${lock%/instance.lock}
    if kill -0 "$pid" 2>/dev/null; then
      printf 'Instance %s:\n' "${id##*/}"
    elif [[ $* == *--show-dead* ]]; then
      printf '%sInstance %s (dead):\n' "$dead_color" "${id##*/}"
    fi
  done
  exit 0
fi

printf '%s\n' "$*" >>"$OMARCHY_TEST_QS_LOG"
printf 'watcher=%s popup=%s crash-handler-off=%s theme=%s portal=%s background=%s image=%s\n' \
  "${QS_DISABLE_FILE_WATCHER:-unset}" "${QS_NO_RELOAD_POPUP:-unset}" \
  "${QS_DISABLE_CRASH_HANDLER:-unset}" "${QT_QPA_PLATFORMTHEME-unset}" \
  "${QT_NO_XDG_DESKTOP_PORTAL:-unset}" "${OMARCHY_STARTUP_BACKGROUND:-unset}" \
  "${OMARCHY_STARTUP_COVER_IMAGE-unset}" >>"$OMARCHY_TEST_QS_ENV_LOG"

launches=$(wc -l <"$OMARCHY_TEST_QS_LOG")

# Each launch notes the runtime dirs it starts beside, then registers its own.
if [[ -n ${OMARCHY_TEST_QS_RUNTIME:-} ]]; then
  runtime=$OMARCHY_TEST_QS_RUNTIME/quickshell
  id=shell$launches
  mkdir -p "$runtime/by-id" "$runtime/by-shell/config"
  ls "$runtime/by-id" | xargs >>"$OMARCHY_TEST_QS_SEEN"
  mkdir "$runtime/by-id/$id"
  # Quickshell registers an instance under the config given by -p, wherever
  # that falls among the launch arguments.
  launch_args=" $* "
  config=${launch_args#* -p }
  printf '%s %s\n' "${config%% *}" "$$" >"$runtime/by-id/$id/instance.lock"
  ln -s "$runtime/by-id/$id" "$runtime/by-shell/config/$id"
fi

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
SH

chmod +x "$fake_bin/quickshell" "$fake_bin/systemd-cat" "$fake_bin/hyprctl" "$fake_bin/logger"

qs_log="$test_tmp/quickshell.log"
qs_env_log="$test_tmp/quickshell-env.log"
logger_log="$test_tmp/logger.log"
qs_terminated="$test_tmp/quickshell-terminated"
hyprctl_misses="$test_tmp/hyprctl-misses"
cover_log="$test_tmp/cover.log"
cover_env_log="$test_tmp/cover-env.log"
qs_seen="$test_tmp/quickshell-seen"

launch_shell() {
  : >"$qs_log"
  : >"$qs_env_log"
  : >"$logger_log"
  : >"$cover_log"
  : >"$cover_env_log"
  : >"$qs_seen"

  env -u NO_COLOR PATH="$fake_bin:$PATH" \
  HOME="$launch_home" \
  XDG_RUNTIME_DIR="$launch_runtime" \
  OMARCHY_PATH="$shell_root" \
  OMARCHY_SESSION_ID=test-session \
  OMARCHY_TEST_COVER_LOG="$cover_log" \
  OMARCHY_TEST_COVER_ENV_LOG="$cover_env_log" \
  OMARCHY_TEST_QS_LOG="$qs_log" \
  OMARCHY_TEST_QS_ENV_LOG="$qs_env_log" \
  OMARCHY_TEST_QS_STATUSES="$1" \
  OMARCHY_TEST_QS_RUNTIME="$launch_runtime" \
  OMARCHY_TEST_QS_SEEN="$qs_seen" \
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
[[ $(<"$qs_env_log") == "watcher=1 popup=1 crash-handler-off=1 theme= portal=1 "* ]] ||
  fail "the shell launches with Quickshell's own reloading, crash handler, and portal theme off" "$(<"$qs_env_log")"
pass "the shell launches with Quickshell's config watcher, reload popup, crash handler, and portal stall off"
[[ $(<"$qs_env_log") == *"background=$startup_wallpaper "* ]] || fail "the shell receives the resolved wallpaper path before startup" "$(<"$qs_env_log")"
pass "the selected wallpaper can decode as soon as Quickshell starts"

# The startup cover runs in-process inside omarchy-shell rather than spawning
# a second Quickshell instance.
[[ ! -s $cover_log ]] || fail "the launcher does not spawn a separate startup-cover process" "$(<"$cover_log")"
pass "no separate startup-cover Quickshell process is spawned"

# A login with nothing from setup gets no setup picture.
session_marker="$launch_home/.local/state/omarchy/background-intro.session-id"
[[ $(<"$qs_env_log") == *" image=" ]] ||
  fail "an ordinary login passes no setup picture" "$(<"$qs_env_log")"
pass "an ordinary login draws the boot logo"

# The first login after first-boot setup covers it with the picture setup left,
# once: the next login, and a shell started again, get the ordinary cover.
setup_cover="$launch_home/.local/state/omarchy/setup-cover.png"
taken="$launch_runtime/omarchy-setup-cover.png"
# Left from a boot whose first login never got this far, it is no longer what
# was on screen: taken, and not shown.
echo picture >"$setup_cover"
launch_shell '0' || fail "a first shell launches"
[[ $(<"$qs_env_log") == *" image=" && ! -e $setup_cover ]] ||
  fail "a picture from an earlier boot is taken and not shown" "$(<"$qs_env_log")"
mkdir -p "$provision_run"
echo picture >"$setup_cover"
launch_shell '0' || fail "the first shell after setup launches"
[[ $(<"$qs_env_log") == *" image=$taken" && $(<"$taken") == "picture" ]] ||
  fail "the first shell after setup receives the picture setup left" "$(<"$qs_env_log")"
[[ ! -e $setup_cover ]] || fail "the picture is taken by the first login"
launch_shell '0' || fail "the next first shell launches"
[[ $(<"$qs_env_log") == *" image=" ]] ||
  fail "the next login gets the ordinary cover" "$(<"$qs_env_log")"
echo picture >"$setup_cover"
echo test-session >"$session_marker"
launch_shell '0' || fail "a restarted shell launches"
[[ ! -e $setup_cover && $(<"$qs_env_log") == *" image=" ]] ||
  fail "a restarted shell takes the picture without showing it" "$(<"$qs_env_log")"
rm "$session_marker"
pass "only the first login after setup receives setup's picture"

# Qt leaves through _exit(), so no signal is raised at all.
launch_shell $'255\n0' || fail "a shell that died on a Wayland error is relaunched"
[[ $(launches) == 2 ]] || fail "the dead shell is relaunched exactly once" "$(<"$qs_log")"
grep -F 'exited with status 255' "$logger_log" >/dev/null || fail "the relaunch is recorded in the journal"
pass "a shell that dies without a signal is relaunched"

# Quickshell keeps every exited instance's runtime dir, logs and all: restarts
# added up, and a crash loop filled the runtime tmpfs until no app could start.
qs_runtime="$launch_runtime/quickshell"
sleep 0 &
exited_pid=$!
wait "$exited_pid"
while read -r id config pid; do
  mkdir -p "$qs_runtime/by-id/$id" "$qs_runtime/by-shell/config"
  printf '%s %s\n' "$config" "$pid" >"$qs_runtime/by-id/$id/instance.lock"
  ln -s "$qs_runtime/by-id/$id" "$qs_runtime/by-shell/config/$id"
done <<EOF
earlier $shell_root/shell $exited_pid
running $shell_root/shell $$
elsewhere $test_tmp/elsewhere $exited_pid
EOF

launch_shell $'255\n0' || fail "a crashed shell is relaunched"
[[ $(<"$qs_seen") == $'elsewhere running\nelsewhere running' ]] ||
  fail "each launch starts with this shell's dead instances gone, the crashed one too" "$(<"$qs_seen")"
[[ $(ls "$qs_runtime/by-id" | xargs) == "elsewhere running" && $(ls "$qs_runtime/by-shell/config" | xargs) == "elsewhere running" ]] ||
  fail "the last shell's runtime dir goes with the launcher, and no live or foreign instance's does" "$(ls -R "$qs_runtime")"
pass "dead instances of the shell leave no runtime dir behind"

# A failed query can leave partial output behind.
OMARCHY_TEST_QS_LIST_FAILS=1 launch_shell '0' || fail "a shell launches when Quickshell cannot list its instances"
[[ -d $qs_runtime/by-id/running ]] || fail "a failed query removes no runtime dir" "$(ls -R "$qs_runtime")"
rm -rf "$qs_runtime"
pass "a live instance keeps its runtime dir when Quickshell cannot say which are live"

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
