"""The agent's own desktop: a Hyprland of its own, drawn in a window on the agent's workspace. Its apps get a
pointer, keyboard focus and clipboard that are not the person's, so every app takes clicks and keys while the
person works on, and the person sees it all with SUPER+U and can work in it too.

It runs on a D-Bus session of its own, so its dialogs open in it and not on the person's screen. It keeps the
agent's input apart from the person's, not its programs: they run as the person, as before. Where it cannot
start, such as a machine without GPU buffers to share, the agent works on the hidden workspace itself."""

import contextlib
import fcntl
import json
import os
import shlex
import subprocess
import sys
import time
from pathlib import Path

from . import hypr
from .errors import ComputerError

CONFIG = Path(__file__).with_name("desktop.lua")
ENV = ("HYPRLAND_INSTANCE_SIGNATURE", "WAYLAND_DISPLAY", "DBUS_SESSION_BUS_ADDRESS")
# Whether this process runs many commands (serve.py). It then stays in the desktop it entered first.
KEEP = False
# The person's session bus, where approvals are asked, once such a process has moved to the desktop's.
HOST_BUS = None
_entered = None


def _state() -> Path:
  from . import capture
  return capture.runtime_dir() / "desktop"


def _hyprctl(instance: str, *args: str) -> subprocess.CompletedProcess:
  return subprocess.run(["hyprctl", "-i", instance, *args], capture_output=True, text=True, timeout=5)


def _monitor_width(instance: str) -> int:
  try:
    return max((m.get("width", 0) for m in json.loads(_hyprctl(instance, "-j", "monitors").stdout)), default=0)
  except (OSError, ValueError, subprocess.SubprocessError):
    return 0


def _ours() -> list:
  """The Hyprland instances that are this login's agent desktop: started with desktop.lua by this person's
  Hyprland. Never the person's own, which these verbs would otherwise drive without --foreground. Matches the
  command line _command() builds: the two change together."""
  host = os.environ.get("HYPRLAND_INSTANCE_SIGNATURE")
  try:
    found = json.loads(subprocess.run(["hyprctl", "-j", "instances"], capture_output=True, text=True, timeout=5).stdout)
  except (OSError, ValueError, subprocess.SubprocessError):
    return []
  ours = []
  for i in found if isinstance(found, list) else []:
    try:
      proc = Path(f"/proc/{int(i['pid'])}")
      cmdline, environ = (proc / "cmdline").read_bytes().split(b"\0"), (proc / "environ").read_bytes().split(b"\0")
    except (OSError, KeyError, TypeError, ValueError):
      continue
    if i.get("instance") != host and str(CONFIG).encode() in cmdline and f"OMARCHY_AGENT_HOST={host}".encode() in environ:
      ours.append(i)
  return ours


def _running() -> dict | None:
  """The desktop's environment, if it is up for this login: an instance of ours, at the socket it serves,
  with an output to draw on."""
  try:
    state = json.loads((_state() / "env.json").read_text())
    env = {k: str(state[k]) for k in ENV}
  except (OSError, ValueError, TypeError, KeyError):
    return None
  if env["DBUS_SESSION_BUS_ADDRESS"] == os.environ.get("DBUS_SESSION_BUS_ADDRESS"):
    return None  # the person's bus: their apps' controls, under the desktop's windows
  if not any(i.get("instance") == env["HYPRLAND_INSTANCE_SIGNATURE"] and i.get("wl_socket") == env["WAYLAND_DISPLAY"]
             for i in _ours()):
    return None
  return env if _monitor_width(env["HYPRLAND_INSTANCE_SIGNATURE"]) else None


def enter() -> bool:
  """Point this process at the agent's desktop, starting it if needed; False where it cannot run."""
  if os.environ.get("OMARCHY_AGENT_DESKTOP") == "0":
    return False
  global _entered, HOST_BUS
  if KEEP and _entered is not None:
    if _entered:
      try:
        hypr.query("monitors")
      except ComputerError:
        # The accessibility connection was to that desktop's bus, so this process cannot follow to a new one.
        raise ComputerError("The agent's desktop was closed: start serve again for a fresh one") from None
    return _entered
  env = _running() or start()
  if env:
    if KEEP:
      HOST_BUS = os.environ.get("DBUS_SESSION_BUS_ADDRESS")
    os.environ.update(env)
  _entered = bool(env)
  return _entered


@contextlib.contextmanager
def _locked():
  _state().mkdir(mode=0o700, exist_ok=True)
  with open(_state() / "lock", "a") as lock:
    fcntl.flock(lock, fcntl.LOCK_EX)
    yield


def start(timeout: float = 10.0) -> dict | None:
  with _locked():
    if env := _running():
      return env
    host = os.environ.get("HYPRLAND_INSTANCE_SIGNATURE", "")
    unavailable = _state() / "unavailable"
    with contextlib.suppress(OSError):
      if unavailable.read_text().split("\n")[0] == host:
        return None  # tried this session already: each try costs seconds
    (_state() / "env.json").unlink(missing_ok=True)
    before = {i["instance"] for i in _ours()}
    from . import workspace
    argv = _command()
    hypr.dispatch(workspace.exec_lua(argv, True), "exec", f"[workspace {hypr.AGENT_WORKSPACE} silent] {shlex.join(argv)}")
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
      env = _running()
      if env:
        return env
      time.sleep(0.25)
    ours = [i for i in _ours() if i["instance"] not in before]
    drew = any(_monitor_width(i["instance"]) for i in ours)
    for i in ours:
      _hyprctl(i["instance"], "dispatch", "hl.dsp.exit()")
    # Only a desktop with no output to draw on, as in a VM without GPU buffers to share, is not tried again.
    if not drew:
      unavailable.write_text(f"{host}\nThe agent's desktop did not start within {timeout:g}s: see {_state() / 'log'}\n")
    return None


def _option(name: str) -> str:
  try:
    value = json.loads(subprocess.run(["hyprctl", "-j", "getoption", name], capture_output=True, text=True,
                                      timeout=5).stdout)
  except (OSError, ValueError, subprocess.SubprocessError):
    return ""
  return str(value.get("str", "")).strip() if isinstance(value, dict) else ""


def _command() -> list:
  """The desktop's command line, with the person's keyboard layout and where to find this package and the
  person's session bus."""
  settings = {
    "OMARCHY_AGENT_HOST": os.environ.get("HYPRLAND_INSTANCE_SIGNATURE", ""),
    "OMARCHY_AGENT_HOST_BUS": os.environ.get("DBUS_SESSION_BUS_ADDRESS", ""),
    "OMARCHY_AGENT_COMPUTER": str(Path(__file__).resolve().parent.parent),
  }
  for name in ("kb_layout", "kb_variant", "kb_model", "kb_options"):
    settings[f"OMARCHY_AGENT_{name.upper()}"] = _option(f"input:{name}")
  # It runs in the person's compositor unit, which takes notifications from any process in it: the STOPPING=1
  # Hyprland sends on exit would otherwise stop the person's session.
  return ["env", "-u", "NOTIFY_SOCKET", *(f"{k}={v}" for k, v in settings.items()), "dbus-run-session", "--", "sh", "-c",
          'exec Hyprland -c "$0" >"$1" 2>&1', str(CONFIG), str(_state() / "log")]


def session() -> None:
  """Run inside the desktop once it is up: hand its environment to its own bus, bring accessibility up there
  before any app starts, relay notifications to the person, then say the desktop is ready."""
  subprocess.run(["dbus-update-activation-environment", "WAYLAND_DISPLAY", "DISPLAY", "HYPRLAND_INSTANCE_SIGNATURE",
                  "XDG_CURRENT_DESKTOP"], capture_output=True, timeout=10)
  # The session's accessibility bus and registry start through systemd when an app asks for them, and this bus
  # has none: start them here.
  with contextlib.suppress(OSError):
    subprocess.Popen(["/usr/lib/at-spi-bus-launcher", "--launch-immediately"], start_new_session=True)
  from gi.repository import Gio, GLib
  bus = Gio.bus_get_sync(Gio.BusType.SESSION)
  deadline = time.monotonic() + 5
  while time.monotonic() < deadline and not _has_owner(bus, "org.a11y.Bus"):
    time.sleep(0.1)
  with contextlib.suppress(OSError):
    subprocess.Popen(["/usr/lib/at-spi2-registryd"], start_new_session=True)
  # Chromium and Qt publish their controls only if this is on when they start.
  from . import a11y
  with contextlib.suppress(ComputerError):
    a11y.ensure_enabled()
  relay = _relay_notifications(bus)
  state = _state()
  partial = state / f".env.{os.getpid()}"
  partial.write_text(json.dumps({k: os.environ.get(k, "") for k in ENV}))
  os.replace(partial, state / "env.json")
  (state / "unavailable").unlink(missing_ok=True)
  if relay:
    GLib.MainLoop().run()


def _has_owner(bus, name: str) -> bool:
  from gi.repository import Gio, GLib
  return bus.call_sync("org.freedesktop.DBus", "/org/freedesktop/DBus", "org.freedesktop.DBus", "NameHasOwner",
                       GLib.Variant("(s)", (name,)), GLib.VariantType("(b)"), Gio.DBusCallFlags.NONE, 2000, None).unpack()[0]


NOTIFICATIONS = """<node><interface name="org.freedesktop.Notifications">
<method name="Notify"><arg type="s" direction="in"/><arg type="u" direction="in"/><arg type="s" direction="in"/>
<arg type="s" direction="in"/><arg type="s" direction="in"/><arg type="as" direction="in"/><arg type="a{sv}" direction="in"/>
<arg type="i" direction="in"/><arg type="u" direction="out"/></method>
<method name="CloseNotification"><arg type="u" direction="in"/></method>
<method name="GetCapabilities"><arg type="as" direction="out"/></method>
<method name="GetServerInformation"><arg type="s" direction="out"/><arg type="s" direction="out"/>
<arg type="s" direction="out"/><arg type="s" direction="out"/></method>
</interface></node>"""


def _relay_notifications(bus) -> bool:
  """Show the desktop's notifications on the person's screen, marked as the agent's, without their buttons:
  pressed there, they would act on the person's session."""
  from gi.repository import Gio, GLib
  address = os.environ.get("OMARCHY_AGENT_HOST_BUS")
  if not address:
    return False
  try:
    host = Gio.DBusConnection.new_for_address_sync(
      address, Gio.DBusConnectionFlags.AUTHENTICATION_CLIENT | Gio.DBusConnectionFlags.MESSAGE_BUS_CONNECTION, None, None)
  except GLib.Error:
    return False
  path, name = "/org/freedesktop/Notifications", "org.freedesktop.Notifications"
  sent = set()  # only these may be replaced or closed: the person's own notifications are not the agent's to touch

  def call(_connection, _sender, _path, _interface, method, args, invocation):
    def answered(source, result):
      try:
        value = source.call_finish(result)
        if method == "Notify":
          sent.add(value.unpack()[0])
        invocation.return_value(value if method == "Notify" else None)
      except Exception as e:
        invocation.return_dbus_error("org.freedesktop.DBus.Error.Failed", str(e))

    def forward(method, variant, reply):
      host.call(name, path, name, method, variant, GLib.VariantType(reply) if reply else None,
                Gio.DBusCallFlags.NONE, 5000, None, answered)

    try:
      if method == "Notify":
        app, replaces, icon, summary, body, _actions, hints, timeout = args.unpack()
        kept = {"urgency": GLib.Variant("y", hints["urgency"])} if "urgency" in hints else {}
        if "transient" in hints:  # kept out of the person's notification history
          kept["transient"] = GLib.Variant("b", bool(hints["transient"]))
        forward("Notify", GLib.Variant("(susssasa{sv}i)", (f"{app or 'App'} (agent)", replaces if replaces in sent else 0,
                                                           icon, summary, body, [], kept, timeout)), "(u)")
      elif method == "CloseNotification" and args.unpack()[0] in sent:
        sent.discard(args.unpack()[0])
        forward("CloseNotification", args, None)
      elif method == "CloseNotification":
        invocation.return_value(None)
      elif method == "GetCapabilities":
        invocation.return_value(GLib.Variant("(as)", (["body"],)))
      else:
        invocation.return_value(GLib.Variant("(ssss)", ("omarchy agent desktop", "Omarchy", "1", "1.2")))
    except Exception as e:
      invocation.return_dbus_error("org.freedesktop.DBus.Error.Failed", str(e))

  bus.register_object(path, Gio.DBusNodeInfo.new_for_xml(NOTIFICATIONS).interfaces[0], call, None, None)
  Gio.bus_own_name_on_connection(bus, name, Gio.BusNameOwnerFlags.NONE, None, None)
  return True


if __name__ == "__main__":
  sys.exit(session())
