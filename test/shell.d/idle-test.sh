#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const idle = requireFromRoot('shell/plugins/services/idle/IdleModel.js')

assertEqual(idle.secondsFromConfig('42.9', 10), 42, 'idle floors configured seconds')
assertEqual(idle.secondsFromConfig('-1', 10), 10, 'idle rejects negative seconds')
assertEqual(idle.secondsFromConfig('nope', 10), 10, 'idle rejects invalid seconds')
assertEqual(idle.secondsFromConfig(0, 300), 0, 'idle keeps an explicit zero timeout')
assertEqual(idle.firstIdleTimeout(150, 300), 150, 'idle uses the sooner of screensaver and lock')
assertEqual(idle.firstIdleTimeout(0, 300), 300, 'idle ignores a disabled screensaver when computing first idle')
assertEqual(idle.firstIdleTimeout(150, 0), 150, 'idle ignores a disabled lock when computing first idle')
assertEqual(idle.firstIdleTimeout(0, 0), 0, 'idle has no first-idle timeout when both actions are disabled')
assertEqual(idle.delayAfterFirstIdle(300, 150), 150, 'idle delays lock until its own timeout')
assertEqual(idle.delayAfterFirstIdle(150, 150), 0, 'idle fires an action immediately when it is the first timeout')
assertEqual(idle.delayAfterFirstIdle(0, 150), 0, 'idle does not schedule a disabled action')
JS

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

test_home="$test_tmp/home"
mkdir -p "$test_home"

HOME="$test_home" "$ROOT/bin/omarchy-toggle-idle" stay-awake >/dev/null
[[ -f $test_home/.local/state/omarchy/indicators/stay-awake ]] || fail "Stay Awake toggle persists enabled state"

HOME="$test_home" "$ROOT/bin/omarchy-toggle-idle" allow-idle >/dev/null
[[ ! -f $test_home/.local/state/omarchy/indicators/stay-awake ]] || fail "Stay Awake toggle persists disabled state"

pass "Stay Awake toggle persists state"

wait_pid_gone() {
  local pid="$1"
  for _ in {1..50}; do
    kill -0 "$pid" 2>/dev/null || return 0
    sleep 0.05
  done
  return 1
}

if ! command -v dbus-run-session >/dev/null; then
  skip "screensaver helper honors and persists inhibits on a private bus"
else
  daemon_pids_file="$test_tmp/daemon.pids"
  if ! output=$(timeout 25 dbus-run-session -- /usr/bin/python3 - "$ROOT/shell/plugins/services/idle/screensaver.py" "$daemon_pids_file" 2>&1 <<'PY'
import json, os, select, signal, subprocess, sys, time
from gi.repository import Gio, GLib

script, pids_path = sys.argv[1], sys.argv[2]
recorded_pids = []

def spawn_bridge():
  return subprocess.Popen(["/usr/bin/python3", script], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)

def read_apps(proc):
  if not select.select([proc.stdout], [], [], 5)[0]:
    sys.exit("helper published nothing")
  line = proc.stdout.readline()
  if not line:
    sys.exit("helper closed stdout unexpectedly")
  return [i["app"] for i in json.loads(line)["inhibitors"]]

def client():
  address = Gio.dbus_address_get_for_bus_sync(Gio.BusType.SESSION, None)
  flags = Gio.DBusConnectionFlags.AUTHENTICATION_CLIENT | Gio.DBusConnectionFlags.MESSAGE_BUS_CONNECTION
  return Gio.DBusConnection.new_for_address_sync(address, flags, None, None)

def call(connection, path, method, args):
  return connection.call_sync("org.freedesktop.ScreenSaver", path, "org.freedesktop.ScreenSaver", method, args, None, 0, 5000, None)

def has_owner(connection, name):
  return connection.call_sync(
    "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "NameHasOwner",
    GLib.Variant("(s)", (name,)), None, 0, 5000, None,
  ).unpack()[0]

def owner_pid(connection, name):
  return connection.call_sync(
    "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "GetConnectionUnixProcessID",
    GLib.Variant("(s)", (name,)), None, 0, 5000, None,
  ).unpack()[0]

def record_daemon_pid(connection):
  pid = owner_pid(connection, "org.freedesktop.ScreenSaver")
  if pid not in recorded_pids:
    recorded_pids.append(pid)
    with open(pids_path, "w") as handle:
      handle.write("\n".join(str(p) for p in recorded_pids) + "\n")
  return pid

helper = spawn_bridge()
assert read_apps(helper) == []

player, other = client(), client()
assert has_owner(player, "org.freedesktop.ScreenSaver"), "ScreenSaver name is owned"
assert not has_owner(player, "org.freedesktop.PowerManagement"), "PowerManagement stays unowned"
daemon_pid = record_daemon_pid(player)

(cookie,) = call(player, "/org/freedesktop/ScreenSaver", "Inhibit", GLib.Variant("(ss)", ("chromium", "Video Wake Lock"))).unpack()
assert cookie != 0, "cookie must be nonzero for xdg-desktop-portal-gtk"
assert read_apps(helper) == ["chromium"], "Inhibit on Chromium path"

# Another client cannot release someone else's inhibit by cookie.
call(other, "/ScreenSaver", "UnInhibit", GLib.Variant("(u)", (cookie,)))
(cookie2,) = call(player, "/ScreenSaver", "Inhibit", GLib.Variant("(ss)", ("firefox", "Playing video"))).unpack()
assert cookie2 != 0 and cookie2 != cookie
assert read_apps(helper) == ["chromium", "firefox"], "another client cannot release an inhibit"

# Acquiring and releasing a well-known name (like MPRIS) must not drop inhibits.
player.call_sync(
  "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "RequestName",
  GLib.Variant("(su)", ("org.mpris.MediaPlayer2.testplayer", 0)), None, 0, 5000, None,
)
player.call_sync(
  "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "ReleaseName",
  GLib.Variant("(s)", ("org.mpris.MediaPlayer2.testplayer",)), None, 0, 5000, None,
)

# Owner releases its first cookie; second remains active.
call(player, "/org/freedesktop/ScreenSaver", "UnInhibit", GLib.Variant("(u)", (cookie,)))
assert read_apps(helper) == ["firefox"], "owner releases only its own cookie and MPRIS drop keeps inhibits"

# Closing stdin simulates an omarchy-shell restart: the bridge exits cleanly
# while the session holder keeps the active inhibit intact.
helper.stdin.close()
assert helper.wait(5) == 0, "bridge exits cleanly when stdin closes"
assert owner_pid(player, "org.freedesktop.ScreenSaver") == daemon_pid, "session holder survives shell restart"

# A restarted bridge immediately receives the live inhibit without the app
# re-calling Inhibit.
helper2 = spawn_bridge()
assert read_apps(helper2) == ["firefox"], "restarted bridge recovers active inhibits immediately"

# Inhibits taken while no bridge is attached (mid-restart) are also preserved.
helper2.stdin.close()
assert helper2.wait(5) == 0, "second bridge exits cleanly when stdin closes"
(cookie3,) = call(player, "/ScreenSaver", "Inhibit", GLib.Variant("(ss)", ("vlc", "Playing video"))).unpack()
assert cookie3 != 0 and cookie3 != cookie2

helper3 = spawn_bridge()
assert read_apps(helper3) == ["firefox", "vlc"], "inhibits taken during restart are preserved"

# Existing cookies remain valid for UnInhibit after restart.
call(player, "/ScreenSaver", "UnInhibit", GLib.Variant("(u)", (cookie2,)))
assert read_apps(helper3) == ["vlc"], "cookie from before restart can still be uninhibited"

# Client leaving the bus releases remaining inhibits.
player.close_sync(None)
assert read_apps(helper3) == [], "disconnect releases remaining inhibits"

# Broken stdout pipe exits the bridge cleanly without dropping active inhibits
# on the session holder.
watcher = client()
(wcookie,) = call(watcher, "/org/freedesktop/ScreenSaver", "Inhibit", GLib.Variant("(ss)", ("chromium", "Video Wake Lock"))).unpack()
assert wcookie != 0
assert read_apps(helper3) == ["chromium"]
helper3.stdout.close()
assert helper3.wait(5) == 0, "bridge exits cleanly on broken stdout pipe"
helper3.stdin.close()
assert owner_pid(watcher, "org.freedesktop.ScreenSaver") == daemon_pid, "broken bridge leaves session holder intact"

# A fresh bridge still sees watcher's active inhibit.
helper4 = spawn_bridge()
assert read_apps(helper4) == ["chromium"], "inhibit survives broken bridge stdout"

# If the session holder dies unexpectedly, a bridge attached to an existing
# holder clears stale inhibits, respawns a fresh holder, and resumes tracking.
os.kill(daemon_pid, signal.SIGKILL)
assert read_apps(helper4) == [], "bridge clears inhibits when session holder vanishes"
for _ in range(50):
  if has_owner(watcher, "org.freedesktop.ScreenSaver"):
    new_pid = owner_pid(watcher, "org.freedesktop.ScreenSaver")
    if new_pid != daemon_pid:
      break
  time.sleep(0.1)
else:
  sys.exit("bridge did not respawn session holder after crash")
record_daemon_pid(watcher)
(wcookie2,) = call(watcher, "/org/freedesktop/ScreenSaver", "Inhibit", GLib.Variant("(ss)", ("mpv", "Playing video"))).unpack()
assert wcookie2 != 0
assert read_apps(helper4) == ["mpv"], "respawned session holder accepts new inhibits"
call(watcher, "/org/freedesktop/ScreenSaver", "UnInhibit", GLib.Variant("(u)", (wcookie2,)))
assert read_apps(helper4) == []

helper4.stdin.close()
assert helper4.wait(5) == 0
other.close_sync(None)
watcher.close_sync(None)
PY
  ); then
    fail "screensaver helper honors and persists inhibits on a private bus" "$output"
  fi
  while IFS= read -r pid; do
    [[ -n $pid ]] || continue
    wait_pid_gone "$pid" || fail "screensaver daemon exits when session bus closes" "daemon pid $pid still running"
  done <"$daemon_pids_file"
  pass "screensaver helper honors and persists inhibits on a private bus"

  ext_pids_file="$test_tmp/ext-daemon.pids"
  if ! output=$(timeout 20 dbus-run-session -- /usr/bin/python3 - "$ROOT/shell/plugins/services/idle/screensaver.py" "$ext_pids_file" 2>&1 <<'PY'
import json, select, subprocess, sys, time
from gi.repository import Gio, GLib

script, pids_path = sys.argv[1], sys.argv[2]

address = Gio.dbus_address_get_for_bus_sync(Gio.BusType.SESSION, None)
flags = Gio.DBusConnectionFlags.AUTHENTICATION_CLIENT | Gio.DBusConnectionFlags.MESSAGE_BUS_CONNECTION
external = Gio.DBusConnection.new_for_address_sync(address, flags, None, None)

# Claim org.freedesktop.ScreenSaver without exporting org.omarchy.ScreenSaverInhibit.
external.call_sync(
  "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "RequestName",
  GLib.Variant("(su)", ("org.freedesktop.ScreenSaver", 0)), None, 0, 5000, None,
)

bridge = subprocess.Popen(["/usr/bin/python3", script], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)
assert select.select([bridge.stdout], [], [], 5)[0], "bridge published initial empty snapshot for external owner"
assert json.loads(bridge.stdout.readline()) == {"inhibitors": []}
time.sleep(0.2)
assert bridge.poll() is None, "bridge stays quietly alive when an external service owns ScreenSaver"

# Once the external service releases the name, the bridge spawns the holder and takes over.
external.call_sync(
  "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "ReleaseName",
  GLib.Variant("(s)", ("org.freedesktop.ScreenSaver",)), None, 0, 5000, None,
)
for _ in range(50):
  has = external.call_sync(
    "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "NameHasOwner",
    GLib.Variant("(s)", ("org.freedesktop.ScreenSaver",)), None, 0, 5000, None,
  ).unpack()[0]
  if has:
    break
  time.sleep(0.1)
else:
  sys.exit("bridge did not take over after external owner released ScreenSaver")

pid = external.call_sync(
  "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "GetConnectionUnixProcessID",
  GLib.Variant("(s)", ("org.freedesktop.ScreenSaver",)), None, 0, 5000, None,
).unpack()[0]
with open(pids_path, "w") as handle:
  handle.write(f"{pid}\n")

(cookie,) = external.call_sync(
  "org.freedesktop.ScreenSaver", "/org/freedesktop/ScreenSaver", "org.freedesktop.ScreenSaver", "Inhibit",
  GLib.Variant("(ss)", ("chromium", "Video Wake Lock")), None, 0, 5000, None,
).unpack()
assert cookie != 0
assert select.select([bridge.stdout], [], [], 5)[0]
assert [i["app"] for i in json.loads(bridge.stdout.readline())["inhibitors"]] == ["chromium"]

bridge.stdin.close()
assert bridge.wait(5) == 0
external.close_sync(None)
PY
  ); then
    fail "screensaver helper handles external ScreenSaver owner gracefully" "$output"
  fi
  while IFS= read -r pid; do
    [[ -n $pid ]] || continue
    wait_pid_gone "$pid" || fail "screensaver daemon exits after external-owner test" "daemon pid $pid still running"
  done <"$ext_pids_file"
  pass "screensaver helper handles external ScreenSaver owner gracefully"

  lifecycle_pids_file="$test_tmp/lifecycle-daemon.pids"
  lifecycle_script="$test_tmp/screensaver-lifecycle.py"
  cp "$ROOT/shell/plugins/services/idle/screensaver.py" "$lifecycle_script"
  if ! output=$(timeout 30 dbus-run-session -- /usr/bin/python3 - "$lifecycle_script" "$lifecycle_pids_file" 2>&1 <<'PY'
import hashlib, json, os, select, subprocess, sys, time
from gi.repository import Gio, GLib

script, pids_path = sys.argv[1], sys.argv[2]
recorded_pids = []

def file_digest(path):
  with open(path, "rb") as handle:
    return hashlib.sha256(handle.read()).hexdigest()

def atomic_write(path, content):
  tmp = f"{path}.tmp.{os.getpid()}"
  with open(tmp, "w", encoding="utf-8") as handle:
    handle.write(content)
  os.replace(tmp, path)

def spawn_bridge(path=script):
  return subprocess.Popen(["/usr/bin/python3", path], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)

def read_apps(proc):
  if not select.select([proc.stdout], [], [], 5)[0]:
    sys.exit("helper published nothing")
  line = proc.stdout.readline()
  if not line:
    sys.exit("helper closed stdout unexpectedly")
  return [i["app"] for i in json.loads(line)["inhibitors"]]

def client():
  address = Gio.dbus_address_get_for_bus_sync(Gio.BusType.SESSION, None)
  flags = Gio.DBusConnectionFlags.AUTHENTICATION_CLIENT | Gio.DBusConnectionFlags.MESSAGE_BUS_CONNECTION
  return Gio.DBusConnection.new_for_address_sync(address, flags, None, None)

def call_ss(connection, method, args):
  return connection.call_sync("org.freedesktop.ScreenSaver", "/org/freedesktop/ScreenSaver", "org.freedesktop.ScreenSaver", method, args, None, 0, 5000, None)

def get_version(connection):
  return connection.call_sync(
    "org.freedesktop.ScreenSaver", "/org/omarchy/ScreenSaverInhibit", "org.omarchy.ScreenSaverInhibit",
    "GetVersion", None, GLib.VariantType("(s)"), 0, 5000, None,
  ).unpack()[0]

def has_owner(connection, name):
  return connection.call_sync(
    "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "NameHasOwner",
    GLib.Variant("(s)", (name,)), None, 0, 5000, None,
  ).unpack()[0]

def owner_pid(connection, name):
  return connection.call_sync(
    "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "GetConnectionUnixProcessID",
    GLib.Variant("(s)", (name,)), None, 0, 5000, None,
  ).unpack()[0]

def record_pid(pid):
  if pid not in recorded_pids:
    recorded_pids.append(pid)
    with open(pids_path, "w") as handle:
      handle.write("\n".join(str(p) for p in recorded_pids) + "\n")

def wait_for_new_owner(connection, old_pid, expected_version=None):
  for _ in range(60):
    try:
      pid = owner_pid(connection, "org.freedesktop.ScreenSaver")
    except GLib.Error:
      time.sleep(0.1)
      continue
    if pid != old_pid:
      if expected_version is None:
        return pid
      try:
        if get_version(connection) == expected_version:
          return pid
      except GLib.Error:
        pass
    time.sleep(0.1)
  sys.exit(f"timed out waiting for replacement owner after pid {old_pid}")

def wait_pid_gone(pid):
  for _ in range(50):
    try:
      os.kill(pid, 0)
    except ProcessLookupError:
      return
    time.sleep(0.05)
  sys.exit(f"retired daemon pid {pid} still running")

with open(script, "r", encoding="utf-8") as handle:
  original_source = handle.read()

bus = client()

# 1. Forward update while idle: detached holder retires immediately and the
# replacement daemon takes over with the updated script version.
bridge1 = spawn_bridge()
assert read_apps(bridge1) == []
pid1 = owner_pid(bus, "org.freedesktop.ScreenSaver")
record_pid(pid1)
assert get_version(bus) == file_digest(script)

atomic_write(script, original_source + "\n# update-v2\n")
v2_digest = file_digest(script)
pid2 = wait_for_new_owner(bus, pid1, v2_digest)
record_pid(pid2)
wait_pid_gone(pid1)

# 2. Forward update while an inhibit is held: active cookie survives the update
# and shell restart, then the old daemon retires as soon as the inhibit ends.
(cookie,) = call_ss(bus, "Inhibit", GLib.Variant("(ss)", ("chromium", "Video Wake Lock"))).unpack()
assert cookie != 0
assert read_apps(bridge1) == ["chromium"]

atomic_write(script, original_source + "\n# update-v3\n")
v3_digest = file_digest(script)

# Simulate omarchy-shell restarting onto the updated helper while video plays.
bridge1.stdin.close()
assert bridge1.wait(5) == 0
bridge2 = spawn_bridge()
assert read_apps(bridge2) == ["chromium"], "updated bridge recovers active inhibit from retiring daemon"
time.sleep(0.35)
assert owner_pid(bus, "org.freedesktop.ScreenSaver") == pid2, "retiring daemon stays alive while inhibit is held"

# Releasing the last inhibit triggers deferred retirement and immediate takeover.
call_ss(bus, "UnInhibit", GLib.Variant("(u)", (cookie,)))
assert read_apps(bridge2) == []
pid3 = wait_for_new_owner(bus, pid2, v3_digest)
record_pid(pid3)
wait_pid_gone(pid2)

(cookie2,) = call_ss(bus, "Inhibit", GLib.Variant("(ss)", ("mpv", "Playing video"))).unpack()
assert cookie2 != 0
assert read_apps(bridge2) == ["mpv"], "replacement daemon handles new inhibits"

# 2b. Version-mismatch Retire() from a bridge at a different path (exercises
# GetVersion + Retire without relying on file-monitor events on the old path).
alt_script = f"{script}.v4"
atomic_write(alt_script, original_source + "\n# update-v4\n")
v4_digest = file_digest(alt_script)
bridge2.stdin.close()
assert bridge2.wait(5) == 0
bridge3 = spawn_bridge(alt_script)
assert read_apps(bridge3) == ["mpv"], "new-path bridge recovers active inhibit before retiring"
time.sleep(0.25)
assert owner_pid(bus, "org.freedesktop.ScreenSaver") == pid3, "Retire() defers exit while inhibit is active"
call_ss(bus, "UnInhibit", GLib.Variant("(u)", (cookie2,)))
assert read_apps(bridge3) == []
pid4 = wait_for_new_owner(bus, pid3, v4_digest)
record_pid(pid4)
wait_pid_gone(pid3)

# Re-establish active inhibit on alt_script daemon before testing rollback.
(cookie_rb,) = call_ss(bus, "Inhibit", GLib.Variant("(ss)", ("mpv", "Playing video"))).unpack()
assert cookie_rb != 0
assert read_apps(bridge3) == ["mpv"]

# 3. Live rollback to a pre-daemon direct-owning helper (even while an inhibit
# is held): detached holder exits cleanly so the restored helper owns ScreenSaver.
pre_daemon_helper = """#!/usr/bin/python3
import json, os, signal, sys
import gi
gi.require_version("Gio", "2.0")
gi.require_version("GLibUnix", "2.0")
from gi.repository import Gio, GLib, GLibUnix

INTERFACE = Gio.DBusNodeInfo.new_for_xml('''
<node>
  <interface name="org.freedesktop.ScreenSaver">
    <method name="Inhibit">
      <arg name="application_name" type="s" direction="in"/>
      <arg name="reason_for_inhibit" type="s" direction="in"/>
      <arg name="cookie" type="u" direction="out"/>
    </method>
    <method name="UnInhibit">
      <arg name="cookie" type="u" direction="in"/>
    </method>
  </interface>
</node>
''').interfaces[0]

conn = Gio.bus_get_sync(Gio.BusType.SESSION, None)
loop = GLib.MainLoop()
def on_call(c, sender, path, iface, method, params, inv):
  if method == "Inhibit":
    app, reason = params.unpack()
    print(json.dumps({"inhibitors": [{"app": app, "reason": reason}]}), flush=True)
    inv.return_value(GLib.Variant("(u)", (1,)))
  elif method == "UnInhibit":
    print(json.dumps({"inhibitors": []}), flush=True)
    inv.return_value(None)
conn.register_object("/org/freedesktop/ScreenSaver", INTERFACE, on_call)
Gio.bus_own_name_on_connection(conn, "org.freedesktop.ScreenSaver", Gio.BusNameOwnerFlags.NONE, None, None)
def on_stdin(fd, cond):
  if cond & GLib.IOCondition.IN and not (cond & (GLib.IOCondition.HUP | GLib.IOCondition.ERR)):
    if os.read(fd, 4096):
      return GLib.SOURCE_CONTINUE
  loop.quit()
  return GLib.SOURCE_REMOVE
GLibUnix.fd_add_full(GLib.PRIORITY_DEFAULT, sys.stdin.fileno(), GLib.IOCondition.IN | GLib.IOCondition.HUP | GLib.IOCondition.ERR, on_stdin)
print(json.dumps({"inhibitors": []}), flush=True)
loop.run()
"""
atomic_write(alt_script, pre_daemon_helper)
bridge3.stdin.close()
assert bridge3.wait(5) == 0

restored = spawn_bridge(alt_script)
assert read_apps(restored) == []
wait_pid_gone(pid4)
restored_pid = wait_for_new_owner(bus, pid4)
assert restored_pid == restored.pid, f"expected restored helper pid {restored.pid} to own ScreenSaver, got {restored_pid}"

(cookie3,) = call_ss(bus, "Inhibit", GLib.Variant("(ss)", ("firefox", "Playing video"))).unpack()
assert cookie3 != 0
assert read_apps(restored) == ["firefox"], "restored pre-daemon helper receives inhibits"

restored.stdin.close()
assert restored.wait(5) == 0
bus.close_sync(None)
PY
  ); then
    fail "screensaver helper replaces detached daemon cleanly on updates and live rollbacks" "$output"
  fi
  while IFS= read -r pid; do
    [[ -n $pid ]] || continue
    wait_pid_gone "$pid" || fail "screensaver daemon exits after lifecycle test" "daemon pid $pid still running"
  done <"$lifecycle_pids_file"
  pass "screensaver helper replaces detached daemon cleanly on updates and live rollbacks"
fi

no_bus_status=0
env -u DBUS_SESSION_BUS_ADDRESS DBUS_SESSION_BUS_ADDRESS="" /usr/bin/python3 "$ROOT/shell/plugins/services/idle/screensaver.py" </dev/null >/dev/null 2>&1 || no_bus_status=$?
(( no_bus_status == 78 )) || fail "screensaver helper exits 78 without a session bus" "got $no_bus_status"
pass "screensaver helper exits 78 without a session bus"

no_bus_daemon_status=0
env -u DBUS_SESSION_BUS_ADDRESS DBUS_SESSION_BUS_ADDRESS="" /usr/bin/python3 "$ROOT/shell/plugins/services/idle/screensaver.py" --daemon </dev/null >/dev/null 2>&1 || no_bus_daemon_status=$?
(( no_bus_daemon_status == 78 )) || fail "screensaver daemon exits 78 without a session bus" "got $no_bus_daemon_status"
pass "screensaver daemon exits 78 without a session bus"
