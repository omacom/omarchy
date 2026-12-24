"""The agent's own workspace: a hidden special workspace where an agent works without taking the person's
screen, keyboard or pointer, and which the person can bring up to watch or help (SUPER+U)."""

import contextlib
import fcntl
import json
import os
import shlex
import shutil
import subprocess
import time
from pathlib import Path

from . import hypr
from .errors import ComputerError, Usage

NAME = hypr.AGENT_WORKSPACE.removeprefix("special:")
INTERPRETERS = {"python", "python3", "bash", "sh", "zsh", "fish", "node", "perl", "ruby", "lua"}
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


def command_line(argv: list, own_profile: bool) -> list:
  if own_profile and os.path.basename(argv[0]) in CHROMIUM:
    state = Path(os.environ.get("XDG_STATE_HOME") or Path.home() / ".local/state")
    profile = state / "omarchy/computer/chromium"
    return [argv[0], *CHROMIUM_FLAGS, f"--user-data-dir={profile}", *argv[1:]]
  return list(argv)


def desktop_command(desktop_id: str, own_profile: bool) -> list:
  if not own_profile:
    return ["gtk-launch", "--", desktop_id]
  from gi.repository import Gio, GLib
  app = Gio.DesktopAppInfo.new(desktop_id)
  if app is None or not app.get_commandline():
    raise ComputerError("This app has no executable desktop entry")
  try:
    _, argv = GLib.shell_parse_argv(app.get_commandline())
  except GLib.Error as error:
    raise ComputerError("Could not read the app's desktop command") from error
  args = [arg for arg in argv[1:] if arg not in ("%f", "%F", "%u", "%U")]
  if any("%" in arg.replace("%%", "") for arg in args):
    raise ComputerError("This desktop entry uses unsupported field codes. Ask to use the person's screen")
  argv = [argv[0], *(arg.replace("%%", "%") for arg in args)]
  program = os.path.basename(argv[0])
  if program == "omarchy-launch-webapp":
    from .browserd import binary
    url_args = []
    i = 1
    while i < len(argv):
      arg = argv[i]
      if arg == "--":
        url_args.extend(argv[i + 1:])
        break
      elif arg.startswith(("--profile=", "--browser=")):
        i += 1
      elif arg in ("--profile", "--browser"):
        if i + 1 < len(argv) and not argv[i + 1].startswith("-"):
          i += 2
        else:
          url_args.append(arg)
          i += 1
      else:
        url_args.append(arg)
        i += 1
    if len(url_args) == 1 and url_args[0].startswith(("https://", "http://")):
      return [binary(), f"--app={url_args[0]}"]
    raise ComputerError("This web app needs a single HTTP or HTTPS address. Ask to use the person's screen")
  if program == "omarchy-launch-browser":
    try:
      chosen = subprocess.run(["omarchy-cmd-default-browser"], capture_output=True, text=True, timeout=2).stdout.strip()
    except (OSError, subprocess.SubprocessError) as error:
      raise ComputerError("Could not determine the default browser") from error
    default = Gio.DesktopAppInfo.new(chosen) if chosen else None
    if len(argv) == 1 and default is not None and os.path.basename(default.get_executable() or "") in CHROMIUM:
      return [default.get_executable()]
    raise ComputerError("The default browser cannot open in a separate agent profile. Ask to use the person's screen")
  if program in CHROMIUM:
    if len(argv) == 1:
      return argv
    raise ComputerError("This browser entry has custom arguments. Ask to use the person's screen")
  if ("WebBrowser" in (app.get_categories() or "").split(";")
      or "x-scheme-handler/https" in (app.get_supported_types() or ())):
    raise ComputerError("This browser cannot open in a separate agent profile. Ask to use the person's screen")
  if app.get_boolean("Terminal"):
    return ["omarchy-launch-tui", f"--app-id={desktop_id.removesuffix('.desktop')}", *argv]
  return argv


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


def _runs_program(pid, program: str) -> bool:
  path = shutil.which(program)
  wanted = {os.path.realpath(path) if path else None, os.path.basename(program)}
  try:
    exe = os.readlink(f"/proc/{pid}/exe").removesuffix(" (deleted)")  # a program upgraded under a running copy
  except (OSError, TypeError):
    return False
  return exe in wanted or os.path.basename(exe) in wanted


def _running(program: str, *, agent_only: bool = False) -> dict | None:
  """Prefer an existing agent window, then look for the person's copy, including tray apps."""
  other = None
  for w in hypr.windows():
    # omarchy agent browser's Chromium has a profile of its own, so a launch never opens in it.
    if w["class"] != "omarchy-browser" and _runs_program(w.get("pid"), program):
      if w["workspace"] == hypr.AGENT_WORKSPACE:
        return w
      if other is None:
        other = w
  if agent_only:
    return None
  if other is not None or os.path.basename(program) in INTERPRETERS:
    return other  # many unrelated scripts run on one interpreter
  for entry in os.scandir("/proc"):
    try:
      if entry.name.isdigit() and entry.stat().st_uid == os.getuid() and _runs_program(entry.name, program):
        return {"class": os.path.basename(program), "title": "running without a window"}
    except OSError:
      continue
  return None


def launch(argv: list, hidden: bool, timeout: float = 15.0, own_profile: bool | None = None) -> dict:
  if argv[:1] == ["--"]:
    argv = argv[1:]
  if not argv:
    raise Usage("Give the command to launch, such as omawrite or chromium https://example.com")
  argv = command_line(argv, hidden if own_profile is None else own_profile)
  with _one_launch_at_a_time():
    return _launch(argv, hidden, timeout)


@contextlib.contextmanager
def _one_launch_at_a_time():
  """Launches overlap only one by one, so each takes the first new window as its own and no other's."""
  path = os.path.join(os.environ.get("XDG_RUNTIME_DIR") or "/tmp", "omarchy-computer-launch.lock")
  with open(path, "a") as lock:
    fcntl.flock(lock, fcntl.LOCK_EX)
    yield


def _launch(argv: list, hidden: bool, timeout: float) -> dict:
  if not shutil.which(argv[0]):
    raise ComputerError(f"Cannot launch {argv[0]}: command not found")
  if hidden:
    # Chromium launches use a separate profile on the agent's workspace.
    running = _running(argv[0], agent_only=os.path.basename(argv[0]) in CHROMIUM)
    if running:
      if running.get("workspace") == hypr.AGENT_WORKSPACE:
        raise ComputerError(f"{argv[0]} is already running on the agent's workspace, in {running['class']} "
                            f"{running['title']!r}: work in that window")
      raise ComputerError(f"{argv[0]} is already running, in {running['class']} {running['title']!r}, and a hidden "
                          "launch would open in that copy on the person's screen: work in that window, or ask the person")
  before = {w["address"] for w in hypr.windows()}
  command = shlex.join(argv)
  # Every process the launch starts inherits the tag, so the agent.lua window rule sends a window from a program
  # it hands over to (libreoffice to soffice.bin) to the agent's workspace too, for the minute the tag's time allows.
  tagged = ["env", f"OMARCHY_AGENT_LAUNCH={int(time.time())}", *argv] if hidden else argv
  legacy = f"[workspace {hypr.AGENT_WORKSPACE} silent] {shlex.join(tagged)}" if hidden else command
  hypr.dispatch(exec_lua(tagged, hidden), "exec", legacy)
  deadline = time.monotonic() + timeout
  while time.monotonic() < deadline:
    new = [w for w in hypr.windows() if w["address"] not in before]
    # Hidden, only a window on the agent's workspace is surely ours: one elsewhere may be the person's own.
    ours = [w for w in new if w["workspace"] == hypr.AGENT_WORKSPACE] if hidden else new
    if ours:
      if hidden:
        _make_current(ours[0])
      return {"launched": command, "window": ours[0]}
    time.sleep(0.2)
  elsewhere = [w for w in hypr.windows() if w["address"] not in before] if hidden else []
  note = (f"No new window appeared on the agent's workspace within {timeout:g}s. An app that was already running "
          "may have opened it on the person's screen instead; it was left there. Check omarchy agent computer windows"
          if elsewhere else f"No new window appeared within {timeout:g}s: it may still be starting. Check omarchy agent computer windows")
  return {"launched": command, "window": None, "note": note}


def _make_current(window: dict) -> None:
  """Commands without --window, and bare numbers, now mean the launched window, which has nothing listed yet."""
  from . import capture
  refs = capture.controls_file()
  partial = refs.with_name(f".{refs.name}.{os.getpid()}")
  partial.write_text(json.dumps({"address": window["address"], "pid": window.get("pid"), "elements": []}))
  os.replace(partial, refs)


def _notify(title: str, body: str, button: str) -> None:
  try:
    subprocess.run(["omarchy-notification-send", "-u", "critical", "-g", "󰚩", "--body-text", body,
                    title, "--action", button, "omarchy-agent-computer", "show"],
                   check=True, capture_output=True, timeout=10)
  except (OSError, subprocess.SubprocessError) as e:
    raise ComputerError(f"Could not notify the person: {e}")


def borrow(reason: str, timeout: float = 300.0) -> dict:
  """Ask the person to lend the screen, and return once they have put the agent's workspace up: the pointer
  verbs then reach the agent's windows, until they or the agent hide it again."""
  if not reason.strip():
    raise Usage("Say what you need the screen for")
  if not shown_on():
    _notify("Agent needs your screen", f"{reason}. Your pointer will move while it works: Super + U takes the screen back.", "Lend")
    deadline = time.monotonic() + timeout
    while not (lent := shown_on() is not None) and time.monotonic() < deadline:
      time.sleep(0.3)
    # Taken away either way: once lent, a click on the agent's window would land on it; once given up on, its Lend
    # button would put the workspace up for a request nobody is waiting on.
    subprocess.run(["omarchy-notification-dismiss", "Agent needs your screen"], capture_output=True, timeout=10)
    if not lent:
      return {"borrowed": False, "reason": reason}
  return {"borrowed": True, "reason": reason}


def ask(message: str, wait: bool = False, timeout: float = 600.0) -> dict:
  """Tell the person the agent needs them, with a button that shows the agent's workspace. With wait, return
  once they have shown it and hidden it again, or at the timeout."""
  if not message.strip():
    raise Usage("Say what you need from the person")
  _notify("Agent needs you", message, "Show")
  result = {"asked": message}
  if not wait:
    return result
  # Only a showing that starts after the ask counts, then its hiding: a workspace already up that the person
  # puts away may not have been looked at for this.
  deadline, hidden_since, seen = time.monotonic() + timeout, shown_on() is None, False
  while time.monotonic() < deadline:
    shown = shown_on() is not None
    if not shown:
      if seen:
        return {**result, "answered": True}
      hidden_since = True
    elif hidden_since:
      seen = True
    time.sleep(0.5)
  return {**result, "answered": False, "seen": seen}
