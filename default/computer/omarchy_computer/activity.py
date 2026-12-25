"""Show where a foreground computer action is going without taking focus."""

import subprocess
import time
from pathlib import Path

from . import hypr
from .errors import ComputerError

POINTER_FLAG = Path.home() / ".local/state/omarchy/toggles/agent-pointer"  # omarchy toggle agent-pointer
FLIGHT_MS = 500  # how long the overlay's pointer takes to reach the target


def _animated() -> bool:
  # The overlay's Style.duration() is 0 while Hyprland's animations are off, however they were turned off,
  # so its pointer lands at once and there is nothing to wait for.
  return hypr.query("getoption animations:enabled").get("bool") is not False


def show(label: str, x: float, y: float, width: float = 16, height: float = 16) -> None:
  if not hypr.SHOW_ACTIONS or hypr.DESKTOP:
    return
  try:
    center_x, center_y = x + width / 2, y + height / 2
    for monitor in hypr.monitors():
      box = hypr.monitor_box(monitor)
      if not (box["x"] <= center_x < box["x"] + box["width"] and box["y"] <= center_y < box["y"] + box["height"]):
        continue
      start = hypr.cursor() if POINTER_FLAG.exists() else {"x": None, "y": None}
      flies = start["x"] is not None and start["y"] is not None
      coords = (x - box["x"], y - box["y"], width, height)
      origin = (start["x"] - box["x"], start["y"] - box["y"]) if flies else (0, 0)
      stamp = time.time_ns() / 1_000_000
      subprocess.run(["omarchy-shell", "-q", "agent-action", "show", monitor["name"], label, *map(str, coords), str(stamp), str(FLIGHT_MS if flies else 0), *map(str, origin)],
                     stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=0.15)
      if flies and _animated():
        time.sleep(FLIGHT_MS / 1000)  # the action lands with the pointer, not ahead of it
      return
  except (OSError, subprocess.SubprocessError, ComputerError):
    pass
