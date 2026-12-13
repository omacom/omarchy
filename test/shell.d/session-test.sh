#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Regression tests for the native systemd user session (omarchy-system-session)
# and scoped application launcher (omarchy-launch-app) that replace uwsm.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# 1. omarchy-launch-app unit naming, escaping, properties, service mode, and guards
stubs="$test_tmp/stubs"
mkdir -p "$stubs"
run_log="$test_tmp/systemd-run.args"

cat >"$stubs/systemd-run" <<'STUB'
#!/bin/bash
printf '%s\0' "$@" >"$TEST_RUN_LOG"
STUB
chmod +x "$stubs/systemd-run"

run_app() {
  rm -f "$run_log"
  env PATH="$stubs:/usr/bin" XDG_CURRENT_DESKTOP=Hyprland TEST_RUN_LOG="$run_log" \
    "$ROOT/bin/omarchy-launch-app" "$@"
}

# Scope launch with dashed binary name + OOMPolicy=continue
run_app -p OOMPolicy=continue -- /usr/bin/google-chrome-stable --new-window "https://example.com"
mapfile -d '' -t args <"$run_log"
unit_arg=""
for a in "${args[@]}"; do
  [[ $a == --unit=* ]] && unit_arg=${a#--unit=}
done
[[ $unit_arg =~ ^app-Hyprland-google\\x2dchrome\\x2dstable-[0-9]+\.scope$ ]] ||
  fail "escapes dashed binary name in scope unit like systemd-escape" "$unit_arg"
unescaped=$(systemd-escape --unescape -- "${unit_arg%.scope}")
[[ $unescaped == app/Hyprland/google-chrome-stable/* ]] ||
  fail "scope unit round-trips through systemd-escape --unescape" "$unescaped"
printf '%s\n' "${args[@]}" | grep -qx -- '--scope' || fail "defaults to --scope"
printf '%s\n' "${args[@]}" | grep -qx -- '--slice=app-graphical.slice' || fail "defaults to app-graphical.slice"
printf '%s\n' "${args[@]}" | grep -qx -- '--property=OOMPolicy=continue' || fail "forwards -p property"
[[ ${args[-3]} == "/usr/bin/google-chrome-stable" && ${args[-1]} == "https://example.com" ]] ||
  fail "preserves command and arguments after --" "${args[*]}"

# gtk-launch derives the desktop entry ID as the unit app segment
run_app -- gtk-launch -- dev.zed.Zed.desktop
mapfile -d '' -t args <"$run_log"
unit_arg=""
for a in "${args[@]}"; do
  [[ $a == --unit=* ]] && unit_arg=${a#--unit=}
done
[[ $unit_arg =~ ^app-Hyprland-dev\.zed\.Zed-[0-9]+\.scope$ ]] ||
  fail "gtk-launch derives desktop entry ID without .desktop suffix" "$unit_arg"

# Empty command rejected cleanly with exit 2
rc=0
run_app -- "" 2>/dev/null || rc=$?
[[ $rc == "2" ]] || fail "rejects empty command with exit 2" "rc=$rc"
rc=0
run_app 2>/dev/null || rc=$?
[[ $rc == "2" ]] || fail "rejects missing command with exit 2" "rc=$rc"
pass "omarchy-launch-app names scopes cleanly, forwards properties, and rejects empty commands"

# 2. omarchy-system-session start, finalize, stop, cleanup-env
sess_stubs="$test_tmp/sess-stubs"
sess_home="$test_tmp/home"
sess_cfg="$sess_home/.config"
sess_sys_env="$test_tmp/sys-env.d"
sess_run="$test_tmp/runtime"
sess_log="$test_tmp/sess.log"
mkdir -p "$sess_stubs" "$sess_cfg/uwsm/env.d" "$sess_cfg/uwsm/env-hyprland.d" "$sess_sys_env" "$sess_run/systemd"

cat >"$sess_sys_env/10-base" <<'EOF'
export TEST_ORDER="sys"
export TEST_SYS_ONLY="from-sys"
EOF
cat >"$sess_cfg/uwsm/env" <<'EOF'
export TEST_ORDER="${TEST_ORDER}:env"
export TEST_UNSET_OK="$UNDEFINED_USER_VAR_SHOULD_NOT_FAIL"
EOF
cat >"$sess_cfg/uwsm/env.d/50-user" <<'EOF'
export TEST_ORDER="${TEST_ORDER}:env.d"
export TEST_USER_CUSTOM="hello"
export LC_TIME=C
EOF
cat >"$sess_cfg/uwsm/env.d/99-skip.disabled" <<'EOF'
export TEST_SKIPPED="disabled"
EOF
cat >"$sess_cfg/uwsm/env.d/99-skip.broken" <<'EOF'
export TEST_SKIPPED="broken"
EOF
cat >"$sess_cfg/uwsm/env-hyprland" <<'EOF'
export TEST_ORDER="${TEST_ORDER}:hyprland"
EOF
cat >"$sess_cfg/uwsm/env-hyprland.d/10-desktop" <<'EOF'
export TEST_ORDER="${TEST_ORDER}:hyprland.d"
EOF

cat >"$sess_stubs/systemctl" <<'STUB'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$TEST_SESS_LOG"
case "$2" in
  import-environment | unset-environment)
    declare -A seen=()
    for v in "${@:3}"; do
      [[ ! -v seen[$v] ]] || exit 1
      seen["$v"]=1
    done
    ;;
esac
if [[ $1 == "--user" && $2 == "start" && $3 == "--wait" && -n ${TEST_WAIT_HOLD_FILE:-} ]]; then
  touch "$TEST_WAIT_HOLD_FILE.started"
  while [[ ! -e $TEST_WAIT_HOLD_FILE.release ]]; do
    sleep 0.02
  done
  exit 0
fi
if [[ $1 == "--user" && $2 == "start" && $3 == "--no-block" && $4 == "omarchy-session-shutdown.target" && -n ${TEST_WAIT_HOLD_FILE:-} ]]; then
  touch "$TEST_WAIT_HOLD_FILE.release"
fi
if [[ $1 == "--user" && $2 == "import-environment" ]]; then
  shift 2
  for v in "$@"; do
    printf 'IMPORT %s=%s\n' "$v" "${!v-}" >>"$TEST_SESS_LOG"
  done
fi
exit 0
STUB
cat >"$sess_stubs/dbus-update-activation-environment" <<'STUB'
#!/bin/bash
printf 'dbus-update %s\n' "$*" >>"$TEST_SESS_LOG"
exit 0
STUB
cat >"$sess_stubs/systemd-notify" <<'STUB'
#!/bin/bash
printf 'systemd-notify %s (socket=%s)\n' "$*" "${NOTIFY_SOCKET:-}" >>"$TEST_SESS_LOG"
exit 0
STUB
chmod +x "$sess_stubs"/*

run_session() {
  env -u NOTIFY_SOCKET \
    PATH="$sess_stubs:/usr/bin" \
    HOME="$sess_home" \
    XDG_CONFIG_HOME="$sess_cfg" \
    XDG_RUNTIME_DIR="$sess_run" \
    XDG_SEAT=seat0 XDG_VTNR=1 XDG_SESSION_ID=3 XDG_SESSION_CLASS=user LC_TIME=POSIX \
    OMARCHY_SESSION_SYS_ENV_DIR="$sess_sys_env" \
    TEST_SESS_LOG="$sess_log" \
    "$ROOT/bin/omarchy-system-session" "$@"
}

: >"$sess_log"
run_session start
grep -qxF 'IMPORT TEST_ORDER=sys:env:env.d:hyprland:hyprland.d' "$sess_log" ||
  fail "sources system env.d, uwsm/env, uwsm/env.d, uwsm/env-hyprland, and uwsm/env-hyprland.d in order" "$(<"$sess_log")"
! grep -q 'TEST_SKIPPED' "$sess_log" ||
  fail "skips .disabled and .broken env fragments" "$(<"$sess_log")"
grep -qxF 'IMPORT TEST_USER_CUSTOM=hello' "$sess_log" ||
  fail "imports user custom env vars into systemd --user" "$(<"$sess_log")"
grep -qxF 'IMPORT XDG_CURRENT_DESKTOP=Hyprland' "$sess_log" ||
  fail "exports XDG_CURRENT_DESKTOP=Hyprland" "$(<"$sess_log")"
grep -qxF 'IMPORT XDG_SEAT=seat0' "$sess_log" ||
  fail "imports the graphical seat from the login environment" "$(<"$sess_log")"
grep -qxF 'systemctl --user start --wait omarchy-hyprland.service' "$sess_log" ||
  fail "starts and waits on static omarchy-hyprland.service without daemon-reload" "$(<"$sess_log")"
! grep -q 'daemon-reload' "$sess_log" ||
  fail "start never calls daemon-reload" "$(<"$sess_log")"

cleanup_file="$sess_run/omarchy-session-cleanup-vars"
[[ -f $cleanup_file ]] || fail "records cleanup vars file"
grep -qxF 'TEST_USER_CUSTOM' "$cleanup_file" || fail "cleanup list includes session-added vars"
! grep -qxF 'PATH' "$cleanup_file" || fail "cleanup list does not unset PATH"
! grep -qxF 'HOME' "$cleanup_file" || fail "cleanup list does not unset HOME"

# finalize updates D-Bus + systemd activation env and notifies systemd ready
python3 -c '
import socket, sys
s = socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM)
s.bind(sys.argv[1])
' "$sess_run/systemd/notify"
: >"$sess_log"
run_session finalize
grep -qxF 'dbus-update --systemd --all' "$sess_log" ||
  fail "finalize updates systemd and D-Bus activation environment" "$(<"$sess_log")"
grep -qxF "systemd-notify --ready (socket=$sess_run/systemd/notify)" "$sess_log" ||
  fail "finalize signals systemd-notify --ready" "$(<"$sess_log")"

# Logout still stops a session started before the update.
: >"$sess_log"
run_session stop
grep -qxF 'systemctl --user stop omarchy-session.target omarchy-hyprland.service wayland-session@*.target wayland-wm@*.service' "$sess_log" ||
  fail "stop covers both the native session and an active uwsm session" "$(<"$sess_log")"

# cleanup-env unsets recorded + always-cleaned vars and removes cleanup file
: >"$sess_log"
run_session cleanup-env
grep -q '^systemctl --user unset-environment .*TEST_USER_CUSTOM' "$sess_log" ||
  fail "cleanup-env unsets recorded session vars" "$(<"$sess_log")"
grep -q '^systemctl --user unset-environment .*WAYLAND_DISPLAY' "$sess_log" ||
  fail "cleanup-env unsets WAYLAND_DISPLAY" "$(<"$sess_log")"
grep -Eq '^systemctl --user unset-environment .* LC_TIME( |$)' "$sess_log" ||
  fail "cleanup-env unsets the locale overridden at login" "$(<"$sess_log")"
for var in XDG_SEAT XDG_VTNR XDG_SESSION_ID XDG_SESSION_CLASS; do
  grep -Eq "^systemctl --user unset-environment .* ${var}( |$)" "$sess_log" ||
    fail "cleanup-env unsets the login's $var" "$(<"$sess_log")"
done
[[ ! -e $cleanup_file ]] || fail "cleanup-env removes cleanup-vars file"

# SIGTERM interrupts the session wait and triggers omarchy-session-shutdown.target
hold_file="$test_tmp/wait-hold"
: >"$sess_log"
TEST_WAIT_HOLD_FILE="$hold_file" \
  env -u NOTIFY_SOCKET \
    PATH="$sess_stubs:/usr/bin" \
    HOME="$sess_home" \
    XDG_CONFIG_HOME="$sess_cfg" \
    XDG_RUNTIME_DIR="$sess_run" \
    XDG_SEAT=seat0 XDG_VTNR=1 XDG_SESSION_ID=3 XDG_SESSION_CLASS=user LC_TIME=POSIX \
    OMARCHY_SESSION_SYS_ENV_DIR="$sess_sys_env" \
    TEST_SESS_LOG="$sess_log" \
    "$ROOT/bin/omarchy-system-session" start &
sess_pid=$!
for (( i = 0; i < 100; i++ )); do
  [[ -e $hold_file.started ]] && break
  sleep 0.02
done
[[ -e $hold_file.started ]] || fail "session start reached systemctl --wait"
kill -TERM "$sess_pid"
wait "$sess_pid" || true
grep -qxF 'systemctl --user start --no-block omarchy-session-shutdown.target' "$sess_log" ||
  fail "SIGTERM interrupts session wait and triggers omarchy-session-shutdown.target" "$(<"$sess_log")"

pass "omarchy-system-session handles env layering, start, finalize, stop, cleanup-env, and signal teardown"
