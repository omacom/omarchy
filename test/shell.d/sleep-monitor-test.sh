#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command dbus-run-session

sleep_monitor="$ROOT/bin/omarchy-system-sleep-monitor"
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_omarchy="$tmpdir/omarchy"
event_log="$tmpdir/events.log"
stderr_log="$tmpdir/monitor-stderr.log"
mkdir -p "$mock_omarchy/bin"
: >"$event_log"
: >"$stderr_log"

cat >"$mock_omarchy/bin/omarchy-system-sleep-lock" <<'SH'
#!/bin/bash

printf 'lock-start\n' >>"$EVENT_LOG"
sleep 0.15
printf 'lock-end\n' >>"$EVENT_LOG"
SH
chmod +x "$mock_omarchy/bin/omarchy-system-sleep-lock"

dbus-run-session -- /usr/bin/python3 -I - \
  "$sleep_monitor" "$mock_omarchy" "$event_log" "$stderr_log" <<'PY'
import os
import subprocess
import sys
import time

import gi

gi.require_version("Gio", "2.0")
gi.require_version("GLib", "2.0")
from gi.repository import Gio, GLib

sleep_monitor, mock_omarchy, event_log, stderr_log = sys.argv[1:5]

LOGIN_BUS = "org.freedesktop.login1"
LOGIN_PATH = "/org/freedesktop/login1"
LOGIN_IFACE = "org.freedesktop.login1.Manager"

INTROSPECTION_XML = """
<node>
  <interface name="org.freedesktop.login1.Manager">
    <method name="Inhibit">
      <arg name="what" type="s" direction="in"/>
      <arg name="who" type="s" direction="in"/>
      <arg name="why" type="s" direction="in"/>
      <arg name="mode" type="s" direction="in"/>
      <arg name="pipe_fd" type="h" direction="out"/>
    </method>
    <signal name="PrepareForSleep">
      <arg name="start" type="b"/>
    </signal>
  </interface>
</node>
"""


def pass_test(description):
  print(f"ok - {description}", flush=True)


def fail_test(description, detail=""):
  if detail:
    print(detail, file=sys.stderr)
  print(f"not ok - {description}", file=sys.stderr)
  sys.exit(1)


def append_event(line):
  with open(event_log, "a", encoding="utf-8") as fh:
    fh.write(line + "\n")


def read_events():
  with open(event_log, "r", encoding="utf-8") as fh:
    return [line.strip() for line in fh if line.strip()]


class MockLogind:
  def __init__(self, bus):
    self.bus = bus
    self.inhibit_calls = []
    self.inhibitors = []
    self.reject_next = 0
    self.rejected = 0

    node_info = Gio.DBusNodeInfo.new_for_xml(INTROSPECTION_XML)
    self.reg_id = bus.register_object(
      LOGIN_PATH,
      node_info.interfaces[0],
      self.on_method_call,
      None,
      None,
    )
    self.change_bus_name("RequestName", GLib.Variant("(su)", (LOGIN_BUS, 0)))

  def change_bus_name(self, method, parameters):
    reply = self.bus.call_sync(
      "org.freedesktop.DBus",
      "/org/freedesktop/DBus",
      "org.freedesktop.DBus",
      method,
      parameters,
      GLib.VariantType("(u)"),
      Gio.DBusCallFlags.NONE,
      5000,
      None,
    )
    if reply.unpack()[0] != 1:
      fail_test("mock logind changes its bus ownership", f"{method} returned {reply.unpack()[0]}")

  def restart(self):
    self.change_bus_name("ReleaseName", GLib.Variant("(s)", (LOGIN_BUS,)))
    self.change_bus_name("RequestName", GLib.Variant("(su)", (LOGIN_BUS, 0)))

  def on_method_call(self, _conn, _sender, _path, _iface, method, params, invocation):
    if method != "Inhibit":
      invocation.return_dbus_error("org.freedesktop.DBus.Error.UnknownMethod", method)
      return

    args = params.unpack()
    self.inhibit_calls.append(args)

    if self.reject_next > 0:
      self.reject_next -= 1
      self.rejected += 1
      invocation.return_dbus_error(
        "org.freedesktop.login1.OperationInProgress",
        "The operation inhibition has been requested for is already running",
      )
      return

    r_fd, w_fd = os.pipe()
    os.set_inheritable(r_fd, False)
    os.set_inheritable(w_fd, False)

    inhibitor_id = len(self.inhibitors) + 1
    entry = {"id": inhibitor_id, "read_fd": r_fd, "closed": False}
    self.inhibitors.append(entry)

    def on_hup(_fd, _cond, item=entry):
      if not item["closed"]:
        item["closed"] = True
        append_event(f"fd-closed-{item['id']}")
        try:
          os.close(item["read_fd"])
        except OSError:
          pass
        item["read_fd"] = None
      return GLib.SOURCE_REMOVE

    GLib.io_add_watch(r_fd, GLib.IO_HUP | GLib.IO_IN | GLib.IO_ERR, on_hup)

    fd_list = Gio.UnixFDList.new()
    idx = fd_list.append(w_fd)
    os.close(w_fd)
    invocation.return_value_with_unix_fd_list(GLib.Variant("(h)", (idx,)), fd_list)

  def emit_prepare_for_sleep(self, going_to_sleep):
    self.bus.emit_signal(
      None,
      LOGIN_PATH,
      LOGIN_IFACE,
      "PrepareForSleep",
      GLib.Variant("(b)", (going_to_sleep,)),
    )
    self.bus.flush_sync(None)

  def cleanup(self):
    for item in self.inhibitors:
      if item["read_fd"] is not None:
        try:
          os.close(item["read_fd"])
        except OSError:
          pass
        item["read_fd"] = None
    self.bus.unregister_object(self.reg_id)


def pump_until(predicate, timeout_s=3.0):
  context = GLib.MainContext.default()
  deadline = time.monotonic() + timeout_s
  while time.monotonic() < deadline:
    while context.iteration(False):
      pass
    if predicate():
      return True
    time.sleep(0.01)
  while context.iteration(False):
    pass
  return predicate()


bus = Gio.bus_get_sync(Gio.BusType.SESSION, None)
logind = MockLogind(bus)
monitor = None
stderr_fh = open(stderr_log, "wb")

try:
  env = os.environ.copy()
  env["OMARCHY_PATH"] = mock_omarchy
  env["DBUS_SYSTEM_BUS_ADDRESS"] = env["DBUS_SESSION_BUS_ADDRESS"]
  env["EVENT_LOG"] = event_log

  monitor = subprocess.Popen(
    [sleep_monitor],
    env=env,
    stdin=subprocess.DEVNULL,
    stdout=subprocess.DEVNULL,
    stderr=stderr_fh,
  )

  if not pump_until(lambda: len(logind.inhibitors) == 1 or monitor.poll() is not None):
    fail_test("sleep monitor acquires logind delay inhibitor on startup", "timed out waiting for Inhibit()")
  if monitor.poll() is not None:
    fail_test("sleep monitor acquires logind delay inhibitor on startup", f"exited early: {monitor.returncode}")

  expected_args = ("sleep", "Omarchy", "Lock screen before suspend", "delay")
  if logind.inhibit_calls[0] != expected_args:
    fail_test("sleep monitor acquires logind delay inhibitor on startup", f"args: {logind.inhibit_calls[0]}")
  if logind.inhibitors[0]["closed"]:
    fail_test("sleep monitor acquires logind delay inhibitor on startup", "inhibitor FD closed immediately")
  pass_test("sleep monitor acquires logind delay inhibitor on startup")

  ps_args = subprocess.check_output(
    ["ps", "-o", "args=", "-p", str(monitor.pid)], text=True
  ).strip()
  if "omarchy-system-sleep-monitor" not in ps_args:
    fail_test("sleep monitor process stays detectable by omarchy-debug-idle", f"ps args: {ps_args}")
  pass_test("sleep monitor preserves its command name in argv")

  # The first sleep holds the inhibitor until the lock helper finishes.
  start = time.monotonic()
  logind.emit_prepare_for_sleep(True)
  if not pump_until(lambda: logind.inhibitors[0]["closed"] or monitor.poll() is not None, timeout_s=2.0):
    fail_test("PrepareForSleep(true) locks and releases the inhibitor FD promptly", "timed out waiting for FD close")
  elapsed = time.monotonic() - start
  if elapsed >= 2.0:
    fail_test("PrepareForSleep(true) locks and releases the inhibitor FD promptly", f"elapsed: {elapsed:.2f}s")

  events = read_events()
  if events != ["lock-start", "lock-end", "fd-closed-1"]:
    fail_test("PrepareForSleep(true) holds the inhibitor until sleep-lock finishes", f"events: {events}")
  pass_test("PrepareForSleep(true) holds the inhibitor until sleep-lock finishes and releases promptly")

  # Give the monitor a moment to ensure it did not exit right after releasing the FD.
  pump_until(lambda: monitor.poll() is not None, timeout_s=0.1)
  if monitor.poll() is not None:
    fail_test("sleep monitor stays running across suspend without restarting", f"exited with {monitor.returncode}")
  pass_test("sleep monitor stays running across suspend without restarting")

  # Resume while logind transiently reports OperationInProgress twice.
  logind.reject_next = 2
  logind.emit_prepare_for_sleep(False)
  if not pump_until(lambda: len(logind.inhibitors) == 2 or monitor.poll() is not None, timeout_s=3.0):
    fail_test("PrepareForSleep(false) re-acquires the inhibitor after transient OperationInProgress", "timed out")
  if monitor.poll() is not None:
    fail_test("PrepareForSleep(false) re-acquires the inhibitor after transient OperationInProgress", f"exited with {monitor.returncode}")
  if logind.rejected != 2 or logind.inhibitors[1]["closed"]:
    fail_test(
      "PrepareForSleep(false) re-acquires the inhibitor after transient OperationInProgress",
      f"rejected={logind.rejected}, closed={logind.inhibitors[1]['closed']}",
    )
  pass_test("PrepareForSleep(false) re-acquires the inhibitor after transient OperationInProgress")

  # Second suspend/resume cycle on the exact same persistent process.
  logind.emit_prepare_for_sleep(True)
  if not pump_until(lambda: logind.inhibitors[1]["closed"] or monitor.poll() is not None, timeout_s=2.0):
    fail_test("sleep monitor handles a second suspend cycle", "timed out waiting for second FD close")
  events = read_events()
  if events != ["lock-start", "lock-end", "fd-closed-1", "lock-start", "lock-end", "fd-closed-2"]:
    fail_test("sleep monitor handles a second suspend cycle", f"events: {events}")

  logind.emit_prepare_for_sleep(False)
  if not pump_until(lambda: len(logind.inhibitors) == 3 or monitor.poll() is not None, timeout_s=2.0):
    fail_test("sleep monitor handles a second resume cycle", "timed out waiting for third Inhibit()")
  if monitor.poll() is not None or logind.inhibitors[2]["closed"]:
    fail_test("sleep monitor handles repeated suspend and resume cycles", "monitor exited or third FD closed")
  pass_test("sleep monitor handles repeated suspend and resume cycles without restarting")

  # A replacement logind may never send PrepareForSleep(false) for the old job.
  logind.emit_prepare_for_sleep(True)
  if not pump_until(lambda: logind.inhibitors[2]["closed"], timeout_s=2.0):
    fail_test("monitor releases the inhibitor before logind restarts")
  logind.restart()
  if not pump_until(lambda: len(logind.inhibitors) == 4 or monitor.poll() is not None):
    fail_test("monitor rearms when logind restarts during sleep", "no new inhibitor")
  if monitor.poll() is not None or logind.inhibitors[3]["closed"]:
    fail_test("monitor rearms when logind restarts during sleep", "monitor exited or inhibitor closed")
  pass_test("monitor rearms when logind restarts during sleep")

  # Clean SIGTERM shutdown releases the active inhibitor FD and exits 0 silently.
  monitor.terminate()
  if not pump_until(lambda: monitor.poll() is not None and logind.inhibitors[3]["closed"], timeout_s=2.0):
    fail_test("SIGTERM closes the inhibitor FD and exits cleanly", "timed out waiting for clean exit")
  if monitor.returncode != 0:
    fail_test("SIGTERM closes the inhibitor FD and exits cleanly", f"exit status: {monitor.returncode}")

  stderr_fh.flush()
  stderr_fh.close()
  stderr_fh = None
  with open(stderr_log, "r", encoding="utf-8") as fh:
    stderr_text = fh.read()
  if stderr_text:
    fail_test("sleep monitor emits no warnings or errors during normal lifecycle", stderr_text)
  pass_test("SIGTERM closes the inhibitor FD and exits cleanly")
finally:
  if stderr_fh is not None:
    stderr_fh.close()
  if monitor is not None and monitor.poll() is None:
    monitor.kill()
    monitor.wait()
  logind.cleanup()
PY
