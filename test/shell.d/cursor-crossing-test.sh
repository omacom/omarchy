#!/bin/bash
# omarchy:exclusive

# The cursor crossing a display's edge where no other display is right beside
# it. Exclusive, as it moves the one cursor there is.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export PYTHONDONTWRITEBYTECODE=1
export PYTHONPATH="$ROOT/shell/plugins/services/cursor-crossing"

python3 - <<'PY' || fail "a held cursor crosses, slides or stays by where the displays are"
from crossing import heading, landing, lines, nearest

big, laptop = (0, 0, 1920, 1080), (1920, 180, 3200, 900)


def spans(*displays):
  return [(displays.index(line.own), "xy"[line.axis], line.way, line.start, line.end) for line in lines(displays)]


# Open above and below the laptop, a pixel out of the corners too, and nowhere else.
assert spans(big, laptop) == [(0, "x", 1, -1, 180), (0, "x", 1, 900, 1081)], spans(big, laptop)
# The laptop above, sticking out: open past the corner of either.
above = (1000, -720, 2280, 0)
assert spans(big, above) == [(0, "y", -1, -1, 1000), (1, "y", 1, 1920, 2281)], spans(big, above)
# Apart, neither has the other right beside it.
apart = (1950, 0, 3230, 1080)
assert spans(big, apart) == [(0, "x", 1, -1, 1081), (1, "x", -1, -1, 1081)], spans(big, apart)
# A third display closes the part it is right beside, or only the corner that it adjoins.
beside = (1920, 900, 3200, 1620)
assert spans(big, laptop, beside) == [(0, "x", 1, -1, 180), (2, "x", -1, 1080, 1621)], spans(big, laptop, beside)
under = (0, 1080, 1920, 2160)
assert spans(big, laptop, under) == [(0, "x", 1, -1, 180), (0, "x", 1, 900, 1080)], spans(big, laptop, under)

over = lines([big, laptop])[0]


def lands(at, to):
  display, point, pause = landing([big, laptop], over, at, to)
  return display, tuple(round(value) for value in point), pause > 0


# Pushed out of the edge, it lands near the corner across and keeps the rest of the move.
assert lands((1918, 5), (1950, 3)) == (laptop, (1950, 190), False)
# The same move again does not take it straight back, whichever way it crossed.
for out in range(1, 40):
  for along in range(-60, 61):
    display, point, _ = landing([big, laptop], over, (1919, 90), (1919 + out, 90 + along))
    assert display is big or nearest([big, laptop], (point[0] + out, point[1] + along), 0)[0] is laptop, (out, along)
# Sliding along the edge, it stays.
assert lands((1918, 5), (1921, 60)) == (big, (1920, 60), True)
# Resting right on the edge, it is held on any move, and one away from the edge stays.
assert lands((1919.9999, 50), (1915, 50)) == (big, (1915, 50), False)
# Whole pixels, as Hyprland sends them, or the 256ths of one that the protocol
# asks for. Near the origin of the layout both are close to the cursor.
assert heading((1918, 5), 1930, 3) == heading((1918, 5), 1930 * 256, 3 * 256) == (1930, 3)
assert heading((0, -37), -188, -77) == (-188, -77)
PY
pass "a held cursor crosses, slides or stays by where the displays are"

require_compositor "the cursor crossing between two outputs"

python3 - <<'PY' || fail "the cursor crosses from a bigger output's corner to a smaller one"
import os, struct, subprocess, sys, time
from hyprland import Connection, query

# Far from any other output, so only these two decide where the cursor can go.
ORIGIN = 10000
SMALL = (1280, 720)


def hyprctl(*args):
  subprocess.run(["hyprctl", *args], check=True, stdout=subprocess.DEVNULL)


def arrange(x, y):
  """Place the small output relative to the big one, which is 1920x1080."""
  wanted = {"crossing-big": (ORIGIN, ORIGIN, 1), "crossing-small": (ORIGIN + x, ORIGIN + y, 1.5)}
  for name, (left, top, scale) in wanted.items():
    hyprctl("eval", f'hl.monitor({{ output = "{name}", mode = "1920x1080@60", position = "{left}x{top}", scale = {scale} }})')
  deadline = time.monotonic() + 5
  while {m["name"]: (m["x"], m["y"], m["scale"]) for m in query("monitors") if m["name"] in wanted} != wanted:
    assert time.monotonic() < deadline, f"outputs not placed: {query('monitors')}"
    time.sleep(0.02)
  return x, y


def push(start, step):
  """Put the cursor on a point of the big output, push it on 40 times, and say where that gets it."""
  hyprctl("eval", f"hl.dispatch(hl.dsp.cursor.move({{ x = {ORIGIN + start[0]}, y = {ORIGIN + start[1]} }}))")
  for _ in range(40):
    wl.send(pointer, 0, struct.pack("<Iii", 0, step[0] * 256, step[1] * 256))
    wl.send(pointer, 4)
    wl.sync()
    time.sleep(0.002)
  at = query("cursorpos")
  return at["x"] - ORIGIN, at["y"] - ORIGIN


def crosses(start, step, corner):
  """Whether that gets it well into the small output, given its top left corner. The helper has a moment to start."""
  for _ in range(50):
    at = push(start, step)
    if all(corner[i] + (50 if step[i] else 0) <= at[i] < corner[i] + SMALL[i] for i in (0, 1)):
      return True
  return False


def checking():
  """Whether Hyprland checks the lines that apps ask for."""
  return query("repl return hl.get_config('input_capture.enforce_barriers')")


wl = Connection()
manager = wl.bind("zwlr_virtual_pointer_manager_v1", 1)
pointer = wl.new_id()
wl.send(manager, 0, struct.pack("<II", 0, pointer))
helper = None
try:
  hyprctl("output", "create", "headless", "crossing-big")
  hyprctl("output", "create", "headless", "crossing-small")
  beside = arrange(1920, 180)
  assert push((1900, 5), (4, 0)) == (1919, 5), "Hyprland alone now lets the cursor through"

  checked = checking()
  helper = subprocess.Popen([sys.executable, os.environ["ROOT"] + "/shell/plugins/services/cursor-crossing/crossing.py"])
  assert crosses((1900, 5), (4, 0), beside), "the cursor stops in the top right corner"

  deadline = time.monotonic() + 2
  while checking() != checked:
    assert time.monotonic() < deadline, "Hyprland's check on the lines of other apps is not back as it was"
    time.sleep(0.02)

  below = arrange(300, 1080)
  assert crosses((20, 1060), (0, 4), below), "the cursor stops in the bottom left corner once the small output is below"
  assert push((1900, 5), (4, 0)) == (1919, 5), "the cursor left where the small output no longer is"
finally:
  if helper:
    helper.kill()
  for name in "crossing-big", "crossing-small":
    subprocess.run(["hyprctl", "output", "remove", name], stdout=subprocess.DEVNULL)
PY
pass "the cursor crosses from a bigger output's corner to a smaller one"
