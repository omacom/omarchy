"""A pointer driven over the Wayland wire with zwlr_virtual_pointer_v1: no uinput, no root, no daemon."""

import struct
import time

from . import activity, hypr
from .errors import ComputerError, Usage
from .wayland import Connection, fixed

BUTTONS = {"left": 0x110, "right": 0x111, "middle": 0x112}
PRECISION = 100  # absolute motion is sent in hundredths of a desktop pixel, for fractional scales


def _now() -> int:
  return int(time.monotonic() * 1000) & 0xFFFFFFFF


class VirtualPointer:
  def __init__(self):
    self.wl = Connection()
    manager = self.wl.bind("zwlr_virtual_pointer_manager_v1", 2, "virtual pointer")
    self.pointer = self.wl.new_id()
    self.wl.send(manager, 0, struct.pack("<II", 0, self.pointer))  # no seat: the default one

  def _send(self, opcode: int, payload: bytes = b"") -> None:
    self.wl.send(self.pointer, opcode, payload)

  def frame(self) -> None:
    self._send(4)
    self.wl.sync()

  def move_to(self, x: float, y: float, layout: dict) -> None:
    _check(x, y, layout)
    left, top = x - layout["x"], y - layout["y"]
    payload = struct.pack(
      "<IIIII",
      _now(),
      round(left * PRECISION),
      round(top * PRECISION),
      layout["width"] * PRECISION,
      layout["height"] * PRECISION,
    )
    self._send(1, payload)
    self.frame()

  def button(self, code: int, pressed: bool) -> None:
    self._send(2, struct.pack("<III", _now(), code, int(pressed)))
    self.frame()

  def scroll(self, notches: int, horizontal: bool = False) -> None:
    axis = int(horizontal)
    step = 1 if notches > 0 else -1
    for _ in range(abs(notches)):
      self._send(5, struct.pack("<I", 0))  # axis_source: wheel
      self._send(7, struct.pack("<II", _now(), axis) + fixed(15 * step) + struct.pack("<i", step))
      self.frame()
      time.sleep(0.02)

  def close(self) -> None:
    try:
      self._send(8)
      self.wl.sync()
    finally:
      self.wl.close()


def _button(name: str) -> int:
  if name not in BUTTONS:
    raise Usage(f"Unknown button {name}: use left, right or middle")
  return BUTTONS[name]


def _session():
  return VirtualPointer(), hypr.layout_box(hypr.monitors())


def move(x: float, y: float, allowed=None) -> dict:
  pointer, layout = _session()
  try:
    _mark("Moving pointer", x, y, allowed)
    pointer.move_to(x, y, layout)
    _position(x, y)
  finally:
    pointer.close()
  return {"moved": {"x": x, "y": y}}


def _clamped(x: float, y: float) -> tuple:
  boxes = [hypr.monitor_box(monitor) for monitor in hypr.monitors()]
  points = [(min(max(x, b["x"]), b["x"] + b["width"] - 1),
             min(max(y, b["y"]), b["y"] + b["height"] - 1)) for b in boxes]
  return min(points, key=lambda point: (point[0] - x)**2 + (point[1] - y)**2, default=(x, y))


def _position(x: float | None = None, y: float | None = None, clamp: bool = False) -> dict | None:
  if hypr.DESKTOP:
    return None
  current = hypr.cursor()
  if current["x"] is None or current["y"] is None:
    raise ComputerError("Could not check the pointer before acting")
  if x is not None and y is not None:
    if clamp and (abs(current["x"] - x) > 1 or abs(current["y"] - y) > 1):
      x, y = _clamped(x, y)
    if abs(current["x"] - x) > 1 or abs(current["y"] - y) > 1:
      raise ComputerError("The pointer left the target. The action stopped")
  return current


def _still(allowed=None, position: dict | None = None) -> None:
  if allowed is not None and not allowed():
    raise ComputerError("The person took the screen back, so the pointer stopped")
  if position is not None and hypr.cursor() != position:
    raise ComputerError("The pointer moved. The action stopped")


def _mark(label: str, x: float, y: float, allowed=None):
  _still(allowed)
  if hypr.SHOW_ACTIONS:
    position = _position()
    activity.show(label, x - 8, y - 8)
    _still(allowed, position)


def click(x: float, y: float, button: str = "left", count: int = 1, guard=None, allowed=None) -> dict:
  code = _button(button)
  pointer, layout = _session()
  try:
    _mark("Clicking", x, y, allowed)
    if guard is not None:
      guard()
      _still(allowed)
    pointer.move_to(x, y, layout)
    position = _position(x, y)
    time.sleep(0.03)  # let the window under the pointer see it arrive before the press
    for i in range(count):
      if i:
        time.sleep(0.06)
      if guard is not None:
        guard()
      _still(allowed, position)
      pointer.button(code, True)
      try:
        time.sleep(0.02)
      finally:
        pointer.button(code, False)
  finally:
    pointer.close()
  return {"clicked": {"x": x, "y": y, "button": button, "count": count}}


def scroll(notches: int, x: float | None = None, y: float | None = None, horizontal: bool = False, allowed=None) -> dict:
  pointer, layout = _session()
  try:
    if x is not None and y is not None:
      _mark("Scrolling", x, y, allowed)
      pointer.move_to(x, y, layout)
      time.sleep(0.03)
    position = _position(x, y)
    if x is None and position is not None:
      activity.show("Scrolling", position["x"] - 8, position["y"] - 8)
    for _ in range(abs(notches)):
      _still(allowed, position)
      pointer.scroll(1 if notches > 0 else -1, horizontal)
  finally:
    pointer.close()
  return {"scrolled": {"notches": notches, "horizontal": horizontal, "x": x, "y": y}}


def _check(x: float, y: float, layout: dict) -> None:
  if not (0 <= x - layout["x"] <= layout["width"] and 0 <= y - layout["y"] <= layout["height"]):
    raise Usage(f"{x:g},{y:g} is outside the desktop ({layout['x']},{layout['y']} {layout['width']}x{layout['height']})")


def path(x1: float, y1: float, x2: float, y2: float, steps: int = 12) -> list:
  """The points a drag passes through after its first, in order."""
  steps = max(1, steps)
  return [(x1 + (x2 - x1) * i / steps, y1 + (y2 - y1) * i / steps) for i in range(1, steps + 1)]


def drag(x1: float, y1: float, x2: float, y2: float, button: str = "left", steps: int = 12, allowed=None) -> dict:
  code = _button(button)
  pointer, layout = _session()
  try:
    _check(x2, y2, layout)  # before the button goes down, so a refused drag drops nothing anywhere
    if not hypr.DESKTOP:
      end_x, end_y = _clamped(x2, y2)
      if abs(end_x - x2) > 1 or abs(end_y - y2) > 1:
        raise Usage("The drag must end on a monitor")
    _mark("Dragging", x1, y1, allowed)
    pointer.move_to(x1, y1, layout)
    position = _position(x1, y1)
    time.sleep(0.03)
    _still(allowed, position)
    pointer.button(code, True)
    try:
      points = path(x1, y1, x2, y2, steps)
      for index, (x, y) in enumerate(points, 1):
        time.sleep(0.015)
        _still(allowed, position)
        pointer.move_to(x, y, layout)
        position = _position(x, y, clamp=index < len(points))
      time.sleep(0.03)
      _still(allowed, position)
    finally:
      pointer.button(code, False)
  finally:
    pointer.close()
  return {"dragged": {"from": {"x": x1, "y": y1}, "to": {"x": x2, "y": y2}, "button": button}}
