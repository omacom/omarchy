"""The agent's own workspace: a hidden special workspace where an agent works without taking the person's
screen, keyboard or pointer, and which the person can bring up to watch or help (SUPER+ALT+A)."""

import os
import shlex
import subprocess
import time
from pathlib import Path

from . import hypr
from .errors import ComputerError, Usage

NAME = hypr.AGENT_WORKSPACE.removeprefix("special:")
CHROMIUM = {"chromium", "chromium-browser", "google-chrome", "google-chrome-stable", "brave", "brave-browser"}
# A hidden Chromium otherwise stops its pages, and only an instance of its own lands on the agent's workspace.
CHROMIUM_FLAGS = ["--force-renderer-accessibility", "--disable-renderer-backgrounding",
                  "--disable-backgrounding-occluded-windows", "--disable-background-timer-throttling", "--no-first-run"]


def shown_on(monitors: list | None = None) -> str | None:
  """The monitor showing the agent's workspace, if any."""
  for m in monitors if monitors is not None else hypr.monitors():
    if (m.get("specialWorkspace") or {}).get("name") == hypr.AGENT_WORKSPACE:
      return m["name"]
  return None


def _toggle() -> None:
  hypr.dispatch(f'hl.dsp.workspace.toggle_special("{NAME}")', "togglespecialworkspace", NAME)


def show() -> dict:
  if shown_on():
    return {"agent_workspace": "already shown"}
  _toggle()
  return {"agent_workspace": "shown"}


def hide() -> dict:
  if not shown_on():
    return {"agent_workspace": "already hidden"}
  _toggle()
  return {"agent_workspace": "hidden"}


def command_line(argv: list, hidden: bool) -> list:
  if hidden and os.path.basename(argv[0]) in CHROMIUM:
    state = Path(os.environ.get("XDG_STATE_HOME") or Path.home() / ".local/state")
    profile = state / "omarchy/computer/chromium"
    return [argv[0], *CHROMIUM_FLAGS, f"--user-data-dir={profile}", *argv[1:]]
  return list(argv)


def exec_lua(argv: list, hidden: bool) -> str:
  """Hyprland's exec_cmd for the command, as a Lua long string so no quoting in it needs escaping. Hidden,
  its windows open on the agent's workspace and may not take focus when they ask for it."""
  command = shlex.join(argv)
  level = 0
  while f"]{'=' * level}]" in command:
    level += 1
  quoted = f"[{'=' * level}[{command}]{'=' * level}]"
  rules = f', {{ workspace = "{hypr.AGENT_WORKSPACE} silent", focus_on_activate = false }}' if hidden else ""
  return f"hl.dsp.exec_cmd({quoted}{rules})"


def launch(argv: list, hidden: bool, timeout: float = 15.0) -> dict:
  if argv[:1] == ["--"]:
    argv = argv[1:]
  if not argv:
    raise Usage("Give the command to launch, such as omawrite or chromium https://example.com")
  argv = command_line(argv, hidden)
  focused_before = hypr.active_address()
  before = {w["address"] for w in hypr.windows()}
  command = shlex.join(argv)
  legacy = f"[workspace {hypr.AGENT_WORKSPACE} silent] {command}" if hidden else command
  hypr.dispatch(exec_lua(argv, hidden), "exec", legacy)
  deadline = time.monotonic() + timeout
  while time.monotonic() < deadline:
    new = [w for w in hypr.windows() if w["address"] not in before]
    if new:
      window = new[0]
      if hidden and window["workspace"] != hypr.AGENT_WORKSPACE:
        # An app already running opened this window for us, wherever it likes: put it where it belongs.
        address = window["address"]
        hypr.dispatch(f'hl.dsp.window.move({{ workspace = "{hypr.AGENT_WORKSPACE}", follow = false, window = "address:{address}" }})',
                      "movetoworkspacesilent", f"{hypr.AGENT_WORKSPACE},address:{address}")
        if focused_before and hypr.active_address() != focused_before:
          hypr.dispatch(f'hl.dsp.focus({{ window = "address:{focused_before}" }})', "focuswindow", f"address:{focused_before}")
        window = next((w for w in hypr.windows() if w["address"] == address), window)
      return {"launched": command, "window": window}
    time.sleep(0.2)
  return {"launched": command, "window": None,
          "note": f"No new window appeared within {timeout:g}s: it may still be starting, or an app already running "
                  "showed it in a window of its own. Check omarchy computer windows"}


def ask(message: str, wait: bool = False, timeout: float = 600.0) -> dict:
  """Tell the person the agent needs them, with a button that shows the agent's workspace. With wait, return
  once they have shown it and hidden it again, or at the timeout."""
  if not message.strip():
    raise Usage("Say what you need from the person")
  try:
    subprocess.run(["omarchy-notification-send", "-u", "critical", "-g", "󰚩", "Agent needs you", message,
                    "--action", "Show", "omarchy-computer", "show"], check=True, capture_output=True, timeout=10)
  except (OSError, subprocess.SubprocessError) as e:
    raise ComputerError(f"Could not notify the person: {e}")
  result = {"asked": message}
  if not wait:
    return result
  deadline, seen = time.monotonic() + timeout, False
  while time.monotonic() < deadline:
    shown = shown_on() is not None
    if shown:
      seen = True
    elif seen:
      return {**result, "answered": True}
    time.sleep(0.5)
  return {**result, "answered": False, "seen": seen}
