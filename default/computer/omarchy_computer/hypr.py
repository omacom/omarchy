import json
import os
import socket
import subprocess
import time
from pathlib import Path

from .errors import ComputerError, NotFound

# The agent's own hidden workspace (see workspace.py); nothing here ever brings it on screen.
AGENT_WORKSPACE = "special:agent"
# Whether to drive the person's screen. The command line works on the agent's workspace unless given
# --foreground; called as a library, this drives what the person sees.
FOREGROUND = True
# Whether the command line is in the agent's own desktop (desktop.py), where FOREGROUND drives that desktop.
DESKTOP = False
# Visible CLI actions can show a target over the person's apps.
SHOW_ACTIONS = False


def _socket_query(path: Path, what: str, deadline: float):
  response = bytearray()
  with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as conn:
    conn.settimeout(max(0, deadline - time.monotonic()))
    conn.connect(str(path))
    conn.settimeout(max(0, deadline - time.monotonic()))
    conn.sendall(f"j/{what}".encode())
    while (remaining := deadline - time.monotonic()) > 0:
      conn.settimeout(remaining)
      block = conn.recv(65536)
      if not block:
        if not response:
          raise OSError("the compositor closed the socket without replying")
        return json.loads(response)
      response.extend(block)
  raise TimeoutError("the compositor did not finish its reply within five seconds")


def query(what: str):
  runtime, instance = os.environ.get("XDG_RUNTIME_DIR"), os.environ.get("HYPRLAND_INSTANCE_SIGNATURE")
  deadline, socket_error = time.monotonic() + 5, None
  if runtime and instance:
    try:
      return _socket_query(Path(runtime) / "hypr" / instance / ".socket.sock", what, deadline)
    except (OSError, ValueError) as error:
      socket_error = error
  remaining = deadline - time.monotonic()
  if remaining <= 0:
    raise ComputerError(f"Hyprland is not reachable: {socket_error}")
  try:
    proc = subprocess.run(["hyprctl", "-j", what], capture_output=True, timeout=remaining)
    if proc.returncode != 0:
      raise OSError((proc.stderr or proc.stdout).decode(errors="replace").strip())
  except (OSError, subprocess.TimeoutExpired) as e:
    details = f"{socket_error}; hyprctl: {e}" if socket_error else str(e)
    raise ComputerError(f"Hyprland is not reachable: {details}")
  try:
    return json.loads(proc.stdout)
  except ValueError:
    text = proc.stdout.decode(errors="replace").strip()[:200]
    raise ComputerError(f"hyprctl {what} did not answer with JSON: {text}")


def dispatch(lua: str, *legacy: str) -> None:
  """Run a dispatcher in the Lua form Hyprland 0.57 takes, falling back to the classic form."""
  proc = subprocess.run(["hyprctl", "dispatch", lua], capture_output=True, text=True, timeout=5)
  if proc.returncode == 0 and proc.stdout.strip() == "ok":
    return
  proc = subprocess.run(["hyprctl", "dispatch", *legacy], capture_output=True, text=True, timeout=5)
  if proc.returncode != 0 or proc.stdout.strip() != "ok":
    raise ComputerError(f"Hyprland refused {legacy[0]}: {proc.stdout.strip() or proc.stderr.strip()}")


def monitor_box(m: dict) -> dict:
  """A monitor's area in desktop coordinates: its mode in pixels, divided by its scale and turned with it."""
  scale = m.get("scale") or 1
  width, height = m["width"] / scale, m["height"] / scale
  if m.get("transform", 0) % 2:
    width, height = height, width
  return {"x": m["x"], "y": m["y"], "width": round(width), "height": round(height)}


def layout_box(monitors: list) -> dict:
  """The rectangle around every monitor, which absolute pointer motion is spread across."""
  boxes = [monitor_box(m) for m in monitors]
  if not boxes:
    raise ComputerError("Hyprland reports no monitors")
  left = min(b["x"] for b in boxes)
  top = min(b["y"] for b in boxes)
  right = max(b["x"] + b["width"] for b in boxes)
  bottom = max(b["y"] + b["height"] for b in boxes)
  return {"x": left, "y": top, "width": right - left, "height": bottom - top}


def monitors() -> list:
  return query("monitors")


def clients() -> list:
  return [c for c in query("clients") if c.get("mapped", True)]


def active_address() -> str:
  active = query("activewindow")
  return active.get("address", "") if isinstance(active, dict) else ""


def dispatch_all(luas: list, chunk: int = 200, ready=None) -> None:
  """Run many Lua dispatchers a batch of hyprctl calls at a time, so a run of keys is not a process per key
  and a long one still fits in one argument."""
  for start in range(0, len(luas), chunk):
    part = luas[start : start + chunk]
    if ready is not None:
      ready()
    proc = subprocess.run(["hyprctl", "--batch", " ; ".join(f"dispatch {lua}" for lua in part)],
                          capture_output=True, text=True, timeout=30)
    answers = [line for line in proc.stdout.split() if line]
    if proc.returncode != 0 or len(answers) != len(part) or any(a != "ok" for a in answers):
      raise ComputerError(f"Hyprland refused a key: {proc.stdout.strip()[:200] or proc.stderr.strip()[:200]}")


def describe(c: dict, focused: str, visible: set, scales: dict | None = None) -> dict:
  workspace = c.get("workspace") or {}
  return {
    "address": c["address"],
    "class": c.get("class", ""),
    "title": c.get("title", ""),
    "workspace": workspace.get("name") or workspace.get("id"),
    "x": c["at"][0],
    "y": c["at"][1],
    "width": c["size"][0],
    "height": c["size"][1],
    "focused": c["address"] == focused,
    # A pinned window shows on whatever workspace its monitor is on.
    "visible": (_workspace_key(workspace) in visible or c.get("pinned", False)) and not c.get("hidden", False),
    "floating": c.get("floating", False),
    "pinned": c.get("pinned", False),
    "fullscreen": bool(c.get("fullscreen")),
    "xwayland": c.get("xwayland", False),
    "pid": c.get("pid"),
    "stable_id": c.get("stableId"),
    "scale": (scales or {}).get(c.get("monitor"), 1),
  }


def _workspace_key(workspace: dict):
  # Hyprland 0.57 gives a special workspace a name and an address but no id.
  return workspace.get("name") or workspace.get("address") or workspace.get("id")


def visible_workspaces(mons: list) -> set:
  keys = set()
  for m in mons:
    keys.add(_workspace_key(m.get("activeWorkspace") or {}))
    special = _workspace_key(m.get("specialWorkspace") or {})
    if special:
      keys.add(special)
  return keys


def windows() -> list:
  mons = monitors()
  focused = active_address()
  visible = visible_workspaces(mons)
  scales = {m.get("id"): m.get("scale", 1) for m in mons}
  found = [describe(c, focused, visible, scales) for c in clients()]
  found.sort(key=lambda w: (not w["focused"], not w["visible"], str(w["workspace"]), w["x"], w["y"]))
  return found


def find(query_text: str | None, windows_list: list | None = None) -> dict:
  """The window --window names: an address, or a class or title, whole or in part (the focused one
  without). A whole match beats a partial one; more than one match lists the candidates."""
  found = windows_list if windows_list is not None else windows()
  if not query_text and not FOREGROUND:
    return agent_window(found)
  if not query_text:
    for w in found:
      if w["focused"]:
        return w
    raise NotFound("No window is focused")

  wanted = query_text.removeprefix("address:").strip()
  if wanted.lower().startswith("0x"):
    for w in found:
      if w["address"].lower() == wanted.lower():
        return w
    raise NotFound(f"No window has the address {wanted}")

  needle = wanted.lower()
  exact = [w for w in found if needle in (w["class"].lower(), w["title"].lower())]
  partial = [w for w in found if needle in w["class"].lower() or needle in w["title"].lower()]
  for matches in (exact, partial):
    if len(matches) == 1:
      return matches[0]
    if matches:
      raise NotFound(
        f'"{query_text}" matches {len(matches)} windows; pass one of their addresses',
        candidates=[{k: w[k] for k in ("address", "class", "title", "workspace")} for w in matches],
      )
  raise NotFound(f'No window\'s class or title matches "{query_text}"')


def agent_window(found: list | None = None) -> dict:
  """The window on the agent's workspace a command without --window means: the only one there, or the one
  last listed when there are several."""
  ours = [w for w in (found if found is not None else windows()) if w["workspace"] == AGENT_WORKSPACE]
  if not ours:
    raise NotFound("Nothing is on the agent's workspace: start an app there with omarchy agent computer launch <app>, "
                   "or pass --foreground to work on the person's screen")
  if len(ours) == 1:
    return ours[0]
  from . import capture
  try:
    listed = json.loads(capture.controls_file().read_text()).get("address")
  except (OSError, ValueError):
    listed = None
  for w in ours:
    if w["address"] == listed:
      return w
  raise NotFound(f"{len(ours)} windows are on the agent's workspace; pass one with --window",
                 candidates=[{k: w[k] for k in ("address", "class", "title", "workspace")} for w in ours])


def may_act(window: dict) -> None:
  """Refuse to act on the person's windows unless the agent was told to work in the foreground."""
  if FOREGROUND or window.get("workspace") == AGENT_WORKSPACE:
    return
  raise ComputerError(f"{window['class'] or window['address']} is on the person's screen, and without --foreground "
                      "you work only on your own workspace: start your own copy with omarchy agent computer launch, or "
                      "pass --foreground if the person asked you to work on their screen")


def focus(window: dict) -> None:
  """Focus the window and wait until Hyprland says it has, so nothing typed or clicked lands elsewhere."""
  address = window["address"]
  # Read afresh: the person may have put the agent's workspace away since the window was looked up.
  window = next((w for w in windows() if w["address"] == address), window)
  if window.get("workspace") == AGENT_WORKSPACE and not window.get("visible"):
    raise ComputerError(f"{window['class'] or address} is on the agent's hidden workspace, and focusing it would put "
                        "that workspace on the person's screen: press its controls, or give key or type its --window")
  if active_address() != address:
    dispatch(f'hl.dsp.focus({{ window = "address:{address}" }})', "focuswindow", f"address:{address}")
  deadline = time.monotonic() + 1.0
  while active_address() != address:
    if time.monotonic() >= deadline:
      raise ComputerError(f"{window['class'] or address} did not take focus")
    time.sleep(0.05)


def covering(window: dict, x: float, y: float, width: float = 1, height: float = 1,
             raised: bool | None = None, among: list | None = None) -> dict | None:
  """An on-screen window over part of this box, as far as Hyprland's layers tell: a scratchpad window,
  a pinned one, a fullscreen one, or a floating one over a tiled window, or over a floating one that is
  not raised. raised (default: whether it has focus) says the window is or will be focused, which lifts
  a floating window above other floating ones."""
  if raised is None:
    raised = window.get("focused", False)
  special = lambda w: str(w["workspace"]).startswith("special")
  for w in windows() if among is None else among:
    if w["address"] == window["address"] or not w["visible"]:
      continue
    if w["x"] >= x + width or x >= w["x"] + w["width"] or w["y"] >= y + height or y >= w["y"] + w["height"]:
      continue
    if special(w) and not special(window):
      return w
    if window["fullscreen"]:
      if w["pinned"]:
        return w
      continue
    if w["fullscreen"] or (w["floating"] and (not window["floating"] or not raised or (w["pinned"] and not window["pinned"]))):
      return w
  return None


def cursor() -> dict:
  pos = query("cursorpos")
  return {"x": pos.get("x"), "y": pos.get("y")}
