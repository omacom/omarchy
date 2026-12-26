import atexit
import os
from pathlib import Path
import subprocess
import sys
from tempfile import TemporaryDirectory

from gi.repository import Gio, GLib

UPOWER = "org.freedesktop.UPower"
DEVICE = UPOWER + ".Device"
ROOT = "/org/freedesktop/UPower"
BATTERY = ROOT + "/devices/battery_BAT0"

assert not set(os.environ) & {
  "DISPLAY", "WAYLAND_DISPLAY", "XDG_RUNTIME_DIR", "HYPRLAND_INSTANCE_SIGNATURE",
  "DBUS_SESSION_BUS_ADDRESS", "DBUS_SYSTEM_BUS_ADDRESS", "DBUS_STARTER_ADDRESS",
}, "display or bus environment leaked into fixture"
assert not any(Path("/run").iterdir()), "runtime sockets are visible"
assert not any(Path("/sys").iterdir()), "live sysfs is visible"
assert not Path("/tmp/.X11-unix").exists(), "X11 socket directory is visible"
assert not any(Path("/dev", device).exists() for device in ("dri", "input", "i2c-0", "acpi")), \
  "hardware device is visible"

bus_config_dir = TemporaryDirectory()
bus_config = Path(bus_config_dir.name) / "dbus.conf"
# No service directories: requests for unrelated services cannot activate them.
bus_config.write_text(f"""
<busconfig>
  <type>session</type>
  <listen>unix:path={bus_config_dir.name}/bus</listen>
  <policy context="default">
    <allow send_destination="*"/>
    <allow receive_sender="*"/>
    <allow own="*"/>
  </policy>
</busconfig>
""")
daemon = subprocess.Popen(["dbus-daemon", f"--config-file={bus_config}", "--nofork", "--print-address"],
                          stdout=subprocess.PIPE, text=True)


def stop_bus():
  daemon.terminate()
  daemon.wait(timeout=5)
  bus_config_dir.cleanup()


atexit.register(stop_bus)
address = daemon.stdout.readline().strip()
assert address.startswith(f"unix:path={bus_config_dir.name}/bus,"), "unexpected bus address"
bus = Gio.DBusConnection.new_for_address_sync(
  address, Gio.DBusConnectionFlags.AUTHENTICATION_CLIENT | Gio.DBusConnectionFlags.MESSAGE_BUS_CONNECTION,
)


def bus_names(method):
  reply = bus.call_sync("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus",
                        method, None, None, 0, 2000, None)
  return set(reply.unpack()[0])


assert bus_names("ListNames") == {"org.freedesktop.DBus", bus.get_unique_name()}
assert bus_names("ListActivatableNames") <= {"org.freedesktop.DBus"}, "bus allows service activation"
print("containment: no host display, bus sockets, devices or sysfs; private bus cannot activate services")
if sys.argv[1:] == ["--preflight"]:
  sys.exit(0)
assert not sys.argv[1:], "unexpected fixture arguments"

loop = GLib.MainLoop()
power = {"OnBattery": GLib.Variant("b", False)}
props = {
  "IsPresent": GLib.Variant("b", True),
  "PowerSupply": GLib.Variant("b", True),
  "ChargeThresholdSupported": GLib.Variant("b", True),
  "ChargeThresholdEnabled": GLib.Variant("b", False),
  "Percentage": GLib.Variant("d", 91.0),
  "State": GLib.Variant("u", 4),  # Fully charged, but below displayed 100%.
}
restorations = []


def method_call(connection, sender, path, interface, method, params, invocation):
  if method == "EnumerateDevices":
    invocation.return_value(GLib.Variant("(ao)", ([BATTERY],)))
  elif method == "GetDisplayDevice":
    invocation.return_value(GLib.Variant("(o)", (BATTERY,)))
  elif method == "EnableChargeThreshold":
    (enabled,) = params.unpack()
    if enabled:
      restorations.append(GLib.get_monotonic_time())
    props["ChargeThresholdEnabled"] = GLib.Variant("b", enabled)
    invocation.return_value(None)


def register(path, interface, methods, properties):
  def get_property(connection, sender, path, interface, name):
    return properties[name]

  xml = f'<node><interface name="{interface}">{methods}' + "".join(
    f'<property name="{name}" type="{value.get_type_string()}" access="read"/>'
    for name, value in properties.items()
  ) + "</interface></node>"
  bus.register_object(path, Gio.DBusNodeInfo.new_for_xml(xml).interfaces[0], method_call, get_property)


register(ROOT, UPOWER, """
  <method name="EnumerateDevices"><arg type="ao" direction="out"/></method>
  <method name="GetDisplayDevice"><arg type="o" direction="out"/></method>
""", power)
register(BATTERY, DEVICE, """
  <method name="EnableChargeThreshold"><arg type="b" direction="in"/></method>
""", props)
bus.call_sync("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus",
              "RequestName", GLib.Variant("(su)", (UPOWER, 0)), None, 0, 5000, None)


def set_on_battery(value):
  changed_at = GLib.get_monotonic_time()
  power["OnBattery"] = GLib.Variant("b", value)
  bus.emit_signal(None, ROOT, "org.freedesktop.DBus.Properties", "PropertiesChanged",
                  GLib.Variant("(sa{sv}as)", (UPOWER, power, [])))
  return changed_at


def set_device_props(**updates):
  props.update(updates)
  bus.emit_signal(None, BATTERY, "org.freedesktop.DBus.Properties", "PropertiesChanged",
                  GLib.Variant("(sa{sv}as)", (DEVICE, updates, [])))


def wait_until(predicate, timeout_ms):
  deadline = GLib.get_monotonic_time() + timeout_ms * 1000

  def check():
    if predicate() or GLib.get_monotonic_time() >= deadline:
      loop.quit()
      return GLib.SOURCE_REMOVE
    return GLib.SOURCE_CONTINUE

  GLib.timeout_add(10, check)
  loop.run()
  return predicate()


with TemporaryDirectory() as tmp:
  home = Path(tmp)
  state = home / "state"
  marker = state / "omarchy" / "battery" / "top-up-once"
  marker.parent.mkdir(parents=True)
  marker.write_text("1\n")
  repo = Path("/project")
  config = home / "config"
  config.mkdir()
  (config / "battery").symlink_to(repo / "shell/plugins/services/battery", target_is_directory=True)
  (config / "Commons").symlink_to(repo / "shell/Commons", target_is_directory=True)
  (config / "shell.qml").write_text("""
import QtQuick
import Quickshell
import Quickshell.Services.UPower
import "battery" as Battery

ShellRoot {
  Battery.Service {
    readonly property int observedPercentage: batteryPercentage()
    onObservedPercentageChanged: console.info("fixture percentage " + observedPercentage)
    onTopUpOnceChanged: console.info("fixture pending " + topUpOnce)
  }
  Connections {
    target: UPower
    function onOnBatteryChanged() { console.info("fixture on battery " + UPower.onBattery) }
  }
}
""")
  (home / "run").mkdir(mode=0o700)
  # Limit the service's other commands to this process's private buses and paths.
  env = {"DBUS_SYSTEM_BUS_ADDRESS": address, "DBUS_SESSION_BUS_ADDRESS": address, "HOME": tmp,
         "XDG_RUNTIME_DIR": str(home / "run"), "XDG_CONFIG_HOME": str(home / ".config"),
         "XDG_CACHE_HOME": str(home / ".cache"), "XDG_DATA_HOME": str(home / ".local/share"),
         "XDG_STATE_HOME": str(state), "OMARCHY_BATTERY_STATE_DIR": str(marker.parent),
         "OMARCHY_POWERPROFILES_STATE_DIR": str(state / "profiles"),
         "OMARCHY_POWER_SUPPLY_PATH": str(home / "sys"), "OMARCHY_PATH": str(repo),
         "QT_QPA_PLATFORM": "offscreen", "QML_IMPORT_PATH": str(repo / "shell"),
         "QS_DISABLE_CRASH_HANDLER": "1", "PATH": f"{repo}/bin:{os.environ['PATH']}"}
  log_path = home / "quickshell.log"

  def logged(message):
    return log_path.read_bytes().count(message.encode())

  with log_path.open("w") as log:
    shell = subprocess.Popen(["quickshell", "-p", str(config), "--no-color"], stdout=log, stderr=log, env=env)
    try:
      assert wait_until(lambda: logged("fixture percentage 91") and logged("fixture pending true"), 3000), \
        "service did not observe both the synthetic battery and pending top-up"
      assert not restorations and marker.exists(), "below-full top-up ended on AC"
      for cycle in range(2):
        if cycle == 1:
          assert not power["OnBattery"].unpack()
          marker.write_text("1\n")
          assert wait_until(lambda: logged("fixture pending true") >= 2, 2000), \
            "service did not observe the second pending top-up"
          fast_unplug = set_on_battery(True)
          assert wait_until(lambda: logged("fixture on battery true") >= 2, 1000), \
            "service did not see the brief unplug"
          reconnected = set_on_battery(False)
          assert reconnected - fast_unplug < 2_000_000
          assert wait_until(lambda: logged("fixture on battery false") >= 2, 1000), \
            "service did not see the brief unplug end"
          assert not wait_until(lambda: len(restorations) > 1 or not marker.exists(), 2200), \
            "brief unplug restored the limit or cleared the new request"
          print("brief unplug and reconnect: top-up still pending")

        unplugged = set_on_battery(True)
        assert wait_until(lambda: len(restorations) > cycle and not marker.exists(), 4000), \
          "sustained unplug did not restore the limit and clear the request"
        assert restorations[cycle] - unplugged >= 1_800_000, "restoration skipped the unplug debounce"
        assert not wait_until(lambda: len(restorations) > cycle + 1, 250), \
          "sustained unplug restored the limit more than once"
        print(f"sustained unplug {cycle + 1}: restored once")
        if cycle == 0:
          set_on_battery(False)
          assert wait_until(lambda: logged("fixture on battery false"), 1000), "service did not see the reconnect"

      set_on_battery(False)
      assert wait_until(lambda: logged("fixture on battery false") >= 3, 1000), "service did not see the reconnect"
      set_device_props(Percentage=GLib.Variant("d", 99.57), State=GLib.Variant("u", 1))
      assert wait_until(lambda: logged("fixture percentage 100"), 2000), \
        "service did not observe rounded 100% while charging"
      marker.write_text("1\n")
      assert wait_until(lambda: logged("fixture pending true") >= 3, 2000), \
        "service did not observe the charging top-up"
      set_device_props(Percentage=GLib.Variant("d", 99.6), State=GLib.Variant("u", 1))
      assert not wait_until(lambda: len(restorations) > 2 or not marker.exists(), 300), \
        "top-up ended while still charging below unrounded 100%"
      # Line power can come back before the display device stops reporting discharge.
      set_on_battery(True)
      assert wait_until(lambda: logged("fixture on battery true") >= 4, 1000), "missed unplug near full"
      set_device_props(State=GLib.Variant("u", 2))
      set_on_battery(False)
      assert wait_until(lambda: logged("fixture on battery false") >= 4, 1000), "missed reconnect near full"
      assert not wait_until(lambda: len(restorations) > 2 or not marker.exists(), 300), \
        "reconnecting while still discharging ended the top-up"
      set_device_props(State=GLib.Variant("u", 4))
      assert wait_until(lambda: len(restorations) > 2 and not marker.exists(), 2000), \
        "stopping charge at rounded 100% did not restore the limit and clear the request"
      print("charging at 99.57%-99.6% kept top-up active; FullyCharged restored once")
    except Exception:
      print(log_path.read_text(errors="replace")[-5000:], file=sys.stderr)
      raise
    finally:
      shell.terminate()
      shell.wait(timeout=5)
