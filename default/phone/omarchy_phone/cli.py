"""The `omarchy phone <verb>` commands: short lines on stdout (JSON with --json), a reason on stderr,
and an exit status.

Exit statuses: 0 done, 1 failed, 2 bad arguments, 3 nothing (or more than one thing) matched.
"""

import argparse
import base64
import copy
import json
import os
import re
import sys
import time

from .errors import NotFound, PhoneError, Usage

ACTING = ("press", "open", "tap", "swipe", "scroll", "type", "key")

# Key names are Android's KEYCODE_ names; these are the ones people say differently.
ALIASES = {"recents": "APP_SWITCH", "backspace": "DEL", "delete": "FORWARD_DEL", "esc": "ESCAPE",
           "return": "ENTER", "up": "DPAD_UP", "down": "DPAD_DOWN", "left": "DPAD_LEFT", "right": "DPAD_RIGHT",
           "volumeup": "VOLUME_UP", "volumedown": "VOLUME_DOWN", "pageup": "PAGE_UP", "pagedown": "PAGE_DOWN"}
MODIFIERS = {"ctrl": 0x3000, "shift": 0x41, "alt": 0x12, "meta": 0x30000}
SHADES = {"notifications": "expand-notifications", "quicksettings": "expand-settings"}
# Any scheme opens its app, spotify:track:… as much as https://….
LINK = re.compile(r"^[a-z][a-z0-9+.-]*:\S+$", re.I)
# An intent or android-app link can start any activity with any extras, content: and file: hand over
# the phone's own files, and javascript: and data: run or make up a page in the browser.
REFUSED_SCHEMES = ("intent", "android-app", "content", "file", "javascript", "data")


class Parser(argparse.ArgumentParser):
  def error(self, message):
    raise Usage(f"{message}\n{self.format_usage().strip()}")


def _number(text: str) -> float:
  try:
    return float(text)
  except ValueError:
    raise argparse.ArgumentTypeError(f'"{text}" is not a number')


def _bounded(low: int, high: int):
  def parse(text: str) -> int:
    try:
      value = int(text)
    except ValueError:
      raise argparse.ArgumentTypeError(f'"{text}" is not a whole number')
    if not low <= value <= high:
      raise argparse.ArgumentTypeError(f"{value} is outside {low} to {high}")
    return value
  return parse


def _stdin_or(text: str) -> str:
  # Drop the newline `echo` ends with, which would otherwise be typed as an Enter.
  if text != "-":
    return text
  text = sys.stdin.read()
  return text.removesuffix("\r\n") if text.endswith("\r\n") else text.removesuffix("\n")


def parse_key(combo: str):
  """("SHADE", command) for the notification shade, else (KEYCODE name, meta state)."""
  *mods, key = combo.split("+")
  meta = 0
  for mod in mods:
    if mod.lower() not in MODIFIERS:
      raise Usage(f'"{mod}" is not a modifier in "{combo}" (ctrl, shift, alt, meta)')
    meta |= MODIFIERS[mod.lower()]
  if not re.fullmatch(r"[A-Za-z0-9_]+", key):
    raise Usage(f'"{combo}" is not a key, such as back, home, enter or ctrl+a')
  if key.lower() in SHADES and not mods:
    return "SHADE", SHADES[key.lower()]
  return ALIASES.get(key.lower().replace("_", ""), key.upper()), meta


def _parser(verb: str) -> Parser:
  p = Parser(prog=f"omarchy phone {verb}")
  if verb in ("status", "read"):
    if verb == "read":
      p.add_argument("--limit", type=_bounded(1, 1000000), default=20000)
  elif verb == "apps":
    p.add_argument("--find", help="only apps whose name or package contains this")
  elif verb == "open":
    p.add_argument("app", help="an app's name or package, or a link such as https://..., tel:... or geo:...")
  elif verb == "controls":
    p.add_argument("--find", help="only controls whose name or value contains this")
    p.add_argument("--role", help="only controls with this role, such as button or field")
    p.add_argument("--limit", type=_bounded(1, 6000), default=150)
    p.add_argument("--boxes", action="store_true", help="add each control's center in screen pixels")
  elif verb == "press":
    p.add_argument("control", help="a control's number from `controls`, or its name")
    p.add_argument("--role", help="only controls with this role, such as button")
    p.add_argument("--text", help="fill the field with this text instead (- reads stdin)")
    p.add_argument("--enter", action="store_true", help="then submit the field, as its keyboard's Enter does")
    p.add_argument("--long", action="store_true", help="long-press instead")
  elif verb == "screenshot":
    p.add_argument("--scale", type=_number, default=0.5, help="image pixels per screen pixel (default 0.5)")
    p.add_argument("--jpeg", action="store_true")
    p.add_argument("--out")
  elif verb == "tap":
    p.add_argument("x", type=_number)
    p.add_argument("y", type=_number)
    p.add_argument("--long", action="store_true", help="hold for a long press")
  elif verb == "swipe":
    for name in ("x1", "y1", "x2", "y2"):
      p.add_argument(name, type=_number)
    p.add_argument("--ms", type=_bounded(10, 10000), default=300, help="how long the swipe takes")
  elif verb == "scroll":
    p.add_argument("direction", choices=["down", "up", "left", "right"])
    p.add_argument("control", nargs="?", help="the list to scroll, by number or name (default: the largest)")
  elif verb == "type":
    p.add_argument("text", help="the text to type into the focused field (- reads stdin)")
  elif verb == "key":
    p.add_argument("keys", nargs="+", help="keys such as back, home, recents, enter, ctrl+a, notifications")
  elif verb == "send":
    p.add_argument("files", nargs="+", metavar="file", help="a file to put in the phone's Downloads")
  elif verb == "photo":
    p.add_argument("--last", type=_bounded(1, 100), default=1, metavar="N", help="the newest N, not only the newest")
    p.add_argument("--out", metavar="folder", help="the folder to save to (default: your Pictures)")
  else:
    raise Usage(f"Unknown verb {verb}")
  if verb in ACTING:
    p.add_argument("--no-changes", action="store_true", help="skip reporting what changed on screen (it still waits for it)")
  p.add_argument("--device", help="the phone's adb serial, when more than one is connected")
  p.add_argument("--json", action="store_true", help="print JSON, for programs")
  return p


def run(verb: str, argv: list):
  """The verb's result and whether to print it as JSON. Acting verbs add what changed on screen,
  unless --no-changes or --json (which reports only the action)."""
  from .device import Phone
  from . import screen

  a = _parser(verb).parse_args(argv)
  if verb == "key":
    for combo in a.keys:
      parse_key(combo)  # a bad key is a usage error before anything is asked of the phone
  if verb == "press" and a.enter and a.text is None:
    raise Usage("--enter goes with --text")
  if verb in ("send", "photo"):
    from . import files
    return getattr(files, verb)(a), a.json
  report = verb in ACTING and not a.json and not a.no_changes
  phone = Phone(a.device)
  try:
    # Read a screen that has stopped moving: since=-1 waits only while it is still changing.
    if verb not in ("status", "apps"):
      phone.call("settle", since=-1, first=0)
    before = screen.snapshot(phone.call("tree"), phone.state) if verb in ACTING else None
    target = getattr(a, "control", None)
    if verb in ("press", "scroll") and target and not target.isdigit():
      before = _await_control(phone, before, target, _role(verb, a))
    mark = phone.call("mark")["mark"] if verb in ACTING else 0
    result = _act(verb, a, phone, before)
    if verb == "open" and "package" in result["opened"]:
      _wait_for_front(phone, before["app"], result["opened"]["package"], result)
    # Settling even unreported keeps the next command from reading the screen this one left behind.
    if verb in ACTING:
      # What changed is counted from the last thing done, the tap after a press the app ignored.
      settled = phone.call("settle", since=result.pop("since", mark))
      if not settled["changed"] and verb == "scroll":
        result.setdefault("note", "Nothing moved: the list may be at its end.")
      elif not settled["changed"] and verb != "open":
        result.setdefault("note", "Nothing on screen changed yet. It may still be working: check again before repeating it.")
      elif not settled["settled"]:
        result.setdefault("note", "The screen was still changing. List the controls again before relying on it.")
    if report:
      after = screen.snapshot(phone.call("tree"), phone.state)
      result["changes"] = screen.changes(before, after)
      if verb == "open":
        result["changes"]["moved"] = True
        result["changes"]["controls"] = after["controls"]
  finally:
    phone.save()
  return result, a.json


def _act(verb: str, a, phone, before):
  from . import screen
  from .device import shell

  if verb == "status":
    info = phone.call("info")
    tree = phone.call("tree")
    return {"serial": phone.serial, "transport": "Wi-Fi" if ":" in phone.serial or "_adb" in phone.serial else "USB",
            **info, "app": screen.foreground(tree), "keyboard": any(w["type"] == "keyboard" for w in tree["windows"])}
  if verb == "apps":
    apps = sorted(phone.call("apps")["apps"], key=lambda x: x["name"].casefold())
    if a.find:
      apps = [x for x in apps if a.find.casefold() in x["name"].casefold() or a.find.casefold() in x["package"].casefold()]
    return {"apps": apps}
  if verb == "controls":
    snap = screen.snapshot(phone.call("tree"), phone.state)
    controls = [c for c in snap["controls"] if (not a.role or c["role"] == a.role) and (
      not a.find or a.find.casefold() in c["name"].casefold() or a.find.casefold() in c.get("value", "").casefold())]
    result = {"app": snap["app"], "controls": controls[:a.limit], "boxes": a.boxes}
    if len(controls) > a.limit:
      result["truncated"] = f"{len(controls) - a.limit} more: raise --limit, or narrow with --find or --role"
    if not snap["controls"]:
      result["hint"] = "No controls on screen. The phone may be asleep or locked: omarchy phone status"
    return result
  if verb == "read":
    return {"text": screen.read(phone.call("tree"), a.limit)}
  if verb == "screenshot":
    if not 0.05 <= a.scale <= 1:
      raise Usage("--scale goes from 0.05 to 1")
    shot = phone.call("screenshot", format="jpeg" if a.jpeg else "png", scale=a.scale, quality=80)
    from .device import state_dir
    path = a.out or os.path.join(state_dir(), "screenshot.jpg" if a.jpeg else "screenshot.png")
    with open(path, "wb") as f:
      f.write(base64.b64decode(shot["data"]))
    return {"path": path, "image": {"width": shot["width"], "height": shot["height"]},
            "width": shot["screenWidth"], "height": shot["screenHeight"], "scale": round(shot["width"] / shot["screenWidth"], 3)}

  screen.require_unlocked(phone.call("info"))
  if verb == "open":
    return _open(a.app, phone)
  if verb == "press":
    return _press(a, phone, before)
  if verb == "tap":
    phone.call("tap", x=a.x, y=a.y, hold=600 if a.long else 0)
    return {"tapped": {"x": a.x, "y": a.y, "long": a.long}}
  if verb == "swipe":
    phone.call("swipe", x1=a.x1, y1=a.y1, x2=a.x2, y2=a.y2, ms=a.ms)
    return {"swiped": {"from": {"x": a.x1, "y": a.y1}, "to": {"x": a.x2, "y": a.y2}}}
  if verb == "scroll":
    return _scroll(a, phone, before)
  if verb == "type":
    text = _stdin_or(a.text)
    via = phone.call("text", text=text)["via"]
    return {"typed": len(text), "via": via}
  keys = [parse_key(combo) for combo in a.keys]
  for name, meta in keys:
    if name != "SHADE":
      phone.call("key", name=name, meta=meta, check=True)  # every name known before any is pressed
  sent = []
  for combo, (name, meta) in zip(a.keys, keys):
    try:
      if name == "SHADE":
        screen.require_unlocked(phone.call("info"))  # cmd statusbar would open it over the lock screen
        shell(phone.serial, "cmd", "statusbar", meta)
      else:
        phone.call("key", name=name, meta=meta)
    except PhoneError as e:
      if sent:
        e.args = (f"Sent {' '.join(sent)}, then stopped at {combo}: {e}",)
      raise
    sent.append(combo)
  return {"keys": sent}


def _wait_for_front(phone, was: dict, package, result: dict, seconds: float = 6):
  """Until the app opened is in front, since `am start` returns before it has drawn anything.
  A link may open in the app already in front, so it waits only for the screen to settle."""
  from . import screen

  deadline = time.monotonic() + seconds
  while time.monotonic() < deadline:
    front = screen.foreground(phone.call("tree"))
    # An app can come back on a screen another package draws, as Settings does with its search.
    if front["package"] == package or (front["package"] and front != was):
      return
    time.sleep(0.1)
  result["note"] = f"It had not come to the front after {seconds:g}s."


def _am_failed(out: str) -> bool:
  # am echoes the intent, link and component included, so only its own Error lines count.
  return any(line.startswith("Error") for line in out.splitlines())


def _open(target: str, phone) -> dict:
  from .device import shell

  if target.lower().split(":", 1)[0].strip() in REFUSED_SCHEMES:
    raise Usage("omarchy phone open takes web, tel:, mailto:, geo: and app links, not "
                + ", ".join(s + ":" for s in REFUSED_SCHEMES) + " links")
  # An app named like a link, such as Radio:FM, is the app; a link with // never names one.
  if LINK.match(target) and ("://" in target or not any(x["name"].casefold() == target.casefold() for x in phone.call("apps")["apps"])):
    out = shell(phone.serial, "am", "start", "-a", "android.intent.action.VIEW", "-d", target)
    if _am_failed(out):
      raise PhoneError(f"Nothing on the phone opens {target}")
    return {"opened": {"link": target}}
  apps = phone.call("apps")["apps"]
  q = target.casefold()
  for test in (lambda x: x["name"].casefold() == q or x["package"].casefold() == q,
               lambda x: x["name"].casefold().startswith(q),
               lambda x: q in x["name"].casefold() or q in x["package"].casefold()):
    matches = {x["package"]: x for x in apps if test(x)}
    if len(matches) == 1:
      app = next(iter(matches.values()))
      out = shell(phone.serial, "am", "start", "-a", "android.intent.action.MAIN", "-c", "android.intent.category.LAUNCHER",
                  "-n", f"{app['package']}/{app['activity']}")
      if _am_failed(out):
        raise PhoneError(f"{app['name']} did not open: {out.strip().splitlines()[-1]}")
      return {"opened": {"name": app["name"], "package": app["package"]}}
    if matches:
      raise NotFound(f'{len(matches)} apps match "{target}". Name one exactly.', candidates=list(matches.values())[:12])
  raise NotFound(f'No app on the phone matches "{target}". See them with: omarchy phone apps')


def _role(verb: str, a):
  """The role a named control must have: a fill wants a field, a scroll a list."""
  if verb == "scroll":
    return "list"
  return a.role or ("field" if a.text is not None and not a.control.isdigit() else None)


def _await_control(phone, before, name: str, role, seconds: float = 1.5) -> dict:
  """A screen just opened can still be drawing what is named, so a name not there yet is
  looked for again for a moment. Only a miss pays for the wait."""
  from . import screen

  deadline = time.monotonic() + seconds
  while time.monotonic() < deadline:
    try:
      screen.find(before, name, role)
      return before
    except NotFound as e:
      if e.details:  # several match: waiting will not narrow it
        return before
    time.sleep(0.15)
    before = screen.snapshot(phone.call("tree"), phone.state)
  return before


def _act_on(phone, before, c, **args) -> dict:
  """Acts on control c, as long as it still shows what it showed. A screen sliding in draws no
  events to wait for, so a control caught moving is waited for until it holds still, once."""
  from . import screen

  try:
    return phone.call("act", key=c["key"], box=c["box"], says=before["says"][c["key"]], **args)
  except NotFound as e:
    if "moved" not in str(e):
      raise
  box = None
  for _ in range(10):
    time.sleep(0.1)
    now = screen.snapshot(phone.call("tree"), copy.deepcopy(phone.state))
    same = next((x for x in now["controls"] if x["key"] == c["key"]), None)
    if not same or now["app"] != before["app"] or now["says"][c["key"]] != before["says"][c["key"]] \
        or (same["id"], same["role"], same["name"], same.get("row")) != (c["id"], c["role"], c["name"], c.get("row")):
      raise NotFound("That control changed since it was listed. List the controls again.")
    if same["box"] == box:
      c.update(box=same["box"], center=same["center"])
      return phone.call("act", key=c["key"], box=c["box"], says=before["says"][c["key"]], **args)
    box = same["box"]
  raise NotFound("That control kept moving. List the controls again.")


def _press(a, phone, before) -> dict:
  from . import screen

  c = screen.find(before, a.control, _role("press", a))
  screen.check_pressable(c)
  if a.text is not None:
    if c["role"] != "field":
      raise PhoneError(f'{c["role"]} "{c["name"]}" is not a field to fill')
    if "password" in c.get("states", []):
      raise PhoneError(f'"{c["name"]}" takes a password. Ask the person to enter it.')
    text = _stdin_or(a.text)
    now = _act_on(phone, before, c, action="settext", text=text)
    if not now["done"]:
      raise PhoneError(f'"{c["name"]}" would not take text')
    if now["text"] != text:
      raise PhoneError(f'"{c["name"]}" now says {json.dumps(now["text"], ensure_ascii=False)}, not what was filled in')
    result = {"filled": {**c, "value": text}, "via": "action"}
    if a.enter:
      # Checked by the text just filled rather than its place or hint: filling a field often brings
      # up a clear button that narrows it, or changes its hint.
      entered = phone.call("act", key=c["key"], textIs=now["text"], action="imeenter")
      result["entered"] = entered["done"]
      if not entered["done"]:
        result["note"] = "The field did not take Enter. Look for a button to submit it."
    return result
  mark = phone.call("mark")["mark"]
  done = _act_on(phone, before, c, action="longclick" if a.long else "click")["done"]
  if done:
    return {"pressed": c, "via": "action"}
  # A view can handle the click and still answer that it did not. Tapping then would press
  # whatever it put in that spot, so the tap needs the same app with the control as it was, and
  # goes to where the control is now, which a screen still sliding in can have moved.
  # Anything else that changed, such as a count going up, means the press may have worked.
  settled = phone.call("settle", since=mark, first=600)
  now = screen.snapshot(phone.call("tree"), copy.deepcopy(phone.state))
  same = next((x for x in now["controls"] if x["key"] == c["key"]), None)
  if not settled["settled"] or now["app"] != before["app"] or not same or now["text"] != before["text"] \
      or [(x["key"], x.get("states"), x.get("value")) for x in now["controls"]] != \
         [(x["key"], x.get("states"), x.get("value")) for x in before["controls"]] \
      or now["says"] != before["says"]:
    return {"pressed": c, "via": "action", "note": "The app did not confirm the press, but the screen changed."}
  since = phone.call("mark")["mark"]
  phone.call("tap", x=same["center"]["x"], y=same["center"]["y"], hold=600 if a.long else 0)
  return {"pressed": c, "via": "tap", "since": since}


def _scroll(a, phone, before) -> dict:
  from . import screen

  # Android's scroll actions name no axis, and a swipe across a list's rows can archive or delete
  # one, so a list scrolls only the way its shape says it does: wider than tall is sideways.
  def runs_sideways(c):
    left, top, right, bottom = c["box"]
    return right - left > bottom - top

  def area(c):
    return (c["box"][2] - c["box"][0]) * (c["box"][3] - c["box"][1])

  sideways = a.direction in ("left", "right")
  lists = [c for c in before["controls"] if c["role"] == "list" and c["key"] in before["scrollable"]]
  if a.control:
    # A name looks among lists only, so a button sharing a list's name neither wins nor makes it ambiguous.
    try:
      target = screen.find(before, a.control, None if a.control.isdigit() else "list")
    except NotFound as missing:
      try:
        other = screen.find(before, a.control)
      except NotFound:
        raise missing
      if other["role"] == "list":
        raise missing
      raise PhoneError(f'{other["role"]} "{other["name"]}" is not a list to scroll')
    if target["role"] != "list" or target["key"] not in before["scrollable"]:
      raise PhoneError(f'{target["role"]} "{target["name"]}" is not a list to scroll')
    if runs_sideways(target) != sideways:
      raise PhoneError(f'list "{target["name"]}" scrolls {"sideways" if runs_sideways(target) else "up and down"}, not {a.direction}')
  else:
    target = max((c for c in lists if runs_sideways(c) == sideways), key=area, default=None)
    if not target and sideways and lists:
      raise PhoneError("Nothing on screen scrolls sideways, and a swipe across a list can archive or delete a row."
                       " To swipe on purpose: omarchy phone swipe")
  forward = a.direction in ("down", "right")
  if target and phone.call("act", key=target["key"], box=target["box"], says=before["says"][target["key"]],
                           action="scrollforward" if forward else "scrollbackward")["done"]:
    return {"scrolled": {"direction": a.direction, "list": target}}
  # A swipe within the list named, or the whole screen when none is: never across something else.
  if target:
    left, top, right, bottom = target["box"]
  else:
    info = phone.call("info")
    left, top, right, bottom = 0, 0, info["width"], info["height"]
  far, near = (0.75, 0.25) if forward else (0.25, 0.75)
  cx, cy = (left + right) / 2, (top + bottom) / 2
  if sideways:
    phone.call("swipe", x1=left + (right - left) * far, y1=cy, x2=left + (right - left) * near, y2=cy, ms=300)
  else:
    phone.call("swipe", x1=cx, y1=top + (bottom - top) * far, x2=cx, y2=top + (bottom - top) * near, ms=300)
  return {"scrolled": {"direction": a.direction, "list": target, "swiped": True}}


def main(argv: list) -> int:
  if not argv:
    print("Usage: omarchy phone <verb> [args]", file=sys.stderr)
    return 2
  verb, rest = argv[0], argv[1:]
  as_json = "--json" in rest  # for an error raised before the arguments are parsed
  try:
    result, as_json = run(verb, rest)
    if as_json:
      result.pop("boxes", None)
      indent = 2 if sys.stdout.isatty() else None
      print(json.dumps(result, ensure_ascii=False, indent=indent, separators=None if indent else (",", ":")))
    else:
      from .text import render
      print(render(verb, result))
  except PhoneError as e:
    print(str(e), file=sys.stderr)
    if e.details:
      if as_json:
        print(json.dumps(e.details, ensure_ascii=False), file=sys.stderr)
      else:
        from .text import candidates
        print(candidates(e.details), file=sys.stderr)
    return e.code
  except KeyboardInterrupt:
    return 130
  except Exception as e:  # still a reason on stderr and status 1, never a traceback
    print(f"omarchy phone {verb} failed: {type(e).__name__}: {e}", file=sys.stderr)
    return 1
  return 0
