"""The `omarchy agent computer <verb>` commands: short lines on stdout (JSON with --json), a reason on stderr,
and an exit status.

Exit statuses: 0 done, 1 failed, 2 bad arguments, 3 nothing (or more than one thing) matched.
"""

import argparse
import json
import os
import sys
import time

from .errors import ComputerError, Usage


class Parser(argparse.ArgumentParser):
  def error(self, message):
    raise Usage(f"{message}\n{self.format_usage().strip()}")


def _number(text: str) -> float:
  try:
    return float(text)
  except ValueError:
    raise argparse.ArgumentTypeError(f'"{text}" is not a number')


def _bounded(low: int, high: int, signed: bool = False):
  def parse(text: str) -> int:
    try:
      value = int(text)
    except ValueError:
      raise argparse.ArgumentTypeError(f'"{text}" is not a whole number')
    if not low <= (abs(value) if signed else value) <= high:
      raise argparse.ArgumentTypeError(f"{value} is outside {low} to {high}")
    return value
  return parse


# Whether standard input is this command's own, and not the requests serve.py reads.
STDIN = True


def _stdin_or(text: str) -> str:
  # Drop the newline `echo` ends with, which would otherwise be typed as an Enter.
  if text != "-":
    return text
  if not STDIN:
    raise Usage("Give the text itself: standard input carries the requests")
  text = sys.stdin.read()
  return text.removesuffix("\r\n") if text.endswith("\r\n") else text.removesuffix("\n")


def _typed_text(text: str) -> None:
  from . import keyboard
  if not text:
    raise Usage("Nothing to type")
  if any(char in keyboard.CONTROL_CHARS for char in text):
    raise Usage("Use key for Tab or Return, and press --text to fill a multiline field")


def _key_combos(combos: list) -> list:
  from . import keyboard
  parsed = [keyboard.parse_combo(combo) for combo in combos]
  for combo, (mods, key) in zip(combos, parsed):
    # A paste would hand what the person last copied, a password perhaps, to the agent.
    if ("Control" in mods and key == "v") or (key == "Insert" and "Shift" in mods):
      raise ComputerError(f"{combo} pastes the person's clipboard: type the text instead")
  return parsed


# Verbs that act, or default to a window: without --foreground they keep to the agent's own desktop.
IN_FOREGROUND = ("windows", "watch", "screenshot", "controls", "press", "read", "click", "click-at", "move", "scroll",
                 "drag", "type", "key", "sequence", "launch", "serve", "do")


def _sequence(text: str):
  try:
    steps = json.loads(text)
  except ValueError:
    raise Usage("Give the sequence as a JSON array of commands") from None
  if not isinstance(steps, list) or not 1 <= len(steps) <= 24:
    raise Usage("Give one to 24 steps, each an array starting with press, type or key")
  parsed = []
  for index, step in enumerate(steps, 1):
    if (not isinstance(step, list) or not step or any(not isinstance(word, str) for word in step)
        or step[0] not in ("press", "type", "key")):
      raise Usage(f"Step {index} needs a press, type or key command with its arguments")
    verb, *words = step
    try:
      args = _parser(verb, step=True).parse_args(words)
      if verb == "key":
        _key_combos(args.combos)
      if verb == "type":
        _typed_text(args.text)
      if verb == "press" and args.enter and args.text is None:
        raise Usage("--enter goes with --text")
    except ComputerError as error:
      error.args = (f"Step {index}: {error}",)
      raise
    if args.foreground or args.window is not None or args.json or args.no_changes or getattr(args, "text", None) == "-":
      raise Usage(f"Step {index}: pass the window and mode to sequence, and give text directly")
    parsed.append((verb, args))
  return parsed


def _goal(p: Parser, most: int) -> None:
  """What `do` takes, on the desktop and in the browser."""
  p.add_argument("goal", help="what to get done, in a sentence")
  p.add_argument("--url", help="an OpenAI-compatible address ending in /v1 (default: the running local model)")
  p.add_argument("--model", help="the model to ask for there")
  p.add_argument("--max-steps", type=_bounded(1, 200), default=most, help=f"stop after this many actions (default {most})")


def _parser(verb: str, step: bool = False) -> Parser:
  p = Parser(prog=f"omarchy agent computer {verb}", add_help=not step, allow_abbrev=False)
  window_help = ("a window address, or part of its class or title (default: the focused window on your own "
                 "desktop, or with --foreground the person's)")
  if verb in ("windows", "serve"):
    pass
  elif verb == "do":
    _goal(p, 40)
    p.add_argument("--window", help=window_help)
    p.add_argument("--url", help="an OpenAI-compatible address ending in /v1 (default: the running local model)")
    p.add_argument("--model", help="the model to ask for there")
    p.add_argument("--max-steps", type=_bounded(1, 200), default=40, help="stop after this many actions (default 40)")
  elif verb == "watch":
    p.add_argument("--window", help="follow this window until it leaves the watched desktop or closes")
  elif verb == "screenshot":
    p.add_argument("--window", nargs="?", const="", help=window_help)
    p.add_argument("--monitor")
    p.add_argument("--region", help="X,Y,W,H in desktop coordinates")
    p.add_argument("--crop", help="X,Y,W,H relative to the chosen window")
    p.add_argument("--scale", type=_number, default=1.0, help="image pixels per desktop pixel (default 1)")
    p.add_argument("--jpeg", action="store_true")
    p.add_argument("--out")
  elif verb == "controls":
    p.add_argument("--window", help=window_help)
    p.add_argument("--find", help="only controls whose name or value contains this")
    p.add_argument("--scroll", action="store_true", help="scroll a unique --find match into view if it is off screen")
    p.add_argument("--role", help="only controls with this role, such as button")
    p.add_argument("--limit", type=_bounded(1, 6000), default=150)
    p.add_argument("--boxes", action="store_true", help="add each control's center in desktop coordinates")
  elif verb == "press":
    p.add_argument("control", help="a control's number from `controls`, or its name")
    p.add_argument("--window", help=window_help)
    p.add_argument("--listed", action="store_true", help="use only the numbered control from this window's last listing")
    p.add_argument("--role", help="only controls with this role, such as \"push button\"")
    p.add_argument("--text", help="fill the field with this text instead (- reads stdin)")
    p.add_argument("--enter", action="store_true", help="press Enter in the field once the fill is checked")
    p.add_argument("--confirm", action="store_true", help="ask the person to confirm this action on their desktop")
  elif verb == "point":
    p.add_argument("control", nargs="?", help="a control's number from `controls`, or its name")
    p.add_argument("note", nargs="?", help="a few words to show beside it")
    p.add_argument("--window", help="a window address, or part of its class or title (default: the person's focused window)")
    p.add_argument("--listed", action="store_true", help="use only the numbered control from this window's last listing")
    p.add_argument("--role", help="only controls with this role, such as button")
    p.add_argument("--clear", action="store_true", help="take the note away")
    p.add_argument("--follow", help=argparse.SUPPRESS)  # how the shell keeps the note on its control
    p.add_argument("--foreground", action="store_true", help="the same without: a note is always on the person's screen")
  elif verb == "read":
    p.add_argument("--window", help=window_help)
    p.add_argument("--limit", type=_bounded(1, 1000000), default=20000)
  elif verb in ("click", "click-at", "move"):
    p.add_argument("x", type=_number)
    p.add_argument("y", type=_number)
    if verb in ("click", "click-at"):
      p.add_argument("--button", default="left", choices=["left", "right", "middle"])
      p.add_argument("--double", action="store_true")
    if verb == "click-at":
      p.add_argument("--shot", required=True, help="the recent window screenshot to measure this point from")
  elif verb == "scroll":
    p.add_argument("notches", type=_bounded(1, 100, signed=True), help="positive scrolls down (or right), negative up (or left)")
    p.add_argument("x", type=_number, nargs="?")
    p.add_argument("y", type=_number, nargs="?")
    p.add_argument("--horizontal", action="store_true")
  elif verb == "drag":
    for name in ("x1", "y1", "x2", "y2"):
      p.add_argument(name, type=_number)
    p.add_argument("--button", default="left", choices=["left", "right", "middle"])
    p.add_argument("--steps", type=_bounded(1, 200), default=12)
  elif verb == "type":
    p.add_argument("text", help="the text to type (- reads stdin)")
    p.add_argument("--window", help=window_help)
  elif verb == "key":
    p.add_argument("combos", nargs="+", help="combos such as ctrl+l, shift+Tab, Return, F5")
    p.add_argument("--window", help=window_help)
    p.add_argument("--confirm", action="store_true", help="ask the person to confirm a focused button or form submission")
  elif verb == "sequence":
    p.add_argument("steps", type=_sequence, help='JSON steps, for example [["type","hello"],["key","Return"]]')
    p.add_argument("--window", help=window_help)
  elif verb == "launch":
    p.add_argument("--app-id", help="launch an installed desktop entry by ID")
    p.add_argument("command", nargs=argparse.REMAINDER, help="the program and its arguments")
  elif verb in ("show", "hide"):
    pass
  elif verb == "borrow":
    p.add_argument("reason", help="what you need the screen for, in a few words")
    p.add_argument("--timeout", type=_bounded(1, 86400), default=300, help="seconds to wait (default 300)")
  elif verb == "ask":
    p.add_argument("message", help="what you need from the person")
    p.add_argument("--wait", action="store_true", help="return once they have looked at the agent's desktop and left it")
    p.add_argument("--timeout", type=_bounded(1, 86400), default=600, help="seconds to wait (default 600)")
  else:
    raise Usage(f"Unknown verb {verb}")
  if verb in IN_FOREGROUND:
    p.add_argument("--foreground", action="store_true",
                   help="drive the person's screen, their windows, keyboard and pointer, instead of your own desktop")
  if verb in ("windows", "controls", "read"):
    p.add_argument("--own", action="store_true", help="only observe windows on the agent desktop or agent workspace")
  if verb in ("press", "key", "type", "sequence"):
    p.add_argument("--no-changes", action="store_true", help="skip reporting what changed in the window")
  p.add_argument("--json", action="store_true", help="print JSON, for programs")
  return p


def run(verb: str, argv: list):
  """The verb's result and whether to print it as JSON. After press, key and type, unless --no-changes
  or --json (which reports only the action), it adds what changed in the window, saving a listing."""
  from . import hypr

  a = _parser(verb).parse_args(argv)
  if verb == "serve":
    from . import serve
    serve.run(a.foreground)
    return {}, a.json
  if verb == "do":
    from . import pilot
    return pilot.run(a), a.json
  if verb == "point":
    return _point(a), a.json
  from . import desktop
  a.host_bus = desktop.HOST_BUS or os.environ.get("DBUS_SESSION_BUS_ADDRESS")
  if getattr(a, "own", False) and a.foreground:
    raise Usage("Use either --own or --foreground")
  wanted, inside = getattr(a, "foreground", False), False
  # The agent's own desktop is an ordinary screen to these verbs; where it cannot run, they keep to the hidden workspace.
  if verb in IN_FOREGROUND and not wanted:
    inside = desktop.enter()
  saved = hypr.FOREGROUND, hypr.DESKTOP, hypr.SHOW_ACTIONS
  hypr.FOREGROUND, hypr.DESKTOP = wanted or inside, inside
  hypr.SHOW_ACTIONS = wanted or (not inside and verb in ("press", "click", "click-at", "scroll", "drag", "move"))
  try:
    if verb == "watch":
      from . import watch
      watch.run(a.window, a.json)
      return {}, a.json
    return _run(verb, a)
  finally:
    hypr.FOREGROUND, hypr.DESKTOP, hypr.SHOW_ACTIONS = saved


def _point(a) -> dict:
  from . import hypr, note
  if a.follow:
    note.follow(a.follow)
    return {}
  if a.clear != (a.control is None) or not a.clear and a.note is None:
    raise Usage("Give a control and a note, or --clear alone")
  if a.clear:
    return note.clear()
  saved, hypr.FOREGROUND = hypr.FOREGROUND, True
  try:
    return note.point(a.control, a.note, a.window, a.role, a.listed)
  finally:
    hypr.FOREGROUND = saved


def _run(verb: str, a):
  from . import hypr

  if verb == "key":
    from . import keyboard
    for combo in a.combos:
      keyboard.parse_combo(combo)  # a bad combo is a usage error before anything is asked of the desktop
  report = verb in ("press", "key", "type", "sequence") and not a.json and not a.no_changes
  shown = hypr.windows() if report else []
  focused_before = next((w for w in shown if w["focused"]), None)
  before = {w["address"] for w in shown}
  from . import a11y
  a11y.settling(report)
  failure = None
  try:
    result = _act(verb, a)
  except ComputerError as error:
    if verb != "sequence" or "_acted_on" not in error.details:
      raise
    failure = error
    result = error.details
  if report:
    try:
      result["changes"] = a11y.changes(result.get("_acted_on"), focused_before, before)
    except ComputerError as e:
      result["changes"] = {"unknown": str(e).split(". ")[0]}
    acted_on, changed = result.get("_acted_on") or {}, result["changes"]
    if (verb == "type" and acted_on.get("workspace") == hypr.AGENT_WORKSPACE and not acted_on.get("visible")
        and changed.get("new") == [] and not changed.get("gone")):
      changed["note"] = (changed.get("note", "") + " If read shows nothing typed either, this app ignores keys while your workspace is hidden: "
                         "fill a field with press <n> --text, or ask for the screen with omarchy agent computer borrow").strip()
  result.pop("_acted_on", None)
  if failure:
    raise failure
  return result, a.json


def _act(verb: str, a, guard=None):
  from . import hypr

  if verb == "windows":
    windows = hypr.windows()
    if a.own and not hypr.DESKTOP:
      windows = [w for w in windows if w["workspace"] == hypr.AGENT_WORKSPACE]
    return {"monitors": [{"name": m["name"], **hypr.monitor_box(m), "scale": m.get("scale", 1),
                          "focused": m.get("focused", False),
                          "workspace": (m.get("activeWorkspace") or {}).get("name")} for m in hypr.monitors()],
            "windows": windows, "cursor": hypr.cursor()}
  if verb == "screenshot":
    from . import capture
    return capture.screenshot(a.window, a.monitor, a.region, a.scale, a.out, a.jpeg, a.crop)
  if verb == "sequence":
    from . import keyboard
    window = hypr.find(a.window)
    hypr.may_act(window)
    for index, (name, step) in enumerate(a.steps, 1):
      if name == "press":
        continue
      try:
        combos = step.combos if name == "key" else []
        text = keyboard.checked_text(step.text) if name == "type" else None
        if window["workspace"] == hypr.AGENT_WORKSPACE:
          keyboard.resolve_window_keys(combos, text)
        elif combos:
          keyboard.resolve_keys(combos)
      except ComputerError as error:
        error.args = (f"Step {index}: {error}",)
        raise
    address = window["address"]
    stable = next((c.get("stableId") for c in hypr.clients() if c["address"] == address), None)

    def same_window():
      nonlocal attempted_action
      current = next((c for c in hypr.clients() if c["address"] == address), None)
      if current is None or current.get("pid") != window["pid"] or current.get("stableId") != stable:
        raise ComputerError("The sequence window was replaced")
      if not hypr.FOREGROUND and (current.get("workspace") or {}).get("name") != hypr.AGENT_WORKSPACE:
        raise ComputerError("The sequence window left the agent's workspace")
      attempted_action = True

    actions = []
    for index, (name, step) in enumerate(a.steps, 1):
      attempted_action = False
      step.window = address
      step.foreground = a.foreground
      step.host_bus = a.host_bus
      try:
        action = _act(name, step, guard=same_window)
      except ComputerError as error:
        error.args = (f"Step {index} stopped the sequence after {len(actions)} completed: {error}",)
        if actions or attempted_action:
          error.details.update(steps=actions, _acted_on=window)
        raise
      action.pop("_acted_on", None)
      actions.append({"verb": name, "result": action})
    return {"steps": actions, "_acted_on": window}
  if verb in ("controls", "press", "read"):
    from . import a11y
    if verb == "controls":
      result = a11y.controls(a.window, a.limit, a.find, a.role, a.scroll, own=a.own)
      result["boxes"] = a.boxes
      return result
    if verb == "read":
      return a11y.read(a.window, a.limit, own=a.own)
    if a.enter and a.text is None:
      raise Usage("--enter goes with --text")
    from .commitment import Confirmation
    return a11y.press(a.control, a.window, a.role, None if a.text is None else _stdin_or(a.text), a.enter,
                      Confirmation(a.confirm, a.host_bus), listed=a.listed, ready=guard)
  if verb in ("click", "click-at", "move", "scroll", "drag"):
    if verb == "scroll" and (a.x is None) != (a.y is None):
      raise Usage("Give both x and y, or neither")
    from . import pointer, workspace
    if verb == "click-at":
      from . import capture
      a.x, a.y, photographed = capture.screenshot_point(a.shot, a.x, a.y)
    allowed = None
    if not hypr.FOREGROUND:
      # Every point a drag passes, since what it carries is offered to each window under it.
      _lent([(a.x1, a.y1), *pointer.path(a.x1, a.y1, a.x2, a.y2, a.steps)] if verb == "drag" else [(a.x, a.y)])
      allowed = lambda: workspace.shown_on() is not None
    guard_point = None
    if verb == "click-at":
      def guard_point():
        capture.guard_screenshot_point(photographed, a.x, a.y)
    if verb in ("click", "click-at"):
      return pointer.click(a.x, a.y, a.button, 2 if a.double else 1, guard_point, allowed)
    if verb == "move":
      return pointer.move(a.x, a.y, allowed)
    if verb == "scroll":
      return pointer.scroll(a.notches, a.x, a.y, a.horizontal, allowed)
    return pointer.drag(a.x1, a.y1, a.x2, a.y2, a.button, a.steps, allowed)
  if verb in ("launch", "show", "hide", "ask", "borrow"):
    from . import workspace
    if verb == "launch":
      if a.app_id and a.command:
        raise Usage("Give either a desktop entry ID or a command")
      command = workspace.desktop_command(a.app_id, not a.foreground) if a.app_id else a.command
      return workspace.launch(command, not hypr.FOREGROUND, own_profile=not a.foreground)
    if verb == "borrow":
      return workspace.borrow(a.reason, a.timeout)
    if verb == "ask":
      return workspace.ask(a.message, a.wait, a.timeout)
    return workspace.show() if verb == "show" else workspace.hide()
  from . import keyboard
  window = hypr.find(a.window) if a.window is not None or not hypr.FOREGROUND else None
  if window is not None:
    hypr.may_act(window)
  acted_on = window or next((w for w in hypr.windows() if w["focused"]), None)
  combos, text = (a.combos, None) if verb == "key" else ([], _stdin_or(a.text))
  if text is not None:
    _typed_text(text)
  parsed = _key_combos(combos)
  from . import a11y
  hidden = window is not None and window["workspace"] == hypr.AGENT_WORKSPACE
  activations = {"Return", "KP_Enter", "space", "KP_Space"}
  confirm_keys = combos and (a.confirm or any(key in activations for _, key in parsed))
  if confirm_keys:
    if hidden:
      keyboard.resolve_window_keys(combos, None)
    else:
      keyboard.resolve_keys(combos)
  if hidden and not window["focused"]:
    # The agent's own windows get keys addressed to them, so the person keeps their focus.
    if guard is not None:
      guard()
    a11y.focus_for_keys(window, typing=bool(text))

  def send(combos, text, recheck_approval=None):
    if guard is not None:
      guard()
    a11y._acting(0.3, focus=True)

    def ready():
      if recheck_approval is not None:
        recheck_approval()
      if guard is not None:
        guard()
        if not hidden and hypr.active_address() != window["address"]:
          raise ComputerError("Focus left the sequence window")

    check = ready if guard is not None or recheck_approval is not None else None
    if window is not None and window["workspace"] == hypr.AGENT_WORKSPACE:
      return keyboard.send_to(window, combos, text, ready=check)
    return keyboard.send(combos, text, None if confirm_keys else window, ready=check,
                         recheck=32 if guard is not None else 0)

  def no_secret(target=None):
    target = target or acted_on
    if target is not None and (secret := a11y.focused_secret(target)):
      raise ComputerError(f'"{secret}" holds focus and takes a password or other secret: ask the person to type it themselves')

  if text:
    no_secret()
    return {**send([], text), "_acted_on": acted_on}
  typing = [not {"Control", "Mod1", "Mod4"} & set(mods) and key not in keyboard.SILENT and not keyboard.function_key(key)
            for mods, key in parsed]
  any_typing = any(typing)
  if not confirm_keys and guard is None and (not any_typing or (len(combos) == 1 and window is None and not hypr.DESKTOP)):
    if any_typing:
      no_secret()
    return {**send(combos, None), "_acted_on": acted_on}

  if confirm_keys:
    from .commitment import Confirmation
    confirmation = Confirmation(a.confirm, a.host_bus)
    if window is not None and not hidden:
      if guard is not None:
        guard()
      hypr.focus(window)
  elif guard is None and (hypr.DESKTOP or not hidden):
    if not hypr.DESKTOP:
      keyboard.resolve_keys(combos)
    if window is not None:
      hypr.focus(window)
      window = None

  def current():
    if confirm_keys and hidden:
      return hypr.find(window["address"])
    focused = next((w for w in hypr.windows() if w["focused"]), None)
    if guard is not None and (focused is None or focused["address"] != window["address"]):
      raise ComputerError("Focus left the sequence window")
    return focused

  for index, (combo, (_, key), types) in enumerate(zip(combos, parsed, typing)):
    if index and (types or key in activations or a.confirm):
      time.sleep(0.15)  # let the app report the focus set by the previous key
    if index and guard is not None and not hidden and not confirm_keys and hypr.active_address() != window["address"]:
      raise ComputerError("Focus left the sequence window")
    if types:
      no_secret(current() if confirm_keys or (guard is None and (hypr.DESKTOP or not hidden)) else None)
    recheck_approval = None
    if key in activations or a.confirm:
      recheck_approval = a11y.confirm_activation(
        current(), key in ("Return", "KP_Enter"), confirmation, current, shortcut=None if key in activations else combo,
      )
    send([combo], None, recheck_approval)
  return {"keys": combos, "_acted_on": acted_on}


def _lent(points: list) -> None:
  """Without --foreground the pointer moves only while the person has lent the screen, and only over your windows."""
  from . import hypr, workspace
  if not workspace.shown_on():
    raise ComputerError("The pointer is the person's, and nothing on your hidden workspace is clicked: press controls "
                        "instead, or when only the pointer will do, ask for the screen with omarchy agent computer borrow. Pass "
                        "--foreground only if the person asked you to work on their screen")
  wins = [w for w in hypr.windows() if w["visible"]]
  ours = [w for w in wins if w["workspace"] == hypr.AGENT_WORKSPACE]
  pinned = [w for w in wins if w["workspace"] != hypr.AGENT_WORKSPACE and w.get("pinned")]  # drawn over your workspace
  inside = lambda w, x, y: w["x"] <= x < w["x"] + w["width"] and w["y"] <= y < w["y"] + w["height"]
  for x, y in points:
    if x is None:
      raise Usage("Give the x and y to scroll at, on one of your windows")
    if not any(inside(w, x, y) for w in ours) or any(inside(w, x, y) for w in pinned):
      raise ComputerError(f"{x:g},{y:g} is not on one of your windows, and the pointer goes only there: the rest of "
                          "the screen is the person's")


def main(argv: list) -> int:
  if not argv:
    print("Usage: omarchy agent computer <verb> [args]", file=sys.stderr)
    return 2
  verb, rest = argv[0], argv[1:]
  # A region at negative coordinates starts with "-", which argparse would take for a flag.
  rest = [f"--region={rest[i + 1]}" if a == "--region" and i + 1 < len(rest) and rest[i + 1][:1] == "-" else a
          for i, a in enumerate(rest) if not (i and rest[i - 1] == "--region" and a[:1] == "-")]
  as_json = "--json" in rest  # for an error raised before the arguments are parsed
  try:
    result, as_json = run(verb, rest)
    if verb in ("watch", "serve"):
      return 0
    if verb == "do" and not as_json:
      print(result["answer"])
    elif as_json:
      result.pop("boxes", None)
      indent = 2 if sys.stdout.isatty() else None
      print(json.dumps(result, ensure_ascii=False, indent=indent, separators=None if indent else (",", ":")))
    elif result:  # nothing to tell of a note followed to its end
      from .text import render
      print(render(verb, result))
  except ComputerError as e:
    print(str(e), file=sys.stderr)
    shown = {k: v for k, v in e.details.items() if k != "absent"}  # absent only steers a numbered press
    if shown:
      if as_json:
        print(json.dumps(shown, ensure_ascii=False), file=sys.stderr)
      else:
        from .text import candidates, render
        if verb == "sequence" and "steps" in shown:
          partial = {key: shown.pop(key) for key in ("steps", "changes") if key in shown}
          print(render("sequence", partial), file=sys.stderr)
        if shown:
          print(candidates(shown), file=sys.stderr)
    return e.code
  except KeyboardInterrupt:
    return 130
  except Exception as e:  # still a reason on stderr and status 1, never a traceback
    print(f"omarchy agent computer {verb} failed: {type(e).__name__}: {e}", file=sys.stderr)
    return 1
  return 1 if verb == "do" and not result["done"] else 0
