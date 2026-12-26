"""Exercise the panel helper on a private system bus with independent readers."""
import json
import os
import select
from pathlib import Path
import subprocess
import sys
import tempfile
import time

from gi.repository import Gio, GLib

SERVICE = "net.reactivated.Fprint"
DEVICE = SERVICE + ".Device"
DEVICE_PATH = "/net/reactivated/Fprint/Device/0"
HELPER = Path(__file__).resolve().parents[4] / "default/fingerprint/manage.py"


def serve(ready):
  bus = Gio.bus_get_sync(Gio.BusType.SESSION)
  loop = GLib.MainLoop()
  prints = {DEVICE_PATH: ["right-index-finger"]}
  claimed = None
  devices = {}
  def method(connection, sender, path, interface, name, args, reply):
    nonlocal claimed
    values = args.unpack()
    fingers = prints.setdefault(path, [])
    disconnected = Path(ready).with_suffix(".unplug").exists()
    if name == "SetConnected":
      device, connected = values
      if connected:
        devices[device] = register(device, DEVICE, device_xml)
        signal, change = "InterfacesAdded", GLib.Variant("(oa{sa{sv}})", (device, {DEVICE: {}}))
      else:
        bus.unregister_object(devices.pop(device))
        signal, change = "InterfacesRemoved", GLib.Variant("(oas)", (device, [DEVICE]))
      bus.emit_signal(None, "/net/reactivated/Fprint", "org.freedesktop.DBus.ObjectManager", signal, change)
      result = None
    elif name == "GetDevices":
      result = GLib.Variant("(ao)", (list(devices),))
    elif name == "GetDefaultDevice":
      if not devices:
        reply.return_dbus_error(SERVICE + ".Error.NoSuchDevice", "No reader")
        return
      result = GLib.Variant("(o)", (next(iter(devices)),))
    elif name == "ListEnrolledFingers":
      if values != ("",):
        assert claimed == sender
      if values == ("denied",) or (not claimed and Path(ready).with_suffix(".deny").exists()):
        reply.return_dbus_error(SERVICE + ".Error.PermissionDenied", "List denied")
        return
      if not fingers:
        reply.return_dbus_error(SERVICE + ".Error.NoEnrolledPrints", "No prints")
        return
      Path(ready).with_suffix(".client").write_text(sender)
      result = GLib.Variant("(as)", (fingers,))
    elif name == "Claim":
      assert claimed is None and values in (("",), ("owner",), ("denied",))
      claimed, result = sender, None
    else:
      assert claimed == sender, "the claim belongs to another connection"
      result = None
      if name == "Release":
        claimed = None
      if disconnected and name in ("VerifyStop", "EnrollStop", "Release"):
        reply.return_dbus_error(SERVICE + ".Error.NotOpen", "Reader is gone")
        return
      if name == "DeleteEnrolledFinger":
        fingers.remove(values[0])
      elif name in ("EnrollStart", "VerifyStart"):
        slot = values[0]
        if disconnected:
          method_name = name.removesuffix("Start")
          signal, status = method_name + "Status", method_name.lower() + "-disconnected"
        elif name == "EnrollStart":
          if slot == "left-little-finger":
            reply.return_dbus_error(SERVICE + ".Error.PermissionDenied", "Authorization declined")
            return
          assert slot not in fingers and len(fingers) < 3
          if slot == "left-ring-finger":
            signal, status = "EnrollStatus", "enroll-unknown-error"
          else:
            fingers.append(slot)
            signal, status = "EnrollStatus", "enroll-completed"
        else:
          assert slot in fingers or slot == "any"
          # This reader checks just one template even when the client asks for any.
          selected = fingers[0] if slot == "any" else slot
          bus.emit_signal(sender, path, DEVICE, "VerifyFingerSelected", GLib.Variant("(s)", (selected,)))
          signal, status = "VerifyStatus", "verify-match"
        bus.emit_signal(sender, path, DEVICE, signal, GLib.Variant("(sb)", (status, True)))
    reply.return_value(result)

  def register(path, interface, body):
    xml = '<node><interface name="' + interface + '">' + body + '</interface></node>'
    info = Gio.DBusNodeInfo.new_for_xml(xml).interfaces[0]
    model = "Apple secure enclave fingerprint sensor" if path == DEVICE_PATH else "USB"
    props = {"name": GLib.Variant("s", model),
             "scan-type": GLib.Variant("s", "press"), "num-enroll-stages": GLib.Variant("i", 37)}
    return bus.register_object(path, info, method, lambda *args: props[args[4]], None)

  register("/net/reactivated/Fprint/Manager", SERVICE + ".Manager", """
    <method name="GetDevices"><arg type="ao" direction="out"/></method>
    <method name="GetDefaultDevice"><arg type="o" direction="out"/></method>""")
  register("/test", "org.example.Fixture", '<method name="SetConnected"><arg type="o"/><arg type="b"/></method>')
  device_xml = """
    <property name="name" type="s" access="read"/><property name="scan-type" type="s" access="read"/>
    <property name="num-enroll-stages" type="i" access="read"/>
    <method name="ListEnrolledFingers"><arg type="s"/><arg type="as" direction="out"/></method>
    <method name="Claim"><arg type="s"/></method><method name="Release"/>
    <method name="VerifyStart"><arg type="s"/></method><method name="VerifyStop"/>
    <method name="EnrollStart"><arg type="s"/></method><method name="EnrollStop"/>
    <method name="DeleteEnrolledFinger"><arg type="s"/></method>"""
  devices[DEVICE_PATH] = register(DEVICE_PATH, DEVICE, device_xml)
  Gio.bus_own_name_on_connection(bus, SERVICE, Gio.BusNameOwnerFlags.NONE,
                                 lambda *_: Path(ready).touch(), None)
  loop.run()


def exercise():
  with tempfile.TemporaryDirectory() as tmp:
    env = dict(os.environ, HOME=tmp, XDG_DATA_HOME=tmp, DBUS_SYSTEM_BUS_ADDRESS=os.environ["DBUS_SESSION_BUS_ADDRESS"])
    ready = Path(tmp) / "ready"
    env["PATH"] = tmp + ":" + env["PATH"]
    journal = Path(tmp) / "journalctl"
    journal.write_text("""#!/bin/bash
[[ -z ${NO_JOURNAL:-} ]] || exit 1
case "$*" in
  *--output-fields=__CURSOR*) echo '{"__CURSOR":"before"}' ;;
  *'-u fprintd.service --after-cursor=before'*) echo "$DIAGNOSTIC" ;;
  *) exit 1 ;;
esac
""")
    journal.chmod(0o755)
    service = subprocess.Popen([sys.executable, __file__, "serve", str(ready)], env=env)
    try:
      for _ in range(100):
        if ready.exists(): break
        time.sleep(.03)
      assert ready.exists()
      def run(*args, ok=True):
        proc = subprocess.run([HELPER, *args], env=env, capture_output=True, text=True, timeout=6)
        assert (proc.returncode == 0) == ok, (args[0], proc.stdout, proc.stderr)
        return proc.stdout
      def snapshot(): return json.loads(run("list"))
      first = snapshot()
      reader = first["reader"]
      assert reader and first["capacity"] == 3 and len(first["prints"]) == 1, first
      finger = first["prints"][0]["slot"]
      run("rename", reader, finger, "Right index")
      assert snapshot()["prints"][0]["name"] == "Right index"
      assert "matched" in run("verify", reader, finger)
      assert "fail denied" in run("add", reader, "left-little-finger", ok=False)
      assert "done" in run("add", reader, "left-thumb")
      assert "selected " + finger in run("verify", reader, "any")
      unplug = ready.with_suffix(".unplug")
      unplug.touch()
      assert "fail disconnected" in run("verify", reader, finger, ok=False)
      assert "fail disconnected" in run("add", reader, "left-ring-finger", ok=False)
      unplug.unlink()
      assert "fail touch-id" in run("add", reader, "left-ring-finger", ok=False)
      env["DIAGNOSTIC"] = "Unrelated device: No space left on device"
      assert "fail enroll" in run("add", reader, "left-ring-finger", ok=False)
      env["DIAGNOSTIC"] = "SEP fingerprint slots or host store are full"
      assert "fail full" in run("add", reader, "left-ring-finger", ok=False)
      env["NO_JOURNAL"] = "1"
      assert "fail touch-id" in run("add", reader, "left-ring-finger", ok=False)
      del env["NO_JOURNAL"]
      assert [row["slot"] for row in snapshot()["prints"]] == [finger, "left-thumb"]
      run("add", reader, "right-thumb")
      assert "fail full" in run("add", reader, "left-index-finger", ok=False)
      # The default reader holds the same slot. Refreshing a stale selection
      # must never let an open removal confirmation reach that other reader.
      stale = json.loads(run("list", reader + "stale"))
      assert stale["readers"] and not stale["reader"] and not stale["prints"]
      pending = Path(tmp) / ".local/state/omarchy/fingerprint-setup-pending"
      pending.parent.mkdir(parents=True, exist_ok=True)
      pending.write_text(first["readers"][0]["name"] + "\n")
      run("remove", reader + "stale", finger, ok=False)
      run("remove", reader, "right-thumb")
      assert pending.is_file(), "a failed or unrelated removal discarded a pending setup"
      rows = snapshot()["prints"]
      assert [r["slot"] for r in rows] == [finger, "left-thumb"] and rows[0]["name"] == "Right index"
      run("rename", reader, "right-thumb", "Gone", ok=False)
      labels = Path(tmp) / "omarchy/fingerprint-names.sqlite3"
      labels.write_bytes(b"damaged")
      degraded = snapshot()
      assert not degraded["canRename"] and len(degraded["prints"]) == 2
      assert "matched" in run("verify", reader, finger)
      run("remove", reader, finger)
      assert not pending.exists(), "terminal setup would try to verify the deleted fingerprint"
      assert [row["slot"] for row in snapshot()["prints"]] == ["left-thumb"]

      labels.unlink()
      # A denied preview must not let first setup take over a saved reader.
      setup = HELPER.parents[2] / "bin/omarchy-setup-security-fingerprint-enroll"
      def preview():
        return subprocess.check_output([setup, "status"], env=env, text=True, timeout=6)
      assert "finger left-thumb" in preview()
      denied = ready.with_suffix(".deny")
      denied.touch()
      assert "finger left-thumb" not in preview()
      def initial(user, slot):
        return subprocess.run([sys.executable, "-EsB", HELPER, "initial", DEVICE_PATH, user, slot],
                              env=env, capture_output=True, text=True, timeout=6)
      assert initial("owner", "left-thumb").returncode == 4
      assert initial("owner", finger).returncode == 4
      assert "fail denied" in initial("denied", finger).stdout
      denied.unlink()
      assert [row["slot"] for row in snapshot()["prints"]] == ["left-thumb"]
      run("remove", reader, "left-thumb")
      unplug.touch()
      assert "fail disconnected" in initial("owner", finger).stdout
      unplug.unlink()
      assert "fail full" in initial("owner", "left-ring-finger").stdout
      assert initial("owner", "left-thumb").returncode == 0

      # fprintd keeps ListEnrolledFingers clients until their bus connection
      # closes. The panel holds one without claiming or polling the reader.
      watch = subprocess.Popen([HELPER, "watch", reader], env=env, text=True,
                               stdin=subprocess.PIPE, stdout=subprocess.PIPE)
      def update():
        assert select.select([watch.stdout], [], [], 5)[0], "missing reader update"
        return json.loads(watch.stdout.readline())
      try:
        assert update()["reader"] == reader
        client = ready.with_suffix(".client").read_text()
        bus = Gio.bus_get_sync(Gio.BusType.SESSION)
        def client_connected():
          return bus.call_sync("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus",
                               "NameHasOwner", GLib.Variant("(s)", (client,)), None,
                               Gio.DBusCallFlags.NONE, 2000, None).unpack()[0]
        assert client_connected()
        def connect_device(path, connected):
          bus.call_sync(SERVICE, "/test", "org.example.Fixture", "SetConnected", GLib.Variant("(ob)", (path, connected)),
                        None, Gio.DBusCallFlags.NONE, 2000, None)
          return update()
        second = DEVICE_PATH[:-1] + "1"
        together = connect_device(second, True)
        assert len(together["readers"]) == 2 and together["reader"] == reader
        assert preview().count("finger left-thumb") == 1
        usb = together["readers"][1]["token"]
        assert json.loads(run("list", usb))["capacity"] == 10
        assert "fail enroll" in run("add", usb, "left-ring-finger", ok=False)
        run("add", usb, "right-index-finger")
        run("remove", reader, "left-thumb")
        assert "finger right-index-finger" in preview()
        denied.touch()
        assert "finger right-index-finger" not in preview()
        assert initial("owner", "right-thumb").returncode == 4
        denied.unlink()
        assert snapshot()["prints"] == []
        removed = connect_device(DEVICE_PATH, False)
        assert len(removed["readers"]) == 1 and not removed["reader"] and not removed["prints"]
        run("remove", reader, finger, ok=False)
        assert not connect_device(second, False)["readers"]
        assert connect_device(second, True)["reader"].endswith(second)
        service.terminate()
        service.wait(timeout=3)
        assert not update()["reader"]
        service = subprocess.Popen([sys.executable, __file__, "serve", str(ready)], env=env)
        current = update()
        assert current["reader"] and current["reader"] != reader
        run("remove", reader, finger, ok=False)
        watch.stdin.write(current["reader"] + "\n")
        watch.stdin.flush()
        assert update()["prints"][0]["slot"] == finger
        watch.stdin.close()
        assert watch.wait(timeout=3) == 0
        assert not client_connected()
      finally:
        if watch.poll() is None:
          watch.terminate()
          watch.wait(timeout=3)
    finally:
      service.terminate()
      service.wait(timeout=3)


if __name__ == "__main__":
  if sys.argv[1:2] == ["serve"]:
    serve(sys.argv[2])
  else:
    exercise()
