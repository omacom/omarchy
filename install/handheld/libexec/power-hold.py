import os
import re
import signal
import subprocess
import sys


def hold_profile(owner, profile, app_id):
  from gi.repository import Gio, GLib

  bus = Gio.bus_get_sync(Gio.BusType.SYSTEM, None)
  path = "/org/freedesktop/UPower/PowerProfiles"
  interface = "org.freedesktop.UPower.PowerProfiles"

  def call(method, arguments, reply_type):
    return bus.call_sync(
      owner, path, interface, method, arguments, GLib.VariantType.new(reply_type),
      Gio.DBusCallFlags.NO_AUTO_START, 1500, None,
    )

  try:
    cookie, = call("HoldProfile", GLib.Variant("(sss)", (profile, "Steam game", app_id)), "(u)").unpack()
  except GLib.Error:
    bus.close_sync(None)
    raise

  def release():
    try:
      call("ReleaseProfile", GLib.Variant("(u)", (cookie,)), "()")
    except GLib.Error:
      # A user profile change or daemon restart can already have released it.
      pass

  return release


def run_game(arguments):
  with subprocess.Popen(arguments) as child:
    def forward(signum, _frame):
      try:
        child.send_signal(signum)
      except ProcessLookupError:
        pass

    previous = {
      signum: signal.signal(signum, forward)
      for signum in (signal.SIGINT, signal.SIGTERM, signal.SIGHUP)
    }
    try:
      result = child.wait()
    finally:
      for signum, handler in previous.items():
        signal.signal(signum, handler)
  return 128 - result if result < 0 else result


def main():
  if len(sys.argv) < 4 or sys.argv[2] not in ("power-saver", "performance"):
    print("Choose a power profile and provide a game command.", file=sys.stderr)
    return 2
  owner, profile, *arguments = sys.argv[1:]
  if os.geteuid() == 0 or not re.fullmatch(r":[0-9]+\.[0-9]+", owner):
    print("Run Handheld game commands from your normal desktop account.", file=sys.stderr)
    return 1

  steam_app = os.environ.get("SteamAppId", "")
  app_id = "omarchy-handheld"
  if re.fullmatch(r"[0-9]{1,12}", steam_app):
    app_id += f".steam-{steam_app}"

  try:
    from gi.repository import GLib
  except ImportError:
    release = None
  else:
    try:
      release = hold_profile(owner, profile, app_id)
    except GLib.Error:
      release = None

  try:
    if release is None:
      print("The power profile was unavailable. Starting the game normally.", file=sys.stderr)
      os.execvp(arguments[0], arguments)
    return run_game(arguments)
  except FileNotFoundError:
    print("Could not find the game command.", file=sys.stderr)
    return 127
  except OSError as error:
    print(f"Could not start the game: {error.strerror}", file=sys.stderr)
    return 126
  finally:
    if release is not None:
      release()


if __name__ == "__main__":
  sys.exit(main())
