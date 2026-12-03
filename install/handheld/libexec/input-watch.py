import re
import subprocess
import sys
from pathlib import Path
from time import monotonic_ns

from gi.repository import Gio, GLib


SERVICE = "org.shadowblip.InputPlumber"
ROOT = "/org/shadowblip/InputPlumber"
COMPOSITE = "org.shadowblip.Input.CompositeDevice"
TARGET = "org.shadowblip.Input.Target"
COMPOSITE_PATH = re.compile(ROOT + r"/CompositeDevice[0-9]+")
TARGET_PATH = re.compile(ROOT + r"/devices/target/[A-Za-z0-9_]+")
BUS = "org.freedesktop.DBus"
PROBE = Path(__file__).with_name("input")


def watch(owner, sysfs):
  deadline = monotonic_ns() + 2_500_000_000
  connection = Gio.bus_get_sync(Gio.BusType.SYSTEM)
  loop = GLib.MainLoop()
  ready = False
  probe_queued = False

  def remaining_ms():
    return max(0, (deadline - monotonic_ns()) // 1_000_000)

  def stop():
    loop.quit()
    return GLib.SOURCE_REMOVE

  def probe():
    nonlocal ready, probe_queued
    probe_queued = False
    remaining = remaining_ms()
    if not remaining:
      return stop()
    try:
      result = subprocess.run(
        ["/bin/bash", "-c", 'source "$1" && input_probe_ready "$2" "$3"', "_", PROBE, sysfs, owner],
        stdin=subprocess.DEVNULL,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        timeout=remaining / 1000,
      )
    except subprocess.TimeoutExpired:
      return stop()
    if result.returncode != 1:
      ready = result.returncode == 0 and remaining_ms() > 0
      return stop()
    return GLib.SOURCE_REMOVE

  def queue_probe():
    nonlocal probe_queued
    if not probe_queued:
      probe_queued = True
      GLib.idle_add(probe, priority=GLib.PRIORITY_DEFAULT)
    return GLib.SOURCE_REMOVE

  def interfaces_added(_connection, _sender, _path, _interface, _signal, parameters):
    if parameters.get_type_string() == "(oa{sa{sv}})":
      path, interfaces = parameters.unpack()
      if (COMPOSITE_PATH.fullmatch(path) and COMPOSITE in interfaces) or (
        TARGET_PATH.fullmatch(path) and TARGET in interfaces
      ):
        queue_probe()

  def properties_changed(_connection, _sender, path, _interface, _signal, parameters):
    if COMPOSITE_PATH.fullmatch(path) and parameters.get_type_string() == "(sa{sv}as)":
      interface, changed, invalidated = parameters.unpack()
      watched_properties = {"SourceDevicePaths", "TargetDevices"}
      if interface == COMPOSITE and watched_properties.intersection(changed.keys() | set(invalidated)):
        queue_probe()

  def owner_changed(_connection, _sender, _path, _interface, _signal, parameters):
    if parameters.get_type_string() == "(sss)" and parameters.unpack()[2] != owner:
      stop()

  flags = Gio.DBusSignalFlags.NONE
  subscriptions = (
    connection.signal_subscribe(owner, BUS + ".ObjectManager", "InterfacesAdded", ROOT, None, flags, interfaces_added),
    connection.signal_subscribe(owner, BUS + ".Properties", "PropertiesChanged", None, COMPOSITE, flags, properties_changed),
    connection.signal_subscribe(BUS, BUS, "NameOwnerChanged", "/org/freedesktop/DBus", SERVICE, flags, owner_changed),
  )
  try:
    # The reply from the bus comes after it processes our AddMatch requests.
    actual_owner, = connection.call_sync(
      BUS, "/org/freedesktop/DBus", BUS, "GetNameOwner", GLib.Variant("(s)", (SERVICE,)),
      GLib.VariantType.new("(s)"), Gio.DBusCallFlags.NO_AUTO_START, max(1, remaining_ms()), None,
    ).unpack()
    if actual_owner != owner or not remaining_ms():
      return False
    GLib.timeout_add(remaining_ms(), stop)
    # InputPlumber 0.85 registers targets before attachment and can attach
    # without PropertiesChanged. Take one final snapshot within the deadline.
    GLib.timeout_add(max(1, remaining_ms() - 750), queue_probe)
    queue_probe()
    loop.run()
    return ready
  finally:
    for subscription in subscriptions:
      connection.signal_unsubscribe(subscription)


if __name__ == "__main__":
  if len(sys.argv) != 3 or not re.fullmatch(r":[0-9]+\.[0-9]+", sys.argv[1]):
    sys.exit(2)
  try:
    sys.exit(0 if watch(sys.argv[1], sys.argv[2]) else 1)
  except (GLib.Error, OSError):
    sys.exit(1)
