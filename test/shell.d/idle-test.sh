#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const os = require('os')
const vm = require('vm')
const { spawnSync } = require('child_process')
const idle = requireFromRoot('shell/plugins/services/idle/IdleModel.js')
const serviceSource = fs.readFileSync(root + '/shell/plugins/services/idle/Service.qml', 'utf8')

assertEqual(idle.secondsFromConfig('42.9', 10), 42, 'idle floors configured seconds')
assertEqual(idle.secondsFromConfig('-1', 10), 10, 'idle rejects negative seconds')
assertEqual(idle.secondsFromConfig('nope', 10), 10, 'idle rejects invalid seconds')
assertEqual(idle.optionalSecondsFromConfig('42.9'), 42, 'idle floors an optional timeout')
assertEqual(idle.optionalSecondsFromConfig(undefined), -1, 'idle disables an omitted optional timeout')
assertEqual(idle.optionalSecondsFromConfig(true), -1, 'idle rejects a boolean optional timeout')
assertEqual(idle.optionalSecondsFromConfig([900]), -1, 'idle rejects an array optional timeout')
assertEqual(idle.optionalSecondsFromConfig('999999999'), idle.MAX_TIMEOUT_SECONDS, 'idle clamps an optional timeout at the safe timer ceiling')
assertEqual(idle.MAX_TIMEOUT_SECONDS, 2147483, 'idle derives the safe timer ceiling in seconds')
assertEqual(idle.secondsFromConfig(0, 300), 0, 'idle keeps an explicit zero timeout')
assertEqual(idle.firstIdleTimeout(150, 300), 150, 'idle uses the sooner of screensaver and lock')
assertEqual(idle.firstIdleTimeout(0, 300), 300, 'idle ignores a disabled screensaver when computing first idle')
assertEqual(idle.firstIdleTimeout(150, 0), 150, 'idle ignores a disabled lock when computing first idle')
assertEqual(idle.firstIdleTimeout(0, 0), 0, 'idle has no first-idle timeout when both actions are disabled')
assertEqual(idle.firstIdleTimeout(150, 300, 120), 120, 'idle includes suspend when choosing the first idle deadline')
assertEqual(idle.delayAfterFirstIdle(300, 150), 150, 'idle delays lock until its own timeout')
assertEqual(idle.delayAfterFirstIdle(150, 150), 0, 'idle fires an action immediately when it is the first timeout')
assertEqual(idle.delayAfterFirstIdle(0, 150), 0, 'idle does not schedule a disabled action')

// Run the service's event handlers with fake timers and processes. No test
// case can launch the real lock or suspend commands.
function timer() {
  return {
    running: false,
    interval: 0,
    stop() { this.running = false },
    restart() { this.running = true }
  }
}

const later = []
const state = vm.createContext({
  Qt: { callLater: callback => later.push(callback) },
  logEvent() {},
  runProcess() {},
  screensaverTimer: timer(),
  lockTimer: timer(),
  screensaverLaunchGraceTimer: timer(),
  suspendTimer: timer(),
  suspendRetryTimer: timer(),
  idleMonitor: { isIdle: false, timeout: 150 },
  suspendInhibitorMonitor: { isIdle: true },
  suspendInhibitorCheck: { running: false },
  suspendProcess: { running: false },
  screensaverStopProcess: { running: false },
  wakeProcess: { running: false },
  idleEnabled: true,
  idleTimersEnabled: true,
  idleTimeoutsReady: true,
  idleMonitorArmed: true,
  idleMonitorRearmTimer: timer(),
  suspendEnabled: true,
  firstIdleTimeoutSeconds: 150,
  suspendDelaySeconds: 600,
  suspendGeneration: 0
})
state.root = state
vm.runInContext(serviceSource.match(/^  function .*?^  }/gms).join('\n'), state)

state.startIdleCycle()
state.idleMonitor.isIdle = true
state.firstIdleTimeoutSeconds = 120
state.retimeIdleMonitor()
assertEqual(state.idleMonitor.timeout, 150, 'retiming waits while the current idle deadline is running')
state.idleMonitor.isIdle = false
state.retimeIdleMonitor()
assertEqual(state.idleMonitor.timeout, 120, 'retiming uses the new deadline once the user is active')
state.handleIdleChanged()
assert(state.suspendPending, 'the monitor rearm pulse does not cancel a pending suspend')
state.idleMonitorRearmTimer.stop()
state.handleIdleChanged()
assert(!state.suspendPending, 'activity still cancels suspend once the monitor rearm pulse ends')

state.startIdleCycle()
state.handleSleepEvent('/org/freedesktop/login1: org.freedesktop.login1.Manager.PrepareForSleep (true,)')
assert(!state.suspendTimer.running && !state.idleMonitorArmed, 'sleep cancels the old countdown')
state.handleSleepEvent('/org/freedesktop/login1: org.freedesktop.login1.Manager.PrepareForSleep (false,)')
assert(!state.suspendTimer.running && !state.idleMonitorArmed, 'resume waits for fresh idle detection')
later.shift()()
state.idleMonitor.isIdle = true
state.handleIdleChanged()
assert(state.suspendTimer.running && state.suspendTimer.interval === 600000, 'unattended wake can start a fresh idle cycle')
state.idledThisCycle = false
state.idleMonitor.isIdle = false
state.handleIdleChanged()
assert(!state.suspendTimer.running && !state.suspendPending, 'activity cancels suspend after the lock timer finishes')

state.handleSleepEvent('The name org.freedesktop.login1 is owned by :1.6')
state.startIdleCycle()
state.screensaverStartedThisCycle = true
state.screensaverLaunchGraceTimer.restart()
state.handleActiveSignal()
assert(state.suspendPending, 'activity inside screensaver launch grace leaves the decision pending')
state.attemptSuspend()
assert(!state.suspendPending && !state.suspendInhibitorCheck.running && !state.suspendProcess.running,
  'suspend deadline cancels for a returned user inside screensaver launch grace')

state.startIdleCycle()
state.screensaverStartedThisCycle = true
state.screensaverLaunchGraceTimer.restart()
state.idleMonitor.isIdle = true
state.attemptSuspend()
const graceGeneration = state.suspendInhibitorCheck.generation
assert(state.suspendInhibitorCheck.running, 'idle user inside launch grace can start an inhibitor check')
state.idleMonitor.isIdle = false
state.handleActiveSignal()
state.suspendInhibitorCheck.running = false
state.handleInhibitorCheck(graceGeneration, 0, 0)
assert(!state.suspendPending && !state.suspendProcess.running,
  'activity during the inhibitor query cancels suspend inside launch grace')

state.startIdleCycle()
state.attemptSuspend()
const staleGeneration = state.suspendInhibitorCheck.generation
assert(state.suspendInhibitorCheck.running, 'suspend first starts the inhibitor check')
state.handleSessionUnlocked()
later.shift()()
state.startIdleCycle()
state.handleInhibitorCheck(staleGeneration, 0, 0)
assert(!state.suspendProcess.running && !state.suspendRetryTimer.running, 'an old check cannot suspend after unlock, even during a new idle cycle')
state.handleInhibitorCheck(state.suspendGeneration, 1, 0)
assert(state.suspendRetryTimer.running && !state.suspendProcess.running, 'an unsuccessful inhibitor check defers suspend')
state.handleInhibitorCheck(state.suspendGeneration, 0, 0)
assert(state.suspendProcess.running, 'a clear inhibitor check permits the current suspend')

// Exercise the host's actual publisher for both the built-in lock and a clone.
// Fingerprint unlock needs to cancel suspend without a Wayland activity event.
const shellSource = fs.readFileSync(root + '/shell/shell.qml', 'utf8')
const publisherSource = shellSource.match(/var publishLock = (function\(locked\) \{[\s\S]*?\n          \})\n          if/)[1]
for (const lockId of ['omarchy.lock', 'custom.lock']) {
  state.cancelIdleCycle()
  state.suspendProcess.running = false
  state.suspendInhibitorCheck.running = false
  state.startIdleCycle()
  state.attemptSuspend()
  const generation = state.suspendInhibitorCheck.generation
  const host = {
    sessionLocked: true,
    pluginRegistry: { resolveEnabledId: () => lockId },
    firstPartyServiceFor: () => state
  }
  const publishLock = vm.runInNewContext('(' + publisherSource + ')', { shell: host, key: lockId })
  publishLock(false)
  assert(!host.sessionLocked && !state.suspendPending, lockId + ' unlock cancels automatic suspend without input')
  state.handleInhibitorCheck(generation, 0, 0)
  assert(!state.suspendProcess.running, lockId + ' unlock invalidates an in-flight inhibitor check')
  later.shift()()
  const unlockedGeneration = state.suspendGeneration
  publishLock(false)
  assertEqual(state.suspendGeneration, unlockedGeneration, lockId + ' repeated unlocked status does not reset idle')
  host.sessionLocked = true
  host.pluginRegistry.resolveEnabledId = () => 'another.lock'
  publishLock(false)
  assert(host.sessionLocked && state.suspendGeneration === unlockedGeneration,
    lockId + ' cannot publish unlock after being replaced')
}

const query = JSON.parse(serviceSource.match(/command: (\["bash", "-o", "pipefail".*\])/)[1])
const fixture = fs.mkdtempSync(path.join(os.tmpdir(), 'omarchy-idle-inhibitors-'))
try {
  fs.writeFileSync(path.join(fixture, 'systemd-inhibit'), '#!/bin/bash\nprintf "%s" "$INHIBITORS"\nexit "$INHIBITOR_STATUS"\n', { mode: 0o700 })
  function probe(inhibitors, status = '0') {
    return spawnSync(query[0], query.slice(1), {
      env: { ...process.env, PATH: fixture + ':' + process.env.PATH, INHIBITORS: inhibitors, INHIBITOR_STATUS: status }
    }).status
  }
  assertEqual(probe('[]'), 0, 'a successful empty logind list allows suspend')
  assert(probe('[{"what":"sleep:idle","mode":"block"}]') > 0, 'logind blocks with an idle component defer suspend')
  assertEqual(probe('[{"what":"idle","mode":"delay"}]'), 0, 'non-blocking inhibitors do not defer suspend')
  assert(probe('{"what":"idle"}') > 0 && probe('[{}]') > 0, 'malformed logind data defers suspend')
  assert(probe('[]', '2') > 0, 'a failed logind query defers suspend even with valid stdout')
} finally {
  fs.rmSync(fixture, { recursive: true })
}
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
import json, select, subprocess, sys, time
from gi.repository import Gio, GLib

helper = subprocess.Popen(["/usr/bin/python3", sys.argv[1]], stdin=subprocess.PIPE, stdout=subprocess.PIPE, text=True)

def apps():
  if not select.select([helper.stdout], [], [], 5)[0]:
    sys.exit("helper published nothing")
  return [i["app"] for i in json.loads(helper.stdout.readline())["inhibitors"]]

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
