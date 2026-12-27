"""Point at a control on the person's screen with a short note, which stays until cleared.

The shell draws the note and runs `follow` for as long as it is up, which says where the control is now. A note goes
when its window or the shell does, and is not drawn while its control is scrolled away, covered or on another
workspace, so it never points at something else."""

import json
import os
import select
import socket
import subprocess
import time

from . import a11y, hypr, watch
from .errors import ComputerError, Usage

LONGEST = 200
GONE = 30  # seconds after which a control that was removed is not waited for any more
EVERY = 0.15  # an app tells of a control that moved by scrolling in no event, so it is asked


def _tell(*words: str) -> str:
  try:
    done = subprocess.run(["omarchy-shell", "agent-note", *words], capture_output=True, text=True, timeout=5)
  except (OSError, subprocess.SubprocessError):
    raise ComputerError("The Omarchy shell did not answer, so no note was changed") from None
  if done.returncode:
    raise ComputerError(f"The Omarchy shell could not do that: {done.stderr.strip()[:200]}")
  return done.stdout.strip()


def clear() -> dict:
  return {"cleared": _tell("clear") == "cleared"}


def point(control: str, text: str, window: str | None = None, role: str | None = None, listed: bool = False) -> dict:
  text = " ".join(text.split())
  if not text:
    raise Usage("Give a few words to show beside the control")
  if len(text) > LONGEST:
    raise Usage(f"A note is at most {LONGEST} characters, and this one has {len(text)}")
  target, node, node_role = a11y._press_target(control, window, role, listed)
  element = a11y._describe(target, node, node_role)
  found = Followed(target, node, node_role)
  if "center" not in element:
    raise ComputerError(f'"{element["name"]}" does not say where it is, so nothing can point at it')
  shown = found.place() is not None
  if _tell("show", json.dumps({"note": text, "follow": found.reference()})) != "ok":
    raise ComputerError("The Omarchy shell refused the note")
  result = {"pointed": element, "note_text": text, "shown": shown}
  if not shown:
    result["note"] = "It is scrolled away, covered or on another workspace now: the note shows once the control does"
  return result


class Followed:
  """A control, and where it can be seen."""

  def __init__(self, target, node, role: str):
    self.target, self.node, self.role = target, node, role
    self.name, self.rows = a11y._label(node), self._rows()
    self.path, self.hidden = self._path(), False

  @classmethod
  def of(cls, reference: dict):
    """The control a reference was made for, or None when something else is in its place."""
    window = hypr.find(reference["window"])
    if window.get("stable_id") != reference["stable_id"]:
      return None
    target = a11y.Target(window)
    node, _ = target.resolve(reference["path"])
    if node is None:
      return None
    found = cls(target, node, a11y._safe(node.get_role_name) or "")
    return found if found.reference() == reference else None

  def reference(self) -> dict:
    return {"window": self.target.window["address"], "stable_id": self.target.window.get("stable_id"),
            "path": self.path, "role": self.role, "name": self.name, "rows": self.rows}

  def _above(self):
    node = a11y._safe(self.node.get_parent)
    for _ in range(100):
      if node is None or node == self.target.frame:
        return
      yield node
      node = a11y._safe(node.get_parent)

  def _rows(self) -> list:
    """What tells it from others of its name, read afresh: a list reuses its rows for other items as it scrolls."""
    return [a11y._row_label(a11y._fresh(node)) for node in self._above()
            if (a11y._safe(node.get_role_name) or "") in a11y.ROW_ROLES]

  def _path(self) -> list:
    path, node = [], self.node
    for above in [*self._above(), self.target.frame]:
      path.append(a11y._safe(node.get_index_in_parent, -1))
      node = above
    return path[::-1]

  def alive(self) -> bool:
    states = a11y._safe(a11y._fresh(self.node).get_state_set)
    return states is not None and not states.contains(a11y.atspi().StateType.DEFUNCT)

  def place(self) -> dict | None:
    """The part of it that shows, on its monitor, or None while it cannot be seen."""
    target = self.target
    windows = hypr.windows()
    window = next((w for w in windows if w["address"] == target.window["address"]), None)
    if window is None:
      raise ComputerError("The window closed")
    self.hidden = not window["visible"]
    if self.hidden:
      return None
    if any(window[k] != target.window[k] for k in ("width", "height", "scale")):
      target.window = window
      target.measure()
    target.window = window
    states = a11y._safe(a11y._fresh(self.node).get_state_set)
    if states is None or (not states.contains(a11y.atspi().StateType.SHOWING)
                          and target.resolve(self.path, visible_only=True)[0] != self.node):
      return None
    box = target.box(self.node)
    if box is None or a11y._label(self.node) != self.name or self._rows() != self.rows:
      return None
    # What it sits in cuts off what is scrolled out of it, which some apps still call showing.
    left, top, right, bottom = box["x"], box["y"], box["x"] + box["width"], box["y"] + box["height"]
    for around in (window, *filter(None, map(target.box, self._above()))):
      left, top = max(left, around["x"]), max(top, around["y"])
      right, bottom = min(right, around["x"] + around["width"]), min(bottom, around["y"] + around["height"])
    x, y = box["center"]["x"], box["center"]["y"]
    if not (left <= x < right and top <= y < bottom) or hypr.covering(window, x, y, among=windows):
      return None
    for monitor in hypr.monitors():
      screen = hypr.monitor_box(monitor)
      if screen["x"] <= x < screen["x"] + screen["width"] and screen["y"] <= y < screen["y"] + screen["height"]:
        return {"monitor": monitor["name"], "x": left - screen["x"], "y": top - screen["y"], "width": right - left, "height": bottom - top}
    return None


def follow(reference: str) -> None:
  """Print where the control is, a line whenever that changes, until its window closes or the shell stops this."""
  reference, parent = json.loads(reference), os.getppid()
  hypr.FOREGROUND = True
  found, said, seen = Followed.of(reference), False, time.monotonic()
  looked, events = seen, None
  while os.getppid() == parent and time.monotonic() - seen < GONE:
    if found is not None and not found.alive():
      found = None
    if found is None and time.monotonic() - looked >= 1:  # the app may have drawn it anew, in the same place
      found, looked = Followed.of(reference), time.monotonic()
    if found is not None:
      seen = time.monotonic()
    place = found.place() if found is not None else None
    if place != said:
      print(json.dumps(place), flush=True)
      said = place
    if found is None or not found.hidden:
      events = None
      time.sleep(EVERY)
    elif events is None:  # on another workspace: nothing to look for until Hyprland tells of a change, from here on
      events = socket.socket(socket.AF_UNIX)
      events.connect(str(watch._socket_path()))
    else:
      if select.select([events], [], [], 60)[0] and not events.recv(65536):
        return
      seen = time.monotonic()  # it was not looked for meanwhile, so it is not gone for that long
