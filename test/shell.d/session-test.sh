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

# Long non-ASCII desktop ID stays within systemd's 255-byte unit-name limit
long_cjk="日本語の長いウェブアプリケーション名テスト用デスクトップID.desktop"
run_app -- gtk-launch -- "$long_cjk"
mapfile -d '' -t args <"$run_log"
unit_arg=""
for a in "${args[@]}"; do
  [[ $a == --unit=* ]] && unit_arg=${a#--unit=}
done
(( ${#unit_arg} <= 255 )) || fail "caps long non-ASCII scope name at <= 255 bytes" "len=${#unit_arg} unit=$unit_arg"
[[ $unit_arg =~ ^app-Hyprland-.+_[0-9a-f]{8}-[0-9]+\.scope$ ]] ||
  fail "truncated scope name ends with 8-char hash and PID suffix" "$unit_arg"
systemd-escape --unescape -- "${unit_arg%.scope}" >/dev/null ||
  fail "truncated scope name has no broken \\xHH escape sequence" "$unit_arg"

# Empty command rejected cleanly with exit 2
rc=0
run_app -- "" 2>/dev/null || rc=$?
[[ $rc == "2" ]] || fail "rejects empty command with exit 2" "rc=$rc"
rc=0
run_app 2>/dev/null || rc=$?
[[ $rc == "2" ]] || fail "rejects missing command with exit 2" "rc=$rc"
# Terminal emulator desktop entries launched via gtk-launch get OOMPolicy=continue
# unless the caller already passed an explicit OOMPolicy property.
xdg_home="$test_tmp/xdg-home"
xdg_sys="$test_tmp/xdg-sys"
mkdir -p "$xdg_home/applications" "$xdg_sys/applications"

cat >"$xdg_sys/applications/foot.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Foot
Exec=foot
Terminal=false
Categories=System;TerminalEmulator;
DESKTOP

cat >"$xdg_sys/applications/btop.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=btop
Exec=btop
Terminal=true
Categories=System;Monitor;
DESKTOP

cat >"$xdg_sys/applications/browser.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Browser
Exec=browser
Terminal=false
Categories=Network;WebBrowser;NotTerminalEmulator;

[Desktop Action Terminal]
Name=Decoy
Categories=TerminalEmulator;
DESKTOP

run_app_xdg() {
  rm -f "$run_log"
  env PATH="$stubs:/usr/bin" XDG_CURRENT_DESKTOP=Hyprland TEST_RUN_LOG="$run_log"     XDG_DATA_HOME="$xdg_home" XDG_DATA_DIRS="$xdg_sys"     "$ROOT/bin/omarchy-launch-app" "$@"
}

run_app_xdg -- gtk-launch -- foot.desktop
mapfile -d '' -t args <"$run_log"
printf '%s\n' "${args[@]}" | grep -qx -- '--property=OOMPolicy=continue' ||
  fail "gtk-launch of TerminalEmulator desktop entry sets OOMPolicy=continue" "${args[*]}"

run_app_xdg -- gtk-launch foot
mapfile -d '' -t args <"$run_log"
printf '%s\n' "${args[@]}" | grep -qx -- '--property=OOMPolicy=continue' ||
  fail "gtk-launch without .desktop suffix also sets OOMPolicy=continue for TerminalEmulator" "${args[*]}"

run_app_xdg -- gtk-launch -- btop.desktop
mapfile -d '' -t args <"$run_log"
printf '%s\n' "${args[@]}" | grep -qx -- '--property=OOMPolicy=continue' ||
  fail "gtk-launch of Terminal=true desktop entry sets OOMPolicy=continue" "${args[*]}"

run_app_xdg -- gtk-launch -- browser.desktop
mapfile -d '' -t args <"$run_log"
if printf '%s\n' "${args[@]}" | grep -q '^--property=OOMPolicy='; then
  fail "non-terminal desktop entry does not get OOMPolicy=continue" "${args[*]}"
fi

# Explicit -p OOMPolicy=... is preserved and not overridden or duplicated.
run_app_xdg -p OOMPolicy=stop -- gtk-launch -- foot.desktop
mapfile -d '' -t args <"$run_log"
[[ $(printf '%s\n' "${args[@]}" | grep -c '^--property=OOMPolicy=') == "1" ]] ||
  fail "explicit OOMPolicy is not duplicated for terminal desktop entries" "${args[*]}"
printf '%s\n' "${args[@]}" | grep -qx -- '--property=OOMPolicy=stop' ||
  fail "explicit OOMPolicy=stop is preserved for terminal desktop entries" "${args[*]}"

# XDG_DATA_HOME shadows XDG_DATA_DIRS, so the first matching desktop entry wins.
cat >"$xdg_home/applications/foot.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Foot Override
Exec=foot
Terminal=false
Categories=Utility;
DESKTOP
run_app_xdg -- gtk-launch -- foot.desktop
mapfile -d '' -t args <"$run_log"
if printf '%s\n' "${args[@]}" | grep -q '^--property=OOMPolicy='; then
  fail "user XDG_DATA_HOME override without TerminalEmulator shadows system entry" "${args[*]}"
fi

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
export TEST_INHERITED="overridden"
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
  for (( i = 0; i < 250; i++ )); do
    [[ ! -e $TEST_WAIT_HOLD_FILE.release ]] || exit 0
    sleep 0.02
  done
  exit 124
fi
if [[ $1 == "--user" && $2 == "start" && $3 == "omarchy-session-shutdown.target" && -n ${TEST_WAIT_HOLD_FILE:-} ]]; then
  touch "$TEST_WAIT_HOLD_FILE.release"
fi
if [[ $1 == "--user" && $2 == "show-environment" ]]; then
  if [[ -f ${TEST_SHOW_ENV_FILE:-} ]]; then
    cat "$TEST_SHOW_ENV_FILE"
  fi
  exit 0
fi
if [[ $1 == "--user" && $2 == "import-environment" ]]; then
  [[ ${TEST_FAIL_IMPORT:-0} != "1" ]] || exit 1
  shift 2
  for v in "$@"; do
    printf 'IMPORT %s=%s\n' "$v" "${!v-}" >>"$TEST_SESS_LOG"
    if [[ -n ${TEST_SHOW_ENV_FILE:-} ]]; then
      printf '%s=%s\n' "$v" "${!v-}" >>"$TEST_SHOW_ENV_FILE"
    fi
  done
fi
exit 0
STUB
cat >"$sess_stubs/dbus-update-activation-environment" <<'STUB'
#!/bin/bash
printf 'dbus-update %s\n' "$*" >>"$TEST_SESS_LOG"
[[ ${TEST_FAIL_DBUS:-0} != "1" ]] || exit 1
if [[ -n ${TEST_SHOW_ENV_FILE:-} && $1 == "--systemd" ]]; then
  shift
  if [[ $1 == "--all" ]]; then
    [[ -n ${WAYLAND_DISPLAY:-} ]] && printf 'WAYLAND_DISPLAY=%s\n' "$WAYLAND_DISPLAY" >>"$TEST_SHOW_ENV_FILE"
  else
    for v in "$@"; do
      printf '%s=%s\n' "$v" "${!v-}" >>"$TEST_SHOW_ENV_FILE"
    done
  fi
fi
exit 0
STUB
cat >"$sess_stubs/hyprctl" <<'STUB'
#!/bin/bash
[[ $1 == "instances" && $2 == "-j" ]] || exit 1
printf '%s\n' "${TEST_HYPR_INSTANCES:-[]}"
STUB
chmod +x "$sess_stubs"/*

run_session() {
  env -u NOTIFY_SOCKET \
    PATH="$sess_stubs:/usr/bin" \
    HOME="$sess_home" \
    XDG_CONFIG_HOME="$sess_cfg" \
    XDG_RUNTIME_DIR="$sess_run" \
    XDG_SEAT=seat0 XDG_VTNR=1 XDG_SESSION_ID=3 XDG_SESSION_CLASS=user LC_TIME=POSIX TEST_INHERITED=login \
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
grep -qxF 'TEST_INHERITED' "$cleanup_file" || fail "cleanup list includes overridden inherited vars"
! grep -qxF 'PATH' "$cleanup_file" || fail "cleanup list does not unset PATH"
! grep -qxF 'HOME' "$cleanup_file" || fail "cleanup list does not unset HOME"

# finalize updates D-Bus + systemd activation env, and fails if both importers fail
show_env_file="$test_tmp/show-env"
: >"$show_env_file"
: >"$sess_log"
TEST_SHOW_ENV_FILE="$show_env_file" WAYLAND_DISPLAY=wayland-1 run_session finalize
grep -qxF 'dbus-update --systemd --all' "$sess_log" ||
  fail "finalize updates systemd and D-Bus activation environment" "$(<"$sess_log")"

if TEST_FAIL_DBUS=1 TEST_FAIL_IMPORT=1 run_session finalize 2>/dev/null; then
  fail "finalize fails when both D-Bus and systemctl import fail"
fi

# wait-ready passes immediately when WAYLAND_DISPLAY is already published
TEST_SHOW_ENV_FILE="$show_env_file" OMARCHY_SESSION_WAIT_STEPS=2 OMARCHY_SESSION_WAIT_DELAY=0.01 \
  run_session wait-ready || fail "wait-ready succeeds when WAYLAND_DISPLAY is present"

# wait-ready uses the compositor's own sockets when a custom config skipped finalize
: >"$show_env_file"
: >"$sess_log"
mkdir -p "$sess_run/hypr/test-sig-1" "$sess_run/hypr/test-sig-9"
python3 -c '
import socket, sys
for p in sys.argv[1:]:
  s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
  s.bind(p)
' "$sess_run/wayland-1" "$sess_run/hypr/test-sig-1/.socket.sock" \
  "$sess_run/wayland-9" "$sess_run/hypr/test-sig-9/.socket.sock"
TEST_HYPR_INSTANCES='[{"instance":"test-sig-1","wl_socket":"wayland-1","pid":'"$$"'}]' \
TEST_SHOW_ENV_FILE="$show_env_file" OMARCHY_SESSION_WAIT_STEPS=1 OMARCHY_SESSION_WAIT_DELAY=0.01 \
  run_session wait-ready || fail "wait-ready discovers live Wayland and Hyprland sockets"
grep -qxF 'WAYLAND_DISPLAY=wayland-1' "$show_env_file" ||
  fail "wait-ready publishes discovered WAYLAND_DISPLAY" "$(<"$show_env_file")"
grep -qxF 'HYPRLAND_INSTANCE_SIGNATURE=test-sig-1' "$show_env_file" ||
  fail "wait-ready publishes discovered HYPRLAND_INSTANCE_SIGNATURE" "$(<"$show_env_file")"

# wait-ready rejects stale sockets when there is no matching Hyprland instance
rm -f "$sess_run/wayland-1" "$sess_run/hypr/test-sig-1/.socket.sock"
: >"$show_env_file"
if TEST_SHOW_ENV_FILE="$show_env_file" OMARCHY_SESSION_WAIT_STEPS=1 OMARCHY_SESSION_WAIT_DELAY=0.01 \
  run_session wait-ready 2>/dev/null; then
  fail "wait-ready fails when WAYLAND_DISPLAY is unavailable"
fi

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
grep -q '^systemctl --user unset-environment .*TEST_INHERITED' "$sess_log" ||
  fail "cleanup-env unsets overridden inherited vars so next login restores login value" "$(<"$sess_log")"
grep -q '^systemctl --user unset-environment .*WAYLAND_DISPLAY' "$sess_log" ||
  fail "cleanup-env unsets WAYLAND_DISPLAY" "$(<"$sess_log")"
grep -Eq '^systemctl --user unset-environment .* LC_TIME( |$)' "$sess_log" ||
  fail "cleanup-env unsets the locale overridden at login" "$(<"$sess_log")"
for var in XDG_SEAT XDG_VTNR XDG_SESSION_ID XDG_SESSION_CLASS; do
  grep -Eq "^systemctl --user unset-environment .* ${var}( |$)" "$sess_log" ||
    fail "cleanup-env unsets the login's $var" "$(<"$sess_log")"
done
[[ ! -e $cleanup_file ]] || fail "cleanup-env removes cleanup-vars file"

# The login shell and systemctl --wait can receive the same signal.
hold_file="$test_tmp/wait-hold"
: >"$sess_log"
TEST_WAIT_HOLD_FILE="$hold_file" \
  setsid env -u NOTIFY_SOCKET \
    PATH="$sess_stubs:/usr/bin" \
    HOME="$sess_home" \
    XDG_CONFIG_HOME="$sess_cfg" \
    XDG_RUNTIME_DIR="$sess_run" \
    XDG_SEAT=seat0 XDG_VTNR=1 XDG_SESSION_ID=3 XDG_SESSION_CLASS=user LC_TIME=POSIX TEST_INHERITED=login \
    OMARCHY_SESSION_SYS_ENV_DIR="$sess_sys_env" \
    TEST_SESS_LOG="$sess_log" \
    "$ROOT/bin/omarchy-system-session" start &
sess_pid=$!
for (( i = 0; i < 100; i++ )); do
  [[ -e $hold_file.started ]] && break
  sleep 0.02
done
[[ -e $hold_file.started ]] || fail "session start reached systemctl --wait"
kill -TERM -- "-$sess_pid"
session_status=0
wait "$sess_pid" || session_status=$?
(( session_status == 143 )) || fail "session exits with the SIGTERM status" "$session_status"
grep -qxF 'systemctl --user start omarchy-session-shutdown.target' "$sess_log" ||
  fail "process-group SIGTERM waits for the shutdown target" "$(<"$sess_log")"

pass "omarchy-system-session handles env layering, start, finalize, stop, cleanup-env, and signal teardown"
