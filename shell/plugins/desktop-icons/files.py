"""Files on the Omarchy desktop. Run all operations as the desktop user."""

import errno
import json
import os
import signal
import stat
import subprocess
import sys
from pathlib import Path

from gi.repository import Gio, GioUnix, GLib


def requested_directory():
  configured = GLib.get_user_special_dir(GLib.UserDirectory.DIRECTORY_DESKTOP)
  return Path(configured) if configured and os.path.isabs(configured) else Path.home() / "Desktop"


def desktop_directory(requested):
  home = Path.home().resolve()
  directory = requested.resolve()
  # Omarchy sets XDG_DESKTOP_DIR to HOME on a fresh install.
  if directory == home or directory in home.parents:
    directory = (home / "Desktop").resolve()
  if directory == home or directory in home.parents:
    raise ValueError("Choose a dedicated desktop directory.")
  return directory


def basename(name):
  if not name or name in (".", "..") or "/" in name or "\0" in name:
    raise ValueError("Use a single file name.")
  return name


def launcher_bytes(path):
  # A copied launcher must match an installed application before it can run.
  # Check the opened file, including its type, before reading any bytes.
  limit = 256 * 1024
  try:
    with os.fdopen(os.open(path, os.O_RDONLY | os.O_NONBLOCK | os.O_NOFOLLOW), "rb") as stream:
      info = os.fstat(stream.fileno())
      if stat.S_ISREG(info.st_mode) and info.st_size <= limit:
        data = stream.read(limit + 1)
        if len(data) <= limit:
          return data
  except OSError:
    pass
  return None


class Launchers:
  def __init__(self):
    self.targets = {}
    self.sizes = {}
    self.loaded = False

  def load(self):
    for app in Gio.AppInfo.get_all():
      if isinstance(app, GioUnix.DesktopAppInfo) and app.get_filename():
        try:
          path = Path(app.get_filename()).resolve(strict=True)
          size = path.stat().st_size
        except (OSError, RuntimeError):
          continue
        self.targets[path] = app
        self.sizes.setdefault(size, []).append(path)
    self.loaded = True

  def find(self, path):
    if not self.loaded:
      self.load()
    target = path.resolve(strict=True)
    if target in self.targets:
      return self.targets[target]
    data = launcher_bytes(path)
    if data is not None:
      for installed in self.sizes.get(len(data), []):
        if launcher_bytes(installed) == data:
          return self.targets[installed]
    return None


def file_entry(path, launchers):
  mode = path.stat().st_mode
  kind, label, trusted = "file", path.name, True
  if stat.S_ISDIR(mode):
    kind, icon = "folder", "folder"
  elif not stat.S_ISREG(mode):
    return None
  elif path.suffix.casefold() == ".desktop":
    app = launchers.find(path)
    kind, icon, trusted = "launcher", "application-x-executable", app is not None
    if app:
      label = app.get_display_name() if path.name.casefold() == app.get_id().casefold() else path.stem
      if isinstance(app.get_icon(), Gio.ThemedIcon):
        icon = next((name for name in app.get_icon().get_names() if "/" not in name and ":" not in name), icon)
  else:
    mime, _ = Gio.content_type_guess(path.name, None)
    icon = Gio.content_type_get_generic_icon_name(mime) or "text-x-generic"
  return {"name": path.name, "label": label, "icon": icon, "kind": kind, "trusted": trusted}


def snapshot(directory, launchers):
  entries = []
  result = {"directory": str(directory), "items": entries}
  # A user can move the watched folder and put a link to HOME in its place.
  # Enumerate the opened directory and refuse to follow a replacement link.
  try:
    fd = os.open(directory, os.O_RDONLY | os.O_DIRECTORY | os.O_NOFOLLOW)
  except OSError as error:
    if error.errno in (errno.ENOENT, errno.ELOOP, errno.ENOTDIR):
      return result
    raise
  try:
    opened = Path(f"/proc/self/fd/{fd}")
    home = Path.home().resolve()
    if opened.resolve() in (home, *home.parents):
      return result
    for name in os.listdir(fd):
      if name.startswith("."):
        continue
      try:
        name.encode("utf-8")  # GTK and Qt require a UTF-8 file name.
        entry = file_entry(opened / name, launchers)
      except (OSError, RuntimeError, UnicodeError):
        continue
      if entry:
        entries.append(entry)
  finally:
    os.close(fd)
  entries.sort(key=lambda e: (e["kind"] != "folder", e["label"].casefold(), e["name"]))
  return result


def watch():
  signal.signal(signal.SIGPIPE, signal.SIG_DFL)
  pending = 0
  rebind = True
  monitors = []
  directory = None
  launchers = Launchers()
  flags = Gio.FileMonitorFlags.WATCH_MOVES

  def changed(*unused):
    nonlocal pending
    if not pending:
      pending = GLib.timeout_add(75, publish)

  def watch_path(path):
    item = Gio.File.new_for_path(str(path))
    parent = item.get_parent()
    if not parent:
      return
    monitor = parent.monitor_directory(flags, None)

    def path_changed(_monitor, src, dest, _event):
      nonlocal rebind
      if src.equal(item) or (dest and dest.equal(item)):
        rebind = True
        changed()

    monitor.connect("changed", path_changed)
    monitors.append(monitor)

  def bind():
    nonlocal directory
    for monitor in monitors:
      monitor.cancel()
    monitors.clear()
    GLib.reload_user_special_dirs_cache()
    requested = requested_directory()
    paths = {Path(GLib.get_user_config_dir()) / "user-dirs.dirs", requested, Path.home() / "Desktop"}
    # Watch links too, so changing a link target moves the live desktop.
    paths.update(p for p in requested.parents if p.is_symlink())
    try:
      target = desktop_directory(requested)
      if target != directory:
        target.mkdir(parents=True, exist_ok=True)
      directory = target
      paths.add(directory)
      if directory.is_dir():
        monitor = Gio.File.new_for_path(str(directory)).monitor_directory(flags, None)
        monitor.connect("changed", changed)
        monitors.append(monitor)
    except (OSError, RuntimeError, ValueError, GLib.Error):
      directory = None
    for path in paths:
      watch_path(path)

  def publish():
    nonlocal pending, rebind
    pending = 0
    if rebind:
      rebind = False
      bind()
    model = snapshot(directory, launchers) if directory else {"directory": "", "items": []}
    print(json.dumps(model), flush=True)
    return GLib.SOURCE_REMOVE

  def apps_changed(_monitor):
    nonlocal launchers
    launchers = Launchers()
    changed()

  apps = Gio.AppInfoMonitor.get()
  apps.connect("changed", apps_changed)
  publish()
  GLib.MainLoop().run()


def open_item(path):
  mode = path.stat().st_mode
  if not (stat.S_ISDIR(mode) or stat.S_ISREG(mode)):
    raise ValueError("This item is not a file or directory.")
  if stat.S_ISREG(mode) and path.suffix.casefold() == ".desktop":
    app = Launchers().find(path)
    if not app:
      raise ValueError("This launcher does not match an installed application.")
    # Launch the registered application, never the copy from the desktop.
    app.launch([], None)
  else:
    Gio.AppInfo.launch_default_for_uri(path.as_uri(), None)


def reveal_item(path):
  path.lstat()
  bus = Gio.bus_get_sync(Gio.BusType.SESSION)
  bus.call_sync("org.freedesktop.FileManager1", "/org/freedesktop/FileManager1",
                "org.freedesktop.FileManager1", "ShowItems",
                GLib.Variant("(ass)", ([path.as_uri()], "")), None,
                Gio.DBusCallFlags.NONE, -1, None)


def rename_item(path, name):
  basename(name)
  path.lstat()
  if path.suffix.casefold() == ".desktop" and not path.is_dir() and not name.casefold().endswith(".desktop"):
    name += ".desktop"
  if name != path.name:
    # GNU mv uses a same-filesystem, no-replace rename, also for directories.
    subprocess.run(["mv", "-T", "--no-copy", "--update=none-fail", "--",
                    path, path.with_name(name)], check=True)
  print(json.dumps(name))


def pin_app(directory, ident):
  basename(ident)
  if not ident.endswith(".desktop"):
    ident += ".desktop"
  app = next((app for app in Gio.AppInfo.get_all() if isinstance(app, GioUnix.DesktopAppInfo)
              and app.get_id() == ident and app.get_filename()), None)
  if not app:
    raise ValueError("Select an installed application.")
  source = Path(app.get_filename())
  source_info = source.stat()
  data = launcher_bytes(source.resolve(strict=True))

  def matches(candidate):
    try:
      info = candidate.stat()
    except OSError:
      return False
    if not stat.S_ISREG(info.st_mode):
      return False
    return os.path.samestat(info, source_info) or (
      data is not None and info.st_size == len(data) and launcher_bytes(candidate) == data)

  target = directory / ident
  # A previous pin can have a display name or a name chosen by the user.
  if not os.path.lexists(target) and any(
      not entry.name.startswith(".") and entry.suffix.casefold() == ".desktop" and matches(entry)
      for entry in directory.iterdir()):
    return
  try:
    target.symlink_to(source)
  except FileExistsError:
    if not matches(target):
      raise ValueError(f"{ident} already exists on the desktop.") from None


def main(args):
  if args == ["watch"]:
    watch()
    return
  directory = desktop_directory(requested_directory())
  if args and args[0] in ("open", "rename", "reveal"):
    # The visible item belongs to the last snapshot, even during an XDG change.
    if len(args) < 2 or args[1] != str(directory):
      raise ValueError("The desktop directory changed. Select the item again.")
  else:
    directory.mkdir(parents=True, exist_ok=True)
  match args:
    case ["list"]:
      print(json.dumps(snapshot(directory, Launchers())))
    case ["open", _, name]:
      open_item(directory / basename(name))
    case ["reveal", _, name]:
      reveal_item(directory / basename(name))
    case ["rename", _, name, new_name]:
      rename_item(directory / basename(name), new_name)
    case ["pin", ident]:
      pin_app(directory, ident)
    case _:
      raise ValueError("Use list, watch, open DIR NAME, reveal DIR NAME, rename DIR NAME NEW_NAME, or pin DESKTOP_ID.")


if __name__ == "__main__":
  try:
    main(sys.argv[1:])
  except (ValueError, OSError, RuntimeError, GLib.Error, subprocess.CalledProcessError) as error:
    sys.exit(str(error))
