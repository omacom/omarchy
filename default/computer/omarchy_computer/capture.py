"""Screenshots that say where they came from, so a point in the image maps back to the desktop."""

import json
import math
import os
import re
import struct
import subprocess
import time
from pathlib import Path

from . import hypr
from .errors import ComputerError, NotFound, Usage

KEEP = 20
BOX_FIELDS = ("x", "y", "width", "height")
TARGET_FIELDS = ("address", "pid", *BOX_FIELDS, "workspace")


def runtime_dir() -> Path:
  base = os.environ.get("XDG_RUNTIME_DIR") or f"/tmp/omarchy-{os.getuid()}"
  path = Path(base) / "omarchy-computer"
  path.mkdir(mode=0o700, parents=True, exist_ok=True)
  return path


def controls_file(address: str | None = None) -> Path:
  """The last listing shown, or one window's own listing."""
  name = f"controls.{address}.json" if address else "controls.json"
  folder = os.environ.get("OMARCHY_COMPUTER_LISTINGS")
  return (Path(folder) if folder else runtime_dir()) / name


def _default_out(fmt: str) -> Path:
  folder = runtime_dir()
  shots = (p for p in folder.glob("screenshot-*") if p.suffix in (".png", ".jpg"))
  for old in sorted(shots)[:-KEEP + 1]:
    old.unlink(missing_ok=True)
    old.with_suffix(".map").unlink(missing_ok=True)
  return folder / f"screenshot-{time.strftime('%Y%m%d-%H%M%S')}-{time.monotonic_ns() % 1000000:06d}.{fmt}"


def image_size(path: Path) -> tuple:
  with open(path, "rb") as f:
    head = f.read(64 * 1024)
  if head[:8] == b"\x89PNG\r\n\x1a\n":
    return struct.unpack(">II", head[16:24])
  pos = 2
  while pos + 9 < len(head):  # JPEG: walk segments to the start-of-frame marker
    if head[pos] != 0xFF:
      pos += 1
      continue
    marker, length = head[pos + 1], struct.unpack(">H", head[pos + 2 : pos + 4])[0]
    if 0xC0 <= marker <= 0xCF and marker not in (0xC4, 0xC8, 0xCC):
      height, width = struct.unpack(">HH", head[pos + 5 : pos + 9])
      return width, height
    pos += 2 + length
  raise ComputerError(f"Cannot read the size of {path}")


def parse_region(text: str) -> dict:
  try:
    x, y, w, h = (float(v) for v in text.replace(" ", ",").replace("x", ",").split(","))
  except ValueError:
    raise Usage(f'"{text}" is not a region: write it as X,Y,W,H in desktop coordinates')
  if not all(math.isfinite(v) for v in (x, y, w, h)) or w <= 0 or h <= 0:
    raise Usage("A region needs finite numbers and a positive width and height")
  if round(w) < 1 or round(h) < 1:
    raise Usage("A region needs to be at least one pixel wide and tall")
  return {"x": round(x), "y": round(y), "width": round(w), "height": round(h)}


def _grim(args: list, out: Path) -> None:
  try:
    proc = subprocess.run(["grim", *args, str(out)], capture_output=True, text=True, timeout=10)
  except subprocess.TimeoutExpired:
    raise ComputerError("grim did not return: the display is probably asleep")
  if proc.returncode != 0:
    raise ComputerError(f"grim failed: {proc.stderr.strip()}")


def screenshot(window: str | None = None, monitor: str | None = None, region: str | None = None,
               scale: float = 1.0, out: str | None = None, jpeg: bool = False, crop: str | None = None) -> dict:
  if (window is not None) + bool(monitor) + bool(region) > 1:
    raise Usage("Pass at most one of --window, --monitor and --region")
  if crop is not None:
    if monitor or region:
      raise Usage("--crop is a region within a window")
    window = window or ""
  if not math.isfinite(scale) or not 0 < scale <= 4:
    raise Usage("--scale must be a number above 0 and at most 4")
  fmt = "jpeg" if jpeg else "png"
  path = Path(out).expanduser() if out else _default_out("jpg" if jpeg else "png")
  base = ["-t", fmt, "-s", f"{scale:g}"] + (["-q", "85"] if jpeg else [])
  result = {}

  if window is None and not monitor and not region and not hypr.FOREGROUND:
    window = ""

  if window is not None:
    target = hypr.find(window or None)
    box = {k: target[k] for k in BOX_FIELDS}
    source = "window"
    covered_before = None

    def screen_capture():
      nonlocal covered_before, source
      covered_before = hypr.covering(target, box["x"], box["y"], box["width"], box["height"])
      geometry = f"{box['x']},{box['y']} {box['width']}x{box['height']}"
      _grim([*base, "-g", geometry], path)
      source = "screen"

    if crop is not None:
      part = parse_region(crop)
      if (part["x"] < 0 or part["y"] < 0 or part["x"] + part["width"] > box["width"]
          or part["y"] + part["height"] > box["height"]):
        raise Usage("--crop must fit inside the window")
      if not target["visible"]:
        raise ComputerError("Show the window before capturing a region of it")
      box = {**part, "x": box["x"] + part["x"], "y": box["y"] + part["y"]}
      screen_capture()
    else:
      stable = next((c.get("stableId") for c in hypr.clients() if c["address"] == target["address"]), None)
      try:
        if not stable:
          raise ComputerError("no stable id")
        _grim([*base, "-T", str(stable)], path)
      except ComputerError:
        if not target["visible"]:
          raise ComputerError(f"Cannot capture {target['address']}: it is not on screen and grim cannot capture it alone")
        screen_capture()
    if source == "window":
      # Some apps draw a shadow around their window, which a window capture includes: then the image
      # is not the window's box, and the screen, when it is showing, is the honest picture.
      width, height = image_size(path)
      # grim gives a window at the requested scale, or in buffer pixels on a scaled monitor.
      fits = lambda s: abs(width - box["width"] * s) <= 1.5 and abs(height - box["height"] * s) <= 1.5
      if not (fits(scale) or fits(scale * float(target.get("scale") or 1))):
        if target["visible"]:
          screen_capture()
        else:
          result["note"] = "The image includes the window's shadow, so it maps to desktop coordinates only roughly."
    if source == "screen":
      above = covered_before or hypr.covering(target, box["x"], box["y"], box["width"], box["height"])
      if above:
        result["covered_by"] = {k: above[k] for k in ("address", "class", "title")}
        result["note"] = f"Part of this is {above['class'] or above['address']}, which covers the window on screen."
    result["window"] = {k: target[k] for k in ("address", "class", "title")}
    result["source"] = source
    if not target["visible"] and target["workspace"] != hypr.AGENT_WORKSPACE:
      # A window on a hidden workspace is not redrawn, so grim gets the last frame it drew; the agent's own are.
      result["note"] = " ".join(filter(None, ["The window is not on screen: this is how it last looked, which may be out of date.", result.get("note")]))
  elif region:
    box = parse_region(region)
    _grim([*base, "-g", f"{box['x']},{box['y']} {box['width']}x{box['height']}"], path)
  else:
    mons = hypr.monitors()
    chosen = next((m for m in mons if m["name"] == monitor), None) if monitor else next((m for m in mons if m.get("focused")), mons[0] if mons else None)
    if chosen is None:
      raise NotFound(f"No monitor is called {monitor}" if monitor else "There is no monitor to capture",
                     candidates=[m["name"] for m in mons])
    box = hypr.monitor_box(chosen)
    _grim([*base, "-o", chosen["name"]], path)
    result["monitor"] = chosen["name"]

  width, height = image_size(path)
  result.update({
    "path": str(path),
    "x": box["x"], "y": box["y"], "width": box["width"], "height": box["height"],
    "image": {"width": width, "height": height},
    "scale": round(width / box["width"], 4) if box["width"] else scale,
  })
  if window is not None and out is None and target["visible"] and "note" not in result:
    mapping = {"box": box, "image": result["image"], "target": {k: target[k] for k in TARGET_FIELDS},
               "desktop": os.environ.get("HYPRLAND_INSTANCE_SIGNATURE")}
    index = path.with_suffix(".map")
    partial = index.with_name(f".{index.name}.{os.getpid()}")
    partial.write_text(json.dumps(mapping))
    os.replace(partial, index)
    result["click_at"] = True
  return result


def _inside(inner: dict, outer: dict) -> bool:
  return (outer["x"] <= inner["x"] and outer["y"] <= inner["y"]
          and inner["x"] + inner["width"] <= outer["x"] + outer["width"]
          and inner["y"] + inner["height"] <= outer["y"] + outer["height"])


def guard_screenshot_point(expected: dict, x: float, y: float) -> None:
  window = hypr.find(expected["address"])
  hypr.may_act(window)
  if (not window["visible"] or any(window[k] != expected[k] for k in TARGET_FIELDS)
      or not (window["x"] <= x < window["x"] + window["width"]
              and window["y"] <= y < window["y"] + window["height"])):
    raise ComputerError("The photographed window moved, closed, or changed size. Take a new screenshot")
  if hypr.covering(window, x, y):
    raise ComputerError("A different window now covers that point")


def screenshot_point(shot: str, x: float, y: float) -> tuple:
  path = Path(shot)
  if (path.parent != runtime_dir() or not re.fullmatch(r"screenshot-[\d-]+\.(?:png|jpg)", path.name)
      or not path.is_file() or path.is_symlink()):
    raise Usage("Use the path of a recent window screenshot returned by omarchy agent computer screenshot")
  try:
    saved = json.loads(path.with_suffix(".map").read_text())
    image, box, target = saved["image"], saved["box"], saved["target"]
    dimensions = (image["width"], image["height"])
    if (any(type(box[k]) is not int or type(target[k]) is not int for k in BOX_FIELDS)
        or any(type(n) is not int or n < 1 for n in dimensions)
        or min(box["width"], box["height"]) < 1
        or not _inside(box, target) or not re.fullmatch(r"0x[\da-fA-F]+", target["address"])
        or type(target["pid"]) is not int or type(target["workspace"]) not in (str, int)
        or dimensions != image_size(path)):
      raise ValueError
    desktop = saved["desktop"]
  except (KeyError, OSError, ValueError, TypeError, struct.error, ComputerError):
    raise NotFound("That screenshot has no reliable window coordinates. Take a new window screenshot") from None
  if desktop != os.environ.get("HYPRLAND_INSTANCE_SIGNATURE"):
    raise NotFound("That screenshot belongs to another desktop")
  if not (0 <= x <= image["width"] - 1 and 0 <= y <= image["height"] - 1):
    raise Usage("Give a point inside the screenshot, measured from its top left")
  desktop_x = box["x"] + (x + 0.5) * box["width"] / image["width"]
  desktop_y = box["y"] + (y + 0.5) * box["height"] / image["height"]
  return desktop_x, desktop_y, target
