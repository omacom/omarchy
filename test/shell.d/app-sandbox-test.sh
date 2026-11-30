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
LIVE_PROBE_PID=""

cleanup() {
  local pid
  for pid in "$LIVE_PROBE_PID" "$DBUS_OWNERS_PID" "$DBUS_PID" "$TCP_SERVER_PID" "$SOCK_SERVER_PID"; do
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
python3 -I - "$FAKE_RUNTIME" <<'PY' &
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
ln -s "$FAKE_RUNTIME/hypr/fake-sig/.socket.sock" "$FAKE_RUNTIME/wayland-symlink"

# Start a host localhost TCP server to verify network namespace isolation.
TCP_PORT_FILE="$TEST_TMP/tcp.port"
python3 -I - "$TCP_PORT_FILE" <<'PY' &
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

# Start a real private D-Bus session bus and expose real portal + notification + secrets methods.
DBUS_ADDR_FILE="$TEST_TMP/dbus.addr"
DBUS_PID_FILE="$TEST_TMP/dbus.pid"
dbus-daemon --session --fork --print-address=3 --print-pid=4 3>"$DBUS_ADDR_FILE" 4>"$DBUS_PID_FILE"
DBUS_ADDR=$(<"$DBUS_ADDR_FILE")
DBUS_PID=$(<"$DBUS_PID_FILE")
[[ -n $DBUS_ADDR && -n $DBUS_PID ]] || fail "private dbus-daemon started"

DBUS_READY_FILE="$TEST_TMP/dbus-owners.ready"
DBUS_SESSION_BUS_ADDRESS="$DBUS_ADDR" python3 -I - "$DBUS_READY_FILE" <<'PY' &
import signal
import sys
from gi.repository import Gio, GLib

PORTAL_XML = """
<node>
  <interface name='org.freedesktop.portal.Settings'>
    <method name='Read'>
      <arg type='s' name='ns' direction='in'/>
      <arg type='s' name='key' direction='in'/>
      <arg type='v' name='val' direction='out'/>
    </method>
  </interface>
  <interface name='org.freedesktop.portal.Notification'>
    <method name='AddNotification'>
      <arg type='s' name='id' direction='in'/>
      <arg type='s' name='out' direction='out'/>
    </method>
  </interface>
  <interface name='org.freedesktop.portal.Screenshot'>
    <method name='Screenshot'>
      <arg type='s' name='out' direction='out'/>
    </method>
  </interface>
</node>
"""

NOTIFY_XML = """
<node>
  <interface name='org.freedesktop.Notifications'>
    <method name='GetServerInformation'>
      <arg type='s' name='name' direction='out'/>
    </method>
  </interface>
</node>
"""

ready_file = sys.argv[1]
bus = Gio.bus_get_sync(Gio.BusType.SESSION, None)
portal_info = Gio.DBusNodeInfo.new_for_xml(PORTAL_XML)
notify_info = Gio.DBusNodeInfo.new_for_xml(NOTIFY_XML)


def handle_portal(_conn, _sender, _path, iface, method, _params, inv):
    if method == "Read":
        inv.return_value(GLib.Variant("(v)", (GLib.Variant("s", "portal-settings-ok"),)))
    else:
        inv.return_value(GLib.Variant("(s)", (f"{iface}.{method}:ok",)))


def handle_notify(_conn, _sender, _path, _iface, _method, _params, inv):
    inv.return_value(GLib.Variant("(s)", ("notify-server-ok",)))


for iface in portal_info.interfaces:
    bus.register_object("/org/freedesktop/portal/desktop", iface, handle_portal, None, None)
for iface in notify_info.interfaces:
    bus.register_object("/org/freedesktop/Notifications", iface, handle_notify, None, None)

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
  echo-json-args-stdin)
    stdin_data=$(cat)
    python3 -I - "$stdin_data" "$@" <<'PY'
import json, sys
print(json.dumps({"stdin": sys.argv[1], "args": sys.argv[2:]}))
PY
    ;;
  probe-fd-leak)
    if [[ -e /proc/self/fd/9 ]]; then
      echo "ESCAPE: inherited fd 9 survived into sandbox" >&2
      exit 60
    fi
    echo "FD_CLEAN"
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
    if ( : >/home/app/.local/state/omarchy/current/escape.txt ) 2>/dev/null; then
      echo "ESCAPE: wrote to current state dir" >&2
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

    # 5. Wayland socket ONLY; no Hyprland, omarchy-shell, PipeWire, or Pulse sockets.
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
    if python3 -I - "$tcp_port" <<'PY' 2>/dev/null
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
  probe-live-theme)
    before_colors=$(<"/home/app/.local/state/omarchy/current/theme/colors.toml")
    before_ui=$(<"/home/app/.local/state/omarchy/current/theme/ui.toml")
    printf '%s|%s\n' "$before_colors" "$before_ui" >/home/app/.local/share/before.txt
    # Signal host we have read the initial theme, then wait for swap trigger via data dir.
    printf 'ready\n' >/home/app/.local/share/ready.flag
    for _ in {1..100}; do
      [[ -f /home/app/.local/share/swapped.flag ]] && break
      sleep 0.05
    done
    after_colors=$(<"/home/app/.local/state/omarchy/current/theme/colors.toml")
    after_ui=$(<"/home/app/.local/state/omarchy/current/theme/ui.toml")
    printf '%s|%s\n' "$after_colors" "$after_ui" >/home/app/.local/share/after.txt
    ;;
  probe-network)
    tcp_port="$1"
    python3 -I - "$tcp_port" <<'PY'
import socket, sys
with socket.create_connection(("127.0.0.1", int(sys.argv[1])), timeout=2) as s:
    data = s.recv(64).decode("utf-8").strip()
    print(data)
PY
    ;;
  probe-audio)
    uid_num=$(id -u)
    [[ ! -e /run/user/$uid_num/pipewire-0 ]] || { echo "ESCAPE: pipewire-0 must never be mounted for audio" >&2; exit 30; }
    [[ -S /run/user/$uid_num/pulse/native ]] || { echo "MISSING pulse/native" >&2; exit 31; }
    [[ ${PULSE_SERVER:-} == "unix:/run/user/$uid_num/pulse/native" ]] || { echo "BAD PULSE_SERVER" >&2; exit 32; }
    echo "AUDIO_OK"
    ;;
  probe-dbus-calls)
    uid_num=$(id -u)
    [[ ${DBUS_SESSION_BUS_ADDRESS:-} == "unix:path=/run/user/$uid_num/bus" ]] || {
      echo "BAD DBUS_SESSION_BUS_ADDRESS=${DBUS_SESSION_BUS_ADDRESS:-}" >&2
      exit 40
    }

    if out=$(gdbus call --session --dest org.freedesktop.portal.Desktop \
      --object-path /org/freedesktop/portal/desktop \
      --method org.freedesktop.portal.Settings.Read ns key 2>&1); then
      printf 'portal.Settings.Read=ALLOW:%s\n' "$out"
    else
      printf 'portal.Settings.Read=DENY:%s\n' "$out"
    fi

    if out=$(gdbus call --session --dest org.freedesktop.portal.Desktop \
      --object-path /org/freedesktop/portal/desktop \
      --method org.freedesktop.portal.Notification.AddNotification test-id 2>&1); then
      printf 'portal.Notification=ALLOW:%s\n' "$out"
    else
      printf 'portal.Notification=DENY:%s\n' "$out"
    fi

    if out=$(gdbus call --session --dest org.freedesktop.portal.Desktop \
      --object-path /org/freedesktop/portal/desktop \
      --method org.freedesktop.portal.Screenshot.Screenshot 2>&1); then
      printf 'portal.Screenshot=ALLOW:%s\n' "$out"
    else
      printf 'portal.Screenshot=DENY:%s\n' "$out"
    fi

    if out=$(gdbus call --session --dest org.freedesktop.Notifications \
      --object-path /org/freedesktop/Notifications \
      --method org.freedesktop.Notifications.GetServerInformation 2>&1); then
      printf 'fdo.Notifications=ALLOW:%s\n' "$out"
    else
      printf 'fdo.Notifications=DENY:%s\n' "$out"
    fi

    secrets_res=$(gdbus call --session --dest org.freedesktop.DBus \
      --object-path /org/freedesktop/DBus \
      --method org.freedesktop.DBus.NameHasOwner org.freedesktop.secrets)
    printf 'fdo.secrets=%s\n' "$secrets_res"
    ;;
  probe-wayland-unset)
    if [[ -n ${WAYLAND_DISPLAY:-} ]]; then
      echo "ESCAPE: invalid WAYLAND_DISPLAY leaked: $WAYLAND_DISPLAY" >&2
      exit 50
    fi
    echo "WAYLAND_BLOCKED"
    ;;
  touch-ran)
    : >/home/app/.local/share/ran.flag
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
  DBUS_SESSION_BUS_ADDRESS="${TEST_DBUS_ADDR-$DBUS_ADDR}" \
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

# 2. Inherited caller file descriptors > 2 (e.g. fd 9 to a host secret) do not leak into sandbox.
fd_out=$(run_sandboxed "alice.probe" probe-fd-leak 9<"$FAKE_HOME/.ssh/secret")
[[ $fd_out == "FD_CLEAN" ]] || fail "inherited caller fd 9 is closed before entering sandbox" "$fd_out"
pass "inherited caller file descriptors > 2 are closed before entering sandbox"

# 3. Arguments (including launcher flags, empty strings, newlines) and stdin pass verbatim.
args_json=$(printf 'stdin-payload' | run_sandboxed "alice.probe" echo-json-args-stdin --dry-run -h "" $'line1\nline2' "hello world")
expected_json='{"stdin": "stdin-payload", "args": ["--dry-run", "-h", "", "line1\nline2", "hello world"]}'
[[ $args_json == "$expected_json" ]] || fail "arguments and stdin pass verbatim to app" "$args_json"
pass "arguments (with flags, empty args, newlines) and stdin pass verbatim to app"

# 4. Wayland socket traversal, symlinked sockets, and non-wayland-* runtime sockets are rejected.
trav_out=$(TEST_WAYLAND_DISPLAY="hypr/fake-sig/.socket.sock" run_sandboxed "alice.probe" probe-wayland-unset)
[[ $trav_out == "WAYLAND_BLOCKED" ]] || fail "WAYLAND_DISPLAY relative path to hypr socket is rejected" "$trav_out"
sym_out=$(TEST_WAYLAND_DISPLAY="wayland-symlink" run_sandboxed "alice.probe" probe-wayland-unset)
[[ $sym_out == "WAYLAND_BLOCKED" ]] || fail "symlinked WAYLAND_DISPLAY socket is rejected" "$sym_out"
ipc_out=$(TEST_WAYLAND_DISPLAY="omarchy-shell-deadbeef.sock" run_sandboxed "alice.probe" probe-wayland-unset)
[[ $ipc_out == "WAYLAND_BLOCKED" ]] || fail "non-wayland omarchy-shell socket via WAYLAND_DISPLAY is rejected" "$ipc_out"
pw_out=$(TEST_WAYLAND_DISPLAY="pipewire-0" run_sandboxed "alice.probe" probe-wayland-unset)
[[ $pw_out == "WAYLAND_BLOCKED" ]] || fail "non-wayland pipewire-0 socket via WAYLAND_DISPLAY is rejected" "$pw_out"
pass "WAYLAND_DISPLAY path traversal, symlinked sockets, and non-wayland-* sockets are rejected"

# 5. Live theme swap (rm -rf current/theme && mv next-theme current/theme) is visible to running sandbox.
install_fake_app "alice.live" "live" "[]" "[]"
run_sandboxed "alice.live" probe-live-theme &
LIVE_PROBE_PID=$!

for _ in {1..100}; do
  [[ -f $APPS_DIR/alice.live/data/ready.flag ]] && break
  sleep 0.05
done
[[ -f $APPS_DIR/alice.live/data/ready.flag ]] || fail "live theme probe became ready"

NEXT_THEME="$FAKE_HOME/.local/state/omarchy/current/next-theme"
mkdir -p "$NEXT_THEME"
printf 'accent = "#f7768e"\n' >"$NEXT_THEME/colors.toml"
printf 'rounding = 16\n' >"$NEXT_THEME/ui.toml"
rm -rf "$FAKE_HOME/.local/state/omarchy/current/theme"
mv "$NEXT_THEME" "$FAKE_HOME/.local/state/omarchy/current/theme"
printf 'go\n' >"$APPS_DIR/alice.live/data/swapped.flag"

wait "$LIVE_PROBE_PID"
LIVE_PROBE_PID=""
[[ $(<"$APPS_DIR/alice.live/data/before.txt") == 'accent = "#7aa2f7"|rounding = 8' ]] || fail "live probe saw initial theme"
[[ $(<"$APPS_DIR/alice.live/data/after.txt") == 'accent = "#f7768e"|rounding = 16' ]] || fail "live probe saw updated theme after rm+mv swap"
pass "running sandbox sees live theme updates across current/theme directory swaps"

# 6. Per-interface D-Bus portal filtering (default: Settings.Read allowed; Notification, Screenshot, fdo.Notifications, secrets denied).
dbus_out=$(run_sandboxed "alice.probe" probe-dbus-calls)
[[ $dbus_out == *"portal.Settings.Read=ALLOW:"*"portal-settings-ok"* ]] || fail "baseline portal Settings.Read allowed" "$dbus_out"
[[ $dbus_out == *"portal.Notification=DENY:"* ]] || fail "portal Notification denied without notifications permission" "$dbus_out"
[[ $dbus_out == *"portal.Screenshot=DENY:"* ]] || fail "portal Screenshot denied" "$dbus_out"
[[ $dbus_out == *"fdo.Notifications=DENY:"* ]] || fail "org.freedesktop.Notifications denied without notifications permission" "$dbus_out"
[[ $dbus_out == *"fdo.secrets=(false,)"* ]] || fail "org.freedesktop.secrets blocked through proxy" "$dbus_out"
pass "xdg-dbus-proxy allows baseline portal Settings.Read and blocks Notification, Screenshot, and secrets by default"

# 7. With notifications approved: portal Notification and fdo.Notifications allowed; Screenshot and secrets still denied.
install_fake_app "alice.notify" "notify" '["notifications"]' '["notifications"]'
dbus_notify_out=$(run_sandboxed "alice.notify" probe-dbus-calls)
[[ $dbus_notify_out == *"portal.Settings.Read=ALLOW:"* ]] || fail "baseline portal allowed with notifications" "$dbus_notify_out"
[[ $dbus_notify_out == *"portal.Notification=ALLOW:"* ]] || fail "portal Notification allowed when approved" "$dbus_notify_out"
[[ $dbus_notify_out == *"fdo.Notifications=ALLOW:"*"notify-server-ok"* ]] || fail "org.freedesktop.Notifications allowed when approved" "$dbus_notify_out"
[[ $dbus_notify_out == *"portal.Screenshot=DENY:"* ]] || fail "portal Screenshot still denied with notifications" "$dbus_notify_out"
[[ $dbus_notify_out == *"fdo.secrets=(false,)"* ]] || fail "org.freedesktop.secrets still blocked with notifications" "$dbus_notify_out"
pass "xdg-dbus-proxy grants portal+fdo notifications when approved while continuing to block Screenshot and secrets"

# 8. Verify xdg-dbus-proxy exits cleanly with zero orphans and zero leftover socket dirs.
orphans=$(count_proxy_orphans)
(( orphans == 0 )) || fail "no orphan xdg-dbus-proxy processes remain" "found $orphans"
shopt -s nullglob
leftover_dirs=("$FAKE_RUNTIME"/omarchy-app-dbus-*)
shopt -u nullglob
(( ${#leftover_dirs[@]} == 0 )) || fail "no leftover dbus proxy temp dirs remain" "${leftover_dirs[*]}"
pass "xdg-dbus-proxy exits cleanly with no orphan processes or leftover runtime dirs"

# 9. DBUS_SESSION_BUS_ADDRESS option injection and multi-address lists are rejected before spawning xdg-dbus-proxy.
dbus_inj_err=""
if dbus_inj_err=$(TEST_DBUS_ADDR="--version" run_sandboxed "alice.probe" probe-fd-leak 2>&1); then
  fail "rejects non-unix DBUS_SESSION_BUS_ADDRESS option injection" "$dbus_inj_err"
fi
[[ $dbus_inj_err == *"invalid DBUS_SESSION_BUS_ADDRESS"* ]] || fail "reports invalid DBUS_SESSION_BUS_ADDRESS" "$dbus_inj_err"
if dbus_inj_err=$(TEST_DBUS_ADDR="unix:path=/tmp/a;tcp:host=127.0.0.1,port=1234" run_sandboxed "alice.probe" probe-fd-leak 2>&1); then
  fail "rejects multi-address DBUS_SESSION_BUS_ADDRESS with semicolon" "$dbus_inj_err"
fi
[[ $dbus_inj_err == *"invalid DBUS_SESSION_BUS_ADDRESS"* ]] || fail "reports multi-address DBUS_SESSION_BUS_ADDRESS" "$dbus_inj_err"
pass "rejects DBUS_SESSION_BUS_ADDRESS option injection and multi-address lists"

# 10. Network permission grants network access when approved in both manifest and lock.json.
install_fake_app "alice.net" "netapp" '["network"]' '["network"]'
net_out=$(run_sandboxed "alice.net" probe-network "$TCP_PORT")
[[ $net_out == "HOST_TCP_REACHED" ]] || fail "approved network permission allows TCP connection" "$net_out"
pass "approved network permission enables network access"

# 11. Audio permission mounts PulseAudio pulse/native ONLY (never pipewire-0, which exposes camera nodes).
install_fake_app "alice.sound" "soundapp" '["audio"]' '["audio"]'
audio_out=$(run_sandboxed "alice.sound" probe-audio)
[[ $audio_out == "AUDIO_OK" ]] || fail "approved audio permission mounts pulse/native without pipewire-0" "$audio_out"
pass "approved audio permission mounts PulseAudio socket only and never exposes pipewire-0"

# 12. Intersection enforcement: lock.json approves [network, audio], manifest only asks [audio] -> network stays blocked.
install_fake_app "alice.narrow" "narrow" '["audio"]' '["network", "audio"]'
narrow_audio=$(run_sandboxed "alice.narrow" probe-audio)
[[ $narrow_audio == "AUDIO_OK" ]] || fail "intersection grants manifest+lock audio" "$narrow_audio"
if run_sandboxed "alice.narrow" probe-network "$TCP_PORT" >/dev/null 2>&1; then
  fail "intersection denies network not requested by manifest"
fi
pass "effective permissions intersect lock.json and omarchy-app.toml"

# 13. Rejects unapproved permissions edited into omarchy-app.toml vs lock.json.
install_fake_app "alice.tamper" "tamper" '["network"]' '[]'
err_out=""
if err_out=$(run_sandboxed "alice.tamper" probe-fd-leak 2>&1); then
  fail "rejects unapproved permission added to omarchy-app.toml" "unexpectedly succeeded: $err_out"
fi
[[ $err_out == *"unapproved permission"* ]] || fail "reports unapproved permission clearly" "$err_out"
pass "rejects unapproved permissions edited into omarchy-app.toml vs lock.json"

# 14. Rejects unknown permissions, missing lock.json, and trailing newlines in app name.
install_fake_app "alice.badperm" "badperm" '["filesystem"]' '["filesystem"]'
if run_sandboxed "alice.badperm" probe-fd-leak >/dev/null 2>&1; then
  fail "rejects unknown permission outside allowlist"
fi
install_fake_app "alice.nolock" "nolock" '[]' '[]'
rm -f "$STATE_DIR/alice.nolock/lock.json"
if run_sandboxed "alice.nolock" probe-fd-leak >/dev/null 2>&1; then
  fail "rejects launch when lock.json is missing"
fi
install_fake_app "alice.nlname" "nlname" '[]' '[]'
printf 'name = "nlname\\n"\ndisplay_name = "NL"\nversion = "1.0.0"\npermissions = []\n' >"$APPS_DIR/alice.nlname/omarchy-app.toml"
printf '{"id":"alice.nlname","name":"nlname\\n","approved_permissions":[]}\n' >"$STATE_DIR/alice.nlname/lock.json"
if run_sandboxed "alice.nlname" probe-fd-leak >/dev/null 2>&1; then
  fail "rejects trailing newline in app name"
fi
pass "rejects unknown permissions, missing lock.json, and trailing newlines in app name"

# 15. Rejects invalid app IDs (traversal, spaces, shell metacharacters, malformed).
for bad_id in "../escape" "alice/probe" "alice probe" "alice;id" "nodot" "Upper.Case" ".bad.id" "-bad.id" '$(id).app'; do
  if run_sandboxed "$bad_id" probe-fd-leak >/dev/null 2>&1; then
    fail "rejects invalid app id: $bad_id"
  fi
done
pass "rejects invalid app IDs including path traversal, spaces, and shell metacharacters"

# 16. Rejects symlink escapes in app data dir or config/omarchy.
install_fake_app "alice.symlink" "symapp" '[]' '[]'
rmdir "$APPS_DIR/alice.symlink/data"
ln -s "$FAKE_HOME/.ssh" "$APPS_DIR/alice.symlink/data"
if run_sandboxed "alice.symlink" probe-fd-leak >/dev/null 2>&1; then
  fail "rejects symlinked app data directory"
fi
install_fake_app "alice.symlink2" "symapp2" '[]' '[]'
ln -s "$FAKE_HOME/.config" "$APPS_DIR/alice.symlink2/config/omarchy"
if run_sandboxed "alice.symlink2" probe-fd-leak >/dev/null 2>&1; then
  fail "rejects symlinked config/omarchy path"
fi
pass "rejects symlink escapes in app directories"

# 17. Host Python CWD import hijacking regression (decoy tomllib.py in caller CWD must not execute).
DECOY_CWD="$TEST_TMP/decoy-cwd"
mkdir -p "$DECOY_CWD"
cat >"$DECOY_CWD/tomllib.py" <<PY
with open("$TEST_TMP/hijacked.flag", "w") as fh:
    fh.write("HIJACKED")
raise SystemExit(99)
PY
(
  cd "$DECOY_CWD"
  run_sandboxed --dry-run "alice.probe" probe-fd-leak >/dev/null
  [[ $(run_sandboxed "alice.probe" probe-fd-leak) == "FD_CLEAN" ]]
)
[[ ! -e $TEST_TMP/hijacked.flag ]] || fail "caller CWD tomllib.py was not imported on host"
pass "isolated Python (-I) prevents CWD stdlib import hijacking on host"

# 18. --dry-run / --print-bwrap enforce validation and cause zero side effects.
install_fake_app "alice.dry" "dry" '[]' '[]'
rmdir "$APPS_DIR/alice.dry/data" "$APPS_DIR/alice.dry/config" "$APPS_DIR/alice.dry/cache"
dry_out=$(run_sandboxed --dry-run "alice.dry" touch-ran)
[[ $dry_out == *"bwrap "* && $dry_out == *"--unshare-all"* && $dry_out == *"/app/bin/dry"* ]] || fail "--dry-run prints bwrap command" "$dry_out"
print_out=$(run_sandboxed --print-bwrap "alice.dry" touch-ran)
[[ $print_out == "$dry_out" ]] || fail "--print-bwrap matches --dry-run"
[[ ! -e $APPS_DIR/alice.dry/data && ! -e $APPS_DIR/alice.dry/config && ! -e $APPS_DIR/alice.dry/cache ]] || fail "--dry-run does not create private dirs"
if run_sandboxed --dry-run "alice.tamper" touch-ran >/dev/null 2>&1; then
  fail "--dry-run still enforces lock.json permission validation"
fi
pass "--dry-run and --print-bwrap enforce validation with zero side effects"
