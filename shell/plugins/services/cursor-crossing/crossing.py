#!/usr/bin/python3

# Lets the cursor leave a display anywhere along an edge that has another
# display past it. The cursor-crossing service runs this while the user has
# picked that over crossing only where two displays touch.
#
# Hyprland keeps the cursor on the displays themselves, so where a big one
# reaches past its smaller neighbour there is nothing beyond the edge and the
# cursor stops. What it does report is the cursor running into a line, through
# the input capture protocol that lets a cursor carry on to another computer.
# So this lays a line along every part of an edge the cursor would stop at, and
# when Hyprland holds the cursor at one, puts it just inside the display past that
# edge, as near as can be, and lets go again, all in under a millisecond. The
# rest of the time it sleeps.

import math
import os
import struct
import sys
import time
from typing import NamedTuple

sys.dont_write_bytecode = True
sys.path.insert(0, os.path.join(os.environ["OMARCHY_PATH"], "default", "computer"))
from omarchy_computer import hypr  # noqa: E402
from omarchy_computer.errors import ComputerError  # noqa: E402
from omarchy_computer.wayland import DISPLAY, Connection, string  # noqa: E402

UNSUPPORTED_EXIT = 78

MANAGER = "hyprland_input_capture_manager_v1"
# The requests and events of its sessions, by opcode.
CLEAR_BARRIERS, ADD_BARRIER, ENABLE, DISABLE = range(4)
DISABLED, ACTIVATED = 1, 2

# How close to an edge Hyprland leaves a cursor that it stopped there, at most.
AT_REST = 0.001
# How far inside the other display a cursor lands, at least. Right at its corner
# the next move could take it straight back around that.
INSIDE = 10


class Line(NamedTuple):
  own: tuple  # the display whose edge this is on, as (left, top, right, bottom)
  axis: int  # 0 on a left or right edge, 1 on a top or bottom one
  way: int  # which way is out: -1 for left and up, 1 for right and down
  edge: int  # where on the axis the edge is
  start: int  # and the part of it this covers
  end: int
  past: list  # the displays past the edge


def areas(monitors):
  """The area of every display, leaving out the ones that mirror another."""
  boxes = [hypr.monitor_box(m) for m in monitors if m["mirrorOf"] == "none"]
  return [(b["x"], b["y"], b["x"] + b["width"], b["y"] + b["height"]) for b in boxes]


def covers(display, axis, across, along):
  return display[axis] < across < display[axis + 2] and display[1 - axis] < along < display[3 - axis]


def lines(displays):
  """The parts of every edge that have a display past them but none right beside them."""
  found = []
  for own in displays:
    others = [display for display in displays if display is not own]
    for axis, way in (0, -1), (0, 1), (1, -1), (1, 1):
      along = 1 - axis
      low, high = own[along], own[along + 2]
      edge = own[axis] if way < 0 else own[axis + 2]
      facing = [d for d in others if d[along] < high and d[along + 2] > low]
      past = [d for d in facing if (d[axis + 2] <= edge if way < 0 else d[axis] >= edge)]
      if not past:
        continue

      # Pushing into a corner, the cursor passes just beyond the end of the
      # edge, so a line reaches a pixel out of a corner no display adjoins.
      def corner(end, out):
        return end if any(covers(d, axis, edge + side, end + out / 2) for d in others for side in (-0.5, 0.5)) else end + out

      beside = sorted((d[along], d[along + 2]) for d in facing if d[axis] < edge + way / 2 < d[axis + 2])
      reached = low
      for start, end in beside + [(high, high)]:
        if start > reached:
          found.append(Line(own, axis, way, edge, corner(low, -1) if reached == low else reached,
                            corner(high, 1) if start == high else start, past))
        reached = max(reached, end)
  return found


def contains(display, point):
  return display[0] <= point[0] < display[2] and display[1] <= point[1] < display[3]


def nearest(displays, point, margin):
  """Which of these displays is nearest to a point, and the nearest point on it at least so far from its edges."""
  spots = []
  for display in displays:
    spots.append((display, tuple(max(display[i] + margin, min(point[i], display[i + 2] - margin)) for i in (0, 1))))
  return min(spots, key=lambda spot: math.dist(point, spot[1]))


def heading(at, x, y):
  """Where a held cursor was on its way to. The protocol has it in 256ths of a pixel, but Hyprland 0.57 sends
  the pixels themselves, whole ones. So that is what this takes it for, unless it would be further than a
  cursor moves at once."""
  whole, parts = (x, y), (x / 256, y / 256)
  return whole if math.dist(at, whole) < math.dist(at, parts) + 1000 else parts


def landing(displays, line, at, to):
  """Where a cursor goes that was held at a line on its way from one point to another: to which display, to
  which point on it, and how long to leave it alone there."""
  short = (line.edge - at[line.axis]) * line.way
  out = (to[line.axis] - at[line.axis]) * line.way
  aside = abs(to[1 - line.axis] - at[1 - line.axis])
  # A cursor moving along the edge more than out of it is only sliding, say down
  # a scroll bar. The two that is added is what rounding to whole pixels can
  # make of a move straight out.
  sliding = aside > max(out, 0) + 2

  # Hyprland rests a cursor it stops right on the edge, so on the line, which
  # then holds it whichever way it moves next.
  leaving = short > AT_REST or out >= 1
  if contains(line.own, at) and leaving and not sliding:
    return *nearest(line.past, to, INSIDE), 0
  # Any other goes where it would have without the line, but clear of it, so that
  # where the rounding hides which way it is going the next move tells. Between
  # two displays that are as near, it stays on its own.
  here = [display for display in displays if contains(display, at)]
  return *nearest(here + displays, to, 0.05), 0.05 if sliding else 0


def lua(code):
  """Run some Lua in Hyprland and give back the JSON it returns."""
  return hypr.query("repl " + code)


def cursor():
  return tuple(lua("local at = hl.get_cursor_pos() return string.format('[%.9f, %.9f]', at.x, at.y)"))


def move(display, point):
  """Move the cursor to a point on a display, and say whether it got there. If something keeps it from
  leaving, such as a game that confines it to its window, it goes back to where it was."""
  left, top, right, bottom = display
  return lua(f"""
    local function go(x, y) hl.dispatch(hl.dsp.cursor.move({{ x = x, y = y }})) end
    local from = hl.get_cursor_pos()
    go({point[0]}, {point[1]})
    local at = hl.get_cursor_pos()
    if at.x >= {left} and at.x < {right} and at.y >= {top} and at.y < {bottom} then return true end
    go(from.x, from.y)
    return false""")


class Crossing:
  def __init__(self, wl):
    self.wl = wl
    # Hyprland says nothing for as long as the cursor keeps clear of the lines.
    self.wl.sock.settimeout(None)
    manager = self.wl.bind(MANAGER, 1, "input capture")
    self.session = self.wl.new_id()
    self.wl.send(manager, 0, struct.pack("<I", self.session) + string("omarchy-cursor-crossing"))
    self.displays = self.lines = []
    self.enabled = self.laid = None

  def start(self):
    """Enable the session with no lines yet. From here on Hyprland reports a change of layout, which also
    clears the lines, so once it confirms, the layout it gives is either current or about to be reported."""
    self.wl.send(self.session, CLEAR_BARRIERS)
    self.wl.send(self.session, ENABLE)
    self.enabled = self.confirm()

  def confirm(self):
    """Have Hyprland say when it has done everything asked so far, and give back what will say so."""
    callback = self.wl.new_id()
    self.wl.send(DISPLAY, 0, struct.pack("<I", callback))
    return callback

  def lay_lines(self):
    self.displays = areas(hypr.monitors())
    self.lines = lines(self.displays)
    # Hyprland refuses a line along part of an edge unless told not to check. It
    # only checks as a line is added, so the check is off just until these are,
    # and stays on for other apps. A config reload that puts it back right in
    # between ends this, and the service starts it again.
    checking = lua("""
      local checking = hl.get_config("input_capture.enforce_barriers")
      hl.config({ input_capture = { enforce_barriers = false } })
      return checking""")
    for number, line in enumerate(self.lines):
      ends = (line.edge, line.start, line.edge, line.end) if line.axis == 0 else (line.start, line.edge, line.end, line.edge)
      self.wl.send(self.session, ADD_BARRIER, struct.pack("<IIiiii", 0, number, *ends))
    if checking:
      self.laid = self.confirm()

  def answer(self, x, y, number):
    at = cursor()
    display, point, pause = landing(self.displays, self.lines[number], at, heading(at, x, y))
    if not move(display, point):
      pause = 1
    # This lets go of the cursor, and the lines stay off until it is confirmed.
    self.wl.send(self.session, DISABLE)
    time.sleep(pause)

  def run(self):
    self.start()
    # Only this loop reads events: input stays held until the event saying so is
    # answered, so one lost to a round-trip elsewhere would freeze the cursor.
    for obj, opcode, body in self.wl.events():
      if obj == self.enabled:
        self.lay_lines()
      elif obj == self.laid:
        lua("hl.config({ input_capture = { enforce_barriers = true } }) return true")
      elif obj == self.session and opcode == ACTIVATED:
        self.answer(*struct.unpack_from("<iiI", body, 4))
      elif obj == self.session and opcode == DISABLED:
        self.start()


def main():
  try:
    wl = Connection()
    if MANAGER not in wl.globals:
      print("This Hyprland cannot say when the cursor reaches an edge", file=sys.stderr)
      return UNSUPPORTED_EXIT
    Crossing(wl).run()
  except ComputerError as error:
    print(error, file=sys.stderr)
    return 1


if __name__ == "__main__":
  sys.exit(main())
