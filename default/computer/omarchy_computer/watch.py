"""Stream window and accessibility changes without walking the tree after each action."""

import json
import os
import socket
import stat
import sys
from pathlib import Path

from . import a11y, hypr
from .errors import ComputerError

WINDOW_EVENTS = {
  "activewindowv2", "activespecial", "activespecialv2", "closewindow", "focusedmon",
  "monitoradded", "monitorremoved", "movewindow", "movewindowv2", "openwindow", "windowtitlev2", "workspacev2",
}
ACCESSIBILITY_EVENTS = {
  "object:state-changed:focused": "focus",
  "object:state-changed:checked": "checked",
  "object:state-changed:selected": "selected",
  "object:state-changed:expanded": "expanded",
  "object:state-changed:showing": "showing",
  "object:property-change:accessible-name": "name",
  "object:property-change:accessible-value": "value",
  "object:children-changed": "children",
  "object:text-changed": "text",
  "window:create": "dialog",
}
MAX_EVENTS = 48
BURST_MS = 35


def _short(text: str) -> str:
  return " ".join(text.split())[:160]


def _window(window: dict) -> dict:
  return {"window": window["address"], "class": _short(window["class"]), "title": _short(window["title"]),
          "focused": window["focused"], "workspace": window["workspace"], "visible": window["visible"]}


def _public_frame(source, app):
  """Find the owning frame without emitting anything inside a secret subtree."""
  node = source
  for _ in range(64):
    role = a11y._safe(node.get_role_name)
    if not role or a11y._secret(node, role):
      return None
    parent = a11y._safe(node.get_parent)
    if parent == app:
      return node
    if parent is None or parent == node:
      return None
    node = parent
  return None


class Watch:
  def __init__(self, query, emit, loop):
    self.query, self.emit, self.loop = query, emit, loop
    self.address = None
    self.windows, self.by_pid = {}, {}
    self.pending = {}
    self.windows_dirty = False
    self.dropped = 0
    self.timer = 0
    self.partial = b""
    self.error = None

  def refresh(self, initial=False):
    windows = hypr.windows()
    if initial and self.query is not None:
      window = hypr.find(self.query, windows)
      hypr.may_act(window)
      self.address = window["address"]
    self.by_pid = {}
    allowed = {}
    for window in windows:
      address = window["address"]
      self.by_pid.setdefault(window["pid"], []).append(window)
      if self.address is not None and self.address != address:
        continue
      if hypr.FOREGROUND and (window["visible"] or hypr.DESKTOP and self.address is not None):
        allowed[address] = _window(window)
      elif not hypr.FOREGROUND and window["workspace"] == hypr.AGENT_WORKSPACE:
        allowed[address] = _window(window)
    for address in self.windows.keys() - allowed.keys():
      self.emit({"event": "window-left", "window": address})
    for address, window in allowed.items():
      previous = self.windows.get(address)
      if previous is None:
        self.emit({"event": "window", **window})
      elif window != previous:
        self.emit({"event": "window-changed", "window": address,
                   **{field: value for field, value in window.items() if value != previous[field]}})
    self.windows = allowed
    if initial and self.address is not None and self.address not in allowed:
      raise ComputerError("The chosen window is not on the watched desktop")
    if self.address is not None and self.address not in allowed:
      self.loop.quit()

  def schedule(self):
    from gi.repository import GLib
    if not self.timer:
      self.timer = GLib.timeout_add(BURST_MS, self.flush)

  def compositor(self, fd, condition, conn):
    try:
      block = conn.recv(65536)
      if not block:
        raise ComputerError("The Hyprland event stream closed")
      *lines, self.partial = (self.partial + block).split(b"\n")
      if any(line.partition(b">>")[0].decode(errors="replace") in WINDOW_EVENTS for line in lines):
        self.windows_dirty = True
        self.schedule()
      return True
    except (ComputerError, OSError) as error:
      self.error = error
      self.loop.quit()
      return False

  def accessible(self, event, *_):
    kind = event.type
    source = event.source
    if source is None or (kind == "object:state-changed:focused" and not event.detail1):
      return
    # The raw payload of a text event can hold a changed password. Keep only the source and kind.
    pid = a11y._safe(source.get_process_id)
    if not any(w["address"] in self.windows for w in self.by_pid.get(pid, [])):
      return
    key = (pid, source, kind)
    if len(self.pending) < MAX_EVENTS or key in self.pending:
      self.pending[key] = event.detail1
    else:
      self.dropped += 1
    self.schedule()

  def _address(self, pid, source):
    candidates = self.by_pid.get(pid, [])
    allowed = [w for w in candidates if w["address"] in self.windows]
    if not allowed:
      return None
    app = a11y._safe(source.get_application)
    frame = _public_frame(source, app) if app is not None else None
    if frame is None:
      return None
    if len(candidates) == 1:
      return allowed[0]["address"]
    for window in allowed:
      try:
        _, matched = a11y._frame_for(app, window, len(candidates))
      except ComputerError:
        continue
      if matched == frame:
        return window["address"]
    return None

  def flush(self):
    self.timer = 0
    try:
      if self.windows_dirty:
        self.windows_dirty = False
        self.refresh()
      pending, self.pending = self.pending, {}
      emitted = set()
      for (pid, source, kind), detail in pending.items():
        address = self._address(pid, source)
        if address is None:
          continue
        event = ACCESSIBILITY_EVENTS.get(kind) or ACCESSIBILITY_EVENTS.get(kind.rpartition(":")[0])
        role = a11y._safe(source.get_role_name)
        if not event or not role or a11y._secret(source, role):
          continue
        name = _short(a11y._label(source))
        on = bool(detail) if kind.startswith("object:state-changed:") else None
        key = (address, event, role, name, on)
        if key not in emitted:
          emitted.add(key)
          record = {"event": event, "window": address, "role": role, "name": name}
          if on is not None:
            record["on"] = on
          self.emit(record)
      if self.dropped:
        self.emit({"event": "overflow", "dropped": self.dropped})
        self.dropped = 0
    except BrokenPipeError:
      self.loop.quit()
    except (ComputerError, OSError) as error:
      self.error = error
      self.loop.quit()
    return False


def _socket_path() -> Path:
  runtime = os.environ.get("XDG_RUNTIME_DIR")
  instance = os.environ.get("HYPRLAND_INSTANCE_SIGNATURE")
  if not runtime or not instance:
    raise ComputerError("The Hyprland event socket needs a running Hyprland session")
  return Path(runtime) / "hypr" / instance / ".socket2.sock"


def run(query: str | None, as_json: bool):
  path = _socket_path()
  Atspi = a11y.atspi()
  from gi.repository import GLib
  import gi
  gi.require_version("GLibUnix", "2.0")
  from gi.repository import GLibUnix

  output = sys.stdout.fileno()

  def emit(record):
    if as_json:
      line = json.dumps(record, ensure_ascii=False, separators=(",", ":"))
    else:
      line = " ".join(str(record[key]) for key in ("event", "window", "role") if key in record)
      line += "".join(f" {key}={json.dumps(value, ensure_ascii=False)}" for key, value in record.items()
                      if key not in ("event", "window", "role"))
    os.write(output, (line + "\n").encode())

  def output_closed(*_):
    loop.quit()
    return False

  loop = GLib.MainLoop()
  watch = Watch(query, emit, loop)
  with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as conn:
    try:
      conn.connect(str(path))
    except OSError as error:
      raise ComputerError(f"Cannot connect to Hyprland events: {error}") from error
    a11y.ensure_enabled()
    listener = Atspi.EventListener.new(watch.accessible)
    registered = []
    dead = GLib.IOCondition.HUP | GLib.IOCondition.ERR
    sources = [GLibUnix.fd_add_full(GLib.PRIORITY_DEFAULT, conn.fileno(), GLib.IOCondition.IN | dead,
                                   watch.compositor, conn)]
    if stat.S_ISFIFO(os.fstat(output).st_mode) or stat.S_ISSOCK(os.fstat(output).st_mode):
      sources.append(GLibUnix.fd_add_full(GLib.PRIORITY_DEFAULT, output, dead, output_closed))
    try:
      for event in ACCESSIBILITY_EVENTS:
        if not listener.register(event):
          raise ComputerError(f"The accessibility bus refused {event} events")
        registered.append(event)
      watch.refresh(initial=True)
      emit({"event": "ready"})
      loop.run()
      if watch.error:
        raise watch.error
    except BrokenPipeError:
      pass
    finally:
      for source in [watch.timer, *sources]:
        if source and GLib.MainContext.default().find_source_by_id(source) is not None:
          GLib.source_remove(source)
      for event in registered:
        listener.deregister(event)
