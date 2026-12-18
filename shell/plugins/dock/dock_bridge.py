"""Open local files and collect dock indicators. No file contents or notification history."""
import json
import math
import re
import sys
from pathlib import Path
from time import monotonic
from urllib.parse import unquote, urlsplit

from gi.repository import Gio, GioUnix, GLib


def open_files(key, urls):
    if not re.fullmatch(r"[\w .+-]{1,180}", key) or not 1 <= len(urls) <= 32:
        return False
    app = GioUnix.DesktopAppInfo.new(key + ".desktop")
    if not app or not (app.supports_files() or app.supports_uris()):
        return False
    files = []
    for url in urls:
        uri = urlsplit(url)
        if uri.scheme != "file" or uri.netloc or uri.query or uri.fragment:
            return False
        file = Gio.File.new_for_uri(url)
        path = file.get_path()
        if not path or path.endswith(".desktop") or not Path(path).is_file():
            return False
        files.append(file)
    # GIO expands the desktop entry's file placeholders. No shell command.
    return app.launch(files, None)


class Indicators:
    def __init__(self, badges, progress, estimates=False):
        self.estimates = estimates and progress
        self.badges = badges
        self.progress = progress
        self.records = {}
        self.partials = {}
        self.pending = False
        self.expiry = None
        self.last = None

    def changed(self):
        if not self.pending:
            self.pending = True
            GLib.timeout_add(80, self.flush)

    def flush(self):
        self.pending = False
        apps = {}
        for (_, key), values in self.records.items():
            entry = apps.setdefault(key, {})
            if self.badges and values.get("count-visible", False):
                entry["badge"] = max(entry.get("badge", 0), values.get("count", 0))
            if self.progress and values.get("progress-visible", False) and "progress" in values:
                entry["progress"] = values["progress"]
        state = {"apps": {k:v for k,v in apps.items() if v},
                 "partial": sorted(set(t for t, _ in self.partials.values()))}
        if state != self.last:
            print(json.dumps(state, separators=(",", ":")), flush=True)
            self.last = state
        return False

    def update(self, bus, sender, path, interface, signal, parameters):
        if parameters.get_type_string() != "(sa{sv})" or parameters.get_size() > 32768:
            return
        uri, properties = parameters.unpack()
        match = re.fullmatch(r"application://([\w .+-]{1,180})\.desktop", unquote(uri))
        if not match:
            return
        key = (sender, match.group(1).lower())
        if key not in self.records and len(self.records) >= 128:
            return
        values = self.records.setdefault(key, {})
        for name in ("count-visible", "progress-visible"):
            if type(properties.get(name)) is bool:
                values[name] = properties[name]
        count = properties.get("count")
        if type(count) is int:
            values["count"] = min(999999, max(0, count))
        fraction = properties.get("progress")
        if type(fraction) in (int, float) and math.isfinite(fraction):
            values["progress"] = min(1., max(0., fraction))
        self.changed()

    def owner_changed(self, bus, sender, path, interface, signal, parameters):
        name, old, new = parameters.unpack()
        if new or not name.startswith(":"):
            return
        stale = [k for k in self.records if k[0] == name]
        for key in stale:
            del self.records[key]
        if stale:
            self.changed()

    def watch_folder(self, directory):
        if not directory or Path(directory) == Path.home() or not Path(directory).is_dir():
            return
        self.monitor = Gio.File.new_for_path(str(directory)).monitor_directory(
            Gio.FileMonitorFlags.WATCH_MOVES, None)
        self.monitor.connect("changed", self.file_event)

    def file_event(self, monitor, file, other, event):
        # Changes only. No directory scan, history or file names sent to QML.
        if event not in (Gio.FileMonitorEvent.CHANGED, Gio.FileMonitorEvent.CREATED,
                         Gio.FileMonitorEvent.MOVED_IN, Gio.FileMonitorEvent.DELETED,
                         Gio.FileMonitorEvent.RENAMED, Gio.FileMonitorEvent.MOVED_OUT):
            return
        previous = set(t for t, _ in self.partials.values())
        key = file.get_basename()
        self.partials.pop(key, None)
        if event == Gio.FileMonitorEvent.RENAMED and other:
            key = other.get_basename()
        elif event in (Gio.FileMonitorEvent.DELETED, Gio.FileMonitorEvent.MOVED_OUT):
            key = ""
        family = "chromium" if key.endswith(".crdownload") else "firefox" if key.endswith(".part") else ""
        if family and len(self.partials) < 128:
            self.partials[key] = (family, monotonic())
            if not self.expiry:
                self.expiry = GLib.timeout_add_seconds(10, self.expire)
        if previous != set(t for t, _ in self.partials.values()):
            self.changed()

    def expire(self):
        now = monotonic()
        self.partials = {k:v for k,v in self.partials.items() if now - v[1] < 45}
        self.changed()
        if not self.partials:
            self.expiry = None
        return bool(self.partials)

    def run(self):
        bus = Gio.bus_get_sync(Gio.BusType.SESSION, None)
        bus.signal_subscribe(None, "com.canonical.Unity.LauncherEntry", "Update",
                             None, None, Gio.DBusSignalFlags.NONE, self.update)
        bus.signal_subscribe("org.freedesktop.DBus", "org.freedesktop.DBus", "NameOwnerChanged",
                             "/org/freedesktop/DBus", None, Gio.DBusSignalFlags.NONE, self.owner_changed)
        if self.estimates:
            try:
                self.watch_folder(GLib.get_user_special_dir(GLib.UserDirectory.DIRECTORY_DOWNLOAD))
            except GLib.Error:
                pass
        loop = GLib.MainLoop()
        # Close on shell exit, including a plugin reload.
        GLib.io_add_watch(sys.stdin, GLib.PRIORITY_DEFAULT, GLib.IO_HUP | GLib.IO_ERR,
                          lambda *args: loop.quit())
        self.flush()
        loop.run()


if __name__ == "__main__":
    if sys.argv[1] == "open":
        try:
            ok = open_files(sys.argv[2], sys.argv[3:])
        except (GLib.Error, TypeError, ValueError, OSError):
            ok = False
        sys.exit(0 if ok else 1)
    if sys.argv[1] == "watch":
        Indicators("badges" in sys.argv, "progress" in sys.argv, "estimates" in sys.argv).run()
