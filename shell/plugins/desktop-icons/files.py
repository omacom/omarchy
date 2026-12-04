"""Files on the Omarchy desktop. Run all operations as the desktop user."""

import errno
import json
import os
import signal
import stat
import subprocess
import sys
import tempfile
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


def transfer_source(uri):
  parts = GLib.Uri.parse(uri, GLib.UriFlags.NONE)
  path, host = GLib.filename_from_uri(uri)
  if (host and host.lower() != "localhost") or parts.get_query() is not None or parts.get_fragment() is not None:
    raise ValueError("Drop a local file or folder.")
  source = Path(path)
  return source.parent.resolve(strict=True) / basename(source.name)


def file_stamp(path):
  info = path.lstat()
  return info.st_dev, info.st_ino, info.st_mode, info.st_size, info.st_mtime_ns, info.st_ctime_ns


def tree_stamps(source, source_mount):
  entries = {}
  pending = [source]
  while pending:
    path = pending.pop()
    stamp = file_stamp(path)
    entries[path] = stamp
    if stat.S_ISDIR(stamp[2]):
      if mount_id(path) != source_mount:
        raise ValueError(f"{path} is a mount point. Move its contents separately.")
      pending.extend(path.iterdir())
  return entries


def mount_id(directory):
  # Bind mounts can have the same device number but reject a rename between them.
  fd = os.open(directory, os.O_PATH | os.O_DIRECTORY)
  try:
    with open(f"/proc/self/fdinfo/{fd}") as info:
      for line in info:
        if line.startswith("mnt_id:"):
          return int(line.split()[1])
  finally:
    os.close(fd)
  raise OSError(f"Cannot identify the mount for {directory}.")


def transfer_one(source, destination, action):
  publish = ["mv", "-T", "--no-copy", "--update=none-fail", "--"]
  entries = None
  if action == "move":
    source_mount = mount_id(source.parent)
    if source_mount == mount_id(destination.parent):
      subprocess.run([*publish, source, destination], check=True)
      return
    entries = tree_stamps(source, source_mount)
  # A cross-volume move has a copy phase. Keep the source in place until the
  # complete copy has a name at the destination, even if the volume fills up.
  with tempfile.TemporaryDirectory(prefix=".omarchy-drop-", dir=destination.parent) as temp:
    staged = Path(temp) / source.name
    subprocess.run(["cp", "-aT", "--", source, staged], check=True)
    if entries is not None and tree_stamps(source, source_mount) != entries:
      raise ValueError(f"{source.name} changed during the transfer. Try again.")
    subprocess.run([*publish, staged, destination], check=True)

  if entries is not None:
    # Remove only the entries that made up this copy, from the leaves upwards.
    # New files keep their source directory nonempty, and rmdir preserves it.
    for path, stamp in reversed(entries.items()):
      now = file_stamp(path)
      if stat.S_ISDIR(stamp[2]) and now[:3] == stamp[:3]:
        path.rmdir()
      # Removing another hard link in this transfer changes the inode ctime.
      elif now[:5] == stamp[:5]:
        path.unlink()
      else:
        raise ValueError(f"{path} changed. Its copy is in {destination}.")


def transfer_files(directory, folder, action, uris):
  if action not in ("copy", "move") or not uris:
    raise ValueError("Select files to copy or move.")
  target = (directory / basename(folder)).resolve(strict=True) if folder else directory
  if not target.is_dir():
    raise ValueError("Drop the files on a folder.")

  # Check the whole selection before moving its first item. Preserve links,
  # including dangling links, as a file manager does.
  sources = dict.fromkeys(transfer_source(uri) for uri in uris)
  folders = set()
  jobs = {}
  for source in sources:
    mode = source.lstat().st_mode
    if stat.S_ISDIR(mode):
      if target.is_relative_to(source):
        raise ValueError(f"Cannot put {source.name} inside itself.")
      folders.add(source)
    elif not (stat.S_ISREG(mode) or stat.S_ISLNK(mode)):
      raise ValueError(f"Cannot transfer {source.name}.")
    destination = target / source.name
    if source == destination and action == "move":
      continue
    if destination in jobs or os.path.lexists(destination):
      raise FileExistsError(f"{source.name} already exists in the destination.")
    jobs[destination] = source

  if any(folders.intersection(source.parents) for source in sources):
    raise ValueError("The selection contains a folder and one of its contents.")
  for count, (destination, source) in enumerate(jobs.items()):
    try:
      transfer_one(source, destination, action)
    except (OSError, ValueError, subprocess.CalledProcessError) as error:
      raise ValueError(f"Could not {action} {source.name}. Completed {count} of {len(jobs)} items: {error}") from error
    # Report each visible desktop item separately, even if a later transfer fails.
    if not folder and not destination.name.startswith(".") and (destination.is_file() or destination.is_dir()):
      print(json.dumps(destination.name), flush=True)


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
  if args and args[0] in ("open", "rename", "reveal", "transfer"):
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
    case ["transfer", _, folder, action, *uris]:
      transfer_files(directory, folder, action, uris)
    case ["pin", ident]:
      pin_app(directory, ident)
    case _:
      raise ValueError("Use list, watch, open DIR NAME, reveal DIR NAME, rename DIR NAME NEW_NAME, "
                       "transfer DIR FOLDER ACTION URI..., or pin DESKTOP_ID.")


if __name__ == "__main__":
  try:
    main(sys.argv[1:])
  except (ValueError, OSError, RuntimeError, GLib.Error, subprocess.CalledProcessError) as error:
    sys.exit(str(error))
