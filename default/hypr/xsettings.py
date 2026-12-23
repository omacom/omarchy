"""Publish the session's GTK settings to XWayland without changing X11 scaling."""

import json
import os
from pathlib import Path
import signal
import subprocess
import tempfile

from gi.repository import Gio, GLib, GLibUnix


SETTINGS = {
  "gtk-theme": "Net/ThemeName",
  "icon-theme": "Net/IconThemeName",
  "font-name": "Gtk/FontName",
}


# GTK 4's Adwaita-dark alias sets the provider's dark preference. X11 has
# no color-scheme setting to clear it when switching back to Adwaita.
# Load the same dark CSS by name instead, only for X11 clients.
def dark_theme():
  source = Path(__file__).with_name("Omarchy-Adwaita-dark")
  theme = Path(GLib.get_user_data_dir()) / "themes" / source.name
  theme.parent.mkdir(parents=True, exist_ok=True)
  try:
    theme.symlink_to(source)
  except FileExistsError:
    if theme.resolve() != source.resolve():
      return "Adwaita-dark"
  return source.name


def watch(directory):
  # xsettingsd takes the selection even when another manager already owns it.
  if subprocess.run(["dump_xsettings"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL).returncode == 0:
    return

  dark = dark_theme()
  interface = Gio.Settings.new("org.gnome.desktop.interface")
  config = directory / "xsettingsd.conf"
  loop = GLib.MainLoop()

  def publish():
    pending = directory / "pending"
    values = {name: interface.get_string(key) for key, name in SETTINGS.items()}
    if values["Net/ThemeName"] == "Adwaita-dark":
      values["Net/ThemeName"] = dark
    pending.write_text("".join(
      f"{name} {json.dumps(value, ensure_ascii=False)}\n" for name, value in values.items()
    ))
    pending.replace(config)

  def changed(settings, key):
    publish()
    daemon.send_signal(signal.SIGHUP)

  for key in SETTINGS:
    interface.connect(f"changed::{key}", changed)
  publish()

  daemon = Gio.Subprocess.new(["xsettingsd", "-c", str(config)], Gio.SubprocessFlags.NONE)
  # Losing the selection or the X server ends the bridge too.
  daemon.wait_async(None, lambda *_: loop.quit())
  GLibUnix.signal_add(GLib.PRIORITY_DEFAULT, signal.SIGTERM, lambda *_: daemon.send_signal(signal.SIGTERM))
  loop.run()


if __name__ == "__main__" and os.environ.get("DISPLAY"):
  with tempfile.TemporaryDirectory(dir=GLib.get_user_runtime_dir(), prefix="omarchy-xsettings-") as directory:
    watch(Path(directory))
