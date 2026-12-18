#!/usr/bin/python3

# Owns org.freedesktop.ScreenSaver for the idle service. Browsers and players
# request idle inhibition over this D-Bus name (xdg-desktop-portal-gtk forwards
# the Inhibit portal here too), and QML has no way to export a D-Bus object of
# its own.
#
# Only ScreenSaver is owned. Chromium sends audio, downloads, and WebRTC to
# org.freedesktop.PowerManagement, which stays unowned so background music
# cannot pin the screensaver and lock off.
#
# To keep active inhibits intact across omarchy-shell restarts (updates, theme
# switches, reloads), the helper splits into two roles:
# - `--daemon`: a detached session-lifetime holder that owns
#   org.freedesktop.ScreenSaver, tracks active cookies, and publishes snapshots
#   over org.omarchy.ScreenSaverInhibit until the session bus closes or the
#   helper script on disk is updated or rolled back.
# - default (bridge): the shell's child process. It ensures the session holder
#   is running, asks an outdated holder at the same path to retire once idle,
#   streams one JSON line per change to stdout, and exits when the shell closes
#   stdin without dropping the holder's cookies.

import hashlib
import json
import os
import random
import signal
import subprocess
import sys
import time
import warnings

import gi

warnings.filterwarnings("ignore", message=".*register_object is deprecated.*")

gi.require_version("Gio", "2.0")
gi.require_version("GLibUnix", "2.0")
from gi.repository import Gio, GLib, GLibUnix  # noqa: E402

NAME = "org.freedesktop.ScreenSaver"

# Chromium, Chrome, Electron, Steam, and xdg-desktop-portal-gtk call the
# standard path; Firefox, Zen, and VLC call the legacy KDE path.
PATHS = ["/org/freedesktop/ScreenSaver", "/ScreenSaver"]

STATE_INTERFACE_NAME = "org.omarchy.ScreenSaverInhibit"
STATE_PATH = "/org/omarchy/ScreenSaverInhibit"

MAX_INHIBITORS = 256
MAX_TEXT = 4096
NO_SESSION_BUS_EXIT = 78
DAEMON_START_TIMEOUT_MS = 5000
DAEMON_RESPAWN_COOLDOWN_S = 5.0
SCRIPT_CHANGE_DEBOUNCE_MS = 150
SCRIPT_PATH = os.path.realpath(__file__)
EMPTY_PAYLOAD = json.dumps({"inhibitors": []})

INTERFACE = Gio.DBusNodeInfo.new_for_xml("""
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
""").interfaces[0]

STATE_INTERFACE = Gio.DBusNodeInfo.new_for_xml("""
<node>
  <interface name="org.omarchy.ScreenSaverInhibit">
    <method name="GetInhibitors">
      <arg name="payload" type="s" direction="out"/>
    </method>
    <method name="GetVersion">
      <arg name="version" type="s" direction="out"/>
      <arg name="path" type="s" direction="out"/>
    </method>
    <method name="Retire"/>
    <signal name="Changed">
      <arg name="payload" type="s"/>
    </signal>
    <signal name="Retiring"/>
  </interface>
</node>
""").interfaces[0]


def read_script_state(path=SCRIPT_PATH):
  try:
    with open(path, "rb") as handle:
      data = handle.read()
  except OSError:
    return None, False
  digest = hashlib.sha256(data).hexdigest()
  supports_daemon = STATE_INTERFACE_NAME.encode("ascii") in data
  return digest, supports_daemon


def run_daemon():
  try:
    connection = Gio.bus_get_sync(Gio.BusType.SESSION, None)
  except GLib.Error:
    return NO_SESSION_BUS_EXIT

  connection.set_exit_on_close(False)
  loop = GLib.MainLoop()

  inhibitors = {}
  owner_watches = {}
  # Random nonzero start keeps a stale cookie from before a restart from
  # matching one handed out since, and avoids 0 (which xdg-desktop-portal-gtk
  # skips on UnInhibit).
  next_cookie = random.randint(1, 0x7FFFFFFF)
  name_owned = False
  daemon_version, _ = read_script_state(SCRIPT_PATH)
  daemon_version = daemon_version or ""
  retire_pending = False
  retiring = False
  script_check_id = 0

  def payload_json():
    return json.dumps({
      "inhibitors": [{"app": i["app"], "reason": i["reason"]} for i in inhibitors.values()],
    })

  def emit_changed():
    try:
      connection.emit_signal(
        None,
        STATE_PATH,
        STATE_INTERFACE_NAME,
        "Changed",
        GLib.Variant("(s)", (payload_json(),)),
      )
    except GLib.Error:
      pass

  def retire_now():
    nonlocal retiring
    if retiring:
      return
    retiring = True
    try:
      connection.emit_signal(
        None,
        STATE_PATH,
        STATE_INTERFACE_NAME,
        "Retiring",
        None,
      )
      connection.flush_sync(None)
    except GLib.Error:
      pass
    loop.quit()

  def check_script_update():
    nonlocal script_check_id, retire_pending
    script_check_id = 0
    if not daemon_version or retiring:
      return GLib.SOURCE_REMOVE
    disk_version, supports_daemon = read_script_state(SCRIPT_PATH)
    if disk_version == daemon_version:
      return GLib.SOURCE_REMOVE
    retire_pending = True
    # On rollback to a non-daemon helper or script removal, exit immediately so
    # the restored helper can own org.freedesktop.ScreenSaver instead of queuing
    # behind a detached holder it cannot query. On a forward update to another
    # daemon-capable helper, defer exit until active inhibits release.
    if not supports_daemon or not inhibitors:
      retire_now()
    return GLib.SOURCE_REMOVE

  def on_script_changed(monitor, file, other_file, event_type):
    nonlocal script_check_id
    if script_check_id:
      GLib.source_remove(script_check_id)
    script_check_id = GLib.timeout_add(SCRIPT_CHANGE_DEBOUNCE_MS, check_script_update)

  def allocate_cookie():
    nonlocal next_cookie
    while next_cookie in inhibitors or next_cookie == 0:
      next_cookie = next_cookie % 0xFFFFFFFF + 1
    cookie = next_cookie
    next_cookie = next_cookie % 0xFFFFFFFF + 1
    return cookie

  def unwatch_all_owners():
    for watch in owner_watches.values():
      Gio.bus_unwatch_name(watch)
    owner_watches.clear()

  def remove_inhibitor(cookie):
    owner = inhibitors.pop(cookie)["owner"]
    if not any(inhibitor["owner"] == owner for inhibitor in inhibitors.values()):
      watch = owner_watches.pop(owner, None)
      if watch is not None:
        Gio.bus_unwatch_name(watch)

  # A caller that leaves the bus without UnInhibit, by crashing or quitting
  # mid-video, releases everything it held. Watching only unique names currently
  # holding an inhibit avoids waking on unrelated bus traffic, and dropping a
  # well-known name (like an MPRIS name) leaves the unique name connected.
  def on_owner_vanished(conn, owner):
    watch = owner_watches.pop(owner, None)
    if watch is not None:
      Gio.bus_unwatch_name(watch)
    gone = [cookie for cookie, inhibitor in inhibitors.items() if inhibitor["owner"] == owner]
    for cookie in gone:
      del inhibitors[cookie]
    if gone:
      emit_changed()
      if retire_pending and not inhibitors:
        retire_now()

  def on_screensaver_call(conn, sender, path, interface, method, params, invocation):
    if method == "Inhibit":
      if len(inhibitors) >= MAX_INHIBITORS:
        invocation.return_dbus_error(
          "org.freedesktop.DBus.Error.LimitsExceeded",
          "too many outstanding inhibits",
        )
        return
      app, reason = params.unpack()
      cookie = allocate_cookie()
      inhibitors[cookie] = {
        "app": str(app)[:MAX_TEXT],
        "reason": str(reason)[:MAX_TEXT],
        "owner": sender,
      }
      if sender not in owner_watches:
        # Gio checks whether the unique name still exists after subscribing,
        # catching a client that disconnects between Inhibit and watch setup.
        owner_watches[sender] = Gio.bus_watch_name_on_connection(
          conn, sender, Gio.BusNameWatcherFlags.NONE, None, on_owner_vanished,
        )
      emit_changed()
      invocation.return_value(GLib.Variant("(u)", (cookie,)))
    elif method == "UnInhibit":
      (cookie,) = params.unpack()
      # Only the caller that took an inhibit can release it.
      if inhibitors.get(cookie, {}).get("owner") == sender:
        remove_inhibitor(cookie)
        emit_changed()
      invocation.return_value(None)
      if retire_pending and not inhibitors:
        retire_now()

  def on_state_call(conn, sender, path, interface, method, params, invocation):
    nonlocal retire_pending
    if method == "GetInhibitors":
      invocation.return_value(GLib.Variant("(s)", (payload_json(),)))
    elif method == "GetVersion":
      invocation.return_value(GLib.Variant("(ss)", (daemon_version, SCRIPT_PATH)))
    elif method == "Retire":
      retire_pending = True
      invocation.return_value(None)
      if not inhibitors:
        retire_now()

  def on_name_acquired(conn, name):
    nonlocal name_owned
    name_owned = True

  def on_name_lost(conn, name):
    nonlocal name_owned
    if name_owned:
      name_owned = False
      if inhibitors:
        inhibitors.clear()
        unwatch_all_owners()
        emit_changed()
    # Either another holder already owns the name (DO_NOT_QUEUE) or we lost it.
    loop.quit()

  for path in PATHS:
    connection.register_object(path, INTERFACE, on_screensaver_call)
  connection.register_object(STATE_PATH, STATE_INTERFACE, on_state_call)

  connection.connect("closed", lambda *_: loop.quit())
  own_id = Gio.bus_own_name_on_connection(
    connection,
    NAME,
    Gio.BusNameOwnerFlags.DO_NOT_QUEUE,
    on_name_acquired,
    on_name_lost,
  )

  file_monitor = None
  if daemon_version:
    try:
      file_monitor = Gio.File.new_for_path(SCRIPT_PATH).monitor_file(
        Gio.FileMonitorFlags.NONE, None,
      )
      file_monitor.connect("changed", on_script_changed)
    except GLib.Error:
      file_monitor = None

  GLibUnix.signal_add(GLib.PRIORITY_DEFAULT, signal.SIGTERM, lambda: (loop.quit(), GLib.SOURCE_REMOVE)[1])
  GLibUnix.signal_add(GLib.PRIORITY_DEFAULT, signal.SIGINT, lambda: (loop.quit(), GLib.SOURCE_REMOVE)[1])

  loop.run()
  if script_check_id:
    GLib.source_remove(script_check_id)
  if file_monitor is not None:
    file_monitor.cancel()
  unwatch_all_owners()
  Gio.bus_unown_name(own_id)
  return 0


def run_bridge():
  try:
    connection = Gio.bus_get_sync(Gio.BusType.SESSION, None)
  except GLib.Error:
    return NO_SESSION_BUS_EXIT

  connection.set_exit_on_close(False)
  loop = GLib.MainLoop()

  exit_code = 0
  active_owner = None
  changed_sub_id = 0
  retiring_sub_id = 0
  synced = False
  planned_retire = False
  last_published = None
  start_timeout_id = 0
  last_spawn_monotonic = 0.0
  spawned_daemons = {}

  def redirect_stdout_devnull():
    try:
      devnull = os.open(os.devnull, os.O_WRONLY)
      os.dup2(devnull, sys.stdout.fileno())
      os.close(devnull)
    except OSError:
      pass

  def publish_raw(payload):
    nonlocal last_published
    if payload == last_published:
      return True
    try:
      print(payload, flush=True)
    except BrokenPipeError:
      redirect_stdout_devnull()
      loop.quit()
      return False
    last_published = payload
    return True

  def cancel_start_timeout():
    nonlocal start_timeout_id
    if start_timeout_id:
      GLib.source_remove(start_timeout_id)
      start_timeout_id = 0

  def unsubscribe_state_signals():
    nonlocal changed_sub_id, retiring_sub_id
    if changed_sub_id:
      connection.signal_unsubscribe(changed_sub_id)
      changed_sub_id = 0
    if retiring_sub_id:
      connection.signal_unsubscribe(retiring_sub_id)
      retiring_sub_id = 0

  def on_daemon_exited(pid, status):
    proc = spawned_daemons.pop(pid, None)
    if proc is not None:
      proc.returncode = os.waitstatus_to_exitcode(status)

  def on_start_timeout():
    nonlocal start_timeout_id, exit_code
    start_timeout_id = 0
    if active_owner is None:
      exit_code = 1
      loop.quit()
    return GLib.SOURCE_REMOVE

  def spawn_daemon(allow_immediate=False):
    nonlocal last_spawn_monotonic, start_timeout_id, exit_code
    now = time.monotonic()
    if not allow_immediate and last_spawn_monotonic and (now - last_spawn_monotonic) < DAEMON_RESPAWN_COOLDOWN_S:
      exit_code = 1
      loop.quit()
      return
    last_spawn_monotonic = now
    try:
      proc = subprocess.Popen(
        [sys.executable, SCRIPT_PATH, "--daemon"],
        stdin=subprocess.DEVNULL,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        start_new_session=True,
        close_fds=True,
      )
    except OSError:
      exit_code = 1
      loop.quit()
      return
    spawned_daemons[proc.pid] = proc
    GLib.child_watch_add(GLib.PRIORITY_DEFAULT, proc.pid, on_daemon_exited)
    cancel_start_timeout()
    start_timeout_id = GLib.timeout_add(DAEMON_START_TIMEOUT_MS, on_start_timeout)

  def on_changed(conn, sender, path, interface, signal_name, params):
    if not synced or sender != active_owner:
      return
    (payload,) = params.unpack()
    publish_raw(payload)

  def on_retiring(conn, sender, path, interface, signal_name, params):
    nonlocal planned_retire
    if sender == active_owner:
      planned_retire = True

  def on_retire_done(conn, result):
    try:
      conn.call_finish(result)
    except GLib.Error:
      pass

  def on_get_version(conn, result, expected_owner):
    nonlocal planned_retire
    if expected_owner != active_owner:
      return
    try:
      reply = conn.call_finish(result)
    except GLib.Error:
      return
    daemon_version, daemon_path = reply.unpack()
    # Only retire a holder launched from this same script path (an in-place
    # update or rollback). A bridge from another checkout shares the running
    # session holder instead of ping-ponging replacements.
    if daemon_path != SCRIPT_PATH:
      return
    disk_version, supports_daemon = read_script_state(SCRIPT_PATH)
    if not supports_daemon or (disk_version is not None and daemon_version != disk_version):
      planned_retire = True
      conn.call(
        expected_owner,
        STATE_PATH,
        STATE_INTERFACE_NAME,
        "Retire",
        None,
        None,
        Gio.DBusCallFlags.NONE,
        5000,
        None,
        on_retire_done,
      )

  def on_get_inhibitors(conn, result, expected_owner):
    nonlocal synced
    if expected_owner != active_owner:
      return
    try:
      reply = conn.call_finish(result)
    except GLib.Error:
      # Another non-Omarchy service owns org.freedesktop.ScreenSaver, or the
      # owner vanished mid-call. Stay quiet with an empty snapshot rather than
      # crash-looping.
      unsubscribe_state_signals()
      if expected_owner == active_owner:
        publish_raw(EMPTY_PAYLOAD)
      return
    (payload,) = reply.unpack()
    synced = True
    if not publish_raw(payload):
      return
    conn.call(
      expected_owner,
      STATE_PATH,
      STATE_INTERFACE_NAME,
      "GetVersion",
      None,
      GLib.VariantType("(ss)"),
      Gio.DBusCallFlags.NONE,
      5000,
      None,
      on_get_version,
      expected_owner,
    )

  def on_name_appeared(conn, name, name_owner):
    nonlocal active_owner, changed_sub_id, retiring_sub_id, synced, planned_retire
    cancel_start_timeout()
    unsubscribe_state_signals()
    active_owner = name_owner
    synced = False
    planned_retire = False
    # Subscribe before requesting the snapshot so updates emitted after
    # GetInhibitors cannot be missed; signals queued before the async reply
    # are ignored until synced becomes True.
    changed_sub_id = conn.signal_subscribe(
      name_owner,
      STATE_INTERFACE_NAME,
      "Changed",
      STATE_PATH,
      None,
      Gio.DBusSignalFlags.NONE,
      on_changed,
    )
    retiring_sub_id = conn.signal_subscribe(
      name_owner,
      STATE_INTERFACE_NAME,
      "Retiring",
      STATE_PATH,
      None,
      Gio.DBusSignalFlags.NONE,
      on_retiring,
    )
    conn.call(
      name_owner,
      STATE_PATH,
      STATE_INTERFACE_NAME,
      "GetInhibitors",
      None,
      GLib.VariantType("(s)"),
      Gio.DBusCallFlags.NONE,
      5000,
      None,
      on_get_inhibitors,
      name_owner,
    )

  def on_name_vanished(conn, name):
    nonlocal active_owner, synced, planned_retire
    was_active = active_owner is not None
    allow_immediate = planned_retire
    planned_retire = False
    unsubscribe_state_signals()
    active_owner = None
    synced = False
    if was_active:
      if not publish_raw(EMPTY_PAYLOAD):
        return
    _, supports_daemon = read_script_state(SCRIPT_PATH)
    if not supports_daemon:
      # The script on disk was rolled back to a non-daemon helper or removed;
      # exit cleanly so the shell runs the restored helper directly.
      loop.quit()
      return
    spawn_daemon(allow_immediate=allow_immediate)

  # The shell holds this pipe open for as long as it runs, so its closing means
  # the shell is gone, however it went. Exit cleanly and leave the session
  # holder intact for the replacement shell.
  def on_stdin(fd, condition):
    if condition & GLib.IOCondition.IN and not (condition & (GLib.IOCondition.HUP | GLib.IOCondition.ERR)):
      if os.read(fd, 4096):
        return GLib.SOURCE_CONTINUE
    loop.quit()
    return GLib.SOURCE_REMOVE

  def on_stdout_closed(fd, condition):
    redirect_stdout_devnull()
    loop.quit()
    return GLib.SOURCE_REMOVE

  connection.connect("closed", lambda *_: loop.quit())
  watch_id = Gio.bus_watch_name_on_connection(
    connection,
    NAME,
    Gio.BusNameWatcherFlags.NONE,
    on_name_appeared,
    on_name_vanished,
  )

  GLibUnix.fd_add_full(
    GLib.PRIORITY_DEFAULT,
    sys.stdin.fileno(),
    GLib.IOCondition.IN | GLib.IOCondition.HUP | GLib.IOCondition.ERR,
    on_stdin,
  )
  GLibUnix.fd_add_full(
    GLib.PRIORITY_DEFAULT,
    sys.stdout.fileno(),
    GLib.IOCondition.ERR | GLib.IOCondition.HUP,
    on_stdout_closed,
  )
  GLibUnix.signal_add(GLib.PRIORITY_DEFAULT, signal.SIGTERM, lambda: (loop.quit(), GLib.SOURCE_REMOVE)[1])
  GLibUnix.signal_add(GLib.PRIORITY_DEFAULT, signal.SIGINT, lambda: (loop.quit(), GLib.SOURCE_REMOVE)[1])

  loop.run()
  cancel_start_timeout()
  unsubscribe_state_signals()
  Gio.bus_unwatch_name(watch_id)
  for proc in spawned_daemons.values():
    proc.returncode = 0
  return exit_code


def main():
  if len(sys.argv) == 2 and sys.argv[1] == "--daemon":
    return run_daemon()
  return run_bridge()


if __name__ == "__main__":
  sys.exit(main())
