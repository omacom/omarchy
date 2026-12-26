#!/usr/bin/python3 -B
"""Manage the signed-in user's prints on a specific fprintd reader."""
import json
from pathlib import Path
import sqlite3
import subprocess
import sys
import time

from gi.repository import Gio, GLib

from names import FINGERS, Names
import lock
import sudo_pam

SERVICE = "net.reactivated.Fprint"
DEVICE = SERVICE + ".Device"
MANAGER = "/net/reactivated/Fprint/Manager"
APPLE = "Apple secure enclave fingerprint sensor"


def report(data):
  print(json.dumps(data, ensure_ascii=False), flush=True)


def journal(*args):
  result = subprocess.run(["journalctl", "--no-pager", "--quiet", *args], stdout=subprocess.PIPE,
                          stderr=subprocess.DEVNULL, text=True, errors="replace")
  return result.stdout if result.returncode == 0 else ""


def journal_cursor():
  # The service may not have written even one message yet.
  entry = journal("-n1", "-o", "json", "--output-fields=__CURSOR")
  return json.loads(entry)["__CURSOR"] if entry else ""


class Readers:
  def __init__(self, owner=None, initial_device=None):
    self.bus = Gio.bus_get_sync(Gio.BusType.SYSTEM)
    if owner is None:
      manager = Gio.DBusProxy.new_sync(self.bus, Gio.DBusProxyFlags.DO_NOT_LOAD_PROPERTIES,
                                       None, SERVICE, MANAGER, SERVICE + ".Manager", None)
      owner = manager.get_name_owner()
    self.owner = owner
    if not self.owner:
      raise ValueError("unavailable")
    self.prefix = self.bus.get_guid() + "|" + self.owner
    self.devices = []
    if initial_device:
      if self.call(MANAGER, SERVICE + ".Manager", "GetDefaultDevice")[0] != initial_device:
        raise ValueError("disconnected")
      paths = [initial_device]
    else:
      paths = self.call(MANAGER, SERVICE + ".Manager", "GetDevices")[0]
    for path in paths:
      props = self.call(path, "org.freedesktop.DBus.Properties", "GetAll", "(s)", DEVICE)[0]
      self.devices.append((path, props))

  def call(self, path, interface, method, signature=None, *args):
    params = GLib.Variant(signature, args) if signature else None
    return self.bus.call_sync(self.owner, path, interface, method, params, None,
                              Gio.DBusCallFlags.ALLOW_INTERACTIVE_AUTHORIZATION, 120000, None).unpack()

  def cleanup(self, path, method):
    # On disconnect even Stop and Release may fail. Keep the original result,
    # but surface cleanup failures when the operation itself succeeded.
    failed = sys.exception() is not None
    try:
      self.call(path, DEVICE, method)
    except GLib.Error:
      if not failed:
        raise

  def selected(self, token):
    for path, props in self.devices:
      if token == self.prefix + path:
        return path, props
    raise ValueError("unavailable")

  def fingers(self, path, user=""):
    try:
      return self.call(path, DEVICE, "ListEnrolledFingers", "(s)", user)[0]
    except GLib.Error as error:
      if Gio.DBusError.get_remote_error(error) == SERVICE + ".Error.NoEnrolledPrints":
        return []
      raise

  def names(self, path):
    return Names.for_device(self.devices, path, self.prefix)

  def scan(self, path, method, finger, props):
    loop = GLib.MainLoop()
    last = None
    stage = 0
    skip = int(props["name"] == APPLE)
    def signal(bus, sender, object_path, interface, name, params):
      nonlocal last, stage
      if name == "VerifyFingerSelected" and method == "Verify" and finger == "any":
        selected, = params.unpack()
        if selected == "any" or selected in FINGERS:
          print("selected", selected, flush=True)
        return
      if name != method + "Status":
        return
      result, done = params.unpack()
      if done:
        last = result
        loop.quit()
      elif result == "enroll-stage-passed":
        stage += 1
        if stage > skip:
          print("stage", stage - skip, flush=True)
      else:
        reason = {"swipe-too-short": "short", "finger-not-centered": "center",
                  "remove-and-retry": "lift", "too-fast": "fast"}.get(result.split("-", 1)[-1], "again")
        print("retry", reason, flush=True)

    sub = self.bus.signal_subscribe(self.owner, DEVICE, None, path, None,
                                    Gio.DBusSignalFlags.NONE, signal)
    watch = Gio.bus_watch_name_on_connection(self.bus, self.owner, Gio.BusNameWatcherFlags.NONE,
                                             None, lambda *_: loop.quit())
    try:
      cursor = journal_cursor() if method == "Enroll" and props["name"] == APPLE else ""
      self.call(path, DEVICE, method + "Start", "(s)", finger)
      print("step " + method.lower(), flush=True)
      if method == "Enroll":
        print("scan", props["scan-type"], flush=True)
        try:
          count = self.call(path, "org.freedesktop.DBus.Properties", "Get",
                            "(ss)", DEVICE, "num-enroll-stages")[0] - skip
        except GLib.Error:
          count = 0
        if count > 0:
          print("stages", count, flush=True)
      try:
        loop.run()
        if last in (None, "verify-disconnected", "enroll-disconnected"):
          raise ValueError("disconnected")
      finally:
        self.cleanup(path, method + "Stop")
    finally:
      self.bus.signal_unsubscribe(sub)
      Gio.bus_unwatch_name(watch)
    # libfprint masks SEP storage exhaustion to keep fprintd from automatically
    # deleting another print. Never infer it from an old or unrelated error.
    if last == "enroll-unknown-error" and props["name"] == APPLE:
      messages = journal("-u", "fprintd.service", "--after-cursor=" + cursor, "-o", "cat") if cursor else ""
      if "SEP fingerprint slots or host store are full" in messages:
        raise ValueError("full")
      # The local user may not be allowed to read the system journal. Offer
      # the shared-capacity check as a possibility, not a diagnosis.
      if not messages.strip():
        raise ValueError("touch-id")
    if last != {"Verify": "verify-match", "Enroll": "enroll-completed"}[method]:
      raise ValueError({"verify-no-match": "no-match", "enroll-duplicate": "duplicate",
                        "enroll-data-full": "full"}.get(last, "enroll" if method == "Enroll" else "stopped"))

  def initial(self, user, finger):
    path, props = self.devices[0]
    # The polkit prompt may itself have used this reader. Wait for pam_fprintd
    # to release it, then hold the same claim across the list and enrollment.
    for attempt in range(15):
      try:
        self.call(path, DEVICE, "Claim", "(s)", user)
        break
      except GLib.Error as error:
        if Gio.DBusError.get_remote_error(error) != SERVICE + ".Error.AlreadyInUse" or attempt == 14:
          raise
        time.sleep(1)
    try:
      # A pre-authorization list can miss saved prints. These users belong
      # in management, not first setup (which would also enable PAM).
      paths = self.call(MANAGER, SERVICE + ".Manager", "GetDevices")[0]
      if path not in paths:
        raise ValueError("disconnected")
      if any(self.fingers(reader, user) for reader in paths):
        return False
      self.scan(path, "Enroll", finger, props)
      return True
    finally:
      self.cleanup(path, "Release")

  def operate(self, action, token, finger, label=None):
    path, props = self.selected(token)
    if finger not in FINGERS and not (action == "verify" and finger == "any"):
      raise ValueError("unavailable")
    if action == "rename":
      # Editing a local label needs no claim on the sensor or authorization prompt.
      label = label.strip()
      if len(label) > 64 or any(not c.isprintable() for c in label):
        raise ValueError("name")
      saved = self.fingers(path)
      if finger not in saved:
        raise ValueError("unavailable")
      names = self.names(path)
      names.sync(saved)
      names.rename(finger, label)
      return
    self.call(path, DEVICE, "Claim", "(s)", "")
    try:
      saved = self.fingers(path)
      if action == "add":
        if finger in saved or len(saved) >= capacity(props):
          raise ValueError("full" if len(saved) >= capacity(props) else "duplicate")
        self.scan(path, "Enroll", finger, props)
        print("enrolled", flush=True)
        self.scan(path, "Verify", finger, props)
        print("done", flush=True)
      elif not saved or (finger != "any" and finger not in saved):
        raise ValueError("unavailable")
      elif action == "verify":
        self.scan(path, "Verify", finger, props)
        print("matched", flush=True)
      elif action == "remove":
        self.call(path, DEVICE, "DeleteEnrolledFinger", "(s)", finger)
        # A deleted first print cannot be verified by a later terminal retry.
        if finger == "right-index-finger":
          pending = Path.home() / ".local/state/omarchy/fingerprint-setup-pending"
          try:
            if pending.read_text().rstrip("\n") == props["name"]:
              pending.unlink()
          except FileNotFoundError:
            pass
          except OSError as error:
            print(error, file=sys.stderr)
        # fprintd has already deleted the print. Local label housekeeping can
        # be retried when the next snapshot reconciles the enrolled slots.
        try:
          self.names(path).sync(self.fingers(path))
        except (OSError, sqlite3.Error, GLib.Error) as error:
          print(error, file=sys.stderr)
    finally:
      self.cleanup(path, "Release")


def capacity(props):
  return 3 if props["name"] == APPLE else len(FINGERS)


def empty_snapshot():
  return {"readers": [], "reader": "", "prints": [], "capacity": 0,
          "systemPrompts": sudo_pam.enabled(sudo_pam.POLKIT, sudo_pam.VENDOR_POLKIT),
          "lockPam": lock.PAM.is_file(), "lock": lock.enabled(),
          "sudo": {True: "on", False: "off", None: "custom"}[sudo_pam.enabled()]}


def snapshot(token, owner=None):
  data = empty_snapshot()
  try:
    readers = Readers(owner)
    data["readers"] = [{"token": readers.prefix + path, "name": props["name"]}
                       for path, props in readers.devices]
    if not token:
      token = readers.prefix + readers.call(MANAGER, SERVICE + ".Manager", "GetDefaultDevice")[0]
    path, props = readers.selected(token)
    saved = readers.fingers(path)
    try:
      rows = readers.names(path).sync(saved)
      data["canRename"] = True
    except (OSError, sqlite3.Error) as error:
      print(error, file=sys.stderr)
      rows = {slot: (i, None) for i, slot in enumerate(FINGERS, 1) if slot in saved}
      data["canRename"] = False
    data.update(reader=token, capacity=capacity(props), scanType=props["scan-type"],
                prints=sorted(({"slot": slot, "number": number, "name": name or ""}
                               for slot, (number, name) in rows.items()), key=lambda row: row["number"]))
  except (ValueError, GLib.Error):
    data["error"] = "unavailable"
  report(data)
  return data["reader"]


def watch(selected):
  # ListEnrolledFingers registers this connection as a client until it closes.
  # The daemon stays available without claiming a reader or polling it.
  bus = Gio.bus_get_sync(Gio.BusType.SYSTEM)
  loop = GLib.MainLoop()
  owner = ""

  def refresh():
    nonlocal selected
    selected = snapshot(selected, owner)

  def appeared(connection, name, new_owner):
    nonlocal owner
    owner = new_owner
    refresh()

  def vanished(connection, name):
    nonlocal owner, selected
    owner = selected = ""
    report(dict(empty_snapshot(), error="unavailable"))

  def devices_changed(connection, sender, path, interface, signal, params):
    _, interfaces = params.unpack()
    if sender == owner and DEVICE in interfaces:
      refresh()

  def request(channel, condition):
    nonlocal selected
    status, token, _, _ = channel.read_line()
    if status != GLib.IOStatus.NORMAL:
      loop.quit()
      return False
    selected = token.rstrip("\n")
    if owner:
      refresh()
    else:
      # An explicit retry can wake fprintd after its last reader disappeared.
      # The name watcher publishes the recovered reader when the daemon starts.
      try:
        bus.call_sync("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus",
                      "StartServiceByName", GLib.Variant("(su)", (SERVICE, 0)), None,
                      Gio.DBusCallFlags.NONE, 5000, None)
      except GLib.Error:
        report(dict(empty_snapshot(), error="unavailable"))
    return True

  for signal in ("InterfacesAdded", "InterfacesRemoved"):
    bus.signal_subscribe(SERVICE, "org.freedesktop.DBus.ObjectManager", signal, "/net/reactivated/Fprint",
                         None, Gio.DBusSignalFlags.NONE, devices_changed)
  Gio.bus_watch_name_on_connection(bus, SERVICE, Gio.BusNameWatcherFlags.AUTO_START, appeared, vanished)
  channel = GLib.IOChannel.unix_new(0)
  GLib.io_add_watch(channel, GLib.PRIORITY_DEFAULT, GLib.IOCondition.IN | GLib.IOCondition.HUP, request)
  loop.run()


if __name__ == "__main__":
  args = sys.argv[1:]
  try:
    if args[:1] == ["initial"] and len(args) == 4 and args[3] in FINGERS:
      if not Readers(initial_device=args[1]).initial(args[2], args[3]):
        sys.exit(4)
    elif args[:1] == ["watch"] and len(args) == 2:
      watch(args[1])
    elif args[:1] == ["list"] and len(args) in (1, 2):
      snapshot(args[1] if len(args) == 2 else "")
    elif ((len(args) == 3 and args[0] in ("add", "remove", "verify"))
          or (len(args) == 4 and args[0] == "rename")):
      Readers().operate(*args)
    else:
      sys.exit(2)
  except (ValueError, GLib.Error, OSError, sqlite3.Error) as error:
    print(error, file=sys.stderr)
    reason = str(error) if isinstance(error, ValueError) else "stopped"
    if isinstance(error, GLib.Error):
      remote = Gio.DBusError.get_remote_error(error)
      if remote == "org.freedesktop.PolicyKit1.Error.Cancelled":
        sys.exit(126)
      if remote in ("org.freedesktop.DBus.Error.NameHasNoOwner", "org.freedesktop.DBus.Error.ServiceUnknown",
                    "org.freedesktop.DBus.Error.UnknownObject", SERVICE + ".Error.NoSuchDevice"):
        reason = "disconnected"
      if remote in (SERVICE + ".Error.PermissionDenied", "org.freedesktop.DBus.Error.AccessDenied",
                    "org.freedesktop.PolicyKit1.Error.NotAuthorized"):
        reason = "denied"
    if args[:1] != ["watch"]:
      print("fail", reason, flush=True)
    sys.exit({"no-match": 3, "disconnected": 5}.get(reason, 1))
