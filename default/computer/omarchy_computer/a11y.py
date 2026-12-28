"""A window's controls and text, read from the accessibility tree (AT-SPI) rather than from pixels."""

import contextlib
import fcntl
import json
import os
import re
import shlex
import time

from . import activity, capture, hypr, keyboard, pointer
from .accessibility_events import Changes, Settling
from .commitment import SENDS, Confirmation, answers, bare, consequence
from .errors import ComputerError, NotFound, Usage
from .text import SECRET, begins

INTERACTIVE = {
  "push button", "button", "toggle button", "check box", "radio button", "switch",
  "menu item", "check menu item", "radio menu item", "menu", "link",
  "entry", "password text", "combo box", "list item", "tree item", "page tab",
  "slider", "spin button", "toolbar button", "tool bar button",
}
TEXT_ROLES = {"entry", "password text", "text", "paragraph", "document text", "terminal", "editbar"}
LABEL_ROLES = {"label", "static", "heading", "caption", "status bar", "tool tip", "notification", "title bar", "paragraph", "text"}
# Chromium gives text and structure a click action of their own; they are still not controls.
NOT_CONTROLS = {"document web", "document frame", "heading", "static", "label", "paragraph", "section", "panel", "filler", "image", "list", "form", "table", "row header", "column header", "frame", "window"}
SELECTABLE = {"list item", "table cell", "tree item", "page tab"}
PREFERRED_ACTIONS = ("click", "press", "activate", "toggle", "check", "uncheck", "jump", "open", "select", "expand", "collapse")
MAX_NODES = 6000
MAX_SECONDS = 6.0
# What LibreOffice gives a number to, though it says nothing that the states do not.
UNVALUED = {"button", "push button", "toggle button", "menu", "menu item", "check menu item", "radio menu item"}
# Pressing these at their center sets them to whatever value sits there.
POSITIONAL = {"slider", "scroll bar", "spin button", "dial"}
# Rows and tabs a control sits in, named in its reference so a list that shifted cannot redirect a press.
ROW_ROLES = {"list item", "table row", "tree item", "table cell", "page tab", "dialog", "alert"}
LINES = {"list item", "table row", "tree item", "table cell"}
OPTIONS = {"menu item", "list item", "check menu item", "radio menu item", "option"}
CHROMIUMS = ("chromium", "chrome", "brave", "electron", "slack", "discord", "obsidian")

_atspi = None
_reached = False  # the accessibility bus has answered this process, which then keeps its connection
_listener = None  # this process's Settling, once an action has needed it
ONLY = None  # the app a pilot keeps to: focus going to another app's window is then no result of its action
_settling = None  # the same while an action whose changes are reported is under way


def atspi():
  global _atspi
  if _atspi is None:
    try:
      import gi
      gi.require_version("Atspi", "2.0")
      from gi.repository import Atspi
    except (ImportError, ValueError) as e:
      raise ComputerError(f"The accessibility library is missing (python-gobject and at-spi2-core): {e}")
    Atspi.init()
    Atspi.set_timeout(1500, 15000)
    _atspi = Atspi
  return _atspi


def reach() -> None:
  """Raise if nothing answers on the accessibility bus. libatspi aborts the whole process then, so ask before its
  first use of the bus."""
  global _reached
  if _reached:
    return
  atspi()
  from gi.repository import Gio, GLib

  try:
    address = os.environ.get("AT_SPI_BUS_ADDRESS")
    if not address:
      address = Gio.bus_get_sync(Gio.BusType.SESSION).call_sync(
        "org.a11y.Bus", "/org/a11y/bus", "org.a11y.Bus", "GetAddress", None, GLib.VariantType("(s)"),
        Gio.DBusCallFlags.NONE, 2000, None).unpack()[0]
    flags = Gio.DBusConnectionFlags
    Gio.DBusConnection.new_for_address_sync(
      address, flags.AUTHENTICATION_CLIENT | flags.MESSAGE_BUS_CONNECTION, None, None).close_sync()
  except GLib.Error as e:
    raise ComputerError(f"The accessibility bus is not reachable: {e.message}")
  _reached = True


def settling(wanted: bool = True) -> None:
  """Start listening for what the coming action does, or with wanted false leave it be: nothing will be reported, so
  nothing is waited for. One listener serves every action of this process."""
  global _settling, _listener
  if wanted and _listener is None:
    try:
      reach()
    except ComputerError:
      wanted = False  # keys and clicks work without it, and what needs the bus says so itself
    else:
      _listener = Settling(atspi())
  _settling = _listener if wanted else None
  _acting()


def _acting(first: float = Settling.FIRST, focus: bool = False) -> None:
  """The action goes out now: what the app did while it was being prepared does not count. first is how long
  to wait for it to show anything at all."""
  if _settling is not None:
    _settling.start(first, _shown(), focus)


def _shown() -> set:
  return {c.get("address") for c in hypr.clients() if ONLY is None or c.get("pid") == ONLY}


def _within(node, frame) -> bool:
  """Whether a node is in this window and in no part of it that holds a secret."""
  for _ in range(64):
    if node is None or node == frame:
      return node is not None
    if _secret(node, _safe(node.get_role_name) or ""):
      return False
    node = _safe(node.get_parent)
  return False


def _in_secret(node) -> bool:
  """Whether a field is one of a secret's parts, such as a box for one digit of a code."""
  for _ in range(4):
    node = _safe(node.get_parent)
    if node is None or (role := _safe(node.get_role_name) or "") not in ("panel", "filler", "grouping", "section", "form"):
      return False
    if _secret(node, role):
      return True
  return False


def _now_says(pid, frame) -> list:
  """The labels whose text the action changed, as they read now: a status line, a total. Never a field's text."""
  if _settling is None:
    return []
  said, editable = [], atspi().StateType.EDITABLE
  for node in _settling.texts.get(pid, ()):
    role = _safe(node.get_role_name) or ""
    states = _safe(_fresh(node).get_state_set)
    if (role not in LABEL_ROLES and role != "table cell" or not _within(node, frame)
        or states is None or states.contains(editable) or not states.contains(atspi().StateType.SHOWING)):
      continue
    text = (_text(node) if "Text" in _interfaces(node) else "") or _label(node)
    # A cell that holds more than text has a placeholder for each part, and those speak for themselves.
    if text and text not in said and not (role == "table cell" and "\ufffc" in text):
      said.append(text)
  return said[:8]


def _settled(pid) -> None:
  _settling.wait(pid, lambda: _shown() != _settling.windows)


def _settle(target) -> None:
  """Let an action show in the control it was sent to."""
  if _settling is not None:
    _settled(target.window["pid"])
  else:
    time.sleep(0.05)


def ensure_enabled() -> bool:
  """Turn on the session's accessibility switch, as a screen reader does; True if it was off.
  Qt apps and Firefox publish their controls only while it is on, and notice when it changes."""
  atspi()  # says what to install when python-gobject or at-spi2-core is missing
  from gi.repository import Gio, GLib

  args = ("org.a11y.Bus", "/org/a11y/bus", "org.freedesktop.DBus.Properties")
  try:
    bus = Gio.bus_get_sync(Gio.BusType.SESSION)
    current = bus.call_sync(*args, "Get", GLib.Variant("(ss)", ("org.a11y.Status", "IsEnabled")),
                            GLib.VariantType("(v)"), Gio.DBusCallFlags.NONE, 2000, None).unpack()[0]
    if current:
      return False
    bus.call_sync(*args, "Set", GLib.Variant("(ssv)", ("org.a11y.Status", "IsEnabled", GLib.Variant("b", True))),
                  None, Gio.DBusCallFlags.NONE, 2000, None)
    return True
  except GLib.Error as e:
    raise ComputerError(f"The accessibility bus is not reachable: {e.message}")


def _safe(fn, default=None):
  try:
    return fn()
  except Exception:
    return default


def _app_for(pid: int, wait: float):
  reach()
  Atspi = atspi()
  deadline = time.monotonic() + wait
  while True:
    desktop = Atspi.get_desktop(0)
    for i in range(_safe(desktop.get_child_count, 0)):
      app = _safe(lambda: desktop.get_child_at_index(i))
      if app is not None and _safe(app.get_process_id) == pid:
        return app
    if time.monotonic() >= deadline:
      return None
    time.sleep(0.1)


def _frame_for(app, window: dict, siblings: int):
  """The app's frame for this window: the only one, the one titled like it, the active one when it
  is focused, or the only showing one when the app has one window. Anything else is a guess."""
  Atspi = atspi()
  frames = []
  for i in range(_safe(app.get_child_count, 0)):
    child = _safe(lambda: app.get_child_at_index(i))
    if child is not None:
      frames.append((i, child))
  if not frames:
    return None, None
  if len(frames) == 1 and siblings == 1:
    return frames[0]
  title = window["title"].strip()
  titled = [f for f in frames if (_safe(f[1].get_name) or "").strip() == title]
  if len(titled) == 1:
    return titled[0]
  has = lambda f, s: (lambda st: st is not None and st.contains(s))(_safe(f[1].get_state_set))
  showing = [f for f in frames if has(f, Atspi.StateType.SHOWING)]
  if window["focused"]:
    active = [f for f in showing if has(f, Atspi.StateType.ACTIVE)]
    if len(active) == 1:
      return active[0]
  if siblings == 1 and len(showing) == 1:
    return showing[0]
  raise NotFound(f"{window['class']} has {len(frames)} windows on the accessibility bus and none is clearly "
                 f"\"{title}\": focus that window, or work from a screenshot")


def _hint(window: dict) -> str:
  if window.get("workspace") == hypr.AGENT_WORKSPACE and not window.get("visible"):
    return _toolkit_hint(window) + " Clicking it needs the screen: ask for it with omarchy agent computer borrow."
  return _toolkit_hint(window)


def _toolkit_hint(window: dict) -> str:
  name = window["class"].lower()
  if any(c in name for c in CHROMIUMS):
    return ("Chromium and Electron apps publish their page only when started with "
            "--force-renderer-accessibility; add it to the app's flags and restart it, or work from a screenshot.")
  if window["xwayland"]:
    return "XWayland apps rarely publish an accessibility tree; work from a screenshot."
  return "This app publishes no accessibility tree; work from a screenshot."


class Target:
  """A Hyprland window and its accessibility frame, with the offset from frame to desktop coordinates."""

  def __init__(self, window: dict):
    self.window = window
    turned_on = ensure_enabled()
    app = _app_for(window["pid"], 1.5 if turned_on else 0.3)
    if app is None:
      raise NotFound(f"{window['class'] or window['address']} is not on the accessibility bus. {_hint(window)}")
    self.app = app
    # Keep what each node reports for the life of this command: a walk asks the same node for its
    # role, name and states several times, and over D-Bus that repeat is most of a listing's time.
    Atspi = atspi()
    # Chromium's snapshot of its tree, which the cache starts from, misses what changed since, such as a dialog
    # that opened: there each node is asked afresh.
    if _safe(app.get_toolkit_name) != "Chromium":
      _safe(lambda: app.set_cache_mask(Atspi.Cache.ALL))
    siblings = sum(1 for c in hypr.clients() if c.get("pid") == window["pid"])
    self.frame_index, self.frame = _frame_for(app, window, siblings)
    if self.frame is None:
      raise NotFound(f"{window['class']} has no window on the accessibility bus. {_hint(window)}")
    self.measure()
    self.sheets = {}  # each sheet's place, and how many columns it has
    self.complete = True

  def measure(self) -> None:
    """How the app's coordinates relate to the window's, which a new size or monitor changes."""
    Atspi, window = atspi(), self.window
    origin = _safe(lambda: self.frame.get_extents(Atspi.CoordType.WINDOW))
    self.origin = (origin.x, origin.y) if origin is not None else (0, 0)
    # On a scaled monitor some toolkits report device pixels: a whole frame measuring the window times
    # the scale, or (Chromium) only the web page inside a frame that measures the window.
    self.scale = float(window.get("scale") or 1)
    self.frame_width = origin.width if origin is not None else 0
    self.factor = self.scale if self._scaled(self.frame_width, window["width"]) else 1.0
    self.pages = {}  # page node -> its own factor

  def _scaled(self, measured: float, logical: float) -> bool:
    return self.scale > 1.05 and logical > 0 and abs(measured / logical - self.scale) <= 0.03 * self.scale

  def _page_factor(self, node) -> float:
    """The extra factor of the web page a node sits in. Iframes inherit the outermost page's, and that
    page is scaled when it measures its container (or the frame) times the monitor's scale."""
    if self.scale <= 1.05:
      return 1.0
    current, page, depth = node, None, 0
    while current is not None and depth < 1000 and current != self.frame:
      if (_safe(current.get_role_name) or "") in ("document web", "document frame"):
        page = current
      current, depth = _safe(current.get_parent), depth + 1
    if page is None:
      return 1.0
    if page not in self.pages:
      Atspi = atspi()
      ext = _safe(lambda: page.get_extents(Atspi.CoordType.WINDOW))
      parent = _safe(page.get_parent)
      holder = _safe(lambda: parent.get_extents(Atspi.CoordType.WINDOW)) if parent is not None else None
      scaled = ext is not None and (self._scaled(ext.width, self.frame_width) or (
        holder is not None and self._scaled(ext.width, holder.width)))
      self.pages[page] = self.scale if scaled else 1.0
    return self.pages[page]  # false once a walk stops at its node, time or child budget

  def box(self, node):
    Atspi = atspi()
    ext = _safe(lambda: node.get_extents(Atspi.CoordType.WINDOW))
    if ext is None or ext.width <= 0 or ext.height <= 0:
      return None
    f = self.factor * self._page_factor(node)
    x = self.window["x"] + round((ext.x - self.origin[0]) / f)
    y = self.window["y"] + round((ext.y - self.origin[1]) / f)
    width, height = max(1, round(ext.width / f)), max(1, round(ext.height / f))
    return {"x": x, "y": y, "width": width, "height": height,
            "center": {"x": x + width // 2, "y": y + height // 2}}

  def walk(self, trails: bool = False, offscreen: bool = False):
    """Yield (path, node, role) for every showing node, depth first, within the node and time budget;
    with trails, (path, node, role, trail) where trail names the rows and tabs the node sits in."""
    Atspi = atspi()
    deadline = time.monotonic() + MAX_SECONDS
    stack = [((), self.frame, ())]
    seen = 0
    while stack:
      if seen >= MAX_NODES or time.monotonic() >= deadline:
        self.complete = False
        return
      path, node, trail = stack.pop()
      seen += 1
      states = _safe(node.get_state_set)
      if path and (states is None or states.contains(Atspi.StateType.DEFUNCT)
                   or (not offscreen and not states.contains(Atspi.StateType.SHOWING))):
        continue
      role = _safe(node.get_role_name) or ""
      yield (path, node, role, trail) if trails else (path, node, role)
      if trails and path and role in ROW_ROLES:
        trail = trail + (f"{role}:{_row_label(node)}",)
      count = _safe(node.get_child_count, 0) or 0
      wanted = range(count)
      if count > 500:
        cells = _sheet_cells(node, deadline) if _is_sheet(node, role) else None
        if cells is None:
          self.complete, wanted = False, range(500)
        else:
          wanted, self.sheets[path] = cells
      children = []
      for i in wanted:
        child = _safe(lambda: node.get_child_at_index(i))
        if child is not None:
          children.append((path + (i,), child, trail))
      stack.extend(reversed(children))

  def resolve(self, path):
    """The node at path and the trail of rows above it, or (None, None)."""
    node, trail = self.frame, ()
    for depth, i in enumerate(path):
      if depth:
        role = _safe(node.get_role_name) or ""
        if role in ROW_ROLES:
          trail += (f"{role}:{_row_label(node)}",)
      node = _safe(lambda: node.get_child_at_index(i))
      if node is None:
        return None, None
    return node, list(trail)


def _is_sheet(node, role: str) -> bool:
  """Whether this is a spreadsheet, which counts every cell it could ever hold, and not a long table of rows."""
  return role == "table" and (_safe(node.get_child_count, 0) or 0) >= 1_000_000


def _sheet_cells(table, deadline: float):
  """Which children of a sheet to read, and how many columns it has: a sheet counts every cell it could ever hold, so
  only those in view, and of the empty ones no more than a row and a column past what is filled in."""
  at = atspi()
  columns = _safe(lambda: at.Table.get_n_columns(table)) or 0
  box = _safe(lambda: at.Component.get_extents(table, at.CoordType.WINDOW))
  if columns < 1 or box is None:
    return None
  corners = []
  for x, y in ((box.x + 3, box.y + 3), (box.x + box.width - 3, box.y + box.height - 3)):
    cell = _safe(lambda: at.Component.get_accessible_at_point(table, x, y, at.CoordType.WINDOW))
    index = _safe(cell.get_index_in_parent) if cell is not None else None
    if index is None or index < 0:
      return None
    corners.append(divmod(index, columns))
  (top, left), (bottom, right) = corners
  if bottom < top or right < left or (bottom - top + 1) * (right - left + 1) > MAX_NODES // 2:
    return None
  last_row, last_column, focused = top, left, None
  for row in range(top, bottom + 1):
    if time.monotonic() >= deadline:
      return None
    for column in range(left, right + 1):
      cell = _safe(lambda: table.get_child_at_index(row * columns + column))
      if cell is None:
        continue
      if _safe(lambda: at.Text.get_character_count(cell), 0):
        last_row, last_column = max(last_row, row), max(last_column, column)
      states = _safe(cell.get_state_set)
      if states is not None and states.contains(at.StateType.FOCUSED):
        focused = row * columns + column
  cells = [row * columns + column for row in range(top, min(last_row + 1, bottom) + 1)
           for column in range(left, min(last_column + 1, right) + 1)]
  return cells + ([focused] if focused is not None and focused not in cells else []), columns


def _label(node) -> str:
  own = (_safe(node.get_name) or "").strip() or (_safe(node.get_description) or "").strip()
  if own or _safe(node.get_role_name) not in ("text", "entry"):
    return own
  # The field of a box that also offers choices: GTK 3 names the list beside it instead.
  box = _safe(node.get_parent)
  if box is None or _safe(box.get_role_name) != "combo box":
    return ""
  beside = (_safe(lambda: box.get_child_at_index(i)) for i in range(min(_safe(box.get_child_count, 0) or 0, 4)))
  return next((name for part in (box, *beside) if part is not None and part != node
               if (name := (_safe(part.get_name) or "").strip() or (_safe(part.get_description) or "").strip())), "")


def _row_label(node) -> str:
  """A row's name, or when it has none (common in tables), the first few labels and texts inside it,
  however deep the cells keep them."""
  label = _label(node)
  if label:
    return label
  parts, queue, seen = [], [node], 0
  while queue and len(parts) < 4 and seen < 40:
    current = queue.pop(0)
    seen += 1
    for i in range(min(_safe(current.get_child_count, 0) or 0, 12)):
      child = _safe(lambda: current.get_child_at_index(i))
      if child is None:
        continue
      if _secret(child, _safe(child.get_role_name) or ""):
        continue
      text = _label(child) or (_text(child, 80) if "Text" in _interfaces(child) else "")
      if text:
        parts.append(text)
      queue.append(child)
  return "|".join(parts[:4])


def _secret(node, role: str) -> bool:
  return role == "password text" or bool(SECRET.search(_label(node)))


def _interfaces(node) -> set:
  return set(_safe(node.get_interfaces, []) or [])


def _text(node, limit: int = 200) -> str:
  Atspi = atspi()
  count = _safe(lambda: Atspi.Text.get_character_count(node), 0) or 0
  return _lined(_safe(lambda: Atspi.Text.get_text(node, 0, min(count, limit)), "") or "").strip()


def _lined(text: str) -> str:
  """Text with its line breaks as such: Qt has separators of its own for them, which a model takes for spaces."""
  return text.replace("\u2029", "\n").replace("\u2028", "\n")


def _describe(target: Target, node, role: str, n: int | None = None, boxes: bool = True):
  Atspi = atspi()
  states = _safe(node.get_state_set)
  has = (lambda s: states is not None and states.contains(s))
  interfaces = _interfaces(node)
  element = {"role": role, "name": _label(node)}
  if n is not None:
    element = {"n": n, **element}
  if _secret(node, role) and ("Text" in interfaces or "Value" in interfaces):
    element["value"] = ""
  elif "Text" in interfaces and (role in TEXT_ROLES or has(Atspi.StateType.EDITABLE)):
    element["value"] = _text(node)
    if (_safe(lambda: Atspi.Text.get_character_count(node), 0) or 0) > 200:
      element["cut"] = True
    if role in ("text", "entry") and (box := _safe(node.get_parent)) is not None and _safe(box.get_role_name) == "combo box":
      element["boxed"] = True
  elif role == "combo box" and (chosen := _chosen(node)):
    element["value"] = chosen
  elif "Value" in interfaces and role not in UNVALUED:
    element["value"] = _safe(lambda: Atspi.Value.get_current_value(node))
  flags = [label for label, state in (
    ("focused", Atspi.StateType.FOCUSED), ("checked", Atspi.StateType.CHECKED),
    ("selected", Atspi.StateType.SELECTED), ("expanded", Atspi.StateType.EXPANDED),
    ("pressed", Atspi.StateType.PRESSED), ("editable", Atspi.StateType.EDITABLE),
  ) if has(state)]
  if not has(Atspi.StateType.ENABLED) and not has(Atspi.StateType.SENSITIVE):
    flags.append("disabled")
  if flags:
    element["states"] = flags
  if boxes and (box := target.box(node)):
    element.update(box)
  return element


def _chosen(node) -> str:
  """What a closed combo box shows: its own text, or else the name of the option marked selected. GTK names
  the box after its choice already, and Chromium's text is only a placeholder for the popup inside it."""
  if "Text" in _interfaces(node) and (shown := _text(node).replace("\ufffc", "").strip()):
    return shown
  if _holds_choice(node):
    chosen = _safe(lambda: atspi().Selection.get_selected_child(node, 0))
    return _label(chosen) if chosen is not None else ""
  selected = atspi().StateType.SELECTED
  for _, _, option in _combo_options(node):
    states = _safe(option.get_state_set)
    if states is not None and states.contains(selected) and (name := _label(option)):
      return name
  return ""


def _holds_choice(node) -> bool:
  """Whether the box itself holds the choice, as in GTK 3: there an option marked selected in its menu is only the
  highlighted one, and selecting it changes nothing in the app."""
  return ("Selection" in _interfaces(node) and _safe(node.get_toolkit_name) == "gtk"
          and (_safe(node.get_toolkit_version) or "").startswith("3."))


def _combo_options(node, strict: bool = False):
  level, seen = [node], 0
  for _ in range(3):  # the box, its popup or list, the options
    below = []
    for parent in level:
      count = _safe(parent.get_child_count, 0) or 0
      limit = min(count, 500, 1500 - seen)
      if strict and count > limit:
        raise NotFound("The combo box has too many options to identify one by name")
      for i in range(limit):
        child, seen = _safe(lambda: parent.get_child_at_index(i)), seen + 1
        if child is None:
          continue
        if _safe(child.get_role_name) in OPTIONS:
          yield parent, i, child
        else:
          below.append(child)
    level = below


def _choose(target: Target, node, element: dict, text: str, confirmation: Confirmation | None = None, ready=None) -> dict:
  if not (wanted := text.strip().casefold()):
    raise Usage("Give the name of an option to choose")
  at = atspi()
  options = [(parent, index, child, _label(child)) for parent, index, child in _combo_options(node, strict=True)]
  if not options:
    raise NotFound(f'Open "{element["name"]}" first to see the options this app provides')
  exact = [entry for entry in options if entry[3].casefold() == wanted]
  similar = exact or [entry for entry in options if wanted in entry[3].casefold()]
  matches = []
  unavailable = False
  for entry in similar:
    states = _safe(entry[2].get_state_set)
    if states is None:
      unavailable = True
    elif states.contains(at.StateType.ENABLED) or states.contains(at.StateType.SENSITIVE):
      matches.append((entry, states))
  if unavailable:
    raise ComputerError(f'Could not read the option state in "{element["name"]}": open the combo box and list its controls')
  if exact and not matches:
    raise ComputerError(f'Option "{exact[0][3]}" in "{element["name"]}" is disabled')
  if len(matches) != 1:
    raise NotFound(f'"{element["name"]}" has no one enabled option "{text}": use its full name or open the combo box',
                   candidates=[{"name": entry[3], "role": "option"}
                               for entry in ([match[0] for match in matches] or options)[:20] if entry[3]])
  (parent, index, option, name), states = matches[0]
  result = {"filled": {**element, "value": name}, "via": "selection", "_acted_on": target.window}
  holder = _holds_choice(node)
  # The box counts rows, which are its menu's items one for one unless the menu has menus in it.
  row_of = holder and all(entry[0] == parent and not _safe(entry[2].get_child_count, 0) for entry in options)
  if _safe(lambda: at.Selection.is_child_selected(node, index)) if row_of else states.contains(at.StateType.SELECTED) and not holder:
    return result
  confirmation = confirmation or Confirmation()
  around = (_context(target, node), _approval_fields(target, node)) if confirmation.requested else None
  if confirmation.check(name, question=lambda: f'{element["name"]}\n{around[0][0] if around else _context(target, node)[0]}'):
    current = next((w for w in hypr.windows() if w["address"] == target.window["address"] and
                    w["pid"] == target.window["pid"]), None)
    if current is None:
      raise ComputerError("The window closed during confirmation")
    hypr.may_act(current)
    available = _safe(_fresh(option).get_state_set)
    if (available is None or not (available.contains(at.StateType.ENABLED) or available.contains(at.StateType.SENSITIVE))
        or _label(option) != name or _safe(lambda: parent.get_child_at_index(index)) != option):
      raise ComputerError("The option changed during confirmation. List its options again")
    if (_context(target, node), _approval_fields(target, node)) != around:
      raise ComputerError("The window around it changed during confirmation. List the controls again")
  actions = []
  if row_of:
    actions.append(lambda: at.Selection.select_child(node, index))
  elif holder and "click" in (clicks := _action_names(option)):
    actions.append(lambda: at.Action.do_action(option, clicks.index("click")))
  elif "Selection" in _interfaces(parent):
    actions.append(lambda: at.Selection.select_child(parent, index))
  names = _action_names(option) if "Action" in _interfaces(option) else []
  if "select" in names:
    actions.append(lambda: at.Action.do_action(option, names.index("select")))
  if not actions:
    raise ComputerError(f'"{element["name"]}" does not let accessibility select "{name}": open the combo box and press its option')
  for action in actions:
    if ready is not None:
      ready()
    _acting()
    accepted = _safe(action, False)
    if _wait_selected(node, option, name, 0.5 if accepted else 0.15, holder):
      return result
    if accepted:
      break  # the app accepted the choice, so don't send it again
  raise ComputerError(f'"{element["name"]}" did not report "{name}" selected')


def _wait_selected(node, option, name: str, seconds: float, holder: bool = False) -> bool:
  selected = atspi().StateType.SELECTED
  deadline = time.monotonic() + seconds
  while True:
    states = _safe(_fresh(option).get_state_set)
    chosen = _chosen(_fresh(node))
    if chosen == name or (not holder and states is not None and states.contains(selected)):
      return True
    if time.monotonic() >= deadline:
      return False
    time.sleep(0.02)


def _is_control(node, role: str) -> bool:
  Atspi = atspi()
  if role in INTERACTIVE:
    return True
  states = _safe(node.get_state_set)
  if states is not None and states.contains(Atspi.StateType.EDITABLE) and "Text" in _interfaces(node):
    return True
  if role in NOT_CONTROLS:
    return False
  # A web page's table cell carries a default action whether or not anything happens: only a cell
  # that can be selected or focused, as in a file list, is something to press.
  if role == "table cell" and not (states is not None and (
      states.contains(Atspi.StateType.SELECTABLE) or states.contains(Atspi.StateType.FOCUSABLE))):
    return False
  if "Action" in _interfaces(node) and (_safe(node.get_name) or "").strip():
    return (_safe(lambda: Atspi.Action.get_n_actions(node), 0) or 0) > 0
  return False


def _list(target: Target, limit: int, find: str | None = None, role: str | None = None, offscreen: bool = False,
          boxes: bool = True):
  """(path, trail, element) for each control on screen that passes the filters, unnumbered."""
  found = []
  wanted = find.casefold() if find else None
  walk = target.walk(trails=True, offscreen=True) if offscreen else target.walk(trails=True)
  for path, node, node_role, trail in walk:
    if not path or (role and node_role != role) or not _is_control(node, node_role):
      continue
    element = _describe(target, node, node_role, boxes=False)
    if not element["name"] and "value" not in element:
      continue
    if isinstance(element.get("value"), str) and element["value"] and _in_secret(node):
      element["value"] = ""
    # The nearest enclosing label that says something the name does not: a cell repeating its button's
    # name is skipped for the row around it.
    labels = ((t.split(":", 1)[0], t.split(":", 1)[1].replace("\ufffc", "").strip()) for t in reversed(trail))
    row_role, row = next(((r, label) for r, label in labels if label and label != element["name"]), ("", ""))
    if row:
      element["row"] = row
    # And the row as printed, so one order's Approve among many is found by its order; a dialog's or a tab's
    # title would match everything inside it.
    shown_row = next((part for part in row.split("|") if any(ch.isalnum() for ch in part)), "") if row_role in LINES else ""
    if wanted and not any(wanted in str(text).casefold() for text in (element["name"], element.get("value", ""), shown_row)):
      continue
    if boxes and (box := target.box(node)):
      element.update(box)
    # A cell or item that only repeats the name of a control inside it is the same thing listed
    # twice, and a press by that name would be ambiguous: keep the control.
    found = [f for f in found if not (f[0] == path[: len(f[0])] and f[2]["name"] == element["name"])]
    found.append((path, trail, element))
    if len(found) > limit:  # one spare, in case the next control folds the last one away
      break
  return found[:limit]


def _saved(target_or_address) -> dict:
  """This window's own saved listing, if it is still the same app and frame."""
  address = target_or_address if isinstance(target_or_address, str) else target_or_address.window["address"]
  try:
    saved = json.loads(capture.controls_file(address).read_text())
  except (OSError, ValueError):
    return {}
  if not isinstance(target_or_address, str):
    target = target_or_address
    if ((saved.get("pid"), saved.get("frame"), saved.get("stable_id"))
        != (target.window["pid"], target.frame_index, target.window.get("stable_id"))):
      # Its controls may not be the same any more, but numbers it handed out stay retired.
      return {"top": max([saved.get("top", 0)] + [e["n"] for e in saved.get("elements") or []])}
  return saved


def _identity(role: str, name: str, trail) -> tuple:
  return role, name, tuple(trail or ())


def _twin_value(listed, now, key: tuple, entries: list, still_there) -> bool:
  """Whether a control listed holding one value now holds the value a twin of the same kind held, and that
  twin is not still in its own place holding it: then the twin more likely moved here than this was edited."""
  return now != listed and now not in (None, "") and any(
    _identity(e["role"], e["name"], e.get("trail")) == key and e.get("value") == now and not still_there(e)
    for e in entries)


def _renumber(found: list, saved: dict, whole: bool = False) -> list:
  """Give each control the number it had in the window's saved listing, and new ones numbers never
  used before in it, so a number a caller remembers never comes to mean a different control. A control
  keeps its number by being at the same place in the tree, or by being the only one of its kind in both
  whole listings; two alike that moved, or one seen only in a partial listing, get new numbers."""
  old = list(saved.get("elements") or [])
  top = max([saved.get("top", 0)] + [e["n"] for e in old])
  numbers = [None] * len(found)
  at = {tuple(p): (_identity(e["role"], e["name"], t), e.get("value")) for p, t, e in found}
  seen = lambda e: at.get(tuple(e["path"])) == (_identity(e["role"], e["name"], e.get("trail")), e.get("value"))
  for i, (path, trail, element) in enumerate(found):
    key = _identity(element["role"], element["name"], trail)
    match = next((e for e in old if _identity(e["role"], e["name"], e.get("trail")) == key and list(e["path"]) == list(path)
                  and not _twin_value(e.get("value"), element.get("value"), key, saved["elements"], seen)), None)
    if match:
      numbers[i] = match["n"]
      old.remove(match)
  # A control that moved inherits a number only when it is the one control of its kind on both sides,
  # counted over whole listings: a filtered or cut-short one cannot show that it has no twin.
  unique = whole and saved.get("whole")
  everything_old = [_identity(e["role"], e["name"], e.get("trail")) for e in saved.get("elements") or []]
  everything_new = [_identity(e["role"], e["name"], trail) for _, trail, e in found]
  for i, (path, trail, element) in enumerate(found):
    key = everything_new[i]
    if unique and numbers[i] is None and everything_new.count(key) == 1 and everything_old.count(key) == 1:
      olds = [e for e in old if _identity(e["role"], e["name"], e.get("trail")) == key]
      if olds:
        numbers[i] = olds[0]["n"]
        old.remove(olds[0])
  numbered = []
  for i, (path, trail, element) in enumerate(found):
    if numbers[i] is None:
      top += 1
      numbers[i] = top
    numbered.append((path, trail, {"n": numbers[i], **element}))
  return numbered


@contextlib.contextmanager
def _listing(address: str):
  """Hold this window's listing while it is read, numbered and saved, so two at once cannot hand out
  the same number."""
  lock = capture.runtime_dir() / f".controls.{address}.lock"
  with open(lock, "a") as handle:
    fcntl.flock(handle, fcntl.LOCK_EX)
    yield


def _save(target: Target, found: list, whole: bool, saved: dict) -> None:
  """Keep the listing for the window and as the one a bare number refers to. A partial listing (filtered,
  cut short) is merged into what was saved, since it says nothing about the controls it left out."""
  entries = [{"n": e["n"], "path": list(p), "trail": list(t), "role": e["role"], "name": e["name"],
              "value": e.get("value"), "states": e.get("states", []), **{k: True for k in ("cut", "boxed") if e.get(k)}} for p, t, e in found]
  if not whole:
    # Keep what this listing left out, but not an old number at a place a control shown now holds.
    shown, places = {e["n"] for e in entries}, {tuple(e["path"]) for e in entries}
    entries += [e for e in saved.get("elements") or [] if e["n"] not in shown and tuple(e["path"]) not in places]
    entries.sort(key=lambda e: e["path"])  # the order they stand in, which a later report compares with
  data = json.dumps({
    "address": target.window["address"], "pid": target.window["pid"], "frame": target.frame_index,
    "stable_id": target.window.get("stable_id"),
    "top": max([saved.get("top", 0)] + [e["n"] for e in entries]), "whole": whole, "elements": entries,
  })
  for refs in (capture.controls_file(target.window["address"]), capture.controls_file()):
    partial = refs.with_name(f".{refs.name}.{os.getpid()}")
    partial.write_text(data)
    os.replace(partial, refs)  # a press reading the listing never sees half of one


def controls(window: str | None = None, limit: int = 150, find: str | None = None, role: str | None = None,
             scroll: bool = False, *, own: bool = False) -> dict:
  if scroll and (not find or limit < 2):
    raise Usage("--scroll needs --find and a limit of at least 2 to check the match is unique")
  found_window = hypr.find(window)
  if own:
    hypr.may_act(found_window)
  target = Target(found_window)
  if scroll:
    hypr.may_act(target.window)
    matches = _list(target, 2, find, role, offscreen=True)
    if not target.complete or len(matches) > 1:
      raise NotFound("The search did not identify one control to scroll to: narrow --find or add --role")
    if matches:
      path, trail, element = matches[0]
      node, current_trail = target.resolve(path)
      if (node is None or tuple(current_trail) != trail or _label(node) != element["name"]
          or _safe(node.get_role_name) != element["role"]):
        raise NotFound("The matching control changed before it could be scrolled to: find it again")
      Atspi = atspi()
      states = _safe(node.get_state_set)
      if states is None:
        raise ComputerError("The app no longer reports whether the matching control is showing")
      if not states.contains(Atspi.StateType.SHOWING) or not _on_screen(target, element):
        if "Component" not in _interfaces(node) or not _safe(lambda: Atspi.Component.scroll_to(node, Atspi.ScrollType.ANYWHERE), False):
          raise ComputerError("This app does not let accessibility scroll to that control")
        target = Target(hypr.find(target.window["address"]))
  found = _list(target, limit, find, role)
  whole = not find and not role and len(found) < limit and target.complete
  with _listing(target.window["address"]):
    saved = _saved(target)
    found = _renumber(found, saved, whole)
    _save(target, found, whole, saved)
  result = {"window": {k: target.window[k] for k in ("address", "class", "title")}, "controls": [e for _, _, e in found]}
  if find:
    result["find"] = find
  if len(found) >= limit:
    result["truncated"] = f"Stopped at {limit}; pass --limit for more"
  elif not target.complete:
    result["truncated"] = "The window is too large to list whole; these are the controls found first"
  if not found:
    result["hint"] = f'No control matches "{find or role}"' if find or role else _hint(target.window)
  return result


def _from_digits(control: str, window: str):
  """A number with --window: control n of that window's last listing, or a control named so (Omacalc's
  "7"). When both exist and differ, it is ambiguous rather than a guess."""
  ref = _from_ref(int(control), only=hypr.find(window)["address"])
  try:
    named = _from_name(control, window, None)
  except NotFound as error:
    if ref is None or not error.details.get("absent"):
      raise  # only a whole search that found no such name lets the listing decide
    named = None
  if ref and named and _describe(ref[0], ref[1], ref[2]) != _describe(named[0], named[1], named[2]):
    address = ref[0].window["address"]
    named_press = shlex.join([*_window_command("press", address), control, "--role", named[2]])
    listed_press = shlex.join([*_window_command("press"), "NUMBER"])
    raise NotFound(f'"{control}" is both control {control} of the last listing and a control named "{control}": '
                   f'use `{named_press}` for the name, or run `{_controls_command(address)}` '
                   f'then use `{listed_press}` with a number from that list, adding back any --text or --enter.',
                   candidates=[_describe(*ref), _describe(*named)])
  return ref or named


def _holds(target: Target, entry: dict) -> bool:
  """Whether the saved control is still in its place, as it was listed."""
  node, trail = target.resolve(entry["path"])
  return (node is not None and trail == entry.get("trail") and (_safe(node.get_role_name) or "") == entry["role"]
          and _label(node) == entry["name"] and _describe(target, node, entry["role"]).get("value") == entry.get("value"))


def _action_names(node) -> list:
  Atspi = atspi()
  return [(_safe(lambda: Atspi.Action.get_action_name(node, i)) or "").lower()
          for i in range(_safe(lambda: Atspi.Action.get_n_actions(node), 0) or 0)]


def _focus_node(node, interfaces: set | None = None, names: list | None = None) -> bool:
  """Give a control internal keyboard focus inside its window, without activating the window or touching
  the compositor's focus. Qt Quick drops keys sent to a hidden window until a control holds focus there."""
  Atspi = atspi()
  ifaces = _interfaces(node) if interfaces is None else interfaces
  if names is None and "Action" in ifaces:
    names = _action_names(node)
  if names and "set focus" in names and _safe(lambda: Atspi.Action.do_action(node, names.index("set focus")), False):
    return True
  if "Component" in ifaces and _safe(lambda: Atspi.Component.grab_focus(node), False):
    return True
  return False


def focused_secret(window: dict) -> str | None:
  """The name of the password or other secret field holding focus in window, if one does."""
  if not window.get("pid"):
    return None
  try:
    target = Target(window)
  except ComputerError:
    return None
  Atspi = atspi()
  for path, node, role in target.walk():
    states = _safe(node.get_state_set)
    if path and states is not None and states.contains(Atspi.StateType.FOCUSED):
      return (_label(node) or role) if _secret(node, role) else None
  return None


APPROVAL_SCOPES = ("form", "dialog", "alert")
DIALOGS = ("dialog", "alert", "alert dialog", "file chooser")


def _question(target, control) -> str:
  """The question a control answers, if its label only says yes."""
  text, dialog = _context(target, control)
  return text if answers(_label(control), dialog, text) else ""


def _context(target, control) -> tuple:
  """What the dialog around a control says, or a small window's own text, which is a dialog in all but name. Text the
  person or the agent can edit is not the app's question. Also whether it is a real dialog."""
  nodes = list(target.walk())
  anchor = next((path for path, node, _ in nodes if node == control), None)
  if anchor is None:
    return "", False
  scope, dialog = (), False
  for path, _, role in nodes:
    if role in DIALOGS and anchor[:len(path)] == path:
      scope, dialog = path, True
  title = target.window.get("title", "") if not dialog and target.window.get("floating") else ""
  said = [((), title)]
  editable = atspi().StateType.EDITABLE
  for path, node, role in nodes:
    if path[:len(scope)] != scope or _secret(node, role) or not path and not dialog:
      continue
    if path != scope and _is_control(node, role):
      continue
    states = _safe(node.get_state_set)
    if states is not None and states.contains(editable):
      continue
    said.append((path, _label(node)))
    if "Text" in _interfaces(node):
      said.append((path, _text(node, 1000).replace("\ufffc", " ")))
  # Without a dialog, the widest part of the window around the control that says little enough to be a question.
  for depth in range(len(scope), len(anchor)):
    text = "\n".join(dict.fromkeys(line for path, line in said if line and path[:depth] == anchor[:depth]))
    if dialog or len(text) <= 500:
      return text, dialog
  return title, False


def _approval_fields(target, control):
  nodes = list(target.walk())
  anchor = next((path for path, node, _ in nodes if node == control), None)
  if anchor is None or not target.complete:
    raise ComputerError("Could not verify the fields around the approved control")
  scope = ()
  for path, _, role in nodes:
    if role in APPROVAL_SCOPES and anchor[:len(path)] == path:
      scope = path

  Atspi = atspi()
  fields, private = [], []
  for path, node, role in nodes:
    if path[:len(scope)] != scope or any(path[:len(parent)] == parent for parent in private):
      continue
    if _secret(node, role):
      private.append(path)
      continue
    interfaces = _interfaces(node)
    if role == "combo box":
      value = _chosen(node)
    elif role in ("check box", "radio button", "toggle button"):
      states = _safe(node.get_state_set)
      value = None if states is None else states.contains(Atspi.StateType.CHECKED)
    elif "Text" in interfaces and (role == "entry" or "EditableText" in interfaces):
      count = _safe(lambda: Atspi.Text.get_character_count(node))
      value = None if count is None else _safe(lambda: Atspi.Text.get_text(node, 0, count))
    elif "Value" in interfaces:
      value = _safe(lambda: Atspi.Value.get_current_value(node))
    else:
      continue
    if value is None:
      raise ComputerError("Could not read a field around the approved control")
    fields.append((path, role, _label(node), value))
  return scope, fields


def activation_target(window: dict, enter: bool, check_fields: bool = False):
  """The focused control or a consequential button in its form or dialog."""
  if not window.get("pid"):
    return None
  try:
    target = Target(window)
  except ComputerError:
    return None
  Atspi = atspi()
  nodes = target.walk()
  parents = {}
  for path, node, role in nodes:
    parents[path] = role
    state = _safe(node.get_state_set)
    if not path or state is None or not state.contains(Atspi.StateType.FOCUSED):
      continue
    name = _label(node) if not _secret(node, role) else role
    focused = path
    if enter and state.contains(Atspi.StateType.EDITABLE):
      ancestor = next((path[:depth] for depth in range(len(path) - 1, -1, -1)
                       if parents.get(path[:depth]) in APPROVAL_SCOPES), None)
      # With no form around it, as in many a chat window, a Send button right beside the field says what Enter does.
      near = ancestor if ancestor is not None else focused[:-2] if len(focused) > 2 else focused[:-1]
      for action_path, action, action_role in target.walk():
        if action_path[:len(near)] == near and action_role in ("button", "push button"):
          label = _label(action)
          if consequence(label, lambda: _question(target, action)) if ancestor is not None else consequence(label) == SENDS:
            path, node, role, name = action_path, action, action_role, label
            break
    question = _question(target, node) if bare(name) else ""
    return name, focused, path, role, _approval_fields(target, node) if check_fields else None, question
  return None


def confirm_activation(window: dict | None, enter: bool, confirmation: Confirmation, current, shortcut=None):
  target = activation_target(window, enter, confirmation.requested) if window is not None else None
  label = f"Press {shortcut}" if shortcut else target[0] if target else ("Press Enter" if enter else "Press Space")
  action = f'Press Enter near "{label}"' if enter and target and target[1] != target[2] else None
  if not confirmation.check(label, action=action, question=target[-1] if target and bare(label) else None):
    return None

  def recheck():
    latest = current()
    if latest is not None:
      hypr.may_act(latest)
    if (window is None or latest is None or (latest["address"], latest["pid"]) != (window["address"], window["pid"])
        or activation_target(latest, enter, True) != target):
      raise ComputerError("The focused control changed during confirmation")

  recheck()
  return recheck


def focus_for_keys(window: dict, typing: bool = False) -> None:
  """Ensure a hidden Qt window on the agent's workspace has an active-focus control before keys go to it.
  Qt Quick leaves activeFocusItem empty while the window has not been activated, so keys sent via Hyprland
  without activating it are dropped unless a control holds focus internally."""
  pid = window.get("pid")
  if not pid:
    return
  try:
    app = _app_for(pid, 0)
    if app is None and ensure_enabled():
      app = _app_for(pid, 1.5)
  except ComputerError:
    return
  if app is None or (_safe(app.get_toolkit_name, "") or "") != "Qt":
    return
  try:
    target = Target(window)
  except ComputerError:
    return
  Atspi = atspi()
  editable = []
  for path, node, role in target.walk():
    if not path:
      continue
    states = _safe(node.get_state_set)
    if states is None:
      continue
    if states.contains(Atspi.StateType.FOCUSED):
      return
    if (states.contains(Atspi.StateType.FOCUSABLE)
        and states.contains(Atspi.StateType.ENABLED)
        and (states.contains(Atspi.StateType.EDITABLE) or "EditableText" in _interfaces(node))):
      editable.append((node, role))
  if not target.complete:
    return
  if len(editable) == 1:
    node, role = editable[0]
    if _secret(node, role):
      return
    if _focus_node(node):
      deadline = time.monotonic() + 0.3
      while time.monotonic() < deadline:
        if _focused(node):
          return
        time.sleep(0.02)
    if typing:
      raise ComputerError(f"Could not focus the editable field in {window['class']}. "
                          "Press one first, or fill it with press --text")
  elif typing and len(editable) > 1:
    raise ComputerError(
      f"{window['class']} has {len(editable)} editable fields and none is focused on the hidden agent workspace: "
      "press one first, or fill it with press --text"
    )


def _window_command(verb: str, address: str | None = None) -> list:
  command = ["omarchy", "agent", "computer", verb]
  if address is not None:
    command.extend(["--window", address])
  if hypr.FOREGROUND and not hypr.DESKTOP:  # in the agent's desktop, --foreground would leave it for the person's screen
    command.append("--foreground")
  return command


def _controls_command(address: str | None = None, find: str | None = None, role: str | None = None) -> str:
  command = _window_command("controls", address)
  if find is not None:
    command.append(f"--find={find}")
  if role is not None:
    command.append(f"--role={role}")
  return shlex.join(command)


def _from_ref(n: int, only: str | None = None):
  """Control n of the last listing shown. With only (a window address), control n of that window's own
  listing, or None when it has none, read from the same copy of the file the press then follows."""
  try:
    saved = json.loads(capture.controls_file(only).read_text())
    address = saved["address"]
    if not isinstance(address, str):
      raise ValueError("Invalid window address in the saved listing")
    entry = next((e for e in saved["elements"] if e["n"] == n), None)
  except (OSError, ValueError, KeyError, TypeError):
    if only:
      return None
    raise NotFound(f"No controls are numbered yet. Run `{_controls_command()}` first.")
  if only and (address != only or entry is None):
    return None
  if entry is None:
    raise NotFound(f"Control {n} is absent from the last list. Run `{_controls_command(address)}`, "
                   "then use a number from that list.")
  wins = hypr.windows()
  window = next((w for w in wins if w["address"] == address), None)
  if window is None:
    raise NotFound("The window those controls belonged to has closed")
  if saved.get("stable_id") is not None and window.get("stable_id") != saved["stable_id"]:
    raise NotFound(f"The window those controls belonged to was replaced. Run `{_controls_command(address)}` again.")
  target = Target(window)
  node, trail = target.resolve(entry["path"]) if target.frame_index == saved.get("frame") else (None, None)
  states = _safe(node.get_state_set) if node is not None else None
  if (node is None or window["pid"] != saved.get("pid") or trail != entry.get("trail")
      or (_safe(node.get_role_name) or "") != entry["role"] or _label(node) != entry["name"]
      or states is None or not states.contains(atspi().StateType.SHOWING)
      or _twin_value(entry.get("value"), _describe(target, node, entry["role"]).get("value"),
                     _identity(entry["role"], entry["name"], trail), saved["elements"], lambda e: _holds(target, e))):
    raise NotFound(f"Control {n} has changed since it was listed. Run `{_controls_command(address)}` again.")
  return target, node, entry["role"]


def _from_name(name: str, window: str | None, role: str | None):
  target = Target(hypr.find(window))
  wanted = name.casefold()
  matches = {"exact": [], "prefix": [], "partial": []}
  for path, node, node_role in target.walk():
    if not path or not _is_control(node, node_role) or (role and node_role != role):
      continue
    label = _label(node).casefold()
    if not label:
      continue
    kind = "exact" if label == wanted else "prefix" if begins(label, wanted) else "partial" if wanted in label else None
    if kind:
      for tier in matches.values():  # a cell repeating its control's name is that control, as in a listing
        tier[:] = [m for m in tier if not (m[2] == path[: len(m[2])] and m[3] == label)]
      matches[kind].append((node, node_role, path, label))
  # Act only on what the name clearly means: an exact name, or the one control whose name begins with the
  # words given, three letters or more. Anything looser is a guess, so it lists the candidates instead.
  matches = {kind: [m[:2] for m in tier] for kind, tier in matches.items()}
  if target.complete and len(matches["exact"]) == 1:
    return target, *matches["exact"][0]
  if target.complete and not matches["exact"] and len(matches["prefix"]) == 1 and len(wanted) >= 3:
    return target, *matches["prefix"][0]
  found = matches["exact"] or matches["prefix"] + matches["partial"]
  if found and not target.complete:
    raise NotFound(f'{target.window["class"]} is too large to be sure "{name}" is the only match: '
                   f'run `{_controls_command(target.window["address"], name, role)}` and press its number.',
                   candidates=[_describe(target, node, r) for node, r in found[:20]])
  if found:
    raise NotFound(
      f'"{name}" is ambiguous ({len(found)} matches). Run `{_controls_command(target.window["address"], name, role)}`, '
      "choose the intended row, then press its number.",
      candidates=[_describe(target, node, r) for node, r in found[:20]],
    )
  if not target.complete:
    raise NotFound(f'No control named "{name}" in the part of {target.window["class"]} that could be searched; '
                   "it is too large to search whole, so work from a screenshot")
  raise NotFound(f'No control in {target.window["class"]} is named "{name}". '
                 f'Run `{_controls_command(target.window["address"], role=role)}` to find its current label.', absent=True)


def _press_target(control: str, window: str | None, role: str | None, listed: bool = False):
  digits = control.isascii() and control.isdigit()
  if listed:
    if not digits or window is None or role is not None:
      raise Usage("--listed needs a control number and --window")
    address = hypr.find(window)["address"]
    if ref := _from_ref(int(control), only=address):
      return ref
    raise NotFound(f"Control {control} is absent from the last list. Run `{_controls_command(address)}` again.")
  if digits and window is None and role is None:
    return _from_ref(int(control))
  if digits and role is None:
    return _from_digits(control, window)
  return _from_name(control, window, role)


def press(control: str, window: str | None = None, role: str | None = None, text: str | None = None,
          enter: bool = False, confirmation: Confirmation | None = None, listed: bool = False, ready=None) -> dict:
  target, node, node_role = _press_target(control, window, role, listed)
  hypr.may_act(target.window)
  Atspi = atspi()
  before = _describe(target, node, node_role)
  interfaces = _interfaces(node)
  if "disabled" in before.get("states", []):
    raise ComputerError(f'"{before["name"]}" is disabled')
  if ready is not None:
    ready()

  confirmation = confirmation or Confirmation()
  choosing = node_role == "combo box" and "EditableText" not in interfaces and "editable" not in before.get("states", [])
  check_approval = text is None or confirmation.requested and not enter and not choosing
  fields = _approval_fields(target, node) if check_approval and confirmation.requested else None
  asked = check_approval and (bare(before["name"]) or confirmation.requested)
  context = _context(target, node) if asked else ("", False)
  question = context[0] if answers(before["name"], context[1], context[0]) else ""
  if check_approval and confirmation.check(before["name"], question=question):
    current, fresh, fresh_role = _press_target(control, window, role, listed)
    hypr.may_act(current.window)
    if (fresh != node or fresh_role != node_role or current.window["address"] != target.window["address"]
        or current.window.get("stable_id") != target.window.get("stable_id")
        or _label(fresh) != before["name"] or _approval_fields(current, fresh) != fields
        or asked and _context(current, fresh) != context):
      raise ComputerError("The target changed during confirmation. List the controls again")
    target, node = current, _fresh(fresh)
    before = _describe(target, node, node_role)
    if "disabled" in before.get("states", []):
      raise ComputerError(f'"{before["name"]}" is disabled')
    interfaces = _interfaces(node)
    if ready is not None:
      ready()

  def mark(action):
    if target.window["visible"] and "center" in before:
      activity.show(action, before["x"], before["y"], before["width"], before["height"])

  if text is not None:
    if _secret(node, node_role):
      raise ComputerError("Refusing to fill a password or other secret: ask the person to type it themselves")
    if "EditableText" not in interfaces and "editable" not in before.get("states", []):
      if node_role == "combo box":
        if enter:
          raise Usage("--enter submits a text field. Choose a combo box option with --text alone")
        mark("Choosing")
        return _choose(target, node, before, text, confirmation, ready)
      raise Usage(f'"{before["name"]}" is a {node_role} that takes no typing: --text fills editable fields only')
    mark("Filling")
    via = "accessibility"
    _acting(0.3)
    if not ("EditableText" in interfaces and _safe(lambda: Atspi.EditableText.set_text_contents(node, text), False)):
      via = "keyboard"
      _fill_with_keys(target, node, before, text, ready)
    filled = _describe(target, _fresh(node), node_role)
    if "Text" not in _interfaces(node):
      return {"filled": filled, "via": via, "_acted_on": target.window,
              "note": "The field publishes no text to check the fill by; confirm it with a screenshot"
                      + (", then press Enter yourself." if enter else ".")}
    reads = _value(node)
    if reads.rstrip() != text.rstrip():  # fields may trim trailing spaces or keep a final newline
      shown = reads if len(reads) <= 200 else reads[:200] + "…"
      if _in_sheet(node, node_role) and reads and (text.startswith("=") or reads != before.get("value") and (
          re.search(r"\d", text) or reads.casefold() == text.casefold())):
        # A sheet shows a formula's result, or a number or date in its own way.
        still = "still shows" if reads == before.get("value") else "shows"
        return {"filled": filled, "via": via, "_acted_on": target.window, "note": f'"{before["name"]}" {still} "{shown}" for what was entered'}
      raise ComputerError(f'"{before["name"]}" reads "{shown}" after filling it, not the text given', filled=filled, via=via)
    if enter and target.window.get("workspace") == hypr.AGENT_WORKSPACE:
      # Return is addressed to the agent's window, shown or not, so it lands in the field only if the field
      # holds focus there, read afresh: the person may have clicked elsewhere in it since the fill.
      if not target.window.get("visible") and "focused" not in filled.get("states", []):
        if ready is not None:
          ready()
        _focus_node(node, interfaces)
      recheck_approval = confirm_activation(target.window, True, confirmation, lambda: hypr.find(target.window["address"]))

      def still_focused():
        if ready is not None:
          ready()
        if not _focused(node):
          raise _FocusMoved()
        if recheck_approval is not None:
          recheck_approval()
        _acting()
      try:
        keyboard.send_to(target.window, ["Return"], ready=still_focused)
      except _FocusMoved:
        return {"filled": filled, "via": via, "_acted_on": target.window,
                "note": "Enter was not sent: the field does not hold focus in its window. Press the field, then "
                        "send key Return with its --window"}
      except ComputerError as e:  # refused before it went out, as for an XWayland window while one has focus
        if recheck_approval is not None or ready is not None:
          e.details.update(filled=filled, via=via)
          raise
        return {"filled": filled, "via": via, "_acted_on": target.window, "note": f"Enter was not sent: {e}"}
      return {"filled": filled, "via": via, "entered": True, "_acted_on": target.window}
    if enter:
      # Return goes to whatever has keyboard focus, so the field must hold it first.
      if ready is not None:
        ready()
      hypr.focus(target.window)
      if "focused" not in filled.get("states", []):
        _safe(lambda: Atspi.Component.grab_focus(node))
      _await_focus(node, before["name"])
      recheck_approval = confirm_activation(target.window, True, confirmation, lambda: hypr.find(target.window["address"]))

      def still_focused():
        _await_focus(node, before["name"])
        if recheck_approval is not None:
          recheck_approval()
        if ready is not None:
          ready()
        _acting()
      keyboard.send(["Return"], None, target.window, ready=still_focused)
      return {"filled": filled, "via": via, "entered": True, "_acted_on": target.window}
    return {"filled": filled, "via": via, "_acted_on": target.window}

  if node_role in POSITIONAL:
    raise Usage(f'"{before["name"]}" is a {node_role}: pressing it would set it to wherever its center is; '
                "focus it and use key Left, Right, Up or Down")
  names = _action_names(node) if "Action" in interfaces else []
  # An item's "activate" is a double-click, not a selection (GTK's row-activated): select it, or click it
  # as a person would.
  item = node_role in SELECTABLE and not {"click", "press"} & set(names)
  usable = [a for a in PREFERRED_ACTIONS if a in names and not (item and a in ("activate", "open"))]
  if usable and not (item and "select" not in usable and _on_screen(target, before)):
    index = names.index(usable[0])
    mark("Pressing")
    if ready is not None:
      ready()
    _acting()
    if _safe(lambda: Atspi.Action.do_action(node, index), False):
      _settle(target)
      return {"pressed": _after(target, node, node_role, before), "via": f"action:{names[index]}",
              "_acted_on": target.window}

  editable = "EditableText" in interfaces or "editable" in before.get("states", [])
  if editable:
    mark("Focusing")
  if editable and _focus_node(node, interfaces, names):
    time.sleep(0.02)
    return {"pressed": _after(target, node, node_role, before), "via": "focus",
            "_acted_on": target.window}

  if node_role == "page tab" and _select_tab(node, lambda: mark("Pressing"), ready):
    _settle(target)
    return {"pressed": _after(target, node, node_role, before), "via": "selection", "_acted_on": target.window}

  _acting()
  _pointer_click(target, before, "is selected by a click" if item else "has no press action", ready)
  _settle(target)
  return {"pressed": _after(target, node, node_role, before), "via": "pointer",
          "_acted_on": target.window}


def _select_tab(node, mark, ready=None) -> bool:
  """Turn to a tab through its tab list, which does what a click on it does without needing the pointer to land."""
  at = atspi()
  tabs = _safe(node.get_parent)
  index = _safe(node.get_index_in_parent, -1)
  if tabs is None or index is None or index < 0 or "Selection" not in _interfaces(tabs):
    return False
  mark()
  if ready is not None:
    ready()
  _acting()
  if not _safe(lambda: at.Selection.select_child(tabs, index), False):
    return False
  states = _safe(_fresh(node).get_state_set)
  return states is not None and states.contains(at.StateType.SELECTED)


def _focused(node) -> bool:
  state = _safe(_fresh(node).get_state_set)
  return state is not None and state.contains(atspi().StateType.FOCUSED)


def _value(node) -> str:
  Atspi = atspi()
  count = _safe(lambda: Atspi.Text.get_character_count(node), 0) or 0
  return _lined(_safe(lambda: Atspi.Text.get_text(node, 0, count), "") or "")


def _fill_with_keys(target: Target, node, element: dict, text: str, guard=None) -> None:
  if any(char in keyboard.CONTROL_CHARS for char in text):
    raise Usage("This field needs accessibility editing for line breaks or tabs")
  name, role = element["name"], element["role"]
  check = lambda: _focused(node)
  with Changes(atspi(), node, "object:state-changed:focused") as focus:
    # A Chromium field often has Text and Component but no EditableText. Its accessible can focus it
    # without guessing where Chromium drew the input or asking the pointer to move.
    focused = False
    if target.window["visible"] and target.window["workspace"] != hypr.AGENT_WORKSPACE:
      if guard is not None:
        guard()
      hypr.focus(target.window)
      focused = check() or (_focus_node(node) and focus.until(check, 1.0))
    if not focused:
      fresh = _describe(target, _fresh(node), _safe(node.get_role_name) or "")
      if (fresh["name"] != name or fresh["role"] != role or "disabled" in fresh.get("states", [])
          or fresh.get("center") != element.get("center")):
        raise ComputerError(f'"{name}" changed before it could be focused. List the controls again')
      _pointer_click(target, fresh, "takes no text directly", guard)
      if not focus.until(check, 1.0):
        raise ComputerError(f'Clicked "{name}" but it did not take keyboard focus, so nothing was typed')

  def ready():
    if guard is not None:
      guard()
    Atspi = atspi()
    state = _safe(_fresh(node).get_state_set)
    if (state is None or not all(state.contains(flag) for flag in
                                 (Atspi.StateType.FOCUSED, Atspi.StateType.EDITABLE, Atspi.StateType.ENABLED))
        or _safe(node.get_role_name) != role or _label(node) != name or _secret(node, role)
        or hypr.active_address() != target.window["address"]):
      raise ComputerError(f'"{name}" no longer accepts typing, so typing stopped')

  if _in_sheet(node, role):
    # ctrl+a is the whole sheet here. Typing replaces the cell, Delete drops an ending the app suggested, and only
    # Return puts it in. Both go to the cell's own editor, which has focus while it is typed in and holds the text.
    def still_here():
      if guard is not None:
        guard()
      if not _editing(target, text) or hypr.active_address() != target.window["address"]:
        raise ComputerError(f'"{name}" is no longer being typed in, so its text was not entered. Look at the window before going on')
    with Changes(atspi(), node, "object:text-changed") as edits:
      if text:
        keyboard.send([], text, target.window, ready=ready)
        time.sleep(0.05)
        keyboard.send(["Delete", "Return"], None, target.window, ready=still_here)
      else:
        keyboard.send(["Delete"], None, target.window, ready=ready)
      edits.until(lambda: _value(node).rstrip() == text.rstrip(), 0.4)
    return

  combos = ["ctrl+a"] if text else ["ctrl+a", "BackSpace"]
  with Changes(atspi(), node, "object:text-changed") as edits:
    keyboard.send(combos, text or None, target.window, ready=ready, recheck=32)
    if "Text" in _interfaces(node):
      edits.until(lambda: _value(node).rstrip() == text.rstrip(), 0.3)


def _in_sheet(node, role: str) -> bool:
  if role != "table cell":
    return False
  table = _safe(node.get_parent)
  return table is not None and _is_sheet(table, _safe(table.get_role_name) or "")


def _editing(target: Target, text: str) -> bool:
  """Whether what has focus in the window is an editor that holds this text, and maybe an ending the app suggests."""
  start = " ".join(text.split()).casefold()
  for _ in range(5):
    for _, node, role in target.walk():
      if role not in ("table", "table cell") and _focused(node) and " ".join(_value(node).split()).casefold().startswith(start):
        return True
    time.sleep(0.03)
  return False


def _after(target: Target, node, role: str, before: dict) -> dict:
  """The control as it is now, or as it was if acting on it removed it."""
  now = _safe(lambda: _describe(target, _fresh(node), role))
  return now if now and (now["name"] or not before["name"]) else {**before, "states": ["gone"]}


class _FocusMoved(Exception):
  """The field lost focus before Return went out."""


def _fresh(node):
  """The node with its cached properties dropped, for reading it again after acting on it."""
  _safe(lambda: node.clear_cache())
  return node


def changes(acted_on: dict | None, focused_before: dict | None = None, before: set | None = None) -> dict:
  """What the acted-on window shows once an action has settled, against its saved listing: the controls
  that are new or changed, the ones gone, and how many are as they were. When the action moved focus to
  another window, such as a dialog, that window is listed whole instead, and only then: a window that
  closed while focus stayed put is reported closed, never swapped for whatever else is focused."""
  acted_pid = acted_on.get("pid") if acted_on else None
  if _settling is not None:
    _settled(acted_pid)
  else:
    time.sleep(0.15)
  wins = hypr.windows()
  now = next((w for w in wins if w["focused"]), None)
  same = next((w for w in wins if acted_on and w["address"] == acted_on["address"]), None)
  # Moved: focus is now on a window that is neither the one acted on nor the one focused before (if any).
  moved = now is not None and (same is None or now["address"] != same["address"]) and (
    focused_before is None or now["address"] != focused_before["address"]) and (ONLY is None or now.get("pid") == ONLY)
  if acted_on and acted_on.get("workspace") == hypr.AGENT_WORKSPACE:
    # The person keeps working meanwhile, so where their focus went says nothing about the action: follow
    # only a window that opened on the agent's workspace, such as a dialog.
    opened = [w for w in wins if w["workspace"] == hypr.AGENT_WORKSPACE and before is not None
              and w["address"] not in before and w.get("pid") == acted_on.get("pid") and w.get("floating")]  # a dialog of the app's
    now, moved = (opened[0], True) if opened else (None, False)
  window = now if moved else same
  if window is None and acted_on:
    return {"window": {k: acted_on.get(k) for k in ("address", "class", "title")}, "closed": True}
  if window is None:
    raise NotFound("No window to report on")
  target = Target(window)
  saved = _saved(target)
  previous = saved.get("elements") or []
  limit = min(6000, max(150, len(previous) + 50))
  deadline, last = time.monotonic() + 1.5, None
  while True:
    _safe(lambda: target.app.clear_cache())  # what the walk before the action, or the last pass, cached
    target.complete = True
    listed_from = time.monotonic()
    found = _list(target, limit, boxes=False)  # a report has no places in it, and each is a question to the app
    if _settling is not None and _settling.last(window["pid"]) < listed_from:
      break  # it had settled, and reported no change while it was read
    shape = [(p, e["role"], e["name"], e.get("value"), tuple(e.get("states", []))) for p, _, e in found]
    if shape == last or time.monotonic() >= deadline:
      break
    last = shape
    time.sleep(0.1)
  whole = len(found) < limit and target.complete
  with _listing(target.window["address"]):
    saved = _saved(target)
    previous = saved.get("elements") or []
    found = _renumber(found, saved, whole)
    _save(target, found, whole, saved)
  result = {"window": {k: window[k] for k in ("address", "class", "title")}}
  if says := _now_says(window["pid"], target.frame):
    result["says"] = says
  if moved:
    result["moved"] = True
  if moved or not previous:
    result["controls"] = [e for _, _, e in found]
    if not whole:
      result["note"] = "The window is too large to list whole: these are the controls found first"
    return result
  before = {e["n"]: e for e in previous}
  fresh, unchanged = [], 0
  for path, trail, element in found:
    entry = before.pop(element["n"], None)
    if entry is not None and entry.get("value") == element.get("value") and entry.get("states", []) == element.get("states", []):
      unchanged += 1
    else:
      fresh.append(element)
  # Controls not seen are gone only if the whole window was seen.
  gone = [{"role": e["role"], "name": e["name"]} for e in before.values()] if whole else []
  result.update({"new": fresh, "gone": gone, "same": unchanged})
  # A list put in another order has the same controls in it, which would otherwise read as nothing having changed.
  now_at = [e["n"] for _, _, e in found]
  kept = set(now_at)
  was_at = [e["n"] for e in previous if e["n"] in kept]
  known = set(was_at)
  if [n for n in now_at if n in known] != was_at:
    result["reordered"] = True
  if not whole:
    result["note"] = "The window is too large to compare whole: only controls seen are reported"
  return result


def _await_focus(node, name: str) -> None:
  """Wait for the clicked field to take keyboard focus, so select-all and typing cannot land elsewhere."""
  deadline = time.monotonic() + 1.0
  while True:
    if _focused(node):
      return
    if time.monotonic() >= deadline:
      raise ComputerError(f'Clicked "{name}" but it did not take keyboard focus, so nothing was typed')
    time.sleep(0.05)


def _on_screen(target: Target, element: dict) -> bool:
  """Whether the element's center is inside its window, on a workspace that is showing."""
  w, center = target.window, element.get("center")
  return bool(center) and w["visible"] and (
    w["x"] <= center["x"] < w["x"] + w["width"] and w["y"] <= center["y"] < w["y"] + w["height"])


def _pointer_click(target: Target, element: dict, why: str, ready=None) -> None:
  """Click the element's center as a person would, only once its window has focus and nothing covers it."""
  if target.window.get("workspace") == hypr.AGENT_WORKSPACE:
    # The person may be looking at it, or put it away mid-click: nothing on the agent's workspace is clicked.
    raise ComputerError(f'"{element["name"]}" {why}, and it is on the agent\'s workspace, where nothing is clicked')
  if not _on_screen(target, element):
    raise ComputerError(f'"{element["name"]}" {why}, and it is not on screen to click')
  x, y = element["center"]["x"], element["center"]["y"]

  def uncovered(window):
    above = hypr.covering(window, x, y, raised=True)
    if above:
      raise ComputerError(f'"{element["name"]}" {why}, and {above["class"] or above["address"]} covers it',
                          covering={k: above[k] for k in ("address", "class", "title")})

  window = target.window
  identity = ("pid", "stable_id", "workspace", "x", "y", "width", "height")

  def check_window():
    current = next((w for w in hypr.windows() if w["address"] == window["address"]), None)
    if (current is None or not current["visible"] or not current["focused"]
        or any(current.get(k) != window.get(k) for k in identity)):
      raise ComputerError(f'{window["class"]} moved, left the screen or lost focus: nothing was clicked')
    uncovered(current)
    if ready is not None:
      ready()
    return current

  uncovered(window)
  hypr.focus(window)
  target.window = check_window()
  pointer.click(x, y, guard=check_window)


def read(window: str | None = None, limit: int = 20000, *, own: bool = False) -> dict:
  found_window = hypr.find(window)
  if own:
    hypr.may_act(found_window)
  target = Target(found_window)
  Atspi = atspi()
  lines, total, hidden, row = [], 0, [], None
  for path, node, role in target.walk():
    if any(path[: len(h)] == h for h in hidden):
      continue
    if _secret(node, role):
      hidden.append(path)  # nor anything inside it
      continue
    count = 0
    if "Text" in _interfaces(node):
      count = _safe(lambda: Atspi.Text.get_character_count(node), 0) or 0
    if count:
      text = (_safe(lambda: Atspi.Text.get_text(node, 0, min(count, limit - total)), "") or "").strip()
    elif role in LABEL_ROLES or role == "list item" and not _safe(node.get_child_count, 0):
      # Qt Quick and some GTK labels carry their text only as the accessible name.
      text = (_safe(node.get_name) or "").strip()[: limit - total]
    else:
      continue
    # A container's text repeats its children's, which appear as U+FFFC placeholders; keep the leaves.
    text = _lined(text).replace("￼", "").strip()
    if not text or (lines and text == lines[-1]):
      continue
    before, row = row, (path[:-1], path[-1] // target.sheets[path[:-1]]) if path and path[:-1] in target.sheets else None
    if row is not None:
      text = f"{_label(node)}: {text}"  # a sheet's rows a line each, or nothing says which cells go together
    if row is not None and row == before:
      lines[-1] += " | " + text
    else:
      lines.append(text)
    total += len(text) + 1
    if total >= limit:
      break
  result = {"window": {k: target.window[k] for k in ("address", "class", "title")}, "text": "\n".join(lines)}
  if total >= limit:
    result["truncated"] = f"Stopped at {limit} characters; pass --limit for more"
  elif not target.complete:
    result["truncated"] = "The window is too large to read whole; this is the text found first"
  if not lines:
    result["hint"] = "This window publishes no text to read; work from a screenshot."
  return result
