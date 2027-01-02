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
assertEqual(idle.firstIdleTimeout(0, 0, 1800), 1800, 'idle still goes idle for suspend when screensaver and lock are off')
assertEqual(idle.delayAfterFirstIdle(300, 150), 150, 'idle delays lock until its own timeout')
assertEqual(idle.delayAfterFirstIdle(150, 150), 0, 'idle fires an action immediately when it is the first timeout')
assertEqual(idle.delayAfterFirstIdle(0, 150), 0, 'idle does not schedule a disabled action')
JS

# Drive the real service handlers without a compositor.
run_node_test <<'JS'
const fs = require('fs')
const vm = require('vm')
const { spawnSync } = require('child_process')
const qml = fs.readFileSync(path.join(root, 'shell/plugins/services/idle/Service.qml'), 'utf8')
function timer() {
  return { running: false, restarts: 0, restart() { this.running = true; this.restarts++ }, stop() { this.running = false } }
}
const state = {
  idleEnabled: true, idledThisCycle: true, screensaverStartedThisCycle: true, blanked: false, blankedExitCode: 75,
  screensaverTimer: timer(), lockTimer: timer(), screensaverLaunchGraceTimer: timer(), idleMonitorRearmTimer: timer(),
  idleMonitor: { isIdle: true }, screensaverStopProcess: { running: false },
  lockProcess: { running: false }, wakeProcess: { running: false }, logEvent() {}
}
state.root = state
const context = vm.createContext(state)
for (const name of ['runProcess', 'lockSystem', 'handleBlanked', 'cancelIdleCycle', 'wakeBlanked', 'handleActiveSignal', 'userReturned']) {
  const start = qml.indexOf('  function ' + name + '(')
  vm.runInContext(qml.slice(start, qml.indexOf('\n  }\n', start) + 4), context)
}
function blank() {
  Object.assign(state, { idledThisCycle: true, screensaverStartedThisCycle: true, blanked: false })
  state.idleMonitor.isIdle = true
  state.wakeProcess.running = state.screensaverStopProcess.running = false
  state.lockSystem('test')
  state.lockProcess.running = false
  state.handleBlanked()
}

function lockStep(active) {
  const mocks = ['omarchy-brightness-keyboard', 'omarchy-brightness-display', 'omarchy-system-lock']
    .map(name => name + '() { echo ' + name + ' $*; }').join('\n')
  return spawnSync('bash', ['-c', mocks + '\nomarchy-security-passwordless-login() { ' + active + '; }\n' + state.lockProcess.command[2]], { encoding: 'utf8' })
}
blank()
const passwordless = lockStep('true')
assertEqual(passwordless.stdout, 'omarchy-brightness-keyboard off\nomarchy-brightness-display off\n', 'idle only blanks with passwordless login')
assertEqual(passwordless.status, state.blankedExitCode, 'idle reports that it blanked instead of locking')
const locked = lockStep('false')
assertEqual(locked.stdout, 'omarchy-system-lock\n', 'idle locks without passwordless login')
assertEqual(locked.status, 0, 'a real lock is not taken for a blank')

state.idleMonitor.isIdle = false
state.handleActiveSignal()
assert(state.wakeProcess.running && state.screensaverStopProcess.running && !state.blanked, 'input wakes a blanked desktop and stops its screensaver')

blank()
assertEqual(state.wakeBlanked(), 'ok', 'opening the lid wakes a blanked desktop')
assert(state.wakeProcess.running && !state.idledThisCycle && !state.blanked, 'opening the lid ends the blanked cycle')
assertEqual(state.idleMonitorRearmTimer.restarts, 1, 'opening the lid restarts the idle timeout')

assertEqual(state.wakeBlanked(), 'active', 'opening the lid leaves a lit desktop to the plain wake')
assertEqual(state.idleMonitorRearmTimer.restarts, 1, 'opening the lid leaves the timeout of a lit desktop alone')

state.lockProcess.running = true
state.wakeProcess.running = false
assertEqual(state.wakeBlanked(), 'active', 'opening the lid during a blank still runs the plain wake')
assertEqual(state.idleMonitorRearmTimer.restarts, 2, 'opening the lid during a blank restarts the idle timeout')
state.lockProcess.running = false
state.idleMonitor.isIdle = false
state.handleBlanked()
assert(state.wakeProcess.running && !state.blanked, 'a blank that lands after the lid opened wakes again')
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

for help_arg in -h --help; do
  status=0
  HOME="$test_home" "$ROOT/bin/omarchy-toggle-idle" "$help_arg" >"$test_tmp/out" 2>"$test_tmp/err" || status=$?
  (( status == 0 )) || fail "Stay Awake $help_arg exits 0" "exit $status"
  [[ $(<"$test_tmp/out") == "Usage: omarchy-toggle-idle [toggle|stay-awake|allow-idle|status]" ]] ||
    fail "Stay Awake $help_arg prints usage to stdout" "$(<"$test_tmp/out")"
  [[ ! -s $test_tmp/err ]] || fail "Stay Awake $help_arg writes nothing to stderr" "$(<"$test_tmp/err")"
  [[ ! -e $test_home/.local/state/omarchy/indicators/stay-awake ]] ||
    fail "Stay Awake $help_arg leaves state unchanged"
done
for bad_args in "bogus" "--help bogus"; do
  read -r -a args <<<"$bad_args"
  status=0
  HOME="$test_home" "$ROOT/bin/omarchy-toggle-idle" "${args[@]}" >"$test_tmp/out" 2>"$test_tmp/err" || status=$?
  (( status == 1 )) || fail "Stay Awake $bad_args exits 1" "exit $status"
  [[ ! -s $test_tmp/out ]] || fail "Stay Awake $bad_args writes nothing to stdout" "$(<"$test_tmp/out")"
  [[ $(<"$test_tmp/err") == "Usage: omarchy-toggle-idle [toggle|stay-awake|allow-idle|status]" ]] ||
    fail "Stay Awake $bad_args prints usage to stderr" "$(<"$test_tmp/err")"
  [[ ! -e $test_home/.local/state/omarchy/indicators/stay-awake ]] ||
    fail "Stay Awake $bad_args leaves state unchanged"
done
pass "Stay Awake handles help and rejects invalid arguments without changing state"

if ! command -v dbus-run-session >/dev/null; then
  skip "screensaver helper honors inhibits on a private bus"
else
  if ! output=$(timeout 20 dbus-run-session -- /usr/bin/python3 - "$ROOT/shell/plugins/services/idle/screensaver.py" 2>&1 <<'PY'
import json, os, select, subprocess, sys, time
from gi.repository import Gio, GLib

# The private bus stands in for the system bus too, so the test can play logind.
os.environ["DBUS_SYSTEM_BUS_ADDRESS"] = os.environ["DBUS_SESSION_BUS_ADDRESS"]
helper = subprocess.Popen(["/usr/bin/python3", sys.argv[1]], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)

def message():
  if not select.select([helper.stdout], [], [], 5)[0]:
    sys.exit("helper published nothing")
  return json.loads(helper.stdout.readline())

def apps():
  return [i["app"] for i in message()["inhibitors"]]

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

assert apps() == []
player, other = client(), client()
for _ in range(50):
  if has_owner(player, "org.freedesktop.ScreenSaver"):
    break
  time.sleep(0.1)

assert has_owner(player, "org.freedesktop.ScreenSaver"), "ScreenSaver name is owned"
assert not has_owner(player, "org.freedesktop.PowerManagement"), "PowerManagement stays unowned"

(cookie,) = call(player, "/org/freedesktop/ScreenSaver", "Inhibit", GLib.Variant("(ss)", ("chromium", "Video Wake Lock"))).unpack()
assert cookie != 0, "cookie must be nonzero for xdg-desktop-portal-gtk"
assert apps() == ["chromium"], "Inhibit on Chromium path"

# Another client cannot release someone else's inhibit by cookie.
call(other, "/ScreenSaver", "UnInhibit", GLib.Variant("(u)", (cookie,)))
(cookie2,) = call(player, "/ScreenSaver", "Inhibit", GLib.Variant("(ss)", ("firefox", "Playing video"))).unpack()
assert cookie2 != 0 and cookie2 != cookie
assert apps() == ["chromium", "firefox"], "another client cannot release an inhibit"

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
assert apps() == ["firefox"], "owner releases only its own cookie and MPRIS drop keeps inhibits"

# logind announcing a sleep is passed on; the wake after it is not.
other.call_sync(
  "org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "RequestName",
  GLib.Variant("(su)", ("org.freedesktop.login1", 0)), None, 0, 5000, None,
)
for sleeping in (True, False):
  other.emit_signal(None, "/org/freedesktop/login1", "org.freedesktop.login1.Manager", "PrepareForSleep", GLib.Variant("(b)", (sleeping,)))
assert message() == {"sleeping": True}, "a sleep is announced"

# Client leaving the bus releases remaining inhibits.
player.close_sync(None)
assert apps() == [], "disconnect releases remaining inhibits"

# Closing stdin exits helper promptly.
helper.stdin.close()
assert helper.wait(5) == 0, "helper exits cleanly when stdin closes"

# Broken stdout pipe fails Inhibit and exits instead of holding the name stale.
broken = subprocess.Popen(["/usr/bin/python3", sys.argv[1]], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)
assert select.select([broken.stdout], [], [], 5)[0]
assert json.loads(broken.stdout.readline()) == {"inhibitors": []}
watcher = client()
for _ in range(50):
  if has_owner(watcher, "org.freedesktop.ScreenSaver"):
    break
  time.sleep(0.1)
broken.stdout.close()
try:
  call(watcher, "/org/freedesktop/ScreenSaver", "Inhibit", GLib.Variant("(ss)", ("chromium", "Video Wake Lock")))
  sys.exit("Inhibit should fail when helper stdout is closed")
except GLib.Error as err:
  assert "idle service disconnected" in err.message, f"unexpected error: {err.message}"
assert broken.wait(5) == 0, "helper exits cleanly on broken stdout pipe"
broken.stdin.close()
watcher.close_sync(None)
PY
  ); then
    fail "screensaver helper honors inhibits on a private bus" "$output"
  fi
  pass "screensaver helper honors inhibits on a private bus"
fi

no_bus_status=0
env -u DBUS_SESSION_BUS_ADDRESS DBUS_SESSION_BUS_ADDRESS="" /usr/bin/python3 "$ROOT/shell/plugins/services/idle/screensaver.py" </dev/null >/dev/null 2>&1 || no_bus_status=$?
(( no_bus_status == 78 )) || fail "screensaver helper exits 78 without a session bus" "got $no_bus_status"
pass "screensaver helper exits 78 without a session bus"

require_quickshell "idle suspend service test"
qml_fixture_scratch
# The service runs its commands under `bash -lc`, and a login shell puts the
# real ones back ahead of these stubs, which would lock and suspend this machine.
printf '#!/bin/bash\n[[ ${1:-} == "-lc" ]] && shift && set -- -c "$@"\nexec /bin/bash "$@"\n' >"$QML_FIXTURE_TMP/bin/bash"
printf '#!/bin/bash\necho "$*" >>"$HOME/systemctl.log"\n' >"$QML_FIXTURE_TMP/bin/systemctl"
printf '#!/bin/bash\necho false\n' >"$QML_FIXTURE_TMP/bin/omarchy-shell"
# A screensaver that exits at once ends the cycle itself, before a deadline in its launch grace can fire.
printf '#!/bin/bash\nexec sleep 2\n' >"$QML_FIXTURE_TMP/bin/omarchy-launch-screensaver"
for stub in omarchy-system-lock omarchy-system-wake pkill; do
  printf '#!/bin/bash\nexit 0\n' >"$QML_FIXTURE_TMP/bin/$stub"
done
chmod +x "$QML_FIXTURE_TMP/bin/"*

# No session bus, so the inhibit helper leaves the desktop's own alone.
DBUS_SESSION_BUS_ADDRESS="" run_qml_fixture idle-suspend "idle suspend outlives the lock, spares a returned user and re-arms after firing" Commons

# Once from the deadline that fired after the lock; never from the one inside the screensaver grace.
[[ $(<"$QML_FIXTURE_TMP/home/systemctl.log") == "suspend" ]] || fail "a fired suspend deadline runs systemctl suspend exactly once" "$(cat "$QML_FIXTURE_TMP/home/systemctl.log" 2>&1)"
pass "a fired suspend deadline runs systemctl suspend exactly once"
