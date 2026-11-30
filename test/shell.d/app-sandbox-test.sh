#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command bwrap
require_command xdg-dbus-proxy
require_command python3
require_command dbus-daemon
require_command gdbus

RUNNER="$ROOT/bin/omarchy-app-run"

TEST_TMP=$(mktemp -d)
DBUS_PID=""
DBUS_OWNERS_PID=""
TCP_SERVER_PID=""
SOCK_SERVER_PID=""

cleanup() {
  local pid
  for pid in "$DBUS_OWNERS_PID" "$DBUS_PID" "$TCP_SERVER_PID" "$SOCK_SERVER_PID"; do
    if [[ -n $pid ]] && kill -0 "$pid" 2>/dev/null; then
      kill "$pid" 2>/dev/null || true
      wait "$pid" 2>/dev/null || true
    fi
  done
  rm -rf "$TEST_TMP"
  return 0
}
trap cleanup EXIT

FAKE_HOME="$TEST_TMP/home"
FAKE_RUNTIME="$TEST_TMP/runtime"
APPS_DIR="$TEST_TMP/apps"
STATE_DIR="$TEST_TMP/state"
UID_NUM=$(id -u)

mkdir -p \
  "$FAKE_HOME/.ssh" \
  "$FAKE_HOME/.claude" \
  "$FAKE_HOME/.local/state/omarchy/current/theme" \
  "$FAKE_HOME/.config/omarchy" \
  "$FAKE_RUNTIME/pulse" \
  "$FAKE_RUNTIME/hypr/fake-sig" \
  "$APPS_DIR" \
  "$STATE_DIR"
chmod 0700 "$FAKE_RUNTIME"

# Host secrets that a sandboxed app must never read.
printf 'TOP_SECRET_SSH_KEY\n' >"$FAKE_HOME/.ssh/secret"
printf 'TOP_SECRET_CLAUDE_CRED\n' >"$FAKE_HOME/.claude/creds"
printf 'HOST_PRIVATE_NOTE\n' >"$FAKE_HOME/host-note.txt"

# Host Omarchy state that a sandboxed app must be able to read read-only.
printf 'accent = "#7aa2f7"\n' >"$FAKE_HOME/.local/state/omarchy/current/theme/colors.toml"
printf 'rounding = 8\n' >"$FAKE_HOME/.local/state/omarchy/current/theme/ui.toml"
printf 'da\n' >"$FAKE_HOME/.config/omarchy/language"

# Create real dummy Unix sockets in FAKE_RUNTIME for Wayland, audio, Hyprland, and omarchy-shell.
python3 - "$FAKE_RUNTIME" <<'PY' &
import os
import signal
import socket
import sys
import time

runtime = sys.argv[1]
paths = [
    os.path.join(runtime, "wayland-test"),
    os.path.join(runtime, "pipewire-0"),
    os.path.join(runtime, "pulse", "native"),
    os.path.join(runtime, "hypr", "fake-sig", ".socket.sock"),
    os.path.join(runtime, "omarchy-shell-deadbeef.sock"),
]
socks = []
for path in paths:
    if os.path.exists(path):
        os.unlink(path)
    s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    s.bind(path)
    s.listen(1)
    socks.append(s)

signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
while True:
    time.sleep(60)
PY
SOCK_SERVER_PID=$!

for _ in {1..50}; do
  [[ -S $FAKE_RUNTIME/omarchy-shell-deadbeef.sock ]] && break
  sleep 0.05
done
[[ -S $FAKE_RUNTIME/wayland-test ]] || fail "dummy Wayland socket created"

# Start a host localhost TCP server to verify network namespace isolation.
TCP_PORT_FILE="$TEST_TMP/tcp.port"
python3 - "$TCP_PORT_FILE" <<'PY' &
import signal
import socket
import sys

port_file = sys.argv[1]
srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
srv.bind(("127.0.0.1", 0))
srv.listen(8)
port = srv.getsockname()[1]
with open(port_file, "w") as fh:
    fh.write(str(port))

signal.signal(signal.SIGTERM, lambda *_: sys.exit(0))
while True:
    conn, _ = srv.accept()
    try:
        conn.sendall(b"HOST_TCP_REACHED\n")
    finally:
        conn.close()
PY
TCP_SERVER_PID=$!

for _ in {1..50}; do
  [[ -s $TCP_PORT_FILE ]] && break
  sleep 0.05
done
TCP_PORT=$(<"$TCP_PORT_FILE")
[[ -n $TCP_PORT ]] || fail "host TCP test server started"

# Start a real private D-Bus session bus and own test names on it.
DBUS_ADDR_FILE="$TEST_TMP/dbus.addr"
DBUS_PID_FILE="$TEST_TMP/dbus.pid"
dbus-daemon --session --fork --print-address=3 --print-pid=4 3>"$DBUS_ADDR_FILE" 4>"$DBUS_PID_FILE"
DBUS_ADDR=$(<"$DBUS_ADDR_FILE")
DBUS_PID=$(<"$DBUS_PID_FILE")
[[ -n $DBUS_ADDR && -n $DBUS_PID ]] || fail "private dbus-daemon started"

DBUS_READY_FILE="$TEST_TMP/dbus-owners.ready"
DBUS_SESSION_BUS_ADDRESS="$DBUS_ADDR" python3 - "$DBUS_READY_FILE" <<'PY' &
import signal
import sys
from gi.repository import Gio, GLib

ready_file = sys.argv[1]
bus = Gio.bus_get_sync(Gio.BusType.SESSION, None)
names = [
    "org.freedesktop.portal.Desktop",
    "org.freedesktop.Notifications",
    "org.freedesktop.secrets",
]
owned = set()
loop = GLib.MainLoop()


def on_acquired(_conn, name):
    owned.add(name)
    if len(owned) == len(names):
        with open(ready_file, "w") as fh:
            fh.write("ready\n")


for name in names:
    Gio.bus_own_name_on_connection(
        bus,
        name,
        Gio.BusNameOwnerFlags.NONE,
        on_acquired,
        None,
    )

signal.signal(signal.SIGTERM, lambda *_: loop.quit())
loop.run()
PY
DBUS_OWNERS_PID=$!

for _ in {1..50}; do
  [[ -s $DBUS_READY_FILE ]] && break
  sleep 0.05
done
[[ -s $DBUS_READY_FILE ]] || fail "mock D-Bus services registered"

install_fake_app() {
  local app_id="$1"
  local app_name="$2"
  local manifest_perms="$3"
  local lock_perms="$4"
  local app_dir="$APPS_DIR/$app_id"
  local lock_dir="$STATE_DIR/$app_id"

  rm -rf "$app_dir" "$lock_dir"
  mkdir -p "$app_dir/bin" "$app_dir/share" "$app_dir/data" "$app_dir/config" "$app_dir/cache" "$lock_dir"

  cat >"$app_dir/omarchy-app.toml" <<TOML
name = "$app_name"
display_name = "Probe App"
version = "1.0.0"
description = "Adversarial sandbox probe"
permissions = $manifest_perms
TOML

  cat >"$lock_dir/lock.json" <<JSON
{
  "id": "$app_id",
  "name": "$app_name",
  "approved_permissions": $lock_perms
}
JSON

  printf '<svg xmlns="http://www.w3.org/2000/svg"></svg>\n' >"$app_dir/share/$app_name.svg"

  cat >"$app_dir/bin/$app_name" <<'SH'
#!/bin/bash
set -euo pipefail

mode="${1:-}"
shift || true

case "$mode" in
  echo-args)
    printf '%s\n' "$@"
    ;;
  probe-isolation)
    host_home="$1"
    tcp_port="$2"
    uid_num=$(id -u)

    # 1. Host secrets must be unreadable via both $HOME and literal host path.
    for secret in \
      "$HOME/.ssh/secret" \
      "$HOME/.claude/creds" \
      "$HOME/host-note.txt" \
      "$host_home/.ssh/secret" \
      "$host_home/.claude/creds" \
      "$host_home/host-note.txt"; do
      if [[ -e $secret ]]; then
        echo "ESCAPE: host secret visible: $secret" >&2
        exit 10
      fi
    done

    # 2. Read-only targets must reject writes.
    if ( : >"$host_home/escape.txt" ) 2>/dev/null; then
      echo "ESCAPE: wrote to host home" >&2
      exit 11
    fi
    if ( : >/app/escape.txt ) 2>/dev/null; then
      echo "ESCAPE: wrote to /app" >&2
      exit 12
    fi
    if ( : >/app/bin/escape.txt ) 2>/dev/null; then
      echo "ESCAPE: wrote to /app/bin" >&2
      exit 13
    fi
    if ( : >/home/app/.local/state/omarchy/current/theme/escape.txt ) 2>/dev/null; then
      echo "ESCAPE: wrote to theme dir" >&2
      exit 14
    fi
    if ( : >/home/app/.config/omarchy/escape.txt ) 2>/dev/null; then
      echo "ESCAPE: wrote to omarchy config dir" >&2
      exit 15
    fi
    if ( : >/escape.txt ) 2>/dev/null; then
      echo "ESCAPE: wrote to rootfs" >&2
      exit 16
    fi

    # 3. Dangerous host environment variables must be absent.
    for forbidden in HYPRLAND_INSTANCE_SIGNATURE DISPLAY XAUTHORITY SSH_AUTH_SOCK SECRET_API_KEY; do
      if [[ -n ${!forbidden:-} ]]; then
        echo "ESCAPE: forbidden env var set: $forbidden" >&2
        exit 17
      fi
    done

    # 4. Safe environment and software rendering defaults must be present.
    [[ $HOME == "/home/app" ]] || { echo "BAD HOME=$HOME" >&2; exit 18; }
    [[ $XDG_DATA_HOME == "/home/app/.local/share" ]] || { echo "BAD XDG_DATA_HOME" >&2; exit 18; }
    [[ $XDG_CONFIG_HOME == "/home/app/.config" ]] || { echo "BAD XDG_CONFIG_HOME" >&2; exit 18; }
    [[ $XDG_CACHE_HOME == "/home/app/.cache" ]] || { echo "BAD XDG_CACHE_HOME" >&2; exit 18; }
    [[ $QT_QPA_PLATFORM == "wayland" ]] || { echo "BAD QT_QPA_PLATFORM" >&2; exit 18; }
    [[ ${LIBGL_ALWAYS_SOFTWARE:-} == "1" ]] || { echo "BAD LIBGL_ALWAYS_SOFTWARE" >&2; exit 18; }
    [[ ${QT_QUICK_BACKEND:-} == "software" ]] || { echo "BAD QT_QUICK_BACKEND" >&2; exit 18; }
    [[ ${LANG:-} == "en_US.UTF-8" ]] || { echo "BAD LANG" >&2; exit 18; }
    [[ ${WAYLAND_DISPLAY:-} == "wayland-test" ]] || { echo "BAD WAYLAND_DISPLAY" >&2; exit 18; }

    # 5. Wayland socket ONLY; no Hyprland, omarchy-shell, or audio sockets.
    [[ -S /run/user/$uid_num/wayland-test ]] || { echo "MISSING wayland socket" >&2; exit 19; }
    [[ ! -e /run/user/$uid_num/hypr ]] || { echo "ESCAPE: hypr runtime visible" >&2; exit 19; }
    [[ ! -e /run/user/$uid_num/omarchy-shell-deadbeef.sock ]] || { echo "ESCAPE: omarchy-shell socket visible" >&2; exit 19; }
    [[ ! -e /run/user/$uid_num/pipewire-0 ]] || { echo "ESCAPE: pipewire socket visible without audio" >&2; exit 19; }
    [[ ! -e /run/user/$uid_num/pulse/native ]] || { echo "ESCAPE: pulse socket visible without audio" >&2; exit 19; }
    [[ ! -e /dev/dri ]] || { echo "ESCAPE: /dev/dri visible without gpu" >&2; exit 19; }
    [[ ! -e /etc/resolv.conf ]] || { echo "ESCAPE: /etc/resolv.conf visible without network" >&2; exit 19; }
    [[ ! -e /etc/machine-id ]] || { echo "ESCAPE: /etc/machine-id visible" >&2; exit 19; }

    # 6. Nested user namespace creation must be disabled.
    if unshare --user /bin/true 2>/dev/null; then
      echo "ESCAPE: nested userns allowed" >&2
      exit 20
    fi

    # 7. Network must be isolated (cannot reach host loopback listener).
    if python3 - "$tcp_port" <<'PY' 2>/dev/null
import socket, sys
s = socket.create_connection(("127.0.0.1", int(sys.argv[1])), timeout=1)
s.close()
PY
    then
      echo "ESCAPE: reached host TCP server without network permission" >&2
      exit 21
    fi

    # 8. Omarchy read-only theme and language files must be readable.
    [[ $(<"/home/app/.local/state/omarchy/current/theme/colors.toml") == 'accent = "#7aa2f7"' ]] || { echo "BAD colors.toml" >&2; exit 22; }
    [[ $(<"/home/app/.local/state/omarchy/current/theme/ui.toml") == "rounding = 8" ]] || { echo "BAD ui.toml" >&2; exit 22; }
    [[ $(<"/home/app/.config/omarchy/language") == "da" ]] || { echo "BAD language" >&2; exit 22; }

    # 9. Private app data/config/cache dirs must be writable.
    printf 'persisted-data\n' >/home/app/.local/share/state.txt
    printf 'persisted-config\n' >/home/app/.config/prefs.toml
    printf 'persisted-cache\n' >/home/app/.cache/entry.bin

    echo "ISOLATION_OK"
    ;;
  probe-network)
    tcp_port="$1"
    python3 - "$tcp_port" <<'PY'
import socket, sys
with socket.create_connection(("127.0.0.1", int(sys.argv[1])), timeout=2) as s:
    data = s.recv(64).decode("utf-8").strip()
    print(data)
PY
    ;;
  probe-audio)
    uid_num=$(id -u)
    [[ -S /run/user/$uid_num/pipewire-0 ]] || { echo "MISSING pipewire-0" >&2; exit 30; }
    [[ -S /run/user/$uid_num/pulse/native ]] || { echo "MISSING pulse/native" >&2; exit 31; }
    [[ ${PULSE_SERVER:-} == "unix:/run/user/$uid_num/pulse/native" ]] || { echo "BAD PULSE_SERVER" >&2; exit 32; }
    echo "AUDIO_OK"
    ;;
  probe-dbus)
    uid_num=$(id -u)
    [[ ${DBUS_SESSION_BUS_ADDRESS:-} == "unix:path=/run/user/$uid_num/bus" ]] || {
      echo "BAD DBUS_SESSION_BUS_ADDRESS=${DBUS_SESSION_BUS_ADDRESS:-}" >&2
      exit 40
    }
    for name in org.freedesktop.portal.Desktop org.freedesktop.Notifications org.freedesktop.secrets; do
      res=$(gdbus call --session --dest org.freedesktop.DBus --object-path /org/freedesktop/DBus \
        --method org.freedesktop.DBus.NameHasOwner "$name")
      printf '%s=%s\n' "$name" "$res"
    done
    ;;
  probe-wayland-unset)
    if [[ -n ${WAYLAND_DISPLAY:-} ]]; then
      echo "ESCAPE: traversal WAYLAND_DISPLAY leaked: $WAYLAND_DISPLAY" >&2
      exit 50
    fi
    echo "WAYLAND_TRAVERSAL_BLOCKED"
    ;;
  *)
    echo "unknown mode: $mode" >&2
    exit 99
    ;;
esac
SH
  chmod 0755 "$app_dir/bin/$app_name"
}

run_sandboxed() {
  HOME="$FAKE_HOME" \
  XDG_CONFIG_HOME="$FAKE_HOME/.config" \
  XDG_DATA_HOME="$FAKE_HOME/.local/share" \
  XDG_CACHE_HOME="$FAKE_HOME/.cache" \
  XDG_STATE_HOME="$FAKE_HOME/.local/state" \
  XDG_RUNTIME_DIR="$FAKE_RUNTIME" \
  OMARCHY_APPS_DIR="$APPS_DIR" \
  OMARCHY_APPS_STATE_DIR="$STATE_DIR" \
  DBUS_SESSION_BUS_ADDRESS="$DBUS_ADDR" \
  WAYLAND_DISPLAY="${TEST_WAYLAND_DISPLAY-wayland-test}" \
  HYPRLAND_INSTANCE_SIGNATURE="fake-sig-123" \
  DISPLAY=":0" \
  XAUTHORITY="/tmp/fake-xauth" \
  SSH_AUTH_SOCK="/tmp/fake-ssh.sock" \
  SECRET_API_KEY="sk-live-secret-999" \
  LANG="en_US.UTF-8" \
    "$RUNNER" "$@"
}

count_proxy_orphans() {
  local count=0 cmdline
  for cmdline in /proc/[0-9]*/cmdline; do
    [[ -r $cmdline ]] || continue
    if tr '\0' ' ' <"$cmdline" 2>/dev/null | grep -Fq "xdg-dbus-proxy" &&
       tr '\0' ' ' <"$cmdline" 2>/dev/null | grep -Fq "$FAKE_RUNTIME/omarchy-app-dbus-"; then
      count=$(( count + 1 ))
    fi
  done
  printf '%s\n' "$count"
}

# 1. Core deny-by-default isolation, read-only Omarchy integration, and writable private dirs.
install_fake_app "alice.probe" "probe" "[]" "[]"

output=$(run_sandboxed "alice.probe" probe-isolation "$FAKE_HOME" "$TCP_PORT")
[[ $output == "ISOLATION_OK" ]] || fail "deny-by-default isolation probe passed" "$output"
[[ $(<"$APPS_DIR/alice.probe/data/state.txt") == "persisted-data" ]] || fail "private data dir persisted write"
[[ $(<"$APPS_DIR/alice.probe/config/prefs.toml") == "persisted-config" ]] || fail "private config dir persisted write"
[[ $(<"$APPS_DIR/alice.probe/cache/entry.bin") == "persisted-cache" ]] || fail "private cache dir persisted write"
pass "deny-by-default sandbox blocks host secrets, writes, dangerous env vars, network, and exposes read-only theme/language plus private data dirs"

# 2. Arguments after <app-id> (including launcher option names) pass verbatim to app.
args_out=$(run_sandboxed "alice.probe" echo-args --dry-run -h "hello world")
expected_args=$'--dry-run\n-h\nhello world'
[[ $args_out == "$expected_args" ]] || fail "arguments after app-id pass verbatim to app" "$args_out"
pass "arguments after app-id pass verbatim to app"

# 3. Wayland path traversal is blocked.
traversal_out=$(TEST_WAYLAND_DISPLAY="../hypr/fake-sig/.socket.sock" run_sandboxed "alice.probe" probe-wayland-unset)
[[ $traversal_out == "WAYLAND_TRAVERSAL_BLOCKED" ]] || fail "WAYLAND_DISPLAY path traversal is rejected" "$traversal_out"
pass "WAYLAND_DISPLAY path traversal is rejected"

# 4. D-Bus proxy filtering (default: portal allowed, notifications & secrets blocked).
dbus_out=$(run_sandboxed "alice.probe" probe-dbus)
[[ $dbus_out == *"org.freedesktop.portal.Desktop=(true,)"* ]] || fail "portal D-Bus service allowed through proxy" "$dbus_out"
[[ $dbus_out == *"org.freedesktop.Notifications=(false,)"* ]] || fail "notifications D-Bus service blocked without permission" "$dbus_out"
[[ $dbus_out == *"org.freedesktop.secrets=(false,)"* ]] || fail "secrets D-Bus service blocked through proxy" "$dbus_out"
pass "xdg-dbus-proxy allows portal and blocks notifications and secrets by default"

# 5. D-Bus proxy allows notifications when approved, while still blocking secrets.
install_fake_app "alice.notify" "notify" '["notifications"]' '["notifications"]'
dbus_notify_out=$(run_sandboxed "alice.notify" probe-dbus)
[[ $dbus_notify_out == *"org.freedesktop.portal.Desktop=(true,)"* ]] || fail "portal allowed with notifications" "$dbus_notify_out"
[[ $dbus_notify_out == *"org.freedesktop.Notifications=(true,)"* ]] || fail "notifications allowed when approved" "$dbus_notify_out"
[[ $dbus_notify_out == *"org.freedesktop.secrets=(false,)"* ]] || fail "secrets still blocked when notifications approved" "$dbus_notify_out"
pass "xdg-dbus-proxy allows notifications when approved and continues blocking secrets"

# 6. Verify xdg-dbus-proxy exits cleanly with zero orphans and zero leftover socket dirs.
orphans=$(count_proxy_orphans)
(( orphans == 0 )) || fail "no orphan xdg-dbus-proxy processes remain" "found $orphans"
shopt -s nullglob
leftover_dirs=("$FAKE_RUNTIME"/omarchy-app-dbus-*)
shopt -u nullglob
(( ${#leftover_dirs[@]} == 0 )) || fail "no leftover dbus proxy temp dirs remain" "${leftover_dirs[*]}"
pass "xdg-dbus-proxy exits cleanly with no orphan processes or leftover runtime dirs"

# 7. Network permission grants network access when approved in both manifest and lock.json.
install_fake_app "alice.net" "netapp" '["network"]' '["network"]'
net_out=$(run_sandboxed "alice.net" probe-network "$TCP_PORT")
[[ $net_out == "HOST_TCP_REACHED" ]] || fail "approved network permission allows TCP connection" "$net_out"
pass "approved network permission enables network access"

# 8. Audio permission mounts PipeWire and Pulse sockets when approved.
install_fake_app "alice.sound" "soundapp" '["audio"]' '["audio"]'
audio_out=$(run_sandboxed "alice.sound" probe-audio)
[[ $audio_out == "AUDIO_OK" ]] || fail "approved audio permission mounts PipeWire and Pulse sockets" "$audio_out"
pass "approved audio permission mounts audio sockets"

# 9. Intersection enforcement: lock.json approves [network, audio], manifest only asks [audio] -> network stays blocked.
install_fake_app "alice.narrow" "narrow" '["audio"]' '["network", "audio"]'
narrow_audio=$(run_sandboxed "alice.narrow" probe-audio)
[[ $narrow_audio == "AUDIO_OK" ]] || fail "intersection grants manifest+lock audio" "$narrow_audio"
if run_sandboxed "alice.narrow" probe-network "$TCP_PORT" >/dev/null 2>&1; then
  fail "intersection denies network not requested by manifest"
fi
pass "effective permissions intersect lock.json and omarchy-app.toml"

# 10. Rejects unapproved permissions edited into omarchy-app.toml vs lock.json.
install_fake_app "alice.tamper" "tamper" '["network"]' '[]'
err_out=""
if err_out=$(run_sandboxed "alice.tamper" echo-args ok 2>&1); then
  fail "rejects unapproved permission added to omarchy-app.toml" "unexpectedly succeeded: $err_out"
fi
[[ $err_out == *"unapproved permission"* ]] || fail "reports unapproved permission clearly" "$err_out"
pass "rejects unapproved permissions edited into omarchy-app.toml vs lock.json"

# 11. Rejects unknown permissions in manifest or lock.json, and rejects missing lock.json.
install_fake_app "alice.badperm" "badperm" '["filesystem"]' '["filesystem"]'
if run_sandboxed "alice.badperm" echo-args ok >/dev/null 2>&1; then
  fail "rejects unknown permission outside allowlist"
fi
install_fake_app "alice.nolock" "nolock" '[]' '[]'
rm -f "$STATE_DIR/alice.nolock/lock.json"
if run_sandboxed "alice.nolock" echo-args ok >/dev/null 2>&1; then
  fail "rejects launch when lock.json is missing"
fi
pass "rejects unknown permissions and missing lock.json"

# 12. Rejects invalid app IDs (traversal, spaces, shell metacharacters, malformed).
for bad_id in "../escape" "alice/probe" "alice probe" "alice;id" "nodot" "Upper.Case" ".bad.id" "-bad.id" '$(id).app'; do
  if run_sandboxed "$bad_id" echo-args ok >/dev/null 2>&1; then
    fail "rejects invalid app id: $bad_id"
  fi
done
pass "rejects invalid app IDs including path traversal, spaces, and shell metacharacters"

# 13. Rejects symlink escapes in app data dir or config/omarchy.
install_fake_app "alice.symlink" "symapp" '[]' '[]'
rmdir "$APPS_DIR/alice.symlink/data"
ln -s "$FAKE_HOME/.ssh" "$APPS_DIR/alice.symlink/data"
if run_sandboxed "alice.symlink" echo-args ok >/dev/null 2>&1; then
  fail "rejects symlinked app data directory"
fi
install_fake_app "alice.symlink2" "symapp2" '[]' '[]'
ln -s "$FAKE_HOME/.config" "$APPS_DIR/alice.symlink2/config/omarchy"
if run_sandboxed "alice.symlink2" echo-args ok >/dev/null 2>&1; then
  fail "rejects symlinked config/omarchy path"
fi
pass "rejects symlink escapes in app directories"

# 14. --dry-run validates security rules and prints bwrap command without running app or proxy.
dry_out=$(run_sandboxed --dry-run "alice.probe" hello)
[[ $dry_out == *"bwrap "* && $dry_out == *"--unshare-all"* && $dry_out == *"/app/bin/probe"* ]] || fail "--dry-run prints bwrap command" "$dry_out"
if run_sandboxed --dry-run "alice.tamper" hello >/dev/null 2>&1; then
  fail "--dry-run still enforces lock.json permission validation"
fi
pass "--dry-run enforces validation and prints bwrap invocation"
