"""A window's controls and text, read from the accessibility tree (AT-SPI) rather than from pixels."""

import json
import os
import re
import time

from . import capture, hypr, keyboard, pointer
from .errors import ComputerError, NotFound, Usage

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
# Pressing these at their center sets them to whatever value sits there.
POSITIONAL = {"slider", "scroll bar", "spin button", "dial"}
# Rows and tabs a control sits in, named in its reference so a list that shifted cannot redirect a press.
ROW_ROLES = {"list item", "table row", "tree item", "table cell", "page tab", "dialog", "alert"}
SECRET = re.compile(r"pass(word|wd|phrase|code|key)|\bpin\b|secret|\botp\b|one.time|verification code|auth\w* code|"
                    r"card number|security code|\bcvc\b|\bcvv\b", re.I)
CHROMIUMS = ("chromium", "chrome", "brave", "electron", "code", "slack", "discord", "obsidian", "signal")

_atspi = None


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


def ensure_enabled() -> bool:
  """Turn on the session's accessibility switch, as a screen reader does; True if it was off.
  Qt apps and Firefox publish their controls only while it is on, and notice when it changes."""
  from gi.repository import Gio, GLib

  bus = Gio.bus_get_sync(Gio.BusType.SESSION)
  args = ("org.a11y.Bus", "/org/a11y/bus", "org.freedesktop.DBus.Properties")
  try:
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
    siblings = sum(1 for c in hypr.clients() if c.get("pid") == window["pid"])
    self.frame_index, self.frame = _frame_for(app, window, siblings)
    if self.frame is None:
      raise NotFound(f"{window['class']} has no window on the accessibility bus. {_hint(window)}")
    Atspi = atspi()
    origin = _safe(lambda: self.frame.get_extents(Atspi.CoordType.WINDOW))
    self.origin = (origin.x, origin.y) if origin is not None else (0, 0)
    self.complete = True  # false once a walk stops at its node, time or child budget

  def box(self, node):
    Atspi = atspi()
    ext = _safe(lambda: node.get_extents(Atspi.CoordType.WINDOW))
    if ext is None or ext.width <= 0 or ext.height <= 0:
      return None
    x = self.window["x"] + ext.x - self.origin[0]
    y = self.window["y"] + ext.y - self.origin[1]
    return {"x": x, "y": y, "width": ext.width, "height": ext.height,
            "center": {"x": x + ext.width // 2, "y": y + ext.height // 2}}

  def walk(self, trails: bool = False):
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
      if path and (states is None or not states.contains(Atspi.StateType.SHOWING)):
        continue
      role = _safe(node.get_role_name) or ""
      yield (path, node, role, trail) if trails else (path, node, role)
      if trails and path and role in ROW_ROLES:
        trail = trail + (f"{role}:{_row_label(node)}",)
      count = _safe(node.get_child_count, 0) or 0
      if count > 500:
        self.complete, count = False, 500
      children = []
      for i in range(count):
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


def _label(node) -> str:
  return (_safe(node.get_name) or "").strip() or (_safe(node.get_description) or "").strip()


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
  return (_safe(lambda: Atspi.Text.get_text(node, 0, min(count, limit)), "") or "").strip()


def _describe(target: Target, node, role: str, n: int | None = None):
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
  elif "Value" in interfaces:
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
  box = target.box(node)
  if box:
    element.update(box)
  return element


def _is_control(node, role: str) -> bool:
  Atspi = atspi()
  if role in INTERACTIVE:
    return True
  states = _safe(node.get_state_set)
  if states is not None and states.contains(Atspi.StateType.EDITABLE) and "Text" in _interfaces(node):
    return True
  if role in NOT_CONTROLS:
    return False
  if "Action" in _interfaces(node) and (_safe(node.get_name) or "").strip():
    return (_safe(lambda: Atspi.Action.get_n_actions(node), 0) or 0) > 0
  return False


def _refs_file():
  return capture.runtime_dir() / "controls.json"


def _list(target: Target, limit: int):
  found = []
  for path, node, role, trail in target.walk(trails=True):
    if not path or not _is_control(node, role):
      continue
    element = _describe(target, node, role, len(found) + 1)
    if not element["name"] and "value" not in element:
      continue
    found.append((path, trail, element))
    if len(found) >= limit:
      break
  return found


def controls(window: str | None = None, limit: int = 150) -> dict:
  target = Target(hypr.find(window))
  found = _list(target, limit)
  refs = _refs_file()
  partial = refs.with_name(f".controls.{os.getpid()}.json")
  partial.write_text(json.dumps({
    "address": target.window["address"], "pid": target.window["pid"], "frame": target.frame_index,
    "elements": [{"n": e["n"], "path": list(p), "trail": list(t), "role": e["role"], "name": e["name"]}
                 for p, t, e in found],
  }))
  os.replace(partial, refs)  # a press reading the listing never sees half of one
  result = {"window": {k: target.window[k] for k in ("address", "class", "title")}, "controls": [e for _, _, e in found]}
  if len(found) >= limit:
    result["truncated"] = f"Stopped at {limit}; pass --limit for more"
  if not found:
    result["hint"] = _hint(target.window)
  return result


def _from_ref(n: int):
  try:
    saved = json.loads(_refs_file().read_text())
    entry = next((e for e in saved["elements"] if e["n"] == n), None)
  except (OSError, ValueError, KeyError, TypeError):
    raise NotFound("No controls are numbered yet: run `omarchy computer controls` first")
  if entry is None:
    raise NotFound(f"The last `controls` listing has no control {n}")
  wins = hypr.windows()
  window = next((w for w in wins if w["address"] == saved["address"]), None)
  if window is None:
    raise NotFound("The window those controls belonged to has closed")
  target = Target(window)
  node, trail = target.resolve(entry["path"]) if target.frame_index == saved.get("frame") else (None, None)
  states = _safe(node.get_state_set) if node is not None else None
  if (node is None or window["pid"] != saved.get("pid") or trail != entry.get("trail")
      or (_safe(node.get_role_name) or "") != entry["role"] or _label(node) != entry["name"]
      or states is None or not states.contains(atspi().StateType.SHOWING)):
    raise NotFound(f"Control {n} has changed since it was listed: run `omarchy computer controls` again")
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
    kind = "exact" if label == wanted else "prefix" if label.startswith(wanted) else "partial" if wanted in label else None
    if kind:
      matches[kind].append((node, node_role))
  # Act only on what the name clearly means: an exact name, or the one control a name of three or
  # more letters begins. Anything looser is a guess, so it lists the candidates instead.
  if target.complete and len(matches["exact"]) == 1:
    return target, *matches["exact"][0]
  if target.complete and not matches["exact"] and len(matches["prefix"]) == 1 and len(wanted) >= 3:
    return target, *matches["prefix"][0]
  found = matches["exact"] or matches["prefix"] + matches["partial"]
  if found and not target.complete:
    raise NotFound(f'{target.window["class"]} is too large to be sure "{name}" is the only match: '
                   "press it by number from `omarchy computer controls` instead",
                   candidates=[_describe(target, node, r) for node, r in found[:20]])
  if found:
    raise NotFound(
      f'"{name}" could mean {len(found)} controls; press one by number from `omarchy computer controls`, or by its whole name',
      candidates=[_describe(target, node, r) for node, r in found[:20]],
    )
  if not target.complete:
    raise NotFound(f'No control named "{name}" in the part of {target.window["class"]} that could be searched; '
                   "it is too large to search whole, so work from a screenshot")
  raise NotFound(f'No control in {target.window["class"]} is named "{name}"')


def press(control: str, window: str | None = None, role: str | None = None, text: str | None = None) -> dict:
  if control.isascii() and control.isdigit() and window is None and role is None:
    target, node, node_role = _from_ref(int(control))
  else:
    target, node, node_role = _from_name(control, window, role)
  Atspi = atspi()
  before = _describe(target, node, node_role)
  interfaces = _interfaces(node)
  if "disabled" in before.get("states", []):
    raise ComputerError(f'"{before["name"]}" is disabled')

  if text is not None:
    if _secret(node, node_role):
      raise ComputerError("Refusing to fill a password or other secret: ask the person to type it themselves")
    if "EditableText" not in interfaces and "editable" not in before.get("states", []):
      raise Usage(f'"{before["name"]}" is a {node_role} that takes no typing: --text fills editable fields only')
    via = "accessibility"
    if not ("EditableText" in interfaces and _safe(lambda: Atspi.EditableText.set_text_contents(node, text), False)):
      via = "keyboard"
      _pointer_click(target, before, "takes no text directly")
      if text:
        keyboard.send(["ctrl+a"], text, target.window)
      else:
        keyboard.send(["ctrl+a", "BackSpace"], None, target.window)
      time.sleep(0.15)  # let the app take the keys before reading the field back
    filled = _describe(target, node, node_role)
    if "Text" not in _interfaces(node):
      return {"filled": filled, "via": via, "note": "The field publishes no text to check the fill by; confirm it with a screenshot."}
    count = _safe(lambda: Atspi.Text.get_character_count(node), 0) or 0
    reads = _safe(lambda: Atspi.Text.get_text(node, 0, count), "") or ""
    if reads.rstrip() != text.rstrip():  # fields may trim trailing spaces or keep a final newline
      shown = reads if len(reads) <= 200 else reads[:200] + "…"
      raise ComputerError(f'"{before["name"]}" reads "{shown}" after filling it, not the text given', filled=filled, via=via)
    return {"filled": filled, "via": via}

  if node_role in POSITIONAL:
    raise Usage(f'"{before["name"]}" is a {node_role}: pressing it would set it to wherever its center is; '
                "focus it and use key Left, Right, Up or Down")
  names = []
  if "Action" in interfaces:
    names = [(_safe(lambda: Atspi.Action.get_action_name(node, i)) or "").lower()
             for i in range(_safe(lambda: Atspi.Action.get_n_actions(node), 0) or 0)]
  # An item's "activate" is a double-click, not a selection (GTK's row-activated): select it, or click it
  # as a person would.
  item = node_role in SELECTABLE and not {"click", "press"} & set(names)
  usable = [a for a in PREFERRED_ACTIONS if a in names and not (item and a in ("activate", "open"))]
  if usable and not (item and "select" not in usable and _on_screen(target, before)):
    index = names.index(usable[0])
    if _safe(lambda: Atspi.Action.do_action(node, index), False):
      time.sleep(0.05)
      return {"pressed": _safe(lambda: _describe(target, node, node_role), before), "via": f"action:{names[index]}"}

  _pointer_click(target, before, "is selected by a click" if item else "has no press action")
  time.sleep(0.05)
  return {"pressed": _safe(lambda: _describe(target, node, node_role), before), "via": "pointer"}


def _on_screen(target: Target, element: dict) -> bool:
  """Whether the element's center is inside its window, on a workspace that is showing."""
  w, center = target.window, element.get("center")
  return bool(center) and w["visible"] and (
    w["x"] <= center["x"] < w["x"] + w["width"] and w["y"] <= center["y"] < w["y"] + w["height"])


def _pointer_click(target: Target, element: dict, why: str) -> None:
  """Click the element's center as a person would, only once its window has focus and nothing covers it."""
  if not _on_screen(target, element):
    raise ComputerError(f'"{element["name"]}" {why}, and it is not on screen to click')
  hypr.focus(target.window)
  target.window = {**target.window, "focused": True}  # focusing raised it, if it floats
  x, y = element["center"]["x"], element["center"]["y"]
  above = hypr.covering(target.window, x, y)
  if above:
    raise ComputerError(f'"{element["name"]}" {why}, and {above["class"] or above["address"]} covers it',
                        covering={k: above[k] for k in ("address", "class", "title")})
  pointer.click(x, y)


def read(window: str | None = None, limit: int = 20000) -> dict:
  target = Target(hypr.find(window))
  Atspi = atspi()
  lines, total = [], 0
  for path, node, role in target.walk():
    if _secret(node, role):
      continue
    count = 0
    if "Text" in _interfaces(node):
      count = _safe(lambda: Atspi.Text.get_character_count(node), 0) or 0
    if count:
      text = (_safe(lambda: Atspi.Text.get_text(node, 0, min(count, limit - total)), "") or "").strip()
    elif role in LABEL_ROLES:
      # Qt Quick and some GTK labels carry their text only as the accessible name.
      text = (_safe(node.get_name) or "").strip()[: limit - total]
    else:
      continue
    # A container's text repeats its children's, which appear as U+FFFC placeholders; keep the leaves.
    text = text.replace("￼", "").strip()
    if not text or (lines and text == lines[-1]):
      continue
    lines.append(text)
    total += len(text) + 1
    if total >= limit:
      break
  result = {"window": {k: target.window[k] for k in ("address", "class", "title")}, "text": "\n".join(lines)}
  if total >= limit:
    result["truncated"] = f"Stopped at {limit} characters; pass --limit for more"
  if not lines:
    result["hint"] = "This window publishes no text to read; work from a screenshot."
  return result
