"""The `omarchy agent browser` commands: the agent's own Chromium on its workspace, worked over the DevTools
protocol instead of the desktop. Short lines on stdout (JSON with --json), a reason on stderr, and the same
exit statuses as `omarchy agent computer`: 0 done, 1 failed, 2 bad arguments, 3 nothing (or several things) matched.
"""

import base64
import collections
import contextlib
import fcntl
import hashlib
import ipaddress
import json
import os
import re
import socket
import subprocess
import sys
import time
import urllib.parse
from pathlib import Path

from . import browserd
from .capture import image_size
from .cli import Parser, _bounded, _goal, _stdin_or
from .commitment import SENDS, Confirmation, answers, bare, chooses, consequence
from .errors import ComputerError, NotFound, Usage
from .text import SECRET, _q, begins, control

PAGE_JS = Path(__file__).with_name("page.js").read_text()
WORLD = "omarchy"
PAGE_JS_OF = hashlib.sha256(PAGE_JS.encode()).hexdigest()[:8]  # a tab still open from before an update gets the new script
worked_in = None  # the tab that was current as the last command here ended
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

  def pump(self, seconds: float, until=None) -> None:
    """Take in the events that arrive within seconds, or up to the first that until is waiting for."""
    deadline = time.monotonic() + seconds
    while (event := self._message(deadline)) is not None:
      if "id" not in event:
        self.events.append(event)
        if until and until(event):
          return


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
  """The browser's open tabs, each with the number it keeps until the browser closes: none is reused, so a
  number remembered from before a tab closed never means another."""
  found = [t for t in conn.call("Target.getTargets")["targetInfos"]
           if t["type"] == "page" and not t["url"].startswith(("devtools://", "chrome-extension://"))]
  state = _state(conn.home)
  order = state.get("order", [])
  if new := [t["targetId"] for t in found if t["targetId"] not in order]:
    state["order"] = order = order + new
    _save_state(conn.home, state)
  return sorted(({**t, "n": order.index(t["targetId"]) + 1} for t in found), key=lambda t: t["n"])


def _new_tab(conn: Connection) -> dict:
  created = conn.call("Target.createTarget", {"url": "about:blank"})["targetId"]
  return next(t for t in pages(conn) if t["targetId"] == created)


def _opened(conn: Connection, before: set, opener: str, waited: bool = False) -> list:
  """Tabs opened since before, and whether by the tab opener, as the agent is told of them: never made current, which only tab does."""
  opened = [t for t in pages(conn) if t["targetId"] not in before]
  if (not opened and not waited) or any(t["url"] in ("", "about:blank") for t in opened):
    conn.pump(0.1)  # Chromium can expose the tab before it commits its first URL.
    opened = [t for t in pages(conn) if t["targetId"] not in before]
  return [{**{k: t[k] for k in ("n", "title", "url")}, **({"from_page": True} if t.get("openerId") == opener else {})} for t in opened]


class Tab:
  """The current tab, through the helper's session for it and an isolated world of the agent's own."""

  world = WORLD

  def __init__(self, conn: Connection, target: dict | None = None, navigating: bool = False):
    self.conn = conn
    choose = False
    if target is None:
      tabs = pages(conn)
      current = _state(conn.home).get("current")
      deadline = time.monotonic() + 3
      while not tabs and time.monotonic() < deadline:  # a browser just started has not shown its tab yet
        time.sleep(0.1)
        tabs = pages(conn)
      target = next((t for t in tabs if t["targetId"] == current), None)
      if target is None and current and not navigating:
        # Its numbers would mean another tab's controls, and its page may hold someone's unfinished work.
        raise ComputerError("The current tab has closed: omarchy agent browser tabs lists the others, and tab <number> chooses one")
      if target is None:
        target = tabs[0] if tabs and not current else _new_tab(conn)  # open after a close gets a tab of its own
        choose = True
    self.target = target
    self.session = conn.call("omarchy.session", {"targetId": target["targetId"]})["sessionId"]
    self.context = None
    self.script_context = None
    self.arrived = None  # the look at a page taken as it arrived, not told yet
    if choose:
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

  def last(self, mark: int, *methods) -> int | None:
    """Where the page itself, not a frame in it, last did one of these since."""
    return next((i for i in range(len(self.conn.events) - 1, mark - 1, -1) if self.its(self.conn.events[i], *methods)), None)

  def its(self, event: dict, *methods) -> bool:
    return (event.get("method") in methods and event.get("sessionId") == self.session
            and (event["params"].get("frameId") or event["params"].get("frame", {}).get("id")) == self.target["targetId"])

  def moved(self, mark: int, *methods) -> bool:
    return self.last(mark, *methods) is not None

  def dialog(self) -> dict | None:
    self.conn.pump(0)
    return self.conn.call("omarchy.dialog", {"sessionId": self.session})["dialog"]

  def input(self, method: str, params: dict, timeout: float = 15.0):
    """Send input or a navigation, stopping at a dialog it opens, such as a page asking whether to leave:
    the page answers only once the dialog is closed."""
    return self.conn.call(method, params, self.session, timeout, interrupt=self._dialog)

  @contextlib.contextmanager
  def drawing(self):
    """Have the page draw meanwhile. On a hidden workspace it is given no frames, so what slides or fades in, such as a
    shop's cart, would never get there. A film of it, however small, makes it draw them."""
    with contextlib.suppress(ComputerError):
      self.call("Page.startScreencast", {"format": "jpeg", "quality": 1, "maxWidth": 32, "maxHeight": 32}, timeout=2)
    try:
      yield
    finally:
      with contextlib.suppress(ComputerError, OSError):
        self.call("Page.stopScreencast", timeout=2)

  def frame(self, interrupt=None) -> str:
    return self.call("Page.getFrameTree", interrupt=interrupt)["frameTree"]["frame"]["id"]

  def js(self, expression: str, timeout: float = 15.0, acts: bool = False, gesture: bool = False):
    """Evaluate in the agent's world, installing its script first on a page that does not have it yet. The
    tab's numbers carry on from where its last page left off, so no number ever means two controls."""
    state = _state(self.conn.home)
    base = state.get("top", {}).get(self.target["targetId"], 0)
    interrupt = self._dialog if acts else None
    for attempt in (1, 2):
      if self.context is None:
        self.context = self.call("Page.createIsolatedWorld", {"frameId": self.frame(interrupt), "worldName": WORLD},
                                 timeout, interrupt)["executionContextId"]
      evaluate = f"Promise.resolve({expression}).then(r => ({{r, top: window.__omarchy.top()}}))"
      if self.script_context == self.context:
        wrapped = (f"typeof window.__omarchy?.after === 'function' ? (window.__omarchy.after({int(base)}), "
                   f"{evaluate}) : ({{scriptMissing: true}})")
      else:
        wrapped = f"window.__omarchyBase = {int(base)}; window.__omarchyOf = '{PAGE_JS_OF}';\n{PAGE_JS}\n;{evaluate}"
      try:
        # One that acts on the page runs its handlers, which may open a dialog: that ends the wait, as for input.
        reply = self.call("Runtime.evaluate", {"expression": wrapped, "contextId": self.context, "returnByValue": True,
                                               "awaitPromise": True, "userGesture": gesture}, timeout, interrupt)
      except ComputerError as e:
        if attempt == 1 and "context" in str(e).lower():
          self.context = self.script_context = None  # the page moved on to a new document
          continue
        raise
      if "exceptionDetails" in reply:
        details = reply["exceptionDetails"]
        text = (details.get("exception") or {}).get("description") or details.get("text", "")
        if attempt == 1 and "context" in text.lower():
          self.context = self.script_context = None
          continue
        raise ComputerError(f"The page's script failed: {text.splitlines()[0] if text else 'no reason given'}")
      value = reply["result"].get("value") or {}
      if value.get("scriptMissing"):
        self.script_context = None
        continue
      self.script_context = self.context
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


SECRET_FOCUS = ("The page's focus is on a password or other secret field, or inside a frame or closed component that may hold one, which "
                "is never typed into: ask the person to enter it")


def _send_keys(tab: Tab, combos: list, guard: bool = False, confirmation=None) -> None:
  events = [_key(c) for c in combos]  # every combo is checked before the first is sent
  try:
    for i, (combo, event) in enumerate(zip(combos, events)):
      # Looked at before each key that writes, since a key before it (Tab) can move focus to a secret field.
      if "text" in event and tab.js("window.__omarchy.checksPerson()"):
        raise ComputerError(PERSONAL, person=True)
      if guard and "text" in event and _secret_focused(tab):
        raise ComputerError(SECRET_FOCUS)
      activates = event["key"] in ("Enter", " ")
      # What is chosen on the page goes, not letters.
      erases = confirmation is not None and event["key"] in ("Delete", "Backspace") and not tab.js("window.__omarchy.typing()")
      if event["key"] == " " and is_human_check((tab.js("window.__omarchy.keyTarget(false)") or {}).get("name", "")):
        raise ComputerError(PERSONAL, person=True)
      # The pilot retries from the key that needed approval. A person giving --confirm asks about every key.
      if confirmation is not None and (activates or erases or confirmation.requested and (not whole or i == 0)):
        enter = event["key"] == "Enter"
        expression = f"window.__omarchy.keyTarget({json.dumps(enter)})"
        target = tab.js(expression)
        label = f"Press {combo}"
        action = None
        if erases:
          label, action = "Delete", f'{label} on "{target["name"]}"' if target["name"] else label
        if activates and target:
          nearby = next((name for _, name in target["buttons"] if consequence(name, _asked(target, name))), None) or next(
            (name for name in target["beside"] if consequence(name) == SENDS), None)
          if nearby:
            action = f'{label} near "{nearby}"'
          label = nearby or target["name"] or label
        try:
          paused = confirmation.check(label, action=action, question=_asked(target, label), order={} if activates else None)
        except ComputerError as error:
          if i and error.details.get("confirmation_required"):  # those before it would act again
            raise ComputerError(f'{error}. {" ".join(combos[:i])} went through: send only {" ".join(combos[i:])}', **error.details, left=combos[i:]) from None
          raise
        if paused and tab.js(expression) != target:
          raise ComputerError("The focused control changed during confirmation")
      tab.input("Input.dispatchKeyEvent", {**event, "type": "keyDown" if "text" in event else "rawKeyDown"})
      tab.input("Input.dispatchKeyEvent", {k: v for k, v in {**event, "type": "keyUp"}.items() if k not in ("text", "commands")})
  except Interrupted:
    pass  # a dialog opened: the report says so


def _url(text: str) -> str:
  text = text.strip()
  if text.lower().startswith(SCHEMES):
    return text
  if " " in text or not text:
    raise Usage(f'"{text}" is not a URL: give one such as example.com or https://example.com/page')
  if "://" in text:
    raise Usage(f"{text.split('://')[0]} addresses are not opened: use http or https")
  try:
    # Chromium treats a backslash as a path separator in web URLs.
    host = urllib.parse.urlsplit("//" + text.replace("\\", "/")).hostname
    host = (host or "").removesuffix(".")
    if ":" in host:
      local = ipaddress.IPv6Address(host).is_loopback
    else:
      # Like Chromium, inet_aton accepts short IPv4 addresses such as 127.1.
      local = host == "localhost" or socket.inet_aton(host)[0] == 127
  except (ValueError, OSError):
    local = False
  return ("http://" if local else "https://") + text


# How many of a page's controls a caller wants with its words as it arrives, in one look: each one waits for whatever the
# page's own scripts are busy with, which on a shop is most of the time. None for a command, which lists what is in view.
whole: int | None = None


class Watch:
  """What an action did to the tab: a new page, a dialog, or changed controls."""

  def __init__(self, tab: Tab):
    self.tab = tab
    self.before = tab.js("(window.__omarchy.forms(), window.__omarchy.list({shown: false}))")
    tab.call("Network.enable")
    self.mark = len(tab.conn.events)

  def restart(self) -> None:
    self.tab.conn.pump(0)
    self.mark = len(self.tab.conn.events)

  def _asking(self) -> tuple:
    """Whether the page is still fetching something of its own site's that it asked for since the action, and whether
    it was answered any of it."""
    site = lambda url: ".".join((urllib.parse.urlsplit(url).hostname or "").split(".")[-2:])
    here, waiting, answered = site(self.before["url"]), set(), False
    for event in self.tab.conn.events[self.mark:]:
      if event.get("sessionId") != self.tab.session:
        continue
      method, params = event.get("method"), event.get("params", {})
      if method == "Network.requestWillBeSent" and params.get("type") in ("Fetch", "XHR") and site(params["request"]["url"]) == here:
        waiting.add(params["requestId"])
      elif method in ("Network.loadingFinished", "Network.loadingFailed") and params["requestId"] in waiting:
        waiting.discard(params["requestId"])
        answered = True
    return bool(waiting), answered

  def _wait_asking(self, leaving) -> None:
    """Many a page fetches what comes next and only then shows it. Once it was answered and shows it, what it goes on to
    fetch, such as recommendations, is not waited for."""
    conn, longest, last = self.tab.conn, time.monotonic() + 4, None
    was = {e["n"]: e for e in self.before["controls"]}
    held = lambda e: "disabled" in e.get("states", []) and "disabled" not in was.get(e["n"], {}).get("states", [])
    while time.monotonic() < longest and not self.tab.dialog() and not leaving():
      waiting, answered = self._asking()
      if not waiting:
        return
      if answered:
        try:
          now = self.tab.js("window.__omarchy.list({shown: false})", timeout=2, acts=True)["controls"]
        except (ComputerError, Interrupted):
          now = None
        if now is not None and now == last and now != self.before["controls"] and not any(map(held, now)):
          return
        last = now
      conn.pump(0.1 if answered else 0.05)

  def report(self) -> dict:
    with self.tab.drawing():
      return self._reported()

  def _reported(self) -> dict:
    try:
      return {"closed": True} if _gone(self.tab) else self._report()
    except ComputerError:
      if not _gone(self.tab):
        raise
      return {"closed": True}  # the action closed its own tab, as a sign-in popup does
    finally:
      self.close()

  def close(self) -> None:
    with contextlib.suppress(ComputerError, OSError):
      self.tab.call("Network.disable", timeout=2)

  def _report(self) -> dict:
    conn, tab = self.tab.conn, self.tab
    # A page on its way out never hears back.
    away = ("Page.frameRequestedNavigation", "Page.frameStartedLoading", "Page.frameNavigated")
    leaving = lambda: tab.moved(self.mark, *away)

    def left():
      # A dialog first: while it is open the page answers nothing, whatever else the action started.
      if dialog := tab.dialog():
        return {"dialog": dialog}
      return _after_load(tab, wait_loaded(tab, self.mark), navigated=True) if leaving() else None

    if not leaving():
      conn.pump(0.1, until=lambda event: tab.its(event, *away) or tab._dialog(event))
    self._wait_asking(leaving)
    if there := left():
      return there
    try:
      tab.js("window.__omarchy.settle(150, 1200)", timeout=5, acts=True)
    except (ComputerError, Interrupted):
      pass
    if there := left():
      return there
    # Compare against both pre-action controls and the last labels actually shown, and only mark controls
    # printed to the agent (at most 40) so a silently renamed button never gets approved behind its back.
    after = tab.js("window.__omarchy.list({shown: false, check: true})")
    was = {e["n"]: e for e in self.before["controls"]}
    changed, now_ids = [], set()
    for e in after["controls"]:
      stale = e.pop("stale", False)
      now_ids.add(e["n"])
      if stale or was.get(e["n"]) != e:
        changed.append(e)
    gone = [e for n, e in was.items() if n not in now_ids]
    if changed:
      _said(tab, changed[:40])
    result = {"page": {"title": after["title"], "url": after["url"]}, "new": changed, "gone": gone,
              "same": len(now_ids) - len(changed)}
    if after["url"] != self.before["url"]:
      result["moved"] = True
    elif refused := tab.js("window.__omarchy.refused()"):
      result["refused"] = refused
    return result


def _gone(tab: Tab) -> bool:
  return not any(t["targetId"] == tab.target["targetId"] for t in pages(tab.conn))


def _noted(tab: Tab, result: dict, before: set, reported: bool, filled: bool = False) -> dict:
  """What else the action did: tabs it opened, a file its page asked for, which the browser holds rather than
  shows (the helper keeps the ask until a command looks, so a late one is told by the next), and without a change
  report, a dialog it left open."""
  if opened := _opened(tab.conn, before, tab.target["targetId"], waited=filled or reported and not result["changes"].get("closed")):
    result["opened"] = opened
  if tab.conn.call("omarchy.asked", {"sessionId": tab.session})["asked"]:
    result["asked"] = "The page asked for a file to upload, which is the person's to choose: ask them"
  if not reported and _gone(tab):
    result["closed"] = True
  elif not reported and (dialog := tab.dialog()):
    result["dialog"] = dialog
  return result


def _secret_focused(tab: Tab) -> bool:
  if tab.js("window.__omarchy.secretFocused()"):
    return True
  # A closed shadow root hides where keys go: the page shows only its host as focused, so one is not typed into.
  found = tab.call("Runtime.evaluate", {"contextId": tab.context, "expression": "window.__omarchy.active()"})
  handle = found.get("result", {}).get("objectId")
  if not handle:
    return False
  try:
    node = tab.call("DOM.describeNode", {"objectId": handle, "depth": 1, "pierce": True})["node"]
  finally:
    tab.call("Runtime.releaseObject", {"objectId": handle})
  return any(r.get("shadowRootType") == "closed" for r in node.get("shadowRoots", []))


def wait_loaded(tab: Tab, mark: int, started: bool = True, timeout: float = 20.0) -> str | None:
  """Wait for the tab's page to be there to work with; stops immediately if a dialog opens. That is once it is written
  out and shows controls, not once its last picture, advertisement and tracker is in, which on a shop takes seconds more."""
  conn, asked, deadline = tab.conn, time.monotonic(), time.monotonic() + timeout
  tab.context = None
  while time.monotonic() < deadline:
    if tab.dialog():
      return None
    if tab.moved(mark, "Page.frameNavigated"):
      # One that draws itself later has next to nothing yet, and is waited for to the end.
      try:
        look = f"window.__omarchy.look({whole})" if whole else "{ controls: window.__omarchy.list({shown: false}).controls }"
        there = tab.js("window.__omarchy.written().then(there => there && window.__omarchy.settle(80, 250))"
                       f".then(there => there ? ({look}) : null)", timeout=10, acts=True)
        if there and len(there["controls"]) >= 5 and not there.get("bare"):
          tab.arrived = there if whole else None
          return None
      except Interrupted:
        return None
      except ComputerError:
        pass
    # The page before it stops too, just before this one starts, and so does each frame inside either.
    begun = tab.last(mark, "Page.frameStartedLoading")
    if tab.moved(begun or mark, "Page.frameStoppedLoading") and (begun or time.monotonic() > asked + 1):
      break
    if not started:
      try:
        if tab.js("document.readyState", timeout=min(1.0, max(0.5, deadline - time.monotonic())), acts=True) == "complete":
          break
      except Interrupted:
        return None
      except ComputerError:
        pass
    conn.pump(0.1, until=lambda event: tab.its(event, "Page.frameNavigated", "Page.frameStoppedLoading") or tab._dialog(event))
  else:
    return f"The page was still loading after {timeout:g}s: what is listed may change"
  if tab.dialog():
    return None
  try:
    tab.js("window.__omarchy.settle(150, 1500)", timeout=5, acts=True)
  except (ComputerError, Interrupted):
    pass
  return None


def _pulled(tab: Tab) -> str | None:
  """The words of something in a list that can probably be dragged, or none if only the whole page listens for it: on most pages nothing shows it, but that the list
  listens for being pressed and held."""
  handles = []
  try:
    page = tab.call("Runtime.evaluate", {"expression": "document"})["result"]["objectId"]
    handles.append(page)
    kinds = {}
    for heard in tab.call("DOMDebugger.getEventListeners", {"objectId": page, "depth": -1, "pierce": True})["listeners"]:
      kinds.setdefault(heard.get("backendNodeId"), set()).add(heard["type"])
    # Some listen for everything, on behalf of whatever is in them.
    holders = [n for n, of in kinds.items() if n and len(of) < 25 and of & {"mousedown", "pointerdown", "touchstart", "dragstart"}][:40]
    if not holders and not any(of & {"mousedown", "pointerdown"} for of in kinds.values()):
      return None
    handles += [tab.call("DOM.resolveNode", {"backendNodeId": n, "executionContextId": tab.context})["object"]["objectId"] for n in holders]
    return tab.call("Runtime.callFunctionOn", {"functionDeclaration": "(...holders) => window.__omarchy.pulled(...holders)", "executionContextId": tab.context,
                                               "arguments": [{"objectId": h} for h in handles[1:]], "returnByValue": True})["result"].get("value")
  except (ComputerError, KeyError):
    return None  # only a hint, and the page may have moved on meanwhile
  finally:
    for handle in handles:
      with contextlib.suppress(ComputerError):
        tab.call("Runtime.releaseObject", {"objectId": handle})


def _after_load(tab: Tab, note: str | None = None, **extra) -> dict:
  """List the tab's controls after a load, or report a dialog if one opened and blocked scripts."""
  dialog = tab.dialog()
  if dialog:
    return {"dialog": dialog}
  there, tab.arrived = tab.arrived, None
  there = there or (tab.js(f"window.__omarchy.look({whole})") if whole else fresh(tab))
  if whole and "drags" in there and not there["drags"]:
    there["drags"] = _pulled(tab)
  return {**there, **extra, **({"note": note} if note else {})}


def fresh(tab: Tab, **opts) -> dict:
  """The tab's controls as shown to the agent."""
  page = tab.js(f"window.__omarchy.list({json.dumps(opts)})")
  if whole and "drags" in page and not page["drags"]:
    page["drags"] = _pulled(tab)
  return page


def _said(tab: Tab, controls: list) -> None:
  """These are what the agent was told or meant, so one that changes before it is pressed is caught."""
  tab.js(f"window.__omarchy.said({json.dumps([[e['n'], e['role'], e['name']] for e in controls])})")


def _target(tab: Tab, control: str, role: str | None) -> int:
  """The number of the control meant by a number or a name."""
  if control.isascii() and control.isdigit() and role is None:
    # Checked before the change report lists the page, which would number a control the agent has not seen.
    shown = tab.js(f"window.__omarchy.describe({int(control)})")
    if shown is None:
      raise NotFound(f"Control {control} is not on the page: list the controls again")
    if not shown["seen"]:  # numbered by a report's comparison, but never printed: a guess
      raise NotFound(f"Control {control} has not been listed: list the controls and press one by the number shown")
    return int(control)
  found = tab.js(f"window.__omarchy.list({json.dumps({'find': control, 'role': role or '', 'limit': 100000, 'shown': False})})")["controls"]
  wanted = control.casefold()
  # By name only: --find also matches values, and a field holding the words is not the control named so. A name
  # that only contains the words is a guess: "new" is not "Hacker News", so it is listed but never pressed.
  for acts, kind in ((True, lambda e: e["name"].casefold() == wanted), (True, lambda e: begins(e["name"].casefold(), wanted)),
                     (False, lambda e: wanted in e["name"].casefold())):
    matches = [e for e in found if kind(e)]
    if len(matches) == 1 and acts:
      _said(tab, matches)
      return matches[0]["n"]
    if matches:
      # The candidates are printed with their numbers, so they count as shown.
      _said(tab, matches[:20])
      raise NotFound(f'"{control}" matches {len(matches)} controls: press one by its number' if acts else
                     f'No control is named "{control}", but {len(matches)} contain it: press one by its number',
                     candidates=matches[:20])
  raise NotFound(f'No control on the page is named "{control}"' + (f" with role {role}" if role else ""))


def _shown(tab: Tab, n: int) -> dict | None:
  control = tab.js(f"window.__omarchy.describe({n})")
  return control and {k: v for k, v in control.items() if k != "seen"}


def _aim(tab: Tab, n: int, scroll: bool = True) -> dict:
  aim = tab.js(f"window.__omarchy.aim({n}, {json.dumps(scroll)})")
  if aim.get("gone"):
    raise NotFound(f"Control {n} is no longer on the page: list the controls again")
  if aim.get("changed"):
    was, now = aim["changed"]["was"], aim["changed"]["now"]
    raise NotFound(f'Control {n} now reads {now["role"]} {_q(now["name"])}, not {was["role"]} {_q(was["name"])} as '
                   "listed: list the controls again", control=now)
  return aim


def _ready(tab: Tab, n: int) -> tuple:
  # A page is listed once it is written out, which is before its scripts have made its buttons work.
  with contextlib.suppress(ComputerError):
    tab.js("window.__omarchy.written(true)", timeout=5)
  aim = _aim(tab, n, scroll=False)
  if aim.get("offscreen") or aim.get("covered") or aim.get("unpressable"):
    with contextlib.suppress(ComputerError):
      tab.js(f"window.__omarchy.still({n})", timeout=3)
    _aim(tab, n)
    # A scroll can bring in a banner that covers the control. Hidden windows cannot wait for a frame.
    try:
      tab.js("new Promise(r => setTimeout(r, 50))", timeout=3)
    except ComputerError:
      pass
  aim = _aim(tab, n, scroll=False)
  if aside := aim.get("covered") and aim.get("aside"):
    with contextlib.suppress(ComputerError):
      for kind in ("mousePressed", "mouseReleased"):
        tab.input("Input.dispatchMouseEvent", {"type": kind, **aside, "button": "left", "clickCount": 1})
      tab.js("new Promise(r => setTimeout(r, 50))", timeout=3)
    aim = _aim(tab, n, scroll=False)
  return _checked_aim(aim)


def _checked_aim(aim: dict) -> tuple:
  what = aim["control"]
  label = f'{what["role"]} {_q(what["name"])}'
  if "disabled" in what.get("states", []):
    raise ComputerError(f"{label} is disabled")
  if what.get("role") == "file":
    raise ComputerError(f"{label} uploads a file, which is the person's to choose: ask them")
  if aim.get("covered"):
    over = aim["covered"]
    raise ComputerError(f'{label} is covered by {over.get("role", "something")} {_q(over.get("name", ""))}: '
                        "deal with that first, such as a cookie banner or a dialog", covering=over)
  return aim, what, label


def _question(tab: Tab, n: int) -> str:
  """What a control answers, for a button such as OK that does not say what it does."""
  return _asked(tab.js(f"window.__omarchy.commitment({n})"))


def _asked(target: dict | None, label: str | None = None) -> str:
  if not target:
    return ""
  return target["question"] if answers(target["name"] if label is None else label, target["dialog"], target["question"]) else ""


# A shop's countdown, as in Order within 2 hrs 13 mins, which moves on while the person decides.
COUNTDOWN = re.compile(r"\b(?:within|left|remaining|ends? in|expires? in|in the next|held for)\b", re.I)
CLOCK = re.compile(r"\b\d+\s*(?:h|hrs?|hours?|m|mins?|minutes?|s|secs?|seconds?)\b|\b\d{1,2}(?::\d\d){1,2}\b", re.I)


def _committing(tab: Tab, n: int) -> tuple:
  """What a control commits to and what the page says of the order, to compare from before the person's approval to after."""
  return tab.js(f"window.__omarchy.commitment({n})"), tab.js("window.__omarchy.order()"), _standing(tab)


def _standing(tab: Tab) -> list:
  """The page's lines, without the time a countdown has left."""
  return [CLOCK.sub("", line) if COUNTDOWN.search(line) else line for line in tab.js("window.__omarchy.lines()")]


# What a checkout says of a card until it is filled in.
ON_CARD = re.compile(r"\b(?:card|cvc|cvv|security code|expir\w*|required|enter|incomplete|invalid)\b", re.I)


# What a new line must not add to an order: something to pay, or terms.
TERMS = re.compile(r"[$\u20ac\u00a3\u00a5\u20b9]\s?\d|\d\s?(?:[\u20ac\u00a3]|(?:kr|USD|EUR|GBP|DKK|SEK|NOK|CHF|PLN)\b)|\b(?:renew\w*|recurring|subscri\w+|membership|trial|billed|charged|"
                   r"(?:per|a|each|every|/) ?(?:week|month|quarter|year)|weekly|monthly|yearly|annual\w*|non-?refundable|final sale|no (?:returns|refunds)|cancel\w*)\b|/ ?(?:mo|yr)\b", re.I)


def _same_order(before: tuple, now: tuple, filled: bool = False) -> bool:
  """Whether an order still stands as the person approved it. A line that is new since, such as a chat's greeting, is no
  change to it unless it tells of money or terms, but one that is gone may be the product or the address, and
  one that moved may be the address of something else. With filled, the card was filled in meanwhile."""
  told = lambda target: target and {k: v for k, v in target.items() if k not in ("text", "question")}
  new, rest = collections.Counter(now[2]) - collections.Counter(before[2]), iter(now[2])
  return told(before[0]) == told(now[0]) and before[1] == now[1] and not any(map(TERMS.search, new)) and all(
    line in rest for line in before[2] if not (filled and ON_CARD.search(line)))  # each after the one before it


# A site's check that nobody but a person is there. Saying so for them would be untrue.
HUMAN = re.compile(r"\b(?:slide|drag)\b[^.]{0,40}\b(?:verify|puzzle|captcha)\b|\b(?:i ?a?m|you(?: a)?re|verify you are) (?:a )?human\b|\bnot a robot\b|\bcaptcha\b", re.I)


PERSONAL = "That is the site's check that a person is there, which only the person can answer: ask them to"


def is_human_check(name: str) -> bool:
  return bool(HUMAN.search(name.replace("'", "").replace("\u2019", "")))


def _click(tab: Tab, n: int, confirmation=None, ready=None, about: str | None = None) -> dict:
  if about:
    return _buy(tab, n, confirmation, ready, about)
  aim, what, label = _ready(tab, n)
  if is_human_check(what["name"]):
    raise ComputerError(f"{label} is the site's check that a person is there, which only the person can answer: ask them to", person=True)
  confirmation = confirmation or Confirmation()
  if confirmation.requested:
    expression = f"window.__omarchy.commitment({n})"
    before = tab.js(expression)
    if not before or before["name"] != what["name"]:
      raise ComputerError("The page changed the action. List its controls again")
    confirmation.check(before["name"], question=_asked(before), order={})
    aim, what, label = _ready(tab, n)
  elif not chooses(what["name"], what["role"]):
    confirmation.check(what["name"], question=lambda: _question(tab, n))
  if ready is not None:
    ready()
    aim, what, label = _checked_aim(_aim(tab, n, scroll=False))
    if not confirmation.requested and not chooses(what["name"], what["role"]):
      confirmation.check(what["name"], question=lambda: _question(tab, n))
  if confirmation.requested:
    if what["name"] != before["name"] or tab.js(expression) != before:
      raise ComputerError("The page changed the action during confirmation. List its controls again")
  return _click_ready(tab, aim, what, label)


def _buy(tab: Tab, n: int, confirmation, ready, about: str) -> dict:
  """Press the button that spends money, once the person approved the order as the page shows it. Where the page asks for
  a card, theirs is filled in first, on that same approval."""
  from .card import Payment
  payment = Payment(tab)
  if not payment.pays:
    _ready(tab, n)
  approved = _committing(tab, n)
  before, order, _ = approved
  if not before:
    raise ComputerError("The page changed the action. List its controls again")
  confirmation.check(before["name"], question=_asked(before), order={**order, **payment.shown()}, about=about, wallet=payment.wallet)
  try:
    if not _same_order(approved, _committing(tab, n)):
      raise ComputerError("The page changed the action or its total during confirmation, so nothing was pressed. List its controls again")
    payment.fill()
    # A shop often turns its button on only once the card is complete.
    deadline = time.monotonic() + (3 if payment.pays else 0)
    while "disabled" in (_aim(tab, n).get("control") or {}).get("states", []) and time.monotonic() < deadline:
      tab.conn.pump(0.1)
    if ready is not None:
      ready()
    aim, what, label = _ready(tab, n)
    if not _same_order(approved, _committing(tab, n), filled=payment.pays):
      raise ComputerError("The page changed the action, its total or the order, so nothing was pressed. List its controls again")
    return _click_ready(tab, aim, what, label)
  except BaseException as error:
    if not getattr(error, "pressed", False):
      payment.undo()
    raise


def _click_ready(tab: Tab, aim: dict, what: dict, label: str) -> dict:
  if (aim.get("hidden") or aim.get("offscreen")) and (address := tab.js(f"window.__omarchy.leads({what['n']})")):
    # A link of a closed menu goes where it says all the same, in a tab of its own if it says that.
    with contextlib.suppress(Interrupted):
      if address["apart"]:
        tab.js(f"void window.open({json.dumps(address['to'])}, '_blank', {json.dumps(address['apart'])})", acts=True, gesture=True)
      else:
        tab.input("Page.navigate", {"url": address["to"]}, timeout=30)
    return what
  _pressable(tab, aim, label)
  # No move first: a hidden window draws no frames, and a move waits for one.
  try:
    for kind in ("mousePressed", "mouseReleased"):
      tab.input("Input.dispatchMouseEvent", {"type": kind, "x": aim["x"], "y": aim["y"], "button": "left", "clickCount": 1})
  except Interrupted:
    pass  # a dialog opened: the report says so
  except ComputerError as error:
    if not _gone(tab):
      error.pressed = kind == "mouseReleased"  # it may have gone through all the same
      raise  # else the press closed the tab before its release, as a popup closing on mousedown does
  return what


def _pressable(tab: Tab, aim: dict, label: str) -> None:
  if aim.get("hidden") or aim.get("offscreen"):
    raise ComputerError(f"{label} is not shown on the page, so it cannot be pressed")
  if aim.get("unpressable"):
    raise ComputerError(f"{label} does not take a press at its middle, which would land on what holds it instead")
  if tab.js(f"window.__omarchy.checksPerson({aim['x']}, {aim['y']})"):
    raise ComputerError(PERSONAL, person=True)


# What is dropped there is thrown away.
DISCARDS = re.compile(r"^(?:trash|bin|recycle bin|wastebasket|rubbish|papirkurv|papperskorg|papierkorb|corbeille|papelera|cestino|prullenbak)\b", re.I)

SLIDES = re.compile(r"(?:slide|swipe|drag|pull) (?:right )?to (.+)", re.I)


HOWS = {"to": "in", "before": "before", "after": "after", "above": "above", "below": "below", "left": "left of", "right": "right of"}


def _drag(tab: Tab, control: str, place: str, how: str, confirmation) -> dict:
  """Drag a card or a line of a list to a place, or before or after another, by the pointer as a person does. Pages differ in
  what they make of where it is let go, so where it came to lie is looked at, and it is put right."""
  # A number in quotes is words, such as the day of a month.
  numbered = lambda said: int(said) if said.isascii() and said.isdigit() else said[1:-1] if re.fullmatch(r'"\d+"', said) else said
  if isinstance(numbered(control), int):
    _target(tab, control, None)
  if isinstance(numbered(place), int):
    try:
      _target(tab, place, None)
    except NotFound:
      if how != "to":
        raise
      place = f'"{place}"'  # no control's, so its place in the list
  with contextlib.suppress(ComputerError):
    tab.js("window.__omarchy.written(true)", timeout=5)
  until = time.monotonic() + 2
  while True:
    took = tab.js(f"window.__omarchy.take({json.dumps(numbered(control))}, {json.dumps(numbered(place))}, {json.dumps(how)}, {json.dumps(time.monotonic() > until - 1.2)})")
    if took.get("error") != "none" or time.monotonic() > until:
      break
    tab.conn.pump(0.15)  # a page may draw its things only a while after it opened
  if took.get("error") == "same":
    raise ComputerError("That is the thing itself: say where to drag it")
  if took.get("error") == "apart":
    raise ComputerError(f'{_q(took["what"])} is in another part of the page than {_q(took["place"])}, so it is not what is dragged there: say what is, by its words')
  if took.get("error"):
    raise NotFound(f'{took["count"] or "Nothing"} on the page {"are" if took["count"] else "is"} called {_q(took["what"])}'
                   + (": give the number" if took["count"] else ""), **({"candidates": took["which"]} if took["count"] else {}))
  if is_human_check(took["dragged"]) or is_human_check(took["label"]) or is_human_check(took["place"]):
    raise ComputerError(f'{_q(took["dragged"])} is the site\'s check that a person is there, which only the person can answer: ask them to', person=True)
  how = took["how"]
  if took["there"]:
    now = tab.js("window.__omarchy.landed()")
    return {**_lies(took, how, now, now), "already": True}
  if slides := SLIDES.match(took["dragged"]):  # a button in all but name
    confirmation.check(slides[1], action=took["dragged"])
  elif how == "to":
    discards = DISCARDS.search(took["place"])
    confirmation.check("Delete" if discards else took["place"], action=f'Drag {took["item"]} to {took["place"]}')
  elif confirmation.requested:
    confirmation.check("", action=f'Drag {took["item"]} {HOWS[how]} {took["place"]}')
  # Of the page only the part that holds both: elsewhere an advertisement may come at any time.
  look = "window.__omarchy.landed()"
  before, asks = tab.js(look), tab.js("window.__omarchy.asks()")
  now = {}
  with tab.drawing():
    for slow in (0, 0.3, 0.6):
      if not _carry(tab, slow, took):
        break  # a dialog opened, or the page went on to another: the report says so
      if tab.js("window.__omarchy.copied()"):
        now = {**tab.js(look), "there": True}
        break
      # On a page that did nothing when it was picked up, there is little to wait for.
      until, last, stirred = time.monotonic() + 0.9, None, tab.js("window.__omarchy.stirred()")
      while True:  # it may still slide into place, or be drawn anew
        after = now = tab.js(look)
        # What is dropped on a place need not come to lie in it: the page may only say so.
        if now["there"] or time.monotonic() > until or not stirred and time.monotonic() > until - 0.6 or how == "to" and after != before and after == last:
          break
        last = after
        tab.conn.pump(0.06)
      if now["there"] or how == "to" and after != before or tab.js("window.__omarchy.asks()") > asks:
        break
    else:
      if took.get("covered"):
        raise ComputerError(f'{_q(took["place"])} is covered by {_q(took["covered"])}, so nothing could be dropped there: deal with that first, such as a cookie banner or an advertisement')
      if after == before:
        raise ComputerError(f'{_q(took["item"])} did not move: the page may have no dragging there, or another way to do it, such as a menu or the keyboard'
                            + (f'. Or {_q(took["place"])} is what is dragged, to {_q(took["item"])}' if how == "to" else ""))
  return _lies(took, how, now, before)


def _lies(took: dict, how: str, now: dict, was: dict) -> dict:
  return {"dragged": took["item"], how: took["place"], "there": now.get("there"), "order": now.get("order", []), "sorted": now.get("order", []) != was.get("order", [])}


def _carry(tab: Tab, slow: float, took: dict) -> bool:
  """Pick the thing up, take it there and let go. Whether the page is still there and answering."""
  mark, held, over = len(tab.conn.events), None, None

  def move(x, y):
    nonlocal held, over
    over = {"x": x, "y": y}
    if held is None:
      tab.input("Input.dispatchMouseEvent", {"type": "mouseMoved", **over, "button": "left", "buttons": 1})
      # What the browser itself would carry is handed over here, so that nothing is dragged on the person's desktop.
      for event in tab.conn.events[mark:]:
        if event.get("method") == "Input.dragIntercepted" and event.get("sessionId") == tab.session:
          held = event["params"]["data"]
          tab.input("Input.dispatchDragEvent", {"type": "dragEnter", **over, "data": held})
    if held is not None:
      tab.input("Input.dispatchDragEvent", {"type": "dragOver", **over, "data": held})

  look = lambda: tab.js("window.__omarchy.landed()", acts=True)
  lies, order = lambda: look()["there"], look()["order"]
  until = time.monotonic() + 1.2
  while "x" not in (start := tab.js("window.__omarchy.grip()", acts=True)) and slow and time.monotonic() < until:
    tab.conn.pump(0.1)  # what was carried before may still slide back
  if "x" not in start:
    raise ComputerError(f'It is covered by {_q(start["covered"])}: deal with that first, such as a cookie banner or a dialog' if start.get("covered")
                        else "It is not shown on the page, so it cannot be dragged")
  native = start.pop("native")
  tab.call("Input.setInterceptDrags", {"enabled": True})
  down = False
  try:
    tab.input("Input.dispatchMouseEvent", {"type": "mouseMoved", **start})
    tab.input("Input.dispatchMouseEvent", {"type": "mousePressed", **start, "button": "left", "buttons": 1, "clickCount": 1})
    down = True
    tab.conn.pump(slow or 0.16)  # some wait to see that it is held
    for step in (3, 7, 12):
      move(start["x"] + step / 2, start["y"] + step)
    until = time.monotonic() + 0.6
    while native and held is None and time.monotonic() < until:  # a busy page takes a while to let the browser have it
      tab.conn.pump(0.03)
      move(**over)
    tab.conn.pump(0.03 + slow / 3)
    at, goal = dict(over), {}
    until = time.monotonic() + 2.5
    while took.get("later"):
      sought = tab.js("window.__omarchy.seek()", acts=True)
      if sought["found"]:
        took["later"] = False
      elif time.monotonic() > until - (0 if "x" in sought else 1.5):
        move(**start)
        if held is not None:
          tab.input("Input.dispatchDragEvent", {"type": "dragCancel", **start, "data": held})
          held = None
        raise NotFound(f'Nothing on the page is called {_q(took["place"])}'
                       + (f'. While {_q(took["item"])} is held it also shows: {", ".join(map(_q, sought["shows"]))}' if sought["shows"] else ""))
      else:
        if "x" in sought:
          for n in range(1, 5):
            move(at["x"] + (sought["x"] - at["x"]) * n / 4, at["y"] + (sought["y"] - at["y"]) * n / 4)
          at = dict(over)
        else:
          move(at["x"] + 1, at["y"] + 1)
        tab.conn.pump(0.1)
    for _ in range(3):
      # What it passes makes room, so where that goes now is no longer where to let go. Unless that did not do.
      # Nor where it took its place among them already, only the wrong one.
      if goal and not slow and not goal["scrolled"] and now["order"] == order:
        break
      goal = tab.js("window.__omarchy.spot()", acts=True)
      took["covered"] = goal.get("covered")
      if "x" not in goal or abs(goal["x"] - at["x"]) + abs(goal["y"] - at["y"]) < 3:
        break
      steps = 16 if slow else 8
      for n in range(1, steps + 1):
        move(at["x"] + (goal["x"] - at["x"]) * n / steps, at["y"] + (goal["y"] - at["y"]) * n / steps)
      at = {"x": goal["x"], "y": goal["y"]}
      tab.conn.pump(0.04 + slow / 3)
      now = look()
      if now["there"]:
        break
      if now["order"] != order:
        tab.conn.pump(0.15)  # they slide to their new places
    # Let go where the page shows it in its place. Some have it change places with what is under it at every move.
    for nudge in (1, 0, 1):
      if lies():
        break
      at = {"x": at["x"], "y": goal.get("y", at["y"]) + nudge}
      move(**at)
    if held is not None:
      tab.input("Input.dispatchDragEvent", {"type": "drop", **at, "data": held})
    tab.input("Input.dispatchMouseEvent", {"type": "mouseReleased", **at, "button": "left", "clickCount": 1})
    down = False
    return not tab.moved(mark, "Page.frameRequestedNavigation", "Page.frameStartedLoading") and not tab.dialog()
  except Interrupted:
    return False
  finally:
    with contextlib.suppress(ComputerError, OSError):
      if down and not tab.dialog():
        tab.input("Input.dispatchMouseEvent", {"type": "mouseReleased", **(over or start), "button": "left", "clickCount": 1}, timeout=2)
      tab.call("Input.setInterceptDrags", {"enabled": False}, timeout=2)


def _download(tab: Tab, n: int, folder: str | None, timeout: int, confirmation: Confirmation) -> dict:
  conn = tab.conn
  mark = 0

  def prepare_download():
    nonlocal mark
    conn.call("omarchy.downloadDirectory", {"folder": folder, "frame": tab.frame()})
    mark = len(conn.events)

  what = _click(tab, n, confirmation, prepare_download)
  guid = None
  deadline = time.monotonic() + timeout
  while True:
    if mark < len(conn.events):
      event = conn.events[mark]
      mark += 1
    else:
      event = conn._message(deadline)
      if event is None:
        break
    data = event.get("params", {})
    if tab._dialog(event):
      raise ComputerError("The page opened a dialog before the download finished", dialog=tab.dialog())
    if event.get("method") == "Browser.downloadWillBegin" and data.get("omarchySelected"):
      guid = data["guid"]
    if (event.get("method") != "Browser.downloadProgress" or data.get("guid") != guid
        or not data.get("omarchySelected")):
      continue
    if data.get("state") == "canceled":
      raise ComputerError(f"The browser canceled the download from {_q(what['name'])}")
    if data.get("state") == "completed":
      if error := data.get("omarchyDownloadError"):
        raise ComputerError(f"The browser completed the download but could not name it: {error}")
      if not data.get("filePath"):
        raise ComputerError("The browser completed the download without reporting its saved path")
      return {"downloaded": {"path": data["filePath"], "bytes": int(data["receivedBytes"])}}
  if guid:
    raise ComputerError(f"The download started and was still running after {timeout}s")
  raise ComputerError(f"No download started from {_q(what['name'])} within {timeout}s")


def _new_password(host: str, longest: int = -1) -> str:
  """The password made for this site before, or a new one, which is in the person's keyring before it is used."""
  import secrets
  import string
  names = ["application", "omarchy-agent-browser", "host", host]
  try:
    kept = subprocess.run(["secret-tool", "lookup", *names], capture_output=True, text=True, timeout=20)
    if kept.stdout.strip():
      return kept.stdout.strip()
    if kept.stderr.strip():  # not merely missing: a new one could replace the password of an account that exists
      raise ComputerError("The person's keyring could not be read, so no password was made")
    kinds = (string.ascii_lowercase, string.ascii_uppercase, string.digits)
    more = min(16, longest - 4) if longest > 0 else 16
    if more < 4:
      raise ComputerError(f"The site takes a password of {longest} characters at most, which is too short to be safe")
    letters = [secrets.choice(kind) for kind in kinds] + [secrets.choice("".join(kinds)) for _ in range(more)] + ["-"]
    secrets.SystemRandom().shuffle(letters)
    made = "".join(letters)
    subprocess.run(["secret-tool", "store", f"--label=Password for {host}, made by your agent", *names], input=made,
                   capture_output=True, text=True, timeout=20, check=True)
    if subprocess.run(["secret-tool", "lookup", *names], capture_output=True, text=True, timeout=20).stdout.strip() != made:
      raise ComputerError("The new password could not be saved in the person's keyring, so it was not used")
  except (OSError, subprocess.SubprocessError) as error:
    raise ComputerError("The new password could not be saved in the person's keyring, so it was not used: "
                        f"{type(error).__name__}") from None
  return made


def fill_new_password(tab: Tab, n: int) -> dict:
  """Fill a sign-up's password field with a password nobody is shown."""
  from urllib.parse import urlsplit
  aim, what, label = _ready(tab, n)
  where = urlsplit(tab.page()["url"])
  if where.scheme != "https" and where.hostname not in ("localhost", "127.0.0.1", "::1"):
    raise ComputerError("A new password is only made for a page over https")
  if aim.get("hidden") or not tab.js(f"window.__omarchy.takesNewPassword({n})"):
    raise ComputerError(f"{label} does not ask for a new password: the person has to fill it in")
  made = _new_password(where.netloc.rpartition("@")[2], tab.js(f"window.__omarchy.longest({n})"))
  if not tab.js(f"window.__omarchy.focus({n})", acts=True):
    raise ComputerError(f"{label} did not take focus, so nothing was typed")
  _send_keys(tab, ["ctrl+a"])
  if (urlsplit(tab.page()["url"]).hostname != where.hostname or not tab.js(f"window.__omarchy.focused({n})")
      or not tab.js(f"window.__omarchy.takesNewPassword({n})")):
    raise ComputerError(f"The page moved focus away from {label}, so nothing was typed")
  # In one breath, so that the page cannot move focus in between.
  if not tab.js(f"window.__omarchy.putSecret({n}, {json.dumps(made)})", acts=True):
    raise ComputerError(f"The page moved focus away from {label}, so nothing was typed")
  if not tab.js(f"window.__omarchy.holds({n}, {json.dumps(made)})"):
    raise ComputerError(f"{label} did not take the password as it is saved: ask the person to choose one")
  return {"filled": _shown(tab, n), "note": f"A new password, saved in the person's keyring for {where.hostname}"}


def _confirm_email(tab: Tab, timeout: float) -> dict:
  """Take the code a site mailed to its page, or give the link it mailed. Neither is shown to who asked."""
  from urllib.parse import urlsplit
  from . import mail
  host = urlsplit(tab.page()["url"]).hostname or ""
  found = mail.wait(host, timeout)
  if "link" not in found:
    code = found["code"]
    fields = tab.js("window.__omarchy.codeFields()")
    if not fields:
      raise ComputerError("The code came, but the page has no field for one: go to where it asks for it")
    longest = tab.js(f"window.__omarchy.longest({fields[0]})")
    if len(fields) > 1 or 0 < longest < len(code):
      code = re.sub(r"[^A-Za-z0-9]", "", code)
    if len(fields) not in (1, len(code)):
      raise ComputerError(f"The page takes a code of {len(fields)} letters, and the one that came has {len(code)}")
    mark = len(tab.conn.events)
    for n, part in zip(fields, code if len(fields) > 1 else [code]):
      # Some open a box only once the one before it is filled, and go on to it by themselves.
      until, filled = time.monotonic() + 1, False
      while not filled:
        if mail.site(urlsplit(tab.page()["url"]).hostname) != mail.site(host) or time.monotonic() > until:
          raise ComputerError("The page changed while the code was filled in")
        filled = tab.js(f"window.__omarchy.opens({n}) && window.__omarchy.putSecret({n}, {json.dumps(part)})", acts=True)
        if not filled:
          tab.conn.pump(0.05)
    # Many go on by themselves once it is whole.
    until = time.monotonic() + 1.2
    while time.monotonic() < until and not tab.moved(mark, "Page.frameRequestedNavigation", "Page.frameStartedLoading"):
      tab.conn.pump(0.05)
    if tab.moved(mark, "Page.frameRequestedNavigation", "Page.frameStartedLoading"):
      wait_loaded(tab, mark)
    else:
      with contextlib.suppress(ComputerError, Interrupted):
        tab.js("window.__omarchy.settle(200, 2000)", timeout=5, acts=True)
    mail.used(host)
  return {**found, "host": host}


def _slide(tab: Tab, n: int, text: str, label: str) -> bool:
  """Bring a slider the page draws itself to a number by its keys, which is how one is set without a mouse."""
  at = tab.js(f"window.__omarchy.slider({n})")
  if at is None:
    return False
  try:
    goal = float(text)
  except ValueError:
    goal = None
  if goal is None or not at["least"] <= goal <= at["most"]:
    raise ComputerError(f'{label} takes a number from {at["least"]:g} to {at["most"]:g}')
  if not tab.js(f"window.__omarchy.focus({n})", acts=True):
    raise ComputerError(f"{label} did not take focus, so it was not set")
  for _ in range(200):
    now = tab.js(f"window.__omarchy.slider({n})")["now"]
    if now == goal:
      return True
    if not tab.js(f"window.__omarchy.focused({n})"):
      raise ComputerError(f"The page moved focus away from {label}, which stands at {now:g}")
    _send_keys(tab, ["Right" if now < goal else "Left"])
    after = tab.js(f"window.__omarchy.slider({n})")["now"]
    if after == now or (after - goal) * (now - goal) < 0:
      break
  raise ComputerError(f"{label} stands at {after:g}: it does not come to {goal:g} by its keys")


def _bare(text: str) -> str:
  """What was typed without the spaces and marks a field sets out its numbers with, as in 12 34 56 78."""
  if any(c.isdigit() for c in text) and not re.search(r"[^\W\d_]{3}", text):
    text = re.sub(r"[.,]0{1,2}$", "", re.sub(r"[^\w.,+-]", "", text))
    return re.sub(r"(?<=\d)[,-](?=\d{3}(\D|$))", "", text).casefold()
  return re.sub(r"\s+", " ", text).strip()


def fill(tab: Tab, n: int, text: str, enter: bool, confirmation=None) -> dict:
  confirmation = confirmation or Confirmation()
  aim, what, label = _ready(tab, n)
  if aim.get("hidden"):
    raise ComputerError(f"{label} is not shown on the page, so it cannot be filled")
  if "secret" in what.get("states", []):
    raise ComputerError(f"{label} takes a password or other secret, which is never filled in: ask the person to enter it")
  choose = f"window.__omarchy.choose({n}, {json.dumps(text)}"
  chosen = tab.js(f"{choose}, true)")
  if isinstance(chosen, dict) and (expected := chosen.get("choice")) is not None:
    if expected["control"] != what["name"]:
      raise ComputerError(f"{label} changed before confirmation. List its options again")
    around = tab.js(f"window.__omarchy.commitment({n})")
    if (confirmation.check(expected["label"], action=f'Choose {_q(expected["label"])} in {label}',
                           question=f'{what["name"]}\n{(around or {}).get("question", "")}')
        and tab.js(f"window.__omarchy.commitment({n})") != around):
      raise ComputerError(f"The page around {label} changed during confirmation. List its options again")
    try:
      chosen = tab.js(f"{choose}, false, {json.dumps(expected)})", acts=True)
    except Interrupted:
      return {"filled": what, "note": "The page opened a dialog when the option was chosen"}
  elif chosen is None and confirmation.requested and not enter:
    confirmation.check(what["name"])
    aim, what, label = _ready(tab, n)
    if "secret" in what.get("states", []):
      raise ComputerError(f"{label} now takes a secret")
  if chosen is not None:
    if isinstance(chosen, dict) and chosen.get("changed"):
      raise ComputerError(f"{label} changed during confirmation. List its options again")
    if isinstance(chosen, dict) and "disabled" in chosen:
      raise ComputerError(f'{label} option {_q(chosen["disabled"])} is disabled',
                          candidates=[{"option": o} for o in chosen["options"]])
    if isinstance(chosen, dict):
      raise NotFound(f"{label} has no one option {_q(text)}: name it as listed", candidates=[{"option": o} for o in chosen["options"]])
    return {"filled": _shown(tab, n) or what}  # a page may draw the menu anew once it is set
  try:
    put = tab.js(f"window.__omarchy.set({n}, {json.dumps(text)})", acts=True)
  except Interrupted:
    return {"filled": what, "note": "The page opened a dialog when the field was set"}
  if put and "takes" in put:
    raise ComputerError(f'{label} is written as {put["takes"]}, which {_q(text)} is not')
  if put:
    reads = tab.js(f"window.__omarchy.value({n})")
    if reads is not None and reads != put["is"]:
      raise ComputerError(f'{label} reads {_q(reads)} after setting it: the page did not keep {_q(text)}')
    return _entered(tab, n, enter, confirmation)
  if _slide(tab, n, text, label):
    return {"filled": _shown(tab, n)}
  if "editable" not in what.get("states", []):
    raise ComputerError(f"{label} is not a field that takes text: press it instead")
  try:
    took = tab.js(f"window.__omarchy.focus({n})", acts=True)
  except Interrupted:
    return {"filled": what, "note": "The page opened a dialog when the field was focused, so nothing was typed"}
  if not took:
    _click(tab, n, confirmation if bare(what["name"]) or consequence(what["name"]) else None)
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
  if tab.dialog():
    return {"filled": what, "note": "The page opened a dialog while the field was filled"}
  reads = tab.js(f"window.__omarchy.value({n})")
  lines = lambda said: [bare_ for line in said.split("\n") if (bare_ := _bare(line))]
  if reads is not None and lines(reads) != lines(text):
    shown = reads if len(reads) <= 200 else reads[:200] + "…"
    raise ComputerError(f'{label} reads "{shown}" after filling it, not the text given')
  return _entered(tab, n, enter, confirmation)


def _entered(tab: Tab, n: int, enter: bool, confirmation) -> dict:
  """A field that was filled in, and Enter pressed there if asked, unless the page moved on to another by itself."""
  result = {"filled": _shown(tab, n)}
  if enter:
    if not tab.js(f"window.__omarchy.focused({n})"):
      result["note"] = "Enter was not sent: the field lost focus after the fill"
    else:
      _send_keys(tab, ["Return"], confirmation=confirmation)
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
    p.add_argument("--new-password", action="store_true", help="fill a sign-up's password field with a new password, saved in the person's keyring")
    p.add_argument("--confirm", action="store_true", help="ask the person to confirm this action on their desktop")
    p.add_argument("--about", help="with --confirm, what is being bought, shown to the person beside the page's total")
  elif verb == "drag":
    p.add_argument("control", help="what to drag, by its number from controls or its words")
    where = p.add_mutually_exclusive_group(required=True)
    where.add_argument("--to", help="the list or place to drop it in, by its heading, words or number")
    where.add_argument("--before", help="the item to put it before")
    for side in ("above", "below", "left", "right"):
      where.add_argument(f"--{side}", help=f"the thing to put it {HOWS[side]}")
    where.add_argument("--after", help="the item to put it after")
    p.add_argument("--confirm", action="store_true", help="ask the person to confirm this action on their desktop")
  elif verb == "wallet":
    action = p.add_mutually_exclusive_group()
    action.add_argument("--use", choices=["link", "shop", "saved"], help="pay with a one-time card from Link or Shop, connected here, or with the saved card")
    action.add_argument("--forget", action="store_true", help="take the card out of the keyring")
  elif verb == "confirm-email":
    p.add_argument("--timeout", type=float, default=120, help="seconds to wait for the mail (default 120)")
  elif verb == "shop":
    p.add_argument("query", nargs="?", help="what to look for, in every shop at once")
    p.add_argument("--order", type=_bounded(1, 50), help="the number of an offer from the last search to buy")
    p.add_argument("--quantity", type=_bounded(1, 99), default=1, help="how many of it (default 1)")
    p.add_argument("--confirm", action="store_true", help="ask the person to approve the order on their desktop")
  elif verb == "do":
    _goal(p, 60)
    p.add_argument("--start", help="the address to start at (default: the current tab)")
  elif verb == "download":
    p.add_argument("control", help="the download link or button's number or name")
    p.add_argument("--confirm", action="store_true", help="ask the person to confirm pressing the download control")
    p.add_argument("--folder", help="one folder name inside Downloads")
    p.add_argument("--timeout", type=_bounded(1, 600), default=20, help="seconds to wait for completion (default 20)")
  elif verb == "type":
    p.add_argument("text", help="the text to type where the page's focus is (- reads stdin)")
  elif verb == "key":
    p.add_argument("combos", nargs="+", help="combos such as ctrl+a, shift+Tab, Return, Down")
    p.add_argument("--confirm", action="store_true", help="ask the person to confirm a focused button or form submission")
  elif verb == "scroll":
    p.add_argument("notches", type=_bounded(1, 100, signed=True), help="positive scrolls down, negative up")
  elif verb == "read":
    p.add_argument("--limit", type=_bounded(1, 1000000), default=20000)
  elif verb == "screenshot":
    p.add_argument("--full", action="store_true", help="the whole page, not only what is in view")
    p.add_argument("--jpeg", action="store_true")
    p.add_argument("--out")
  elif verb in ("tab", "close"):
    p.add_argument("number", type=_bounded(1, 1 << 31), nargs="?" if verb == "close" else None)
  elif verb == "dialog":
    p.add_argument("answer", choices=["accept", "dismiss"])
    p.add_argument("--text", help="what to answer a prompt with")
    p.add_argument("--confirm", action="store_true", help="ask the person to confirm accepting the dialog")
  elif verb in ("back", "forward", "reload", "tabs", "quit"):
    pass
  else:
    raise Usage(f"Unknown verb {verb}")
  if verb in ("press", "type", "key", "drag"):
    p.add_argument("--no-changes", action="store_true", help="skip reporting what changed on the page")
  p.add_argument("--json", action="store_true", help="print JSON, for programs")
  return p


def current() -> str | None:
  """The tab commands work in."""
  return _state(browserd.home()).get("current")


@contextlib.contextmanager
def _looking(tab: str | None):
  """The tab a pilot works in, for what is no command of its own: in its turn, and only while that is the current one."""
  with _one_command():
    if tab and current() != tab:
      raise ComputerError("Another command changed the browser's current tab, so nothing was done")
    conn = Connection(start=False)
    try:
      yield Tab(conn)
    finally:
      conn.sock.close()


def read_on(n: int, tab: str | None = None) -> bool:
  """Leave the field being filled in, and scroll what is around a disabled control to its end, such as the terms it accepts,
  as it may wait for either. Whether there was any of it to do."""
  try:
    with _looking(tab) as here:
      return bool(here.js(f"window.__omarchy.readOn({int(n)})", acts=True))
  except (ComputerError, Interrupted):
    return False


def offers(n: int, tab: str | None = None) -> list:
  """What the browser itself suggests for a field, which is no part of the page."""
  try:
    with _looking(tab) as here:
      return here.js(f"window.__omarchy.offers({int(n)})") or []
  except (ComputerError, Interrupted):
    return []


def onward(tab: str | None = None) -> str | None:
  """Go to the end of the page, where it may "load" more, or on in a "list" that is scrolled by itself."""
  try:
    with _looking(tab) as here:
      before = here.js("window.__omarchy.onward()")
      if before is True:
        return "list"
      until = time.monotonic() + 1.8
      while time.monotonic() < until:
        time.sleep(0.1)
        if here.js("document.documentElement.scrollHeight") > before:
          return "load"
  except ComputerError:
    pass
  return None


def run(verb: str, argv: list, tab: str | None = None):
  """One command. With tab, only if that is still the current one: another agent may have changed it."""
  global worked_in
  a = _parser(verb).parse_args(argv)
  if verb == "key":
    for combo in a.combos:
      _key(combo)  # a bad combo is a usage error before the browser is started
  if verb == "open":
    a.url = _url(a.url)
  if verb == "do":  # each of its steps takes its own turn
    from . import webpilot
    a.start = a.start and _url(a.start)
    return webpilot.run(a), a.json
  if verb == "wallet":
    from . import card, wallet
    if a.use:
      return wallet.use(a.use), a.json
    return card.forget() if a.forget else card.ask(), a.json
  if verb == "shop":
    from . import offers
    if bool(a.query) == (a.order is not None):
      raise Usage("Say what to look for, or give --order the number of an offer")
    result = offers.search(a.query, buying=bool(whole)) if a.query else offers.order(a.order, a.quantity, a.confirm)
    if "open" not in result:
      return result, a.json
    verb, a.url, a.new_tab = "open", _url(result["open"]), False
  if verb in ("press", "type") and a.text is not None:
    a.text = _stdin_or(a.text)  # before taking turns, so a slow pipe holds up no other command
  with _one_command():
    if tab and current() != tab:
      raise ComputerError("Another command changed the browser's current tab, so nothing was done")
    try:
      return _run(verb, a)
    finally:
      worked_in = current()


@contextlib.contextmanager
def _one_command():
  """Commands take turns: one fills a field by focusing it and typing where focus is, and another must not
  move that focus, or the current tab, in between."""
  with open(browserd.home() / "command.lock", "a") as lock:
    fcntl.flock(lock, fcntl.LOCK_EX)
    yield


def _no_dialog(dialog: dict | None) -> None:
  if dialog:
    raise ComputerError(f"The page has a {dialog.get('type', '')} dialog open: {_q(dialog.get('message', ''))}. "
                        "Answer it with omarchy agent browser dialog accept or dismiss", dialog=dialog)


def _run(verb: str, a):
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
  report = verb in ("press", "type", "key", "drag") and not a.json and not a.no_changes
  if verb == "open":
    if not a.new_tab:
      tab = Tab(conn, navigating=True)
      if tab.target["url"] in ("", "about:blank"):
        tab.frame()  # sent on before it has answered once, the page Chrome starts with now and then never answers again
      _no_dialog(tab.dialog())
    else:
      tab = Tab(conn, _new_tab(conn))
      tab.choose()
    mark = len(conn.events)
    try:
      went = tab.input("Page.navigate", {"url": a.url}, timeout=30)
    except Interrupted:
      return {"dialog": tab.dialog()}, a.json
    if went.get("errorText"):
      raise ComputerError(f"{a.url} did not open: {went['errorText']}")
    note = wait_loaded(tab, mark, started=bool(went.get("loaderId")))
    return _after_load(tab, note), a.json
  if verb == "tabs":
    current = _state(conn.home).get("current")
    tabs = pages(conn)
    current = current or (tabs[0]["targetId"] if tabs else None)
    return {"tabs": [{"n": t["n"], "title": t["title"], "url": t["url"], "current": t["targetId"] == current}
                     for t in tabs]}, a.json
  if verb in ("tab", "close"):
    chosen = next((t for t in pages(conn) if t["n"] == a.number), None)
    if a.number is not None and chosen is None:
      raise NotFound(f"There is no tab {a.number}: omarchy agent browser tabs lists them")
    if verb == "tab":
      tab = Tab(conn, chosen)
      tab.choose()
      tab.call("Page.bringToFront")
      return _after_load(tab), a.json
    target = chosen or Tab(conn).target
    conn.call("Target.closeTarget", {"targetId": target["targetId"]})
    deadline = time.monotonic() + 5  # the browser answers before the tab is gone; tabs right after must not list it
    while any(t["targetId"] == target["targetId"] for t in conn.call("Target.getTargets", timeout=5)["targetInfos"]):
      if time.monotonic() > deadline:
        raise ComputerError(f"Tab {_q(target['title'])} was asked to close but is still open: the page may be busy")
      conn.pump(0.05)
    return {"closed": {"title": target["title"], "url": target["url"]}}, a.json
  tab = Tab(conn)
  before = {t["targetId"] for t in pages(conn)} if verb in ("press", "type", "key", "drag") else set()
  dialog = tab.dialog()
  if verb == "dialog":
    if not dialog:
      raise NotFound("No dialog is open on the page")
    params = {"accept": a.answer == "accept"}
    if params["accept"]:
      message = dialog.get("message") or "Accept browser dialog"
      # The dialog's own button is a bare OK: the message is the question it answers.
      if Confirmation(a.confirm).check("OK", action=message, question=message):
        current = tab.dialog()
        if current != dialog:
          raise ComputerError("The browser dialog changed during confirmation")
    if a.text is not None:
      if a.answer == "accept" and dialog.get("type") == "prompt" and SECRET.search(dialog.get("message") or ""):
        raise ComputerError(f"The page's prompt asks for a password or other secret, which is never typed in: {_q(dialog['message'])}. "
                            "Dismiss it, or ask the person to answer it")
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
  _no_dialog(dialog)
  if verb == "controls":
    return fresh(tab, all=a.all, find=a.find, role=a.role, limit=a.limit), a.json
  if verb == "download":
    try:
      return _download(tab, _target(tab, a.control, None), a.folder, a.timeout, Confirmation(a.confirm)), a.json
    finally:
      with contextlib.suppress(ComputerError, OSError):
        conn.call("omarchy.releaseDownloadDirectory", timeout=2)
      conn.sock.close()
  if verb == "read":
    return tab.js(f"window.__omarchy.text({a.limit})"), a.json
  if verb == "confirm-email":
    found = _confirm_email(tab, a.timeout)
    if "link" in found:
      a.url, a.new_tab = found["link"], False
      from . import mail
      try:
        came = _run("open", a)[0]
      except ComputerError as error:
        raise ComputerError(str(error).replace(found["link"], "the link in the mail")) from None
      _no_dialog(came.get("dialog"))  # it was not left yet
      if (there := urllib.parse.urlsplit(came.get("url", "")).hostname) and mail.site(there) != mail.site(found["host"]):
        raise ComputerError(f"The link in the mail led on to {there}, so the address may not be confirmed: look at the page")
      mail.used(found["host"])  # only now, so that one that did not open can be tried again
      return {**came, **({"url": mail.hushed(came["url"])} if "url" in came else {}), "confirmed": "link"}, a.json
    return {"confirmed": "code", "from": found["from"]}, a.json
  if verb in ("press", "type", "key", "drag"):
    text = None
    if verb == "press":
      if a.enter and a.text is None:
        raise Usage("--enter goes with --text")
      if a.about and (not a.confirm or a.text is not None or a.new_password):
        raise Usage("--about goes with --confirm, on a button that buys")
      if a.new_password and (a.text is not None or a.enter):
        raise Usage("--new-password makes the text itself: leave out --text and --enter")
      n, text = _target(tab, a.control, a.role), a.text
    elif verb == "type":
      text = a.text
      if not text:
        raise Usage("Nothing to type")
    watch = Watch(tab) if report else None
    try:
      if verb == "press":
        confirmation = Confirmation(a.confirm)
        if a.new_password:
          result = fill_new_password(tab, n)
        elif text is None:
          # What the page did while the person decided is not what the press did.
          result = {"pressed": _click(tab, n, confirmation, watch.restart if watch and a.confirm else None, a.about)}
        else:
          from . import mail
          at, host = time.time(), mail.account() and not tab.js(f"window.__omarchy.signsIn({n})") and urllib.parse.urlsplit(tab.page()["url"]).hostname
          result = fill(tab, n, text, a.enter, confirmation)
          if host:
            mail.filled(host, text, at)
      elif verb == "drag":
        how = next(h for h in HOWS if getattr(a, h) is not None)
        result = _drag(tab, a.control, getattr(a, how), how, Confirmation(a.confirm))
        if not watch:  # it may still slide into place, where it cannot be taken up again
          with contextlib.suppress(ComputerError, Interrupted):
            tab.js("window.__omarchy.settle(150, 800)", timeout=3, acts=True)
      elif verb == "type":
        if _secret_focused(tab):  # looked at after the report's snapshot, which a page can answer by moving focus
          raise ComputerError(SECRET_FOCUS)
        try:
          tab.input("Input.insertText", {"text": text})
        except Interrupted:
          pass
        result = {"typed": len(text)}
      else:
        _send_keys(tab, a.combos, guard=True, confirmation=Confirmation(a.confirm))
        result = {"keys": a.combos}
    except BaseException:
      if watch:
        watch.close()
      raise
    if watch:
      result["changes"] = watch.report()
    return _noted(tab, result, before, report, text is not None and not a.enter if verb == "press" else False), a.json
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
      return {"dialog": tab.dialog()}, a.json
    note = wait_loaded(tab, mark)
    return _after_load(tab, note), a.json
  if verb == "screenshot":
    from . import card
    card.mask(tab)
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
  if r.get("puzzle"):
    lines.append("the page waits for its check that a person is there: ask the person to answer it")
  more = [f"{r['below']} more below" if r.get("below") else "", f"{r['above']} above" if r.get("above") else ""]
  if any(more):
    lines.append(", ".join(filter(None, more)) + ": scroll, or controls --find or --all")
  if r.get("truncated"):
    lines.append("Stopped at the limit: pass --limit for more, or narrow with --find")
  return lines


def _changes(c: dict) -> list:
  if c.get("closed"):
    return ["the tab closed: omarchy agent browser tabs lists the others, and tab <number> chooses one"]
  if "dialog" in c:
    d = c["dialog"]
    return [f"the page opened a {d.get('type', '')} dialog: {_q(d.get('message', ''))}",
            "answer it with omarchy agent browser dialog accept or dismiss"]
  if c.get("navigated"):
    return ["now:"] + _listing(c) + ([c["note"]] if c.get("note") else [])
  page = _page_line(c["page"]) if c.get("moved") else f"now {_q(c['page']['title'])}"
  if not c["new"] and not c["gone"]:
    return [f"{page}: no controls changed in view (text is not compared: omarchy agent browser read)"]
  counts = [f"{len(c['new'])} new or changed" if c["new"] else "", f"{len(c['gone'])} gone from view" if c["gone"] else "",
            f"{c['same']} as before"]
  lines = [f"{page}: " + ", ".join(filter(None, counts))] + [control(e) for e in c["new"][:40]]
  if len(c["new"]) > 40:
    lines.append(f"{len(c['new']) - 40} more: omarchy agent browser controls")
  return lines


def lies(r: dict) -> str:
  """Where what was dragged lies now."""
  how = next(h for h in HOWS if h in r)
  place = f'{HOWS[how]} {_q(r[how])}'
  said = (f'{_q(r["dragged"])} is already {place}' if r.get("already") else f'{_q(r["dragged"])} is now {place}' if r["there"]
          else f'{_q(r["dragged"])} was dropped there' if how == "to" else f'{_q(r["dragged"])} was dragged, but is not {place}')
  if how == "to" and r["sorted"] and r["order"].count(r["dragged"]) == r["order"].count(r[how]) == 1 and abs(side := r["order"].index(r["dragged"]) - r["order"].index(r[how])) == 1:
    said = f'{_q(r["dragged"])} is now right {"before" if side < 0 else "after"} {_q(r[how])}'
  order = r["order"] if r["there"] or how != "to" or r["sorted"] else []
  return said + (f'. The order there: {", ".join(f"{n}. {what}" for n, what in enumerate(order, 1))}' if 1 < len(order) <= 20 else "")


def render(verb: str, r: dict) -> str:
  if verb == "shop":
    from . import offers
    if "offers" in r:
      return offers.listing(r["offers"])
    if "placed" in r:
      return f'order placed: {r["placed"]["what"]} for {r["placed"]["total"]} at {r["placed"]["shop"]}, order {r["placed"]["order"]}'
    verb = "open"
  if verb == "confirm-email":
    if r["confirmed"] == "code":
      return f'filled in the code that {r["from"]} sent'
    verb = "open"
  if "dialog" in r and verb in ("open", "tab", "scroll", "back", "forward", "reload"):
    return "\n".join(_changes({"dialog": r["dialog"]}))
  if verb in ("open", "controls", "tab", "scroll", "back", "forward", "reload"):
    return "\n".join(_listing(r) + ([r["note"]] if r.get("note") else []))
  if verb == "read":
    more = f"\n… {r['total'] - len(r['text'])} more characters: pass --limit" if r["total"] > len(r["text"]) else ""
    return f"{_page_line(r)}\n{r['text']}{more}"
  if verb == "download":
    saved = r["downloaded"]
    return f'downloaded {_q(saved["path"])} ({saved["bytes"]} bytes)'
  if verb == "tabs":
    return "\n".join(f"{t['n']} {_q(t['title'])} {t['url']}" + (" [current]" if t["current"] else "") for t in r["tabs"]) or "no tabs"
  if verb == "close":
    return f"closed {_q(r['closed']['title'])} {r['closed']['url']}"
  if verb == "do":
    return r["answer"]
  if verb == "wallet" and "use" in r:
    return {"saved": "pays with the saved card", "link": "pays with a one-time card from Link, for each order you approve there",
            "shop": "pays with a one-time card from Shop, for each order you approve there"}[r["use"]]
  if verb == "wallet":
    return f'saved the card ending {r["card"]}: it is typed in only where you approve a purchase' if r["card"] else "no card is saved"
  if verb == "quit":
    return "browser closed" if r["quit"] == "closed" else "browser was not running"
  if verb == "dialog":
    head = f"dialog {'accepted' if r['dialog'] == 'accept' else 'dismissed'}: {_q(r.get('message') or '')}"
    if r.get("page") and "dialog" in r["page"]:
      return "\n".join([head] + _changes({"dialog": r["page"]["dialog"]}))
    page = r.get("page") or {}
    return "\n".join([head] + (_listing(page) + ([page["note"]] if page.get("note") else []) if page else []))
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
  elif verb == "drag":
    lines.append(lies(r))
  elif verb == "key":
    lines.append(f"sent {' '.join(r['keys'])}")
  if r.get("changes"):
    if refused := r["changes"].get("refused"):
      lines.append(f'not sent: {_q(refused["name"])} says {_q(refused["why"])}')
    lines += _changes(r["changes"])
  elif r.get("closed"):
    lines += _changes({"closed": True})
  elif r.get("dialog"):
    lines += _changes({"dialog": r["dialog"]})
  for t in r.get("opened", []):
    lines.append(f'opened tab {t["n"]}: {_q(t["title"])} {t["url"]} (omarchy agent browser tab {t["n"]} goes there)')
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
  return 1 if verb == "do" and not result["done"] else 0


if __name__ == "__main__":
  sys.exit(main(sys.argv[1:]))
