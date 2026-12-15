"""The `omarchy agent browser` commands: the agent's own Chromium on its workspace, worked over the DevTools
protocol instead of the desktop. Short lines on stdout (JSON with --json), a reason on stderr, and the same
exit statuses as `omarchy agent computer`: 0 done, 1 failed, 2 bad arguments, 3 nothing (or several things) matched.
"""

import base64
import collections
import contextlib
import fcntl
import json
import os
import socket
import subprocess
import sys
import time
from pathlib import Path

from . import browserd
from .capture import image_size
from .cli import Parser, _bounded, _stdin_or
from .errors import ComputerError, NotFound, Usage
from .text import _q, control

PAGE_JS = Path(__file__).with_name("page.js").read_text()
WORLD = "omarchy"
SCHEMES = ("http://", "https://", "about:", "file://", "data:")


class Interrupted(Exception):
  """An event came that ends the wait for an answer, such as a dialog the page opened."""


class Connection:
  """A link to the helper that holds the browser, started on first use."""

  def __init__(self, start: bool = True, timeout: float = 30.0):
    self.home = browserd.home()
    self.started = False
    self.sock = self._connect(start, timeout)
    self.partial, self.lines, self.events, self.n = b"", collections.deque(), [], 0
    if self.started:
      self.call("Target.getTargets", timeout=60)  # a first start on a fresh machine takes a while to answer

  def _dial(self) -> socket.socket:
    s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    try:
      s.connect(str(self.home / "socket"))
    except OSError:
      s.close()
      raise
    return s

  def _connect(self, start: bool, timeout: float) -> socket.socket:
    try:
      return self._dial()
    except OSError:
      if not start:
        raise ComputerError("The agent's browser is not running: open a page with omarchy agent browser open <url>")
    env = dict(os.environ)
    package = str(Path(__file__).resolve().parent.parent)
    env["PYTHONPATH"] = package + (f":{env['PYTHONPATH']}" if env.get("PYTHONPATH") else "")
    with open(self.home / "log", "ab") as log:
      helper = subprocess.Popen([sys.executable, "-m", "omarchy_computer.browserd"], stdin=subprocess.DEVNULL,
                                stdout=log, stderr=log, start_new_session=True, env=env, cwd="/")
    self.started = True
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
      try:
        return self._dial()
      except OSError:
        pass
      if helper.poll() not in (None, 0):  # 0: another helper holds the lock and is starting the browser
        said = (self.home / "log").read_text(errors="replace").strip().splitlines()
        raise ComputerError(f"The agent's browser did not start: {said[-1] if said else 'no reason given'}")
      time.sleep(0.05)
    raise ComputerError(f"The agent's browser did not start within {timeout:g}s")

  def _message(self, deadline: float) -> dict | None:
    while not self.lines:
      left = deadline - time.monotonic()
      if left <= 0:
        return None
      self.sock.settimeout(left)
      try:
        chunk = self.sock.recv(1 << 20)
      except socket.timeout:
        return None
      if not chunk:
        raise ComputerError("The agent's browser closed")
      # Split once per chunk: taking one line at a time off the front copies the rest each time.
      *done, self.partial = (self.partial + chunk).split(b"\n")
      self.lines.extend(done)
    return json.loads(self.lines.popleft())

  def call(self, method: str, params: dict | None = None, session: str | None = None, timeout: float = 15.0,
           interrupt=None):
    self.n += 1
    message = {"id": self.n, "method": method, "params": params or {}}
    if session:
      message["sessionId"] = session
    self.sock.settimeout(timeout)  # not what the last wait for a message left
    self.sock.sendall(json.dumps(message).encode() + b"\n")
    deadline = time.monotonic() + timeout
    while True:
      reply = self._message(deadline)
      if reply is None:
        raise ComputerError(f"The browser did not answer {method} within {timeout:g}s")
      if reply.get("id") == self.n:
        if "error" in reply:
          raise ComputerError(f"The browser refused {method}: {(reply['error'] or {}).get('message', reply['error'])}")
        return reply.get("result", {})
      if "id" not in reply:
        self.events.append(reply)
        if interrupt and interrupt(reply):
          raise Interrupted()

  def pump(self, seconds: float) -> None:
    """Take in the events that arrive within seconds."""
    deadline = time.monotonic() + seconds
    while (event := self._message(deadline)) is not None:
      if "id" not in event:
        self.events.append(event)


def _state(home: Path) -> dict:
  try:
    return json.loads((home / "tabs.json").read_text())
  except (OSError, ValueError):
    return {}


def _save_state(home: Path, state: dict) -> None:
  partial = home / f".tabs.{os.getpid()}"
  partial.write_text(json.dumps(state))
  os.replace(partial, home / "tabs.json")


def pages(conn: Connection) -> list:
  """The browser's tabs in the order they were first seen, so a tab keeps its number."""
  found = [t for t in conn.call("Target.getTargets")["targetInfos"]
           if t["type"] == "page" and not t["url"].startswith(("devtools://", "chrome-extension://"))]
  state = _state(conn.home)
  order = [i for i in state.get("order", []) if any(t["targetId"] == i for t in found)]
  order += [t["targetId"] for t in found if t["targetId"] not in order]
  seen = [i for i in state.get("seen", []) if i in order]
  if order != state.get("order") or seen != state.get("seen", []):
    state["order"], state["seen"] = order, seen
    _save_state(conn.home, state)
  return sorted(found, key=lambda t: order.index(t["targetId"]))


FOLLOWED = []  # a tab this command moved to because the last action opened it late


class Tab:
  """The current tab, through the helper's session for it and an isolated world of the agent's own."""

  def __init__(self, conn: Connection, target: dict | None = None):
    self.conn = conn
    implicit = target is None
    if target is None:
      tabs = pages(conn)
      current = _state(conn.home).get("current")
      deadline = time.monotonic() + 3
      while not tabs and time.monotonic() < deadline:  # a browser just started has not shown its tab yet
        time.sleep(0.1)
        tabs = pages(conn)
      target = next((t for t in tabs if t["targetId"] == current), tabs[0] if tabs else None)
      if target is None:
        created = conn.call("Target.createTarget", {"url": "about:blank"})["targetId"]
        target = next(t for t in pages(conn) if t["targetId"] == created)
    # A tab a page opened after the last command returned becomes current now, as it would have then.
    self.followed = None
    # Choosing a tab by name sets aside any the page opened meanwhile; they stay listed in tabs.
    opened = conn.call("omarchy.opened", {})["opened"]
    if opened and implicit:
      newest = next((t for t in pages(conn) if t["targetId"] == opened[-1]), None)
      if newest:
        target = self.followed = newest
        FOLLOWED.append(newest)
    self.target = target
    self.session = conn.call("omarchy.session", {"targetId": target["targetId"]})["sessionId"]
    self.context = None
    self.choose()

  def choose(self) -> None:
    state = _state(self.conn.home)
    if state.get("current") != self.target["targetId"]:
      state["current"] = self.target["targetId"]
      _save_state(self.conn.home, state)

  def call(self, method: str, params: dict | None = None, timeout: float = 15.0, interrupt=None):
    return self.conn.call(method, params, self.session, timeout, interrupt)

  def _dialog(self, event: dict) -> bool:
    return event.get("sessionId") == self.session and event.get("method") == "Page.javascriptDialogOpening"

  def dialog(self) -> dict | None:
    self.conn.pump(0)
    return self.conn.call("omarchy.dialog", {"sessionId": self.session})["dialog"]

  def input(self, method: str, params: dict, timeout: float = 15.0):
    """Send input or a navigation, stopping at a dialog it opens, such as a page asking whether to leave:
    the page answers only once the dialog is closed."""
    return self.conn.call(method, params, self.session, timeout, interrupt=self._dialog)

  def frame(self, interrupt=None) -> str:
    return self.call("Page.getFrameTree", interrupt=interrupt)["frameTree"]["frame"]["id"]

  def js(self, expression: str, timeout: float = 15.0, acts: bool = False):
    """Evaluate in the agent's world, installing its script first on a page that does not have it yet. The
    tab's numbers carry on from where its last page left off, so no number ever means two controls."""
    state = _state(self.conn.home)
    base = state.get("top", {}).get(self.target["targetId"], 0)
    wrapped = (f"window.__omarchyBase = {int(base)};\n{PAGE_JS}\n;"
               f"Promise.resolve({expression}).then(r => ({{r, top: window.__omarchy.top()}}))")
    interrupt = self._dialog if acts else None
    for attempt in (1, 2):
      if self.context is None:
        self.context = self.call("Page.createIsolatedWorld", {"frameId": self.frame(interrupt), "worldName": WORLD},
                                 timeout, interrupt)["executionContextId"]
      try:
        # One that acts on the page runs its handlers, which may open a dialog: that ends the wait, as for input.
        reply = self.call("Runtime.evaluate", {"expression": wrapped, "contextId": self.context, "returnByValue": True,
                                               "awaitPromise": True}, timeout, interrupt)
      except ComputerError as e:
        if attempt == 1 and "context" in str(e).lower():
          self.context = None  # the page moved on to a new document
          continue
        raise
      if "exceptionDetails" in reply:
        details = reply["exceptionDetails"]
        text = (details.get("exception") or {}).get("description") or details.get("text", "")
        if attempt == 1 and "context" in text.lower():
          self.context = None
          continue
        raise ComputerError(f"The page's script failed: {text.splitlines()[0] if text else 'no reason given'}")
      value = reply["result"].get("value") or {}
      top = value.get("top") or 0
      if top > base:
        state = _state(self.conn.home)
        state.setdefault("top", {})[self.target["targetId"]] = top
        _save_state(self.conn.home, state)
      return value.get("r")
    raise ComputerError("The page kept changing under the command: try again")

  def page(self) -> dict:
    return self.js("window.__omarchy.page()")


def _key(combo: str) -> dict:
  """A combo such as ctrl+l, shift+Tab or Return, as a DevTools key event."""
  if combo == "+" or combo.endswith("++"):
    mods, key = (combo[:-2].split("+") if combo[:-2] else []), "+"
  else:
    *mods, key = combo.split("+")
  if not key or any(not m for m in mods):
    raise Usage(f'"{combo}" is not a key combo, such as ctrl+l, shift+Tab or Return')
  bits = 0
  for mod in mods:
    bit = {"ctrl": 2, "control": 2, "alt": 1, "shift": 8, "super": 4, "meta": 4}.get(mod.lower())
    if bit is None:
      raise Usage(f'"{mod}" in {combo} is not a modifier: use ctrl, alt, shift or super')
    bits |= bit
  named = {"return": ("Enter", "Enter", 13, "\r"), "enter": ("Enter", "Enter", 13, "\r"), "tab": ("Tab", "Tab", 9, None),
           "escape": ("Escape", "Escape", 27, None), "esc": ("Escape", "Escape", 27, None),
           "backspace": ("Backspace", "Backspace", 8, None), "delete": ("Delete", "Delete", 46, None),
           "space": (" ", "Space", 32, " "), "up": ("ArrowUp", "ArrowUp", 38, None), "down": ("ArrowDown", "ArrowDown", 40, None),
           "left": ("ArrowLeft", "ArrowLeft", 37, None), "right": ("ArrowRight", "ArrowRight", 39, None),
           "home": ("Home", "Home", 36, None), "end": ("End", "End", 35, None), "pageup": ("PageUp", "PageUp", 33, None),
           "page_up": ("PageUp", "PageUp", 33, None), "pagedown": ("PageDown", "PageDown", 34, None),
           "page_down": ("PageDown", "PageDown", 34, None), "insert": ("Insert", "Insert", 45, None)}
  named.update({f"f{i}": (f"F{i}", f"F{i}", 111 + i, None) for i in range(1, 13)})
  lower = key.lower()
  if lower in named:
    name, code, vk, text = named[lower]
  elif len(key) == 1:
    upper = key.upper()
    name = upper if bits & 8 and key.isalpha() else key
    code = f"Key{upper}" if key.isascii() and key.isalpha() else f"Digit{key}" if key.isdigit() else ""
    vk = ord(upper) if key.isascii() and key.isalnum() else 0
    text = name
  else:
    raise Usage(f'"{key}" in {combo} is not a key this knows: use a character or a name such as Return, Tab or Down')
  # The clipboard is the person's, shared with the agent's browser: a paste would hand theirs to the page, and a
  # copy or cut would replace it, or carry a masked secret out of its field.
  if (bits & 2 and lower in ("c", "x", "v")) or (lower == "insert" and bits & (2 | 8)) or (lower == "delete" and bits == 8):
    raise ComputerError(f"{combo} uses the clipboard, which is the person's: type the text instead")
  event = {"key": name, "code": code, "windowsVirtualKeyCode": vk, "modifiers": bits}
  if text and not bits & (2 | 1 | 4):
    event["text"] = text
  commands = {"a": "selectAll", "z": "undo", "y": "redo"}
  if bits == 2 and lower in commands:
    event["commands"] = [commands[lower]]
  elif bits == 2 | 8 and lower == "z":
    event["commands"] = ["redo"]
  return event


def _writes(event: dict) -> bool:
  """Whether a key puts text in the focused field: a character, or a paste by any shortcut."""
  return ("text" in event or "paste" in event.get("commands", []) or
          (event["key"].lower() == "v" and event["modifiers"] & 2) or (event["key"] == "Insert" and event["modifiers"] == 8))


SECRET_FOCUS = ("The page's focus is on a password or other secret field, or inside a frame or closed component that may hold one, which "
                "is never typed into: ask the person to enter it")


def _send_keys(tab: Tab, combos: list, guard: bool = False) -> None:
  events = [_key(c) for c in combos]  # every combo is checked before the first is sent
  try:
    for event in events:
      # Looked at before each key that writes, since a key before it (Tab) can move focus to a secret field.
      if guard and _writes(event) and _secret_focused(tab):
        raise ComputerError(SECRET_FOCUS)
      tab.input("Input.dispatchKeyEvent", {**event, "type": "keyDown" if "text" in event else "rawKeyDown"})
      tab.input("Input.dispatchKeyEvent", {k: v for k, v in {**event, "type": "keyUp"}.items() if k not in ("text", "commands")})
  except Interrupted:
    pass  # a dialog opened: the report says so


def _url(text: str) -> str:
  text = text.strip()
  if text.startswith(SCHEMES):
    return text
  if " " in text or not text:
    raise Usage(f'"{text}" is not a URL: give one such as example.com or https://example.com/page')
  if "://" in text:
    raise Usage(f"{text.split('://')[0]} addresses are not opened: use http or https")
  return ("http://" if text.startswith(("localhost", "127.0.0.1")) else "https://") + text


class Watch:
  """What an action did to the tab: a new page, a new tab, a dialog, or changed controls."""

  def __init__(self, tab: Tab):
    self.tab = tab
    self.before = tab.js("window.__omarchy.list({shown: false})")
    self.tabs = {t["targetId"] for t in pages(tab.conn)}
    self.mark = len(tab.conn.events)

  def _mine(self, method: str) -> list:
    return [e for e in self.tab.conn.events[self.mark:]
            if e.get("method") == method and e.get("sessionId") == self.tab.session]

  def report(self, settle: bool = True) -> dict:
    conn, tab = self.tab.conn, self.tab
    conn.pump(0.1)
    # A dialog first: while it is open the page answers nothing, whatever else the action started.
    dialog = tab.dialog()
    if dialog:
      return {"dialog": dialog}
    if self._mine("Page.frameRequestedNavigation") or self._mine("Page.frameStartedLoading"):
      note = wait_loaded(tab, self.mark)
      return _after_load(tab, note, navigated=True)
    opened = [t for t in pages(conn) if t["targetId"] not in self.tabs]
    if opened:
      new = Tab(conn, opened[-1])
      note = wait_loaded(new, len(conn.events), started=False)
      return _after_load(new, note, new_tab=True)
    if settle:
      try:
        tab.js("window.__omarchy.settle(150, 2000)", timeout=5, acts=True)
      except (ComputerError, Interrupted):
        pass
    dialog = tab.dialog()
    if dialog:
      return {"dialog": dialog}
    if self._mine("Page.frameStartedLoading"):
      note = wait_loaded(tab, self.mark)
      return _after_load(tab, note, navigated=True)
    # Compare against both pre-action controls and the last labels actually shown, and only mark controls
    # printed to the agent (at most 40) so a silently renamed button never gets approved behind its back.
    after = tab.js("window.__omarchy.list({shown: false, check: true})")
    _seen(tab)
    was = {e["n"]: e for e in self.before["controls"]}
    changed, now_ids = [], set()
    for e in after["controls"]:
      stale = e.pop("stale", False)
      now_ids.add(e["n"])
      if stale or was.get(e["n"]) != e:
        changed.append(e)
    gone = [e for n, e in was.items() if n not in now_ids]
    if changed:
      tab.js(f"window.__omarchy.markAll({json.dumps([[e['n'], e['role'], e['name']] for e in changed[:40]])})")
    result = {"page": {"title": after["title"], "url": after["url"]}, "new": changed, "gone": gone,
              "same": len(now_ids) - len(changed)}
    if after["url"] != self.before["url"]:
      result["moved"] = True
    return result


def _followed(tab: Tab, result: dict) -> dict:
  """A tab the action opened becomes the current tab, whether or not the change report said so. One it
  opens later is followed by the next command."""
  tab.conn.pump(0.1)
  opened = tab.conn.call("omarchy.opened", {})["opened"]
  if opened and not (result.get("changes") or {}).get("new_tab"):
    newest = next((t for t in pages(tab.conn) if t["targetId"] == opened[-1]), None)
    if newest:
      Tab(tab.conn, newest)  # made current
      result["new_tab"] = {"title": newest.get("title", ""), "url": newest.get("url", "")}
  return result


def _seen(tab: Tab) -> None:
  """Record that the agent has been shown this tab's controls."""
  state = _state(tab.conn.home)
  seen = state.setdefault("seen", [])
  if tab.target["targetId"] not in seen:
    seen.append(tab.target["targetId"])
    _save_state(tab.conn.home, state)


def _unseen_refused(tab: Tab, what: str = "List its controls before acting in it") -> None:
  """Pressing, typing or closing happens only in a tab whose controls the agent has been shown, whichever way it
  became current: a page's late popup, or the tab left once the current one closed."""
  if tab.target["targetId"] not in _state(tab.conn.home).get("seen", []):
    raise ComputerError(f'The current tab is one the agent has not looked at yet: {_q(tab.target.get("title", ""))} '
                        f'{tab.target.get("url", "")}. {what}',
                        new_tab={"title": tab.target.get("title", ""), "url": tab.target.get("url", "")})


def _file_noted(tab: Tab, result: dict) -> dict:
  """Say when this tab's page asked for a file, which the browser holds rather than shows. The helper keeps
  the ask until a command looks, so one made late is told by the next command."""
  tab.conn.pump(0.05)
  if tab.conn.call("omarchy.asked", {"sessionId": tab.session})["asked"]:
    result["asked"] = "The page asked for a file to upload, which is the person's to choose: ask them"
  return result


def _secret_focused(tab: Tab) -> bool:
  if tab.js("window.__omarchy.secretFocused()"):
    return True
  # A closed shadow root hides where keys go: the page shows only its host as focused, so one is not typed into.
  found = tab.call("Runtime.evaluate", {"contextId": tab.context, "expression": "(() => { let e = document.activeElement; "
                   "while (e && e.shadowRoot && e.shadowRoot.activeElement) e = e.shadowRoot.activeElement; return e })()"})
  handle = found.get("result", {}).get("objectId")
  if not handle:
    return False
  try:
    node = tab.call("DOM.describeNode", {"objectId": handle, "depth": 1, "pierce": True})["node"]
  finally:
    tab.call("Runtime.releaseObject", {"objectId": handle})
  return any(r.get("shadowRootType") == "closed" for r in node.get("shadowRoots", []))


def _dialog_noted(tab: Tab, result: dict, reported: bool) -> dict:
  """Without a change report, still say when the action left a dialog open."""
  if not reported:
    dialog = tab.conn.call("omarchy.dialog", {"sessionId": tab.session})["dialog"]
    if dialog:
      result["dialog"] = dialog
  return result


def wait_loaded(tab: Tab, mark: int, started: bool = True, timeout: float = 20.0) -> str | None:
  """Wait for the tab's page to finish loading; stops immediately if a dialog opens."""
  conn, deadline = tab.conn, time.monotonic() + timeout
  tab.context = None
  while time.monotonic() < deadline:
    if tab.dialog():
      return None
    done = [e for e in conn.events[mark:] if e.get("sessionId") == tab.session
            and e.get("method") in ("Page.loadEventFired", "Page.frameStoppedLoading")]
    if done:
      break
    if not started:
      try:
        if tab.js("document.readyState", timeout=min(1.0, max(0.5, deadline - time.monotonic())), acts=True) == "complete":
          break
      except Interrupted:
        return None
      except ComputerError:
        pass
    conn.pump(0.1)
  else:
    return f"The page was still loading after {timeout:g}s: what is listed may change"
  if tab.dialog():
    return None
  try:
    tab.js("window.__omarchy.settle(150, 1500)", timeout=5, acts=True)
  except (ComputerError, Interrupted):
    pass
  return None


def _after_load(tab: Tab, note: str | None = None, **extra) -> dict:
  """List the tab's controls after a load, or report a dialog if one opened and blocked scripts."""
  dialog = tab.dialog()
  if dialog:
    return {"dialog": dialog}
  return {**fresh(tab), **extra, **({"note": note} if note else {})}


def fresh(tab: Tab, **opts) -> dict:
  """The tab's controls as shown to the agent."""
  listing = tab.js(f"window.__omarchy.list({json.dumps(opts)})")
  _seen(tab)
  return listing


def _target(tab: Tab, control: str, role: str | None) -> int:
  """The number of the control meant by a number or a name."""
  if control.isascii() and control.isdigit() and role is None:
    n = int(control)
    if tab.js(f"window.__omarchy.describe({n})") is None:
      raise NotFound(f"Control {n} is no longer on the page: list the controls again")
    return n
  found = tab.js(f"window.__omarchy.list({json.dumps({'find': control, 'role': role or '', 'limit': 100000, 'shown': False})})")["controls"]
  wanted = control.casefold()
  # By name only: --find also matches values, and a field holding the words is not the control named so.
  for kind in (lambda e: e["name"].casefold() == wanted, lambda e: e["name"].casefold().startswith(wanted),
               lambda e: wanted in e["name"].casefold()):
    matches = [e for e in found if kind(e)]
    if len(matches) == 1:
      tab.js(f"window.__omarchy.mark({matches[0]['n']}, {json.dumps(matches[0]['role'])}, {json.dumps(matches[0]['name'])})")
      return matches[0]["n"]
    if matches:
      raise NotFound(f'"{control}" matches {len(matches)} controls: press one by its number',
                     candidates=matches[:20])
  raise NotFound(f'No control on the page is named "{control}"' + (f" with role {role}" if role else ""))


def _aim(tab: Tab, n: int, scroll: bool = True) -> dict:
  aim = tab.js(f"window.__omarchy.aim({n}, {json.dumps(scroll)})")
  if aim.get("gone"):
    raise NotFound(f"Control {n} is no longer on the page: list the controls again")
  if aim.get("changed"):
    was, now = aim["changed"]["was"], aim["changed"]["now"]
    raise NotFound(f'Control {n} now reads {now["role"]} {_q(now["name"])}, not {was["role"]} {_q(was["name"])} as '
                   "listed: list the controls again", control=now)
  return aim


def _click(tab: Tab, n: int) -> dict:
  aim = _aim(tab, n)
  # Looked at again once the page has answered the scroll, so a banner it slides in is seen, not clicked.
  try:
    tab.js("new Promise(r => setTimeout(r, 50))", timeout=3)  # not a frame: a hidden window draws none
  except ComputerError:
    pass
  aim = _aim(tab, n, scroll=False)
  what = aim.get("control") or {}
  label = f'{what.get("role", "control")} {_q(what.get("name", ""))}'
  if "disabled" in what.get("states", []):
    raise ComputerError(f"{label} is disabled")
  if aim.get("hidden") or aim.get("offscreen"):
    raise ComputerError(f"{label} is not shown on the page, so it cannot be pressed")
  if aim.get("unpressable"):
    raise ComputerError(f"{label} does not take a press at its middle, which would land on what holds it instead")
  if what.get("role") == "file":
    raise ComputerError(f"{label} uploads a file, which is the person's to choose: ask them")
  if aim.get("covered"):
    over = aim["covered"]
    raise ComputerError(f'{label} is covered by {over.get("role", "something")} {_q(over.get("name", ""))}: '
                        "deal with that first, such as a cookie banner or a dialog", covering=over)
  # No move first: a hidden window draws no frames, and a move waits for one.
  try:
    for kind in ("mousePressed", "mouseReleased"):
      tab.input("Input.dispatchMouseEvent", {"type": kind, "x": aim["x"], "y": aim["y"], "button": "left", "clickCount": 1})
  except Interrupted:
    pass  # a dialog opened: the report says so
  return what


def press(tab: Tab, control: str, role: str | None, text: str | None, enter: bool, report: bool) -> dict:
  n = _target(tab, control, role)
  _aim(tab, n, scroll=False)  # a control that reads differently from its listing is refused before anything
  watch = Watch(tab) if report else None
  if text is None:
    result = {"pressed": _click(tab, n)}
  else:
    result = fill(tab, n, text, enter)
  if watch:
    result["changes"] = watch.report()
  return result


def fill(tab: Tab, n: int, text: str, enter: bool) -> dict:
  _aim(tab, n)
  try:
    tab.js("new Promise(r => setTimeout(r, 50))", timeout=3)
  except ComputerError:
    pass
  aim = _aim(tab, n, scroll=False)  # as it reads once in view: scrolling it there can change it
  what = aim["control"]
  label = f'{what["role"]} {_q(what["name"])}'
  if aim.get("covered"):
    over = aim["covered"]
    raise ComputerError(f'{label} is covered by {over.get("role", "something")} {_q(over.get("name", ""))}: '
                        "deal with that first, such as a cookie banner or a dialog", covering=over)
  if what.get("role") == "file":
    raise ComputerError(f"{label} uploads a file, which is the person's to choose: ask them")
  if "secret" in what.get("states", []):
    raise ComputerError(f"{label} takes a password or other secret, which is never filled in: ask the person to enter it")
  if "disabled" in what.get("states", []):
    raise ComputerError(f"{label} is disabled")
  try:
    chosen = tab.js(f"window.__omarchy.choose({n}, {json.dumps(text)})", acts=True)
  except Interrupted:
    return {"filled": what, "note": "The page opened a dialog when the option was chosen"}
  if chosen is not None:
    if "disabled" in chosen:
      raise ComputerError(f'{label} option {_q(chosen["disabled"])} is disabled',
                          candidates=[{"option": o} for o in chosen["options"]])
    if "options" in chosen:
      raise NotFound(f"{label} has no option {_q(text)}", candidates=[{"option": o} for o in chosen["options"]])
    return {"filled": tab.js(f"window.__omarchy.describe({n})")}
  if "editable" not in what.get("states", []):
    raise ComputerError(f"{label} is not a field that takes text: press it instead")
  try:
    took = tab.js(f"window.__omarchy.focus({n})", acts=True)
  except Interrupted:
    return {"filled": what, "note": "The page opened a dialog when the field was focused, so nothing was typed"}
  if not took:
    _click(tab, n)
    if not tab.js(f"window.__omarchy.focused({n})"):
      raise ComputerError(f"{label} did not take focus, so nothing was typed")
  # Looked at again where the keys will go: a page can make a field secret, or move focus, when it is focused.
  for step in ("select", "type"):
    if not tab.js(f"window.__omarchy.focused({n})"):
      raise ComputerError(f"The page moved focus away from {label}, so nothing was typed")
    if _secret_focused(tab):
      raise ComputerError(SECRET_FOCUS)
    if step == "select":
      _send_keys(tab, ["ctrl+a"])
  try:
    if text:
      tab.input("Input.insertText", {"text": text})
    else:
      _send_keys(tab, ["Delete"])
  except Interrupted:
    return {"filled": what, "note": "The page opened a dialog while the field was filled"}
  if tab.conn.call("omarchy.dialog", {"sessionId": tab.session})["dialog"]:
    return {"filled": what, "note": "The page opened a dialog while the field was filled"}
  reads = tab.js(f"window.__omarchy.value({n})")
  if reads is not None and reads.rstrip() != text.rstrip():
    shown = reads if len(reads) <= 200 else reads[:200] + "…"
    raise ComputerError(f'{label} reads "{shown}" after filling it, not the text given')
  result = {"filled": tab.js(f"window.__omarchy.describe({n})")}
  if enter:
    if not tab.js(f"window.__omarchy.focused({n})"):
      result["note"] = "Enter was not sent: the field lost focus after the fill"
    else:
      _send_keys(tab, ["Return"])
      result["entered"] = True
  return result


def _parser(verb: str) -> Parser:
  p = Parser(prog=f"omarchy agent browser {verb}")
  if verb == "open":
    p.add_argument("url")
    p.add_argument("--new-tab", action="store_true", help="open it in a new tab instead of the current one")
  elif verb == "controls":
    p.add_argument("--all", action="store_true", help="the whole page's controls, not only those in view")
    p.add_argument("--find", default="", help="only controls whose name or value contains this, anywhere on the page")
    p.add_argument("--role", default="", help="only controls with this role, such as button or link")
    p.add_argument("--limit", type=_bounded(1, 5000), default=150)
  elif verb == "press":
    p.add_argument("control", help="a control's number from controls, or its name")
    p.add_argument("--role", help="only controls with this role")
    p.add_argument("--text", help="fill the field with this text instead (- reads stdin)")
    p.add_argument("--enter", action="store_true", help="press Enter in the field once the fill is checked")
  elif verb == "type":
    p.add_argument("text", help="the text to type where the page's focus is (- reads stdin)")
  elif verb == "key":
    p.add_argument("combos", nargs="+", help="combos such as ctrl+a, shift+Tab, Return, Down")
  elif verb == "scroll":
    p.add_argument("notches", type=_bounded(1, 100, signed=True), help="positive scrolls down, negative up")
  elif verb == "read":
    p.add_argument("--limit", type=_bounded(1, 1000000), default=20000)
  elif verb == "screenshot":
    p.add_argument("--full", action="store_true", help="the whole page, not only what is in view")
    p.add_argument("--jpeg", action="store_true")
    p.add_argument("--out")
  elif verb in ("tab", "close"):
    p.add_argument("number", type=_bounded(1, 1000), nargs="?" if verb == "close" else None)
  elif verb == "dialog":
    p.add_argument("answer", choices=["accept", "dismiss"])
    p.add_argument("--text", help="what to answer a prompt with")
  elif verb in ("back", "forward", "reload", "tabs", "quit"):
    pass
  else:
    raise Usage(f"Unknown verb {verb}")
  if verb in ("press", "type", "key"):
    p.add_argument("--no-changes", action="store_true", help="skip reporting what changed on the page")
  p.add_argument("--json", action="store_true", help="print JSON, for programs")
  return p


def run(verb: str, argv: list):
  a = _parser(verb).parse_args(argv)
  if verb == "key":
    for combo in a.combos:
      _key(combo)  # a bad combo is a usage error before the browser is started
  if verb == "open":
    url = _url(a.url)
  with _one_command():
    FOLLOWED.clear()
    result, as_json = _run(verb, a, url if verb == "open" else None)
    if FOLLOWED and isinstance(result, dict) and "followed" not in result:
      result["followed"] = {"title": FOLLOWED[-1].get("title", ""), "url": FOLLOWED[-1].get("url", "")}
    return result, as_json


@contextlib.contextmanager
def _one_command():
  """Commands take turns: one fills a field by focusing it and typing where focus is, and another must not
  move that focus, or the current tab, in between."""
  with open(browserd.home() / "command.lock", "a") as lock:
    fcntl.flock(lock, fcntl.LOCK_EX)
    yield


def _run(verb: str, a, url: str | None):
  if verb == "quit":
    try:
      conn = Connection(start=False)
    except ComputerError:
      return {"quit": "not running"}, a.json
    try:
      conn.call("Browser.close", timeout=5)
      # Until the helper hangs up, so a command right after starts a new browser. After a page from the network,
      # Chromium takes seconds to save and exit, and is let finish so a sign-in it holds is kept.
      conn.pump(30)
    except ComputerError:
      pass
    if (conn.home / "socket").exists():
      raise ComputerError("The agent's browser did not close")
    return {"quit": "closed"}, a.json
  conn = Connection(start=verb == "open")
  report = verb in ("press", "type", "key") and not a.json and not a.no_changes
  if verb == "open":
    if not a.new_tab:
      tab = Tab(conn)
      dialog = conn.call("omarchy.dialog", {"sessionId": tab.session})["dialog"]
      if dialog:
        raise ComputerError(f"The page has a {dialog.get('type', '')} dialog open: {_q(dialog.get('message', ''))}. "
                            "Answer it with omarchy agent browser dialog accept or dismiss", dialog=dialog)
    if a.new_tab:
      created = conn.call("Target.createTarget", {"url": "about:blank"})["targetId"]
      tab = Tab(conn, next(t for t in pages(conn) if t["targetId"] == created))
    mark = len(conn.events)
    try:
      went = tab.input("Page.navigate", {"url": url}, timeout=30)
    except Interrupted:
      return {"dialog": conn.call("omarchy.dialog", {"sessionId": tab.session})["dialog"]}, a.json
    if went.get("errorText"):
      raise ComputerError(f"{url} did not open: {went['errorText']}")
    note = wait_loaded(tab, mark, started=bool(went.get("loaderId")))
    return _after_load(tab, note), a.json
  if verb == "tabs":
    current = _state(conn.home).get("current")
    tabs = pages(conn)
    current = current if any(t["targetId"] == current for t in tabs) else (tabs[0]["targetId"] if tabs else None)
    return {"tabs": [{"n": i + 1, "title": t["title"], "url": t["url"], "current": t["targetId"] == current}
                     for i, t in enumerate(tabs)]}, a.json
  if verb in ("tab", "close"):
    tabs = pages(conn)
    if a.number is not None and not 1 <= a.number <= len(tabs):
      raise NotFound(f"There is no tab {a.number}: omarchy agent browser tabs lists them")
    if verb == "tab":
      tab = Tab(conn, tabs[a.number - 1])
      tab.call("Page.bringToFront")
      return _after_load(tab), a.json
    if a.number is None:
      current = Tab(conn)
      _unseen_refused(current, "Say which tab to close")
    target = tabs[a.number - 1] if a.number is not None else current.target
    conn.call("Target.closeTarget", {"targetId": target["targetId"]})
    deadline = time.monotonic() + 5  # the browser answers before the tab is gone; tabs right after must not list it
    while any(t["targetId"] == target["targetId"] for t in conn.call("Target.getTargets", timeout=5)["targetInfos"]):
      if time.monotonic() > deadline:
        raise ComputerError(f"Tab {_q(target['title'])} was asked to close but is still open: the page may be busy")
      conn.pump(0.05)
    return {"closed": {"title": target["title"], "url": target["url"]}}, a.json
  tab = Tab(conn)
  if verb in ("press", "type", "key"):
    _unseen_refused(tab)
  dialog = conn.call("omarchy.dialog", {"sessionId": tab.session})["dialog"]
  if verb == "dialog":
    if not dialog:
      raise NotFound("No dialog is open on the page")
    params = {"accept": a.answer == "accept"}
    if a.text is not None:
      params["promptText"] = a.text
    mark = len(conn.events)
    tab.call("Page.handleJavaScriptDialog", params)
    result = {"dialog": a.answer, "message": dialog.get("message")}
    conn.pump(0.2)
    # Accepting a page's question about leaving lets the navigation it held go on: wait it out.
    if any(e.get("sessionId") == tab.session and e.get("method") in ("Page.frameRequestedNavigation", "Page.frameStartedLoading")
           for e in conn.events[mark:]):
      note = wait_loaded(tab, mark)
      result["page"] = _after_load(tab, note)
    elif tab.dialog():
      result["page"] = {"dialog": tab.dialog()}
    return result, a.json
  if dialog:
    raise ComputerError(f"The page has a {dialog.get('type', '')} dialog open: {_q(dialog.get('message', ''))}. "
                        "Answer it with omarchy agent browser dialog accept or dismiss", dialog=dialog)
  if verb == "controls":
    return fresh(tab, all=a.all, find=a.find, role=a.role, limit=a.limit), a.json
  if verb == "read":
    return tab.js(f"window.__omarchy.text({a.limit})"), a.json
  if verb == "press":
    if a.enter and a.text is None:
      raise Usage("--enter goes with --text")
    result = press(tab, a.control, a.role, None if a.text is None else _stdin_or(a.text), a.enter, report)
    return _dialog_noted(tab, _file_noted(tab, _followed(tab, result)), report), a.json
  if verb in ("type", "key"):
    text = _stdin_or(a.text) if verb == "type" else None
    if verb == "type" and not text:
      raise Usage("Nothing to type")
    if verb == "type" and _secret_focused(tab):
      raise ComputerError(SECRET_FOCUS)
    watch = Watch(tab) if report else None
    if verb == "type":
      try:
        tab.input("Input.insertText", {"text": text})
      except Interrupted:
        pass
      result = {"typed": len(text)}
    else:
      _send_keys(tab, a.combos, guard=True)
      result = {"keys": a.combos}
    if watch:
      result["changes"] = watch.report()
    return _dialog_noted(tab, _file_noted(tab, _followed(tab, result)), report), a.json
  if verb == "scroll":
    view = tab.call("Page.getLayoutMetrics")["cssLayoutViewport"]
    tab.call("Input.dispatchMouseEvent", {"type": "mouseWheel", "x": view["clientWidth"] / 2, "y": view["clientHeight"] / 2,
                                          "deltaX": 0, "deltaY": a.notches * 120})
    try:
      tab.js("window.__omarchy.settle(100, 1000)", timeout=5, acts=True)
    except (ComputerError, Interrupted):
      pass
    return _after_load(tab), a.json
  if verb in ("back", "forward", "reload"):
    mark = len(conn.events)
    try:
      if verb == "reload":
        tab.input("Page.reload", {})
      else:
        history = tab.call("Page.getNavigationHistory")
        index = history["currentIndex"] + (-1 if verb == "back" else 1)
        if not 0 <= index < len(history["entries"]):
          raise ComputerError(f"There is no page to go {verb} to")
        tab.input("Page.navigateToHistoryEntry", {"entryId": history["entries"][index]["id"]})
    except Interrupted:
      return {"dialog": conn.call("omarchy.dialog", {"sessionId": tab.session})["dialog"]}, a.json
    note = wait_loaded(tab, mark)
    return _after_load(tab, note), a.json
  if verb == "screenshot":
    params = {"format": "jpeg" if a.jpeg else "png"}
    if a.jpeg:
      params["quality"] = 80
    if a.full:
      size = tab.call("Page.getLayoutMetrics")["cssContentSize"]
      params.update(captureBeyondViewport=True,
                    clip={"x": 0, "y": 0, "width": size["width"], "height": min(size["height"], 16384), "scale": 1})
    shot = tab.call("Page.captureScreenshot", params, timeout=30)
    out = Path(a.out) if a.out else conn.home / f"shot.{'jpg' if a.jpeg else 'png'}"
    out.write_bytes(base64.b64decode(shot["data"]))
    width, height = image_size(out)
    return {"path": str(out), "width": width, "height": height, **tab.page()}, a.json
  raise Usage(f"Unknown verb {verb}")


def _page_line(p: dict) -> str:
  return f"page {_q(p.get('title', ''))} {p.get('url', '')}"


def _listing(r: dict) -> list:
  lines = [_page_line(r)] + [control(e) + (" [offscreen]" if e.get("offscreen") else "") for e in r["controls"]]
  if not r["controls"]:
    lines.append("no controls in view" if not r.get("above") and not r.get("below") else "no controls in view here")
  more = [f"{r['below']} more below" if r.get("below") else "", f"{r['above']} above" if r.get("above") else ""]
  if any(more):
    lines.append(", ".join(filter(None, more)) + ": scroll, or controls --find or --all")
  if r.get("truncated"):
    lines.append("Stopped at the limit: pass --limit for more, or narrow with --find")
  return lines


def _changes(c: dict) -> list:
  if "dialog" in c:
    d = c["dialog"]
    return [f"the page opened a {d.get('type', '')} dialog: {_q(d.get('message', ''))}",
            "answer it with omarchy agent browser dialog accept or dismiss"]
  if c.get("navigated") or c.get("new_tab"):
    head = "opened a new tab, now current:" if c.get("new_tab") else "now:"
    return [head] + _listing(c) + ([c["note"]] if c.get("note") else [])
  page = _page_line(c["page"]) if c.get("moved") else f"now {_q(c['page']['title'])}"
  if not c["new"] and not c["gone"]:
    return [f"{page}: no controls changed in view (text is not compared: omarchy agent browser read)"]
  counts = [f"{len(c['new'])} new or changed" if c["new"] else "", f"{len(c['gone'])} gone from view" if c["gone"] else "",
            f"{c['same']} as before"]
  lines = [f"{page}: " + ", ".join(filter(None, counts))] + [control(e) for e in c["new"][:40]]
  if len(c["new"]) > 40:
    lines.append(f"{len(c['new']) - 40} more: omarchy agent browser controls")
  return lines


def render(verb: str, r: dict) -> str:
  if r.get("followed"):
    head = f'in the new tab the last action opened: {_q(r["followed"]["title"])} {r["followed"]["url"]}'
    return head + "\n" + render(verb, {k: v for k, v in r.items() if k != "followed"})
  if "dialog" in r and verb in ("open", "tab", "scroll", "back", "forward", "reload"):
    return "\n".join(_changes({"dialog": r["dialog"]}))
  if verb in ("open", "controls", "tab", "scroll", "back", "forward", "reload"):
    return "\n".join(_listing(r) + ([r["note"]] if r.get("note") else []))
  if verb == "read":
    more = f"\n… {r['total'] - len(r['text'])} more characters: pass --limit" if r["total"] > len(r["text"]) else ""
    return f"{_page_line(r)}\n{r['text']}{more}"
  if verb == "tabs":
    return "\n".join(f"{t['n']} {_q(t['title'])} {t['url']}" + (" [current]" if t["current"] else "") for t in r["tabs"]) or "no tabs"
  if verb == "close":
    return f"closed {_q(r['closed']['title'])} {r['closed']['url']}"
  if verb == "quit":
    return "browser closed" if r["quit"] == "closed" else "browser was not running"
  if verb == "dialog":
    head = f"dialog {'accepted' if r['dialog'] == 'accept' else 'dismissed'}: {_q(r.get('message') or '')}"
    if r.get("page") and "dialog" in r["page"]:
      return "\n".join([head] + _changes({"dialog": r["page"]["dialog"]}))
    return "\n".join([head] + (_listing(r["page"]) if r.get("page") else []))
  if verb == "screenshot":
    return f"{r['path']} {r['width']}x{r['height']}\n{_page_line(r)}"
  lines = []
  if verb == "press":
    if "pressed" in r:
      lines.append(f"pressed {control(r['pressed'], row=False)}")
    else:
      lines.append(f"filled {control(r['filled'], row=False)}" + (" and pressed Enter" if r.get("entered") else ""))
      if r.get("note"):
        lines.append(r["note"])
  elif verb == "type":
    lines.append(f"typed {r['typed']} characters")
  elif verb == "key":
    lines.append(f"sent {' '.join(r['keys'])}")
  if r.get("changes"):
    lines += _changes(r["changes"])
  elif r.get("dialog"):
    lines += _changes({"dialog": r["dialog"]})
  if r.get("new_tab"):
    lines.append(f'opened a new tab, now current: {_q(r["new_tab"]["title"])} {r["new_tab"]["url"]}')
  if r.get("asked"):
    lines.append(r["asked"])
  return "\n".join(lines)


def main(argv: list) -> int:
  if not argv:
    print("Usage: omarchy agent browser <verb> [args]", file=sys.stderr)
    return 2
  verb, rest = argv[0], argv[1:]
  as_json = "--json" in rest
  try:
    result, as_json = run(verb, rest)
    if as_json:
      indent = 2 if sys.stdout.isatty() else None
      print(json.dumps(result, ensure_ascii=False, indent=indent, separators=None if indent else (",", ":")))
    else:
      print(render(verb, result))
  except ComputerError as e:
    print(str(e), file=sys.stderr)
    if e.details and as_json:
      print(json.dumps(e.details, ensure_ascii=False), file=sys.stderr)
    elif e.details and e.details.get("candidates"):  # the message says the rest; candidates are what to choose from
      print("\n".join(control(c) if "role" in c else str(c.get("option", c)) for c in e.details["candidates"]), file=sys.stderr)
    return e.code
  except KeyboardInterrupt:
    return 130
  except Exception as e:  # still a reason on stderr and status 1, never a traceback
    print(f"omarchy agent browser {verb} failed: {type(e).__name__}: {e}", file=sys.stderr)
    return 1
  return 0


if __name__ == "__main__":
  sys.exit(main(sys.argv[1:]))
