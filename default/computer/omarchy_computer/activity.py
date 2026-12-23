"""Show where a foreground computer action is going without taking focus."""

import subprocess
import time

from . import hypr
from .errors import ComputerError


def show(label: str, x: float, y: float, width: float = 16, height: float = 16) -> None:
  if not hypr.SHOW_ACTIONS or hypr.DESKTOP:
    return
  try:
    center_x, center_y = x + width / 2, y + height / 2
    for monitor in hypr.monitors():
      box = hypr.monitor_box(monitor)
      if not (box["x"] <= center_x < box["x"] + box["width"] and box["y"] <= center_y < box["y"] + box["height"]):
        continue
      coords = (x - box["x"], y - box["y"], width, height)
      stamp = time.time_ns() / 1_000_000
      subprocess.run(["omarchy-shell", "-q", "agent-action", "show", monitor["name"], label, *map(str, coords), str(stamp)],
                     stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL, timeout=0.15)
      return
  except (OSError, subprocess.SubprocessError, ComputerError):
    pass
