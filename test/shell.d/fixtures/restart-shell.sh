# Shared fake shell and session. Each test file gets its own PIDs, sockets and logs.
test_tmp=$(mktemp -d)
restart_pid_one=""
restart_pid_two=""
restart_pid_three=""

cleanup() {
  [[ -n $restart_pid_one ]] && kill "$restart_pid_one" 2>/dev/null || true
  [[ -n $restart_pid_three ]] && kill "$restart_pid_three" 2>/dev/null || true
  [[ -n $restart_pid_two ]] && kill "$restart_pid_two" 2>/dev/null || true
  rm -rf "$test_tmp"
}
trap cleanup EXIT

restart_root="$test_tmp/restart-root"
restart_bin="$restart_root/bin"
restart_state="$test_tmp/restart-pids"
restart_log="$test_tmp/restart.log"
restart_env_log="$test_tmp/restart-env.log"
dispatch_log="$test_tmp/dispatch.log"
ipc_log="$test_tmp/ipc.log"
runtime_dir="$test_tmp/runtime"
mkdir -p "$restart_root/shell" "$restart_bin" "$runtime_dir/hypr/restart-test"
# Leave an unrelated, newer socket alongside the selected instance's socket.
python3 - "$runtime_dir" <<'PYTHON'
import os
import socket
import sys

runtime = sys.argv[1]
for display in ("wayland-1", "wayland-2"):
    with socket.socket(socket.AF_UNIX) as listener:
        listener.bind(f"{runtime}/{display}")
os.utime(f"{runtime}/wayland-1", (1, 1))
PYTHON
touch "$restart_root/shell/shell.qml"
ln -s "$ROOT/bin/omarchy-shell" "$restart_bin/omarchy-shell"
ln -s "$ROOT/bin/omarchy-launch-shell" "$restart_bin/omarchy-launch-shell"
ln -s "$ROOT/bin/omarchy-cmd-missing" "$restart_bin/omarchy-cmd-missing"
ln -s "$ROOT/bin/omarchy-hyprland-session-locked" "$restart_bin/omarchy-hyprland-session-locked"

cat >"$restart_bin/qs" <<'SH'
#!/bin/bash

printf '%s\n' "$*" >>"$OMARCHY_TEST_IPC_LOG"

case "$*" in
  *'shell ping')
    [[ $* == *"-p $OMARCHY_TEST_SESSION_PATH/shell"* ]] &&
      grep -Fx '303' "$OMARCHY_TEST_QS_STATE" >/dev/null &&
      printf 'ok\n'
    ;;
  *'lock lock')
    if [[ ${OMARCHY_TEST_LOCK_FAIL:-0} != 1 ]]; then
      touch "$OMARCHY_TEST_QS_STATE.locked"
    fi
    printf 'ok\n'
    ;;
  *'lock status')
    if [[ -f $OMARCHY_TEST_QS_STATE.locked ]]; then
      printf '{"secure": true, "requested": true}\n'
    else
      printf '{"secure": false, "requested": false}\n'
    fi
    ;;
esac
SH

cat >"$restart_bin/quickshell" <<'SH'
#!/bin/bash

# The startup cover, which the launcher starts beside a session's first shell,
# and the restart cover, which a restart holds over the desktop: this fake
# ignores both, but records restart-cover launches so a test can tell whether
# one was started.
if [[ $* == *"/restart-cover.qml"* ]]; then
  printf '%s display=%s runtime=%s platform=%s crash_handler=%s\n' \
    "$*" \
    "${WAYLAND_DISPLAY:-unset}" \
    "${XDG_RUNTIME_DIR:-unset}" \
    "${QT_QPA_PLATFORM:-unset}" \
    "${QS_DISABLE_CRASH_HANDLER:-unset}" >>"${OMARCHY_TEST_COVER_LOG:-/dev/null}"
  exit 0
fi
[[ $* == *"/startup-cover.qml" ]] && exit 0

printf '%s\n' "$*" >>"$OMARCHY_TEST_QS_LOG"

# Other configs' instances, one "<config dir> <pid>" per line.
strays=${OMARCHY_TEST_QS_STRAYS:-/nonexistent}

case " $* " in
  *' list '*)
    # Like Quickshell, list only instances still running.
    [[ -f $strays ]] && while read -r dir pid _; do
      [[ $(awk '{ print $3 }' "/proc/$pid/stat" 2>/dev/null) =~ ^[RSDT]$ ]] && printf '%s %s\n' "$dir" "$pid"
    done <"$strays" | jq -R -s -c 'split("\n") | map(select(length > 0) | split(" ") | {config_path: (.[0] + "/shell.qml"), pid: (.[1] | tonumber)})'
    ;;
  *' kill --pid '*)
    awk -v pid="$3" '$2 == pid { found = 1 } END { exit !found }' "$strays" 2>/dev/null || exit 1
    # A frozen instance never answers.
    awk -v pid="$3" '$2 == pid && $3 == "frozen" { found = 1 } END { exit !found }' "$strays" && exit 124
    # The instance outlasts the client's timeout and exits a moment later.
    # Several exit together, so each rewrite of the list holds a lock.
    (
      sleep 0.5
      kill "$3" 2>/dev/null
      flock 9
      awk -v pid="$3" '$2 != pid' "$strays" >"$strays.next"
      mv "$strays.next" "$strays"
    ) 9>"$strays.lock" &
    exit 124
    ;;
  *' kill -p '*)
    [[ $3 == "$OMARCHY_TEST_SESSION_PATH/shell" ]] || exit 1

    pid=$(head -n 1 "$OMARCHY_TEST_QS_STATE")
    [[ $pid =~ ^[0-9]+$ ]] || exit 1
    kill "$pid" 2>/dev/null
    while kill -0 "$pid" 2>/dev/null; do sleep 0.01; done
    awk 'NR > 1' "$OMARCHY_TEST_QS_STATE" >"$OMARCHY_TEST_QS_STATE.next"
    mv "$OMARCHY_TEST_QS_STATE.next" "$OMARCHY_TEST_QS_STATE"
    ;;
  *' -n -p '*)
    printf '%s\n' "${OMARCHY_TEST_TRANSIENT_ENV-unset}" >"$OMARCHY_TEST_QS_ENV_LOG"
    printf '303\n' >"$OMARCHY_TEST_QS_STATE"
    [[ ! -f $strays ]] || cp "$strays" "$strays.at-launch"
    ;;
esac
SH

cat >"$restart_bin/hyprctl" <<'SH'
#!/bin/bash

if [[ ${1:-} == "instances" && ${2:-} == "-j" ]]; then
  if [[ -S $XDG_RUNTIME_DIR/wayland-1 ]]; then
    printf '[{"instance":"other-session","wl_socket":"wayland-2"},{"instance":"%s","wl_socket":"wayland-1"}]\n' \
      "${HYPRLAND_INSTANCE_SIGNATURE:-restart-test}"
  else
    printf '[]\n'
  fi
elif [[ ${1:-} == "-j" && ${2:-} == "monitors" ]]; then
  # Hyprland reports an active session lock as a reason the monitor cannot hand
  # a client the whole screen, not as a workspace.
  if [[ ${OMARCHY_TEST_SESSION_LOCKED:-0} == 1 ]]; then
    printf '[{"name":"eDP-1","solitaryBlockedBy":["WINDOWED","LOCK","CANDIDATE"]}]\n'
  else
    printf '[{"name":"eDP-1","solitaryBlockedBy":["WINDOWED","CANDIDATE"]}]\n'
  fi
elif [[ ${1:-} == "getoption" && ${2:-} == "misc:lockdead_screen_delay" && ${3:-} == "-j" ]]; then
  printf '{"int": %s}\n' "${OMARCHY_TEST_LOCKDEAD_DELAY:-1000}"
elif [[ ${1:-} == "eval" ]]; then
  if [[ -f ${OMARCHY_TEST_QS_STATE:-}.locked ]]; then
    printf 'eval locked %s\n' "${2:-}" >>"$OMARCHY_TEST_DISPATCH_LOG"
  else
    printf 'eval unlocked %s\n' "${2:-}" >>"$OMARCHY_TEST_DISPATCH_LOG"
  fi
  printf 'ok\n'
  if [[ ${OMARCHY_TEST_INTERRUPT_DELAY:-0} == "1" && $2 == *"lockdead_screen_delay = 0 "* ]]; then
    kill -TERM "$PPID"
  fi
elif [[ ${1:-} == "dispatch" && ${2:-} == hl.dsp.exec_cmd* ]]; then
  printf '%s\n' "${2:-}" >>"$OMARCHY_TEST_DISPATCH_LOG"
  OMARCHY_PATH="$OMARCHY_TEST_SESSION_PATH" \
    env -u OMARCHY_TEST_TRANSIENT_ENV omarchy-launch-shell
  printf 'ok\n'
elif [[ ${1:-} == "dispatch" ]]; then
  exit 1
fi
SH

# Keep the test hermetic where journald has no usable stream socket.
cat >"$restart_bin/systemd-cat" <<'SH'
#!/bin/bash

while (( $# > 0 )); do
  [[ $1 == "--" ]] && { shift; break; }
  shift
done
exec "$@"
SH

cat >"$restart_bin/systemctl" <<'SH'
#!/bin/bash

if [[ ${1:-} == "--user" && ${2:-} == "show-environment" ]]; then
  printf 'OMARCHY_PATH=%s\n' "$OMARCHY_TEST_SESSION_PATH"
  [[ -n ${OMARCHY_TEST_SESSION_RUNTIME_DIR:-} ]] && printf 'XDG_RUNTIME_DIR=%s\n' "$OMARCHY_TEST_SESSION_RUNTIME_DIR"
elif [[ ${1:-} == "--user" && ${2:-} == "try-restart" ]]; then
  exit 0
else
  exit 1
fi
SH

cat >"$restart_bin/busctl" <<'SH'
#!/bin/bash
if [[ -z ${OMARCHY_TEST_NOTIFICATION_CHECKS:-} ]]; then
  echo 'b false'
else
  checks=0
  [[ ! -f $OMARCHY_TEST_NOTIFICATION_CHECKS ]] || read -r checks <"$OMARCHY_TEST_NOTIFICATION_CHECKS"
  (( checks += 1 ))
  printf '%s\n' "$checks" >"$OMARCHY_TEST_NOTIFICATION_CHECKS"
  # The service was running before the restart and, when asked to, never
  # comes back afterwards.
  if [[ ${OMARCHY_TEST_NOTIFICATIONS_DIE:-0} == 1 ]]; then
    (( checks == 1 )) && echo 'b true' || echo 'b false'
    exit 0
  fi
  if (( checks == 1 || checks >= 4 )); then
    echo 'b true'
  else
    echo 'b false'
  fi
fi
SH

chmod +x "$restart_bin/qs" "$restart_bin/quickshell" "$restart_bin/hyprctl" "$restart_bin/systemd-cat" "$restart_bin/systemctl" "$restart_bin/busctl"
