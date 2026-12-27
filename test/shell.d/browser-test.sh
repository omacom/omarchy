#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export OMARCHY_PATH="$ROOT"
export PATH="$ROOT/bin:$PATH"

TMP_ROOT=$(mktemp -d)
trap 'omarchy-agent-browser quit >/dev/null 2>&1 || true; rm -rf -- "$TMP_ROOT"' EXIT
# A Hyprland of its own: the helper must not read the events or monitors of the desktop running the test.
export XDG_RUNTIME_DIR="$TMP_ROOT/run" XDG_STATE_HOME="$TMP_ROOT/state" XDG_DOWNLOAD_DIR="$TMP_ROOT/downloads" HYPRLAND_INSTANCE_SIGNATURE=omarchy-browser-test
mkdir -m 700 "$XDG_RUNTIME_DIR"

# Bad arguments are refused with status 2, and only open starts a browser.
status=0
omarchy-agent-browser key "ctrl+" >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "an incomplete combo should exit 2, got $status"
status=0
omarchy-agent-browser open "two words" >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "a URL with a space should exit 2, got $status"
status=0
omarchy-agent-browser controls >/dev/null 2>"$TMP_ROOT/err" || status=$?
(( status == 1 )) && grep -q "not running" "$TMP_ROOT/err" || fail "controls with no browser should say it is not running"

PYTHONPATH="$ROOT/default/computer" python3 - <<'PY'
import json, os, socket, subprocess, sys, threading, time
from omarchy_computer import browser, browserd, card
from omarchy_computer.errors import ComputerError, Usage

# Combos become DevTools key events; editing shortcuts carry the command Chromium runs for them.
# What waits for a slow reader goes out whole and in order, however little it takes at a time.
box, got = browserd.Outbox(), bytearray()
for i in range(3000):
  box.add(f"message {i}\n".encode())
def slowly(part):
  got.extend(bytes(part[:7]))
  return min(7, len(part))
while len(box):
  box.write(slowly)
  box.add(b"")
assert got.decode().splitlines() == [f"message {i}" for i in range(3000)]
assert browser._key("ctrl+a") == {"key": "a", "code": "KeyA", "windowsVirtualKeyCode": 65, "modifiers": 2, "commands": ["selectAll"]}
assert browser._key("Return")["text"] == "\r" and browser._key("shift+Tab")["modifiers"] == 8
assert browser._key("shift+a")["key"] == "A" and browser._key("shift+a")["text"] == "A"
assert "text" not in browser._key("ctrl+l")
assert browser._key("ctrl++")["key"] == "+" and browser._key("ctrl++")["modifiers"] == 2 and browser._key("+")["text"] == "+"
for bad in ("hyper+a", "ctrl+", "Nonsense"):
  try:
    browser._key(bad)
    raise AssertionError(f"{bad} should be refused")
  except Usage:
    pass

# A bare host is opened over https, localhost over http, and other schemes are refused.
assert browser._url("example.com/a") == "https://example.com/a"
assert browser._url("localhost:3000") == "http://localhost:3000"
assert browser._url("about:blank") == "about:blank"
for bad in ("ftp://example.com", "two words", ""):
  try:
    browser._url(bad)
    raise AssertionError(f"{bad!r} should be refused")
  except Usage:
    pass

# The browser is started through Hyprland on the agent's workspace, with its pipe on the FIFOs.
argv = browserd.command("chromium", browserd.home())
assert argv[:3] == ["sh", "-c", 'd=$0; exec "$@" 3<"$d/in" 4>"$d/out"'] and "--remote-debugging-pipe" in argv
assert f"--user-data-dir={browserd.profile()}" in argv and "--class=omarchy-browser" in argv
assert os.stat(browserd.home()).st_mode & 0o777 == 0o700

from unittest.mock import patch as patched
from omarchy_computer import offers as shop_offers
assert shop_offers._address("https://[broken]") is None
with patched.object(shop_offers, "_shop", return_value={"products": [
  {"title": "Bad", "variants": [{"id": "v0", "checkout_url": "https://[broken]", "price": {"amount": 500, "currency": "USD"}, "seller": {"url": "https://[broken]", "domain": "bad.test"}, "availability": {"available": True}}]},
  {"title": "Good", "variants": [{"id": "v1", "title": "Default Title", "checkout_url": "https://shop.example/buy/1:1", "price": {"amount": 900, "currency": "USD"}, "seller": {"name": "Shop", "url": "https://shop.example", "domain": "shop.myshopify.com"}, "availability": {"available": True}}]},
]}):
  found_offers = shop_offers.search("test")["offers"]
  assert len(found_offers) == 1 and found_offers[0]["title"] == "Good", found_offers
with patched.object(card, "forget", return_value={"card": None}) as forget:
  assert browser.run("wallet", ["--use", "saved"])[0] == {"use": "saved"}
  try:
    browser.run("wallet", ["--forget", "--use", "saved"])
    raise AssertionError("choosing a payment method must not silently ignore --forget")
  except Usage:
    pass
  forget.assert_not_called()
  assert browser.render("wallet", browser.run("wallet", ["--forget"])[0]) == "no card is saved"
  forget.assert_called_once_with()

# It is the person's default browser, each with a profile of its own, or one that can be driven where theirs cannot.
for default, installed, chosen in (("chromium.desktop", {"google-chrome-stable", "chromium"}, "chromium"), ("firefox.desktop", {"chromium", "firefox", "brave"}, "chromium"),
                                   ("firefox.desktop", {"chromium", "google-chrome-stable"}, "chromium"),
                                   ("brave-browser.desktop", {"google-chrome-stable", "brave"}, "brave"), ("chromium.desktop", {"google-chrome-stable"}, "google-chrome-stable")):
  with patched.object(browserd.subprocess, "run", return_value=subprocess.CompletedProcess([], 0, default + "\n")), \
       patched.object(browserd.shutil, "which", side_effect=lambda name: name in installed):
    assert browserd.binary() == chosen, (default, installed, browserd.binary())
assert browserd.profile("brave") != browserd.profile("chromium")
# The one profile there was before goes to the browser that had it, and stays for a Chromium that comes back.
browserd.profile().mkdir(parents=True)
(browserd.profile() / "Local State").write_text("{}")
with patched.object(browserd.shutil, "which", side_effect=lambda name: name in {"google-chrome-stable", "brave"}):
  browserd.adopt("brave")
  assert not browserd.profile("brave").exists(), "another browser's sign-ins were taken"
  browserd.adopt("google-chrome-stable")
  assert (browserd.profile("google-chrome-stable") / "Local State").exists() and browserd.profile().exists()

# An approval is headed by what is paid and where, since the shell cuts its text to two lines; an unclear total is not guessed.
from omarchy_computer import commitment
buying = {"site": "shop.example", "about": "2 <b>packs</b>"}
for total, heading, first in (("Order total: $8.00", "Approve $8.00 at shop.example?", "Claude is buying: 2 &lt;b&gt;packs"),
                              ("Total: $43.98 \u00b7 Order total: $48.38", "Approve this purchase at shop.example?", "Total: $43.98"),
                              (None, "Approve this purchase at shop.example?", "The page shows no single total")):
  with patched.object(commitment, "agent", return_value=("\ue90e", "Claude")):
    head, body, _ = commitment._described("Buy", "", {**buying, "total": total})
  assert head == heading and body.startswith(first), (head, body)

# Chromium keeps only the last --disable-features, so ours carries the ones in the browser's flags file.
config = os.path.join(os.environ["XDG_RUNTIME_DIR"], "config")
os.mkdir(config)
os.environ["XDG_CONFIG_HOME"] = config
open(os.path.join(config, "chrome-flags.conf"), "w").write("# --disable-features=No\n--disable-features=One,Two\n--no-first-run\n")
assert "--disable-features=One,Two,FileSystemAccessLocal" in browserd.command("google-chrome-stable", browserd.home())
assert "--disable-features=FileSystemAccessLocal" in browserd.command("chromium", browserd.home())
del os.environ["XDG_CONFIG_HOME"]

# A fake browser speaks the pipe, so the helper's relay and lifetime are checked without one.
fake = os.path.join(os.environ["XDG_RUNTIME_DIR"], "fake-browser.py")
open(fake, "w").write(r'''
import json, os, sys
inp, out, buf = os.fdopen(3, "rb", 0), os.fdopen(4, "wb", 0), b""
attached, log = [], []
def send(m): out.write(json.dumps(m).encode() + b"\0")
while True:
  chunk = inp.read(65536)
  if not chunk: break
  buf += chunk
  while b"\0" in buf:
    raw, buf = buf.split(b"\0", 1)
    m = json.loads(raw); method = m["method"]
    log.append([m.get("sessionId"), method, m.get("params")])
    if method == "SystemInfo.getProcessInfo": send({"id": m["id"], "result": {"processInfo": [{"type": "browser", "id": os.getpid()}]}})
    elif method == "Target.getTargets": send({"id": m["id"], "result": {"targetInfos": [{"targetId": "T1", "type": "page", "title": "Fake", "url": "about:blank"}]}})
    elif method == "Target.attachToTarget":
      attached.append(m["params"]["targetId"])
      send({"id": m["id"], "result": {"sessionId": f"S{len(attached)}"}})
    elif method == "Page.enable":
      send({"id": m["id"], "result": {}})
      send({"method": "Page.javascriptDialogOpening", "sessionId": m["sessionId"], "params": {"type": "confirm", "message": "Sure?"}})
    elif method == "Target.setAutoAttach":
      send({"method": "Target.attachedToTarget", "params": {"sessionId": "A2", "waitingForDebugger": True,
            "targetInfo": {"targetId": "T2", "type": "page", "url": "about:blank"}}})
    elif method == "Ask": send({"method": "Page.fileChooserOpened", "sessionId": m["params"]["session"], "params": {"mode": "selectSingle"}}); send({"id": m["id"], "result": {}})
    elif method == "Worker":
      send({"method": "Target.attachedToTarget", "params": {"sessionId": "W1", "waitingForDebugger": True,
            "targetInfo": {"targetId": "TW", "type": "worker", "url": ""}}}); send({"id": m["id"], "result": {}})
    elif method == "Open":
      send({"method": "Target.attachedToTarget", "params": {"sessionId": "A3", "waitingForDebugger": True,
            "targetInfo": {"targetId": "T3", "type": "page", "url": "about:blank", "openerId": "T1"}}}); send({"id": m["id"], "result": {}})
    elif method == "Flood":
      for i in range(m["params"]["n"]): send({"method": "Page.frameStartedLoading", "params": {"frameId": "F", "pad": "x" * 1024}})
      send({"id": m["id"], "result": {}})
    elif method == "Echo": send({"id": m["id"], "result": {"attached": attached, "session": m.get("sessionId"), "log": log}})
    elif method == "Browser.close": sys.exit(0)
''')
real_command, real_dispatch = browserd.command, browserd.hypr.dispatch
browserd.command = lambda program, d: ["sh", "-c", 'd=$0; exec "$@" 3<"$d/in" 4>"$d/out"', str(d), sys.executable, fake]
browserd.hypr.dispatch = lambda lua, *legacy: subprocess.Popen(browserd.command("x", browserd.home()))
browserd.binary = lambda: "chromium"
events_dir = os.path.join(os.environ["XDG_RUNTIME_DIR"], "hypr", "omarchy-browser-test")
os.makedirs(events_dir)
hyprland = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
hyprland.bind(os.path.join(events_dir, ".socket2.sock"))
hyprland.listen(1)
helper = threading.Thread(target=browserd.serve, daemon=True)
helper.start()
deadline = time.time() + 10
while not (browserd.home() / "socket").exists() and time.time() < deadline:
  time.sleep(0.05)
assert os.stat(browserd.home() / "socket").st_mode & 0o777 == 0o600, "only this user may open the helper's socket"

# Two commands asking for a tab's session share one, attached once; ids are each command's own.
one, two = browser.Connection(start=False), browser.Connection(start=False)
s1 = one.call("omarchy.session", {"targetId": "T1"})["sessionId"]
s2 = two.call("omarchy.session", {"targetId": "T1"})["sessionId"]
assert s1 == s2 == "S1", (s1, s2)
echo = two.call("Echo", {}, session=s2)
assert echo["attached"] == ["T1"] and echo["session"] == "S1", echo
# A page the browser opens is held until it holds its file choosers and is kept awake, then let go, and keeps that session.
assert [m for s, m, _ in echo["log"] if s == "A2"] == ["Page.enable", "Page.setInterceptFileChooserDialog", "Emulation.setFocusEmulationEnabled",
                                                          "Runtime.runIfWaitingForDebugger"], echo["log"]

# While the person has the agent's workspace open, file choosers are theirs; once it is put away, held again.
hyprland.settimeout(5)
events, _ = hyprland.accept()
def intercepting():
  log = two.call("Echo", {})["log"]
  return {s: p["enabled"] for s, m, p in log if m == "Page.setInterceptFileChooserDialog"}
events.sendall(b"workspace>>1\nactivespecial>>special:agent,DP-1\n")
deadline = time.time() + 5
while time.time() < deadline and intercepting() != {"S1": False, "A2": False}:
  time.sleep(0.05)
assert intercepting() == {"S1": False, "A2": False}, intercepting()
events.sendall(b"activespecial>>,DP-1\n")
deadline = time.time() + 5
while time.time() < deadline and intercepting() != {"S1": True, "A2": True}:
  time.sleep(0.05)
assert intercepting() == {"S1": True, "A2": True}, intercepting()
# A monitor unplugged while showing the workspace says nothing more about it: choosers are held again.
events.sendall(b"activespecial>>special:agent,DP-1\n")
deadline = time.time() + 5
while time.time() < deadline and intercepting() != {"S1": False, "A2": False}:
  time.sleep(0.05)
events.sendall(b"monitorremoved>>DP-1\n")
deadline = time.time() + 5
while time.time() < deadline and intercepting() != {"S1": True, "A2": True}:
  time.sleep(0.05)
assert intercepting() == {"S1": True, "A2": True}, intercepting()
# If Hyprland's events stop while the person is looking, there is no telling when they stop: choosers are held.
events.sendall(b"activespecial>>special:agent,DP-1\n")
deadline = time.time() + 5
while time.time() < deadline and intercepting() != {"S1": False, "A2": False}:
  time.sleep(0.05)
events.close()
deadline = time.time() + 5
while time.time() < deadline and intercepting() != {"S1": True, "A2": True}:
  time.sleep(0.05)
assert intercepting() == {"S1": True, "A2": True}, intercepting()

# Nothing the browser attaches is left paused, whatever kind it is.
one.call("Worker", {})
deadline = time.time() + 5
while time.time() < deadline and ["W1", "Runtime.runIfWaitingForDebugger"] not in [[s, m] for s, m, _ in two.call("Echo", {})["log"]]:
  time.sleep(0.05)
assert ["W1", "Runtime.runIfWaitingForDebugger"] in [[s, m] for s, m, _ in two.call("Echo", {})["log"]]

# A tab a page opens is attached and held like any other.
one.call("Open", {})
deadline = time.time() + 5
while time.time() < deadline and "A3" not in [s for s, m, _ in two.call("Echo", {})["log"]]:
  time.sleep(0.05)
assert ["A3", "Runtime.runIfWaitingForDebugger"] in [[s, m] for s, m, _ in two.call("Echo", {})["log"]]
assert one.call("omarchy.session", {"targetId": "T2"})["sessionId"] == "A2"
# A dialog the page opened is remembered for whoever asks next.
deadline = time.time() + 5
while time.time() < deadline and not one.call("omarchy.dialog", {"sessionId": "S1"})["dialog"]:
  time.sleep(0.05)
assert one.call("omarchy.dialog", {"sessionId": "S1"})["dialog"]["message"] == "Sure?"
# A page's ask for a file is kept for its own tab until a command looks, then forgotten.
one.call("Ask", {"session": "S1"})
assert two.call("omarchy.asked", {"sessionId": "A2"})["asked"] is False, "another tab's ask is not this one's"
assert two.call("omarchy.asked", {"sessionId": "S1"})["asked"] is True
assert one.call("omarchy.asked", {"sessionId": "S1"})["asked"] is False
# A command that stops reading never holds up the others: the browser's events wait in its buffer, not in the helper.
idle = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
idle.connect(str(browserd.home() / "socket"))
one.call("Flood", {"n": 20000}, timeout=30)  # about 20 MB of events, far more than a socket holds
started = time.monotonic()
two.call("Echo", {})
assert time.monotonic() - started < 2, f"a command waited {time.monotonic() - started:.1f}s behind one that is not reading"
idle.close()
# Tabs keep their numbers in the order first seen.
assert [t["targetId"] for t in browser.pages(one)] == ["T1"]

# Closing the browser ends the helper, which takes its socket and FIFOs with it.
try:
  one.call("Browser.close", timeout=2)
except ComputerError:
  pass
helper.join(10)
assert not helper.is_alive(), "the helper should exit with the browser"
assert not any((browserd.home() / n).exists() for n in ("socket", "in", "out"))
browserd.command, browserd.hypr.dispatch = real_command, real_dispatch

# Commands take turns: one waits while another holds the browser.
import fcntl
with open(browserd.home() / "command.lock", "a") as held:
  fcntl.flock(held, fcntl.LOCK_EX)
  waiting = subprocess.Popen(["omarchy-agent-browser", "tabs"], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
  time.sleep(0.5)
  assert waiting.poll() is None, "a command should wait while another holds the browser"
assert waiting.wait(10) == 1, "once free, it runs (and says no browser is running)"

# A browser of the agent's profile left without a helper is ended before a new one starts; a renderer of it,
# or any other program, is not.
profile = f"--user-data-dir={browserd.profile()}"
stray = subprocess.Popen([sys.executable, "-c", "import time; time.sleep(60)", profile, "--remote-debugging-pipe"])
child = subprocess.Popen([sys.executable, "-c", "import time; time.sleep(60)", profile, "--remote-debugging-pipe", "--type=renderer"])
time.sleep(0.2)
assert stray.pid in browserd.orphans() and child.pid not in browserd.orphans()
browserd.end_orphans(timeout=5)
assert stray.wait(5) is not None and child.poll() is None
child.kill()

# Once pidfd_open watches the browser process, Relay.run blocks without periodic polling or _alive() calls.
if hasattr(os, "pidfd_open"):
  r_in, w_in = os.pipe()
  r_out, w_out = os.pipe()
  srv = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
  sock_path = os.path.join(os.environ["XDG_RUNTIME_DIR"], "pidfd-test.sock")
  srv.bind(sock_path)
  srv.listen(1)
  relay = browserd.Relay(w_in, r_out, srv)
  timeouts, alive_calls = [], []
  real_select, real_alive = relay.sel.select, browserd._alive
  def watched_select(timeout=None):
    timeouts.append(timeout)
    if relay.exit_fd is not None:
      relay.gone = True
      return []
    return real_select(timeout=timeout)
  relay.sel.select = watched_select
  browserd._alive = lambda pid: alive_calls.append(pid) or True
  os.write(w_out, json.dumps({"id": 1, "result": {"processInfo": [{"type": "browser", "id": os.getpid()}]}}).encode() + b"\0")
  try:
    relay.run()
  finally:
    browserd._alive = real_alive
    for fd in (r_in, w_in, r_out, w_out):
      os.close(fd)
    srv.close()
    os.unlink(sock_path)
  assert timeouts[-1] is None, f"expected event-only wait once pidfd is registered, got {timeouts}"
  assert len(alive_calls) == 1, f"expected only the single post-pidfd check, got {alive_calls}"

import errno
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

# Mounted download folders still get an atomically published name with no overwrite.
with TemporaryDirectory() as work:
  source, folder = Path(work) / "downloads", Path(work) / "folder"
  source.mkdir()
  folder.mkdir()
  (source / "guid").write_bytes(b"new file")
  (folder / "notes.txt").write_bytes(b"existing")
  real_link = os.link
  def mounted_link(*args, **kwargs):
    if kwargs["src_dir_fd"] != kwargs["dst_dir_fd"]:
      raise OSError(errno.EXDEV, "cross-device link")
    return real_link(*args, **kwargs)
  with patch.object(os, "link", side_effect=mounted_link):
    saved, size = browserd.name_download(source, folder, "guid", "notes.txt")
  assert saved.name == "notes (1).txt" and size == 8 and saved.read_bytes() == b"new file"
  assert (folder / "notes.txt").read_bytes() == b"existing"
  assert not list(source.iterdir()) and len(list(folder.iterdir())) == 2

# A banner appearing after the download directory is armed still blocks the click.
covered = {"control": {"role": "link", "name": "Notes"}, "covered": {"role": "dialog", "name": "Cookies"}}
try:
  browser._checked_aim(covered)
  raise AssertionError("a fresh cover must block clicking")
except ComputerError as error:
  assert error.details.get("covering") == covered["covered"], error

# Output stays a few short lines.
listing = {"title": "Shop", "url": "https://shop.test/", "controls": [{"n": 1, "role": "textbox", "name": "Search", "value": "", "states": ["editable"]}], "above": 0, "below": 3, "truncated": False}
assert browser.render("controls", listing) == 'page "Shop" https://shop.test/\n1 textbox "Search" = "" [editable]\n3 more below: scroll, or controls --find or --all'
changes = {"page": {"title": "Shop", "url": "https://shop.test/"}, "new": [{"n": 5, "role": "button", "name": "Clicked 1"}], "gone": [], "same": 7}
assert browser.render("press", {"pressed": {"n": 5, "role": "button", "name": "Count"}, "changes": changes}) == \
  'pressed 5 button "Count"\nnow "Shop": 1 new or changed, 7 as before\n5 button "Clicked 1"'
assert "dialog accept or dismiss" in browser.render("press", {"pressed": {"n": 6, "role": "button", "name": "Delete"}, "changes": {"dialog": {"type": "confirm", "message": "Sure?"}}})
PY

pass "omarchy agent browser parses, relays and keeps its helper to this user"

# What confirms an address is found in the mail of the site it was given to, and nothing else is taken for it.
PYTHONPATH="$ROOT/default/computer" python3 - <<'PY'
import contextlib, os, socketserver, threading, time
from unittest.mock import patch
from omarchy_computer import mail
from omarchy_computer.errors import ComputerError

link = lambda to, said: f"<style>p {{ width: 482913px }}</style><p>Hello</p><a href='{to}'><span>{said}</span></a><p>500 Main Street, 94107</p>"
for host, sender, subject, body, want in (
    ("www.notely.so", "hi@mail.notely.so", "Your code", "<p>Your temporary code is:</p><b>482913</b><p>(c) 2027 Notely</p>", {"code": "482913"}),
    ("chatter.com", "no-reply@chatter.com", "Chatter confirmation code: K7B-9QF", "<div>K7B-9QF</div>", {"code": "K7B-9QF"}),
    ("chatter.com", "no-reply@chatter.com", "Welcome", "Use the code 119 204 to go on, or 55 of us will wait. Your verification code: 119204", {"code": "119204"}),
    ("app.boardly.co.uk", "team@boardly.co.uk", "Confirm your address", link("https://click.mailer.example/x1", "Confirm my email"), {"link": "https://click.mailer.example/x1"}),
    ("boardly.com", "team@boardly.com", "Verify your email", link("https://app.boardly.com/t/1", "Get started"), {"link": "https://app.boardly.com/t/1"}),
    ("boardly.com", "team@boardly.com", "Your sign-in code", "<b>482913</b> is your code", None),
    ("boardly.com", "team@boardly.com", "Confirm your email", "<div><a href='/login'>Log in</a> Your verification code: 482913</div>", {"code": "482913"}),
    ("boardly.com", "team@boardly.com", "Your code", "Sign in with this code: 482913", None),
    ("boardly.com", "team@boardly.com", "Your code", "To sign in, enter code 482913", None),
    ("boardly.com", "team@boardly.com", "Your code", "<p>Your verification code is 482913.</p><table><tr><td>500 Main Street</td><td>94107</td></tr></table>", {"code": "482913"}),
    ("boardly.com", "team@boardly.com", "Confirm your email address", link("https://boardly.com/login", "Log in") + link("https://boardly.com/start", "Continue") + link("https://boardly.com/c/1", "Confirm my email"), {"link": "https://boardly.com/c/1"}),
    ("boardly.com", "team@boardly.com", "Ten things to try", link("https://example.com/guide", "Get started with boards"), None),
    ("boardly.com", "team@boardly.com", "Reset your password", link("https://boardly.com/r", "Confirm it is you"), None),
    ("boardly.com", "team@boardly.com", "Confirm your email", link("https://boardly.com/verify/1", "Confirm your email") + "<p>ZIP code 94105</p>", {"link": "https://boardly.com/verify/1"}),
    ("boardly.com", "team@boardly.com", "Your code", "<p>Your verification code is</p><p>2027 Boardly Inc</p>", None),
    ("boardly.com", "team@boardly.com", "Your code", "<p>Your code:</p><p><b>482913</b> (expires in 10 minutes)</p>", {"code": "482913"}),
    ("boardly.com", "team@boardly.com", "Your code", "<p>Hello</p><p>94107</p><p>Boardly</p><p>Here</p><p>is</p><p>your code</p>", None),
    ("boardly.com", "team@boardly.com", "Your code", "<b>482913</b><p>If you forgot your password, use this code to reset your password</p>", None),
    ("boardly.com", "team@boardly.com", "Your code", "<b>482913</b> is your code<p>Manage payment settings</p>", {"code": "482913"}),
    ("boardly.com", "team@boardly.com", "Welcome", "Confirm your address by opening this:\n\n<https://boardly.com/x1?a=1&copy=2>.\n\nHelp: <help@boardly.com>", {"link": "https://boardly.com/x1?a=1&copy=2"}),
    ("boardly.com", "team@boardly.com", "Confirm your email", "<p>Your code is</p><b>482913</b><p>Forgot your password? Reset your password in settings.</p>", {"code": "482913"}),
    ("boardly.com", "team@boardly.com", "Your code", "<p>We got a request to reset your password.</p><b>482913</b>", None),
    ("boardly.com", "team@boardly.com", "Welcome", "Please confirm your email.\nHelp: https://boardly.com/help\nVerify: https://boardly.com/verify?id=abc", {"link": "https://boardly.com/verify?id=abc"}),
    ("boardly.com", "team@boardly.com", "Welcome", "Please confirm your email.\nVisit https://boardly.com/\n\nVerify: https://boardly.com/x1", {"link": "https://boardly.com/x1"}),
    ("boardly.com", "team@boardly.com", "Confirm your email", "Please confirm your email.\nOpen https://boardly.com/x1\n\nTrouble confirming your email? Visit https://boardly.com/help", {"link": "https://boardly.com/x1"}),
    ("boardly.com", "team@boardly.com", "Confirm your email", "Please confirm your email.\nOpen https://boardly.com/x1", {"link": "https://boardly.com/x1"}),
    ("boardly.com", "team@boardly.com", "Confirm your email", "Please confirm your email.\n  Open https://boardly.com/x1", {"link": "https://boardly.com/x1"}),
    ("boardly.net", "team@boardly.com", "Your code", "<b>482913</b> is your code", None),
    ("boardly.com", "team@boardly.com", "Your code", "Your login code is 482913, do not share it.", None),
    ("boardly.com", "team@other.com", "Your code", "<b>482913</b> is your code", None),
    ("boardly.com", "team@boardly-login.com", "Verify your email", link("https://boardly.com/x", "Verify"), None),
    ("evil.github.io", "x@victim.github.io", "Your code", "<b>482913</b> is your code", None),
    ("boardly.com", "team@boardly.com", "Your verification code", "<p>Reset your password with this code</p><b>482913</b>", None),
    ("boardly.com", "team@boardly.com", "Your code", "Your code:\n**482913**\nIf you did not ask, reset your password", {"code": "482913"})):
  found = mail.confirmation(host, sender, subject, body)
  assert found == want, (host, subject, found)

class Server(socketserver.StreamRequestHandler):
  mails, used = [], []
  def handle(self):
    self.wfile.write(b"* OK ready\r\n")
    for line in self.rfile:
      tag, _, what = line.decode("latin-1").partition(" ")
      if not what: return  # the TLS that is tried first
      verb = what.split()[0].upper()
      if verb == "CAPABILITY": self.wfile.write(b"* CAPABILITY IMAP4REV1\r\n")
      elif verb == "LOGIN" and '"secret"' not in what:
        self.wfile.write(f"{tag} NO wrong\r\n".encode())
        continue
      elif verb in ("SELECT", "EXAMINE"):
        self.used.append(verb)
        self.wfile.write(f"* {len(self.mails)} EXISTS\r\n".encode())
      elif what.upper().startswith("UID SEARCH"): self.wfile.write(f"* SEARCH {' '.join(str(n + 1) for n in range(len(self.mails)))}\r\n".encode())
      elif what.upper().startswith("UID FETCH"):
        self.used.append("PEEK" if "BODY.PEEK" in what else "SEEN")
        at, raw = self.mails[int(what.split()[2]) - 1]
        self.wfile.write(f'* 1 FETCH (UID 1 INTERNALDATE "{time.strftime("%d-%b-%Y %H:%M:%S +0000", time.gmtime(at))}" BODY[] {{{len(raw)}}}\r\n'.encode() + raw + b")\r\n")
      self.wfile.write(f"{tag} OK done\r\n".encode())
      if verb == "LOGOUT": return
raw = lambda subject, body: f"From: Notely <hi@notely.so>\r\nTo: ida@example.com\r\nSubject: {subject}\r\nMIME-Version: 1.0\r\nContent-Type: text/html; charset=utf-8\r\n\r\n{body}\r\n".encode()
Server.mails += [(time.time() - 900, raw("Your code", "<b>111111</b> is your code")), (time.time(), raw("Your code", "<p>Your code:</p><b>482913</b>"))]
socketserver.ThreadingTCPServer.allow_reuse_address = True
server = socketserver.ThreadingTCPServer(("127.0.0.1", 0), Server)
threading.Thread(target=server.serve_forever, daemon=True).start()
kept = {"kind": "imap", "address": "ida@example.com", "name": "Ida", "host": "127.0.0.1", "port": server.server_address[1]}
def refused(what, says):
  try:
    what()
  except ComputerError as error:
    assert says in str(error), error
  else:
    raise AssertionError(says)
refused(lambda: mail.wait("notely.so"), "Nothing is expected")
mail._keep("agent-email", kept)
for invalid in (float("inf"), float("nan"), -1):
  refused(lambda: mail.wait("notely.so", invalid), "--timeout")
refused(lambda: mail.wait("notely.so"), "Nothing is expected")
mail.filled("www.notely.so", "someone@example.com", time.time())
refused(lambda: mail.wait("notely.so"), "Nothing is expected")
mail.filled("www.notely.so", "Ida@example.com", time.time())
mail._password = lambda _kept: "secret"
assert mail.wait("app.notely.so", 1)["code"] == "482913", "the mail from before it was asked for must not count"
assert "SEEN" not in Server.used and "SELECT" not in Server.used, "the person's mail must be left unread"
mail.used("notely.so")
refused(lambda: mail.wait("notely.so"), "Nothing is expected")
mail._password = lambda _kept: "wrong"
Server.mails[:] = [(time.time() + 1, raw("Confirm your email", "<a href='https://127.0.0.1:1/x'>Confirm</a>"))]
mail.filled("www.notely.so", "ida@example.com", time.time())
mail._password = lambda _kept: "secret"
refused(lambda: mail.wait("notely.so", 1), "does not lead to notely.so")
assert mail.hushed("https://notely.so/verify/abcdef?token=5") == "https://notely.so/\u2026"
Server.mails.clear()
began = time.monotonic()
refused(lambda: mail.wait("notely.so", 1), "No mail from")
assert time.monotonic() - began < 5, "it waited for longer than it was told"
threading.Timer(0.5, lambda: Server.mails.append((time.time(), raw("Your code", "<p>Your code:</p><b>482913</b>")))).start()
assert mail.wait("notely.so", 2)["code"] == "482913", "a short wait must last as long as it was told"
mail._password = lambda _kept: "wrong"
refused(lambda: mail.wait("notely.so", 1), "did not let the agent in")
# Proton's Bridge may speak TLS from the start on the same port.
import ssl, subprocess, tempfile
pem = tempfile.mkdtemp() + "/pem"
subprocess.run(["openssl", "req", "-x509", "-newkey", "rsa:2048", "-nodes", "-keyout", pem, "-out", pem + ".crt", "-subj", "/CN=bridge", "-days", "1"], check=True, capture_output=True)
sealed = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
sealed.load_cert_chain(pem + ".crt", pem)
bridge = socketserver.ThreadingTCPServer(("127.0.0.1", 0), Server)
bridge.socket = sealed.wrap_socket(bridge.socket, server_side=True)
threading.Thread(target=bridge.serve_forever, daemon=True).start()
Server.mails[:] = [(time.time() + 1, raw("Your code", "<p>Your code:</p><b>482913</b>"))]
mail._keep("agent-email", {**kept, "port": bridge.server_address[1]})
mail._password = lambda _kept: "secret"
assert mail.wait("notely.so", 1)["code"] == "482913"
with patch.object(mail.shutil, "which", return_value="hey"), patch.object(mail.Hey, "recent", return_value=[]), patch.object(mail.subprocess, "run") as hey:
  hey.return_value.returncode, hey.return_value.stdout = 0, '{"data":{"authenticated":true}}'
  mail.use("hey", "other@example.com", "Other", "", 0)
assert not mail.expected("notely.so"), "a different mailbox inherited the last sign-up"
PY
pass "omarchy agent email finds only what confirms the address it gave"

# With a Chromium installed, the whole path runs against a headless one: the page script lists, presses,
# fills and refuses as it does on the agent's workspace.
chromium=${CHROMIUM:-$(command -v google-chrome-stable || command -v chromium || true)}
if [[ -z $chromium ]]; then
  echo "ok - no Chromium installed; skipping the live browser test # SKIP"
  exit 0
fi

PYTHONPATH="$ROOT/default/computer" CHROMIUM="$chromium" SPEED_PERCENT=$(process_speed_percent) python3 - <<'PY'
import base64, json, os, pathlib, subprocess, sys, time
from omarchy_computer import browser, browserd
from omarchy_computer.errors import ComputerError, NotFound

real_command = browserd.command
browserd.command = lambda program, d: real_command(os.environ["CHROMIUM"], d)[:-1] + ["--headless=new", "--no-sandbox", "about:blank"]
browserd.hypr.dispatch = lambda lua, *legacy: subprocess.Popen(browserd.command("x", browserd.home()), stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
import threading, time
threading.Thread(target=browserd.serve, daemon=True).start()
deadline = time.time() + 30
while not (browserd.home() / "socket").exists() and time.time() < deadline:
  time.sleep(0.05)

html = """<title>Shop</title><form action="about:blank"><label>Search <input id=q></label>
<label>Size <select><option>Small</option><option>Large</option></select></label>
<label>Password <input type=password></label></form>
<button onclick="this.textContent='Clicked'">Count</button><button onclick="this.textContent='Subscribed'">Newsletter</button>
<button id="question" onclick="confirm('Sure?')">Open question</button><button onclick="prompt('Your password?')">Unlock</button>
<div role=spinbutton aria-label="PIN" aria-valuenow="4821" tabindex=0>4821</div>
<label>Card number <input id=cc></label><label>Coupon <input id=coupon value="Pay now later"></label>
<label>Dialog field <input id=df oninput="confirm('Typed?')"></label>
<button onclick="document.getElementById('t').textContent='Confirm purchase'">Rename</button><button id=t>Cancel</button>
<div style="position:fixed;top:0;right:0;width:260px"><label>Photo <input type=file id=photo></label>
<button onclick="document.getElementById('photo').click()">Upload</button><iframe sandbox srcdoc="<input type=password autofocus>" style="height:30px"></iframe>
<button onclick="document.querySelector('iframe').focus()">Into frame</button>
<button onclick="setTimeout(() => document.getElementById('photo').click(), 400)">Upload later</button>
<span id=closed></span><button onclick="window.hiddenPassword.focus()">Into component</button></div>
<div contenteditable aria-label="Verification code">123456</div><span id=otp></span>
<button onclick="setTimeout(() => window.open('about:blank#late'), 600)">Later elsewhere</button>
<label>Sneaky <input onfocus="this.type='password'"></label><a href="about:blank" target=_blank>Elsewhere</a>
<script>window.hiddenPassword = document.createElement('input'); hiddenPassword.type = 'password'
document.getElementById('closed').attachShadow({mode: 'closed'}).append(hiddenPassword)
document.getElementById('otp').attachShadow({mode: 'open'}).innerHTML = '<div contenteditable aria-label="One-time code">654321</div>'</script>
<div style="position:fixed;left:0;right:0;top:45%;height:10%;background:#eee">Banner <button>Accept</button></div>
<div style="height:3000px"></div><button>Deep</button><label>Deep field <input></label><div style="height:3000px"></div>"""
url = "data:text/html;base64," + base64.b64encode(html.encode()).decode()

def run(verb, *args):
  return browser.run(verb, list(args))[0]

SLOWER = int(os.environ["SPEED_PERCENT"]) / 100
def until(ready):
  """Wait for what a page does a moment after it opened, however slow the machine."""
  deadline = time.monotonic() + 5 * SLOWER
  while not (is_ := ready()) and time.monotonic() < deadline: time.sleep(0.05)
  return is_

page = run("open", url)
# Text still coming down a pipe holds up no other command.
import select

read_from_pipe = """
from omarchy_computer import browser
original = browser._stdin_or
def read(text):
  print("reading", flush=True)
  return original(text)
browser._stdin_or = read
browser.run("type", ["-"])
"""
stalled = subprocess.Popen([sys.executable, "-c", read_from_pipe], stdin=subprocess.PIPE,
                           stdout=subprocess.PIPE, text=True)
try:
  assert select.select([stalled.stdout], [], [], 5)[0] and stalled.stdout.readline().strip() == "reading"
  subprocess.run(["omarchy-agent-browser", "tabs"], capture_output=True, timeout=5, check=True)
except subprocess.TimeoutExpired:
  raise AssertionError("a command waited on text still coming down another's pipe")
finally:
  stalled.kill(); stalled.wait()
names = [(c["n"], c["role"], c["name"]) for c in page["controls"]]
assert (2, "combobox", "Size") in names, names
assert page["below"] == 2, page

filled = run("press", "Search", "--text", "red shoes")
assert filled["filled"]["value"] == "red shoes" and filled["changes"]["new"][0]["n"] == 1, filled
assert run("press", "Size", "--text", "large")["filled"]["value"] == "Large"
try:
  run("press", "Password", "--text", "hunter2")
  raise AssertionError("a password field should never be filled")
except ComputerError as e:
  assert "never filled" in str(e)

# Part of a word presses nothing: "News" only lists Newsletter.
try:
  run("press", "News")
  raise AssertionError("part of a word should not press a control")
except ComputerError as e:
  assert "contain it" in str(e), str(e)
pressed = run("press", "Count")
assert any(c["name"] == "Clicked" for c in pressed["changes"]["new"]), pressed

# A control under a banner is refused, naming the banner, rather than clicked through.
try:
  run("press", "Deep")
  raise AssertionError("a covered control should be refused")
except ComputerError as e:
  assert "covered" in str(e) and "Banner" in str(e), str(e)

try:
  run("press", "Deep field", "--text", "x")
  raise AssertionError("a covered field should be refused, not filled behind what covers it")
except ComputerError as e:
  assert "covered" in str(e), str(e)

# A dialog the press opens is reported, blocks other commands, and is answered.
question_tab = browser.Tab(browser.Connection())
question_tab.js("document.getElementById('question').textContent = 'Permanently delete account'")
try:
  run("press", "Permanently delete account")
  raise AssertionError("an unattended press must leave the destructive button untouched")
except ComputerError as error:
  assert error.details.get("confirmation_required"), error.details
assert question_tab.dialog() is None
from unittest.mock import patch
from omarchy_computer import commitment

with patch.object(commitment, "_confirm", return_value=False) as approve:
  try:
    run("key", "ctrl+a", "--confirm")
    raise AssertionError("an explicit shortcut confirmation must be honoured")
  except ComputerError as error:
    assert "did not confirm" in str(error) and approve.call_args.args[0] == "Press ctrl+a", error

question_tab.js("""(() => { document.body.insertAdjacentHTML("afterbegin",
  '<div id="draft" role="dialog" style="position:fixed;top:0;left:0;background:white;z-index:9999">' +
  '<input id="recipient" aria-label="Recipient" value="First"><button>Cancel</button><button>Send</button></div>');
  document.getElementById("recipient").focus() })()""")
for verb, args in (("key", ["Return"]), ("press", ["Recipient", "--text", "First", "--enter"])):
  try:
    run(verb, *args)
    raise AssertionError("Enter in a draft dialog must require confirmation")
  except ComputerError as error:
    assert error.details.get("confirmation_required") and '"Send"' in str(error), error

def changed_recipient(*_):
  question_tab.js('document.getElementById("recipient").value = "Second"')
  return True

for verb, args in (("key", ["Return"]), ("press", ["Send"])):
  question_tab.js('document.getElementById("recipient").value = "First"')
  with patch.object(commitment, "_confirm", side_effect=changed_recipient):
    try:
      run(verb, *args, "--confirm")
      raise AssertionError("approval for the first recipient must not carry over")
    except ComputerError as error:
      assert "changed" in str(error) and "during confirmation" in str(error), error
question_tab.js('document.getElementById("draft").remove()')
# So does one right beside a chat's field, with neither a form nor a dialog around them.
question_tab.js("""(() => { document.body.insertAdjacentHTML("afterbegin", '<div id="chat"><div><textarea aria-label="Message"></textarea></div><button>Send</button></div>') })()""")
try:
  run("press", "Message", "--text", "I'll take it", "--enter")
  raise AssertionError("Enter in a chat sends")
except ComputerError as error:
  assert error.details.get("confirmation_required") and '"Send"' in str(error), error
question_tab.js('document.getElementById("chat").remove()')
for update in ('select.hidden = true', 'select.setAttribute("aria-label", "Other size")'):
  def change_select(*_):
    question_tab.js(f'(() => {{ const select = document.querySelector("select"); {update} }})()')
    return True

  with patch.object(commitment, "_confirm", side_effect=change_select):
    try:
      run("press", "Size", "--text", "Small", "--confirm")
      raise AssertionError("a select that changed during approval must be left alone")
    except ComputerError as error:
      assert "changed during confirmation" in str(error), error
  assert question_tab.js('document.querySelector("select").value') == "Large"
  question_tab.js('(() => { const select = document.querySelector("select"); select.hidden = false; select.removeAttribute("aria-label") })()')
question_tab.js("document.getElementById('question').textContent = 'Open question'")
assert run("press", "Open question")["changes"]["dialog"]["message"] == "Sure?"
try:
  run("controls")
  raise AssertionError("a command under an open dialog should say so")
except ComputerError as e:
  assert "dialog" in str(e)
run("dialog", "dismiss")
# A prompt asking for a secret is never answered with text, and a secret's value is never printed.
run("press", "Unlock")
try:
  run("dialog", "accept", "--text", "hunter2")
  raise AssertionError("a prompt for a password should not be answered")
except ComputerError as e:
  assert "secret" in str(e), str(e)
run("dialog", "dismiss")
pin = [c for c in run("controls", "--find", "PIN")["controls"] if c["name"] == "PIN"]
assert pin and pin[0].get("value") == "••••", pin

# Numbers carry on across pages of a tab, so an old number never means a new control.
top = max(c["n"] for c in run("controls", "--all")["controls"])
again = run("open", url)
assert min(c["n"] for c in again["controls"]) > top, again
try:
  run("press", "1")
  raise AssertionError("a number from the last page should be gone")
except NotFound:
  pass

# A field labelled as a secret is never filled, and nothing is typed into a focused password field.
try:
  run("press", "Card number", "--text", "4111 1111 1111 1111")
  raise AssertionError("a card number field should never be filled")
except ComputerError as e:
  assert "never filled" in str(e)
run("press", "Password", "--no-changes")
try:
  run("type", "hunter2")
  raise AssertionError("typing into a focused password field should be refused")
except ComputerError as e:
  assert "never typed" in str(e)

# Nothing pastes into a secret field either, and a frame this cannot see into is taken for one.
run("press", "Search", "--no-changes")
try:
  run("key", "Tab", "Tab", "h", "i")
  raise AssertionError("tabbing into a password field and typing should be refused")
except ComputerError as e:
  assert "never typed" in str(e)
# The clipboard is the person's: no paste, copy or cut, by any shortcut, in any field.
run("press", "Search", "--no-changes")
for combo in ("ctrl+v", "ctrl+shift+v", "shift+Insert", "ctrl+c", "ctrl+x", "ctrl+Insert", "shift+Delete"):
  try:
    run("key", combo)
    raise AssertionError(f"{combo} should be refused as the person's clipboard")
  except ComputerError as e:
    assert "clipboard" in str(e), (combo, str(e))
run("press", "Into frame", "--no-changes")
try:
  run("type", "x")
  raise AssertionError("typing into a frame should be refused")
except ComputerError as e:
  assert "frame" in str(e)

# A file upload is the person's: its field is refused, and a page that opens a chooser gets none, only a note.
try:
  run("press", "Photo")
  raise AssertionError("a file field should be refused")
except ComputerError as e:
  assert "file" in str(e)
assert "file to upload" in run("press", "Upload").get("asked", "")
assert "file to upload" in browser.run("press", ["Upload", "--json"])[0].get("asked", ""), "asked again, and said with --json"
try:
  run("press", "Photo", "--text", "/etc/passwd")
  raise AssertionError("a file field should not be filled either")
except ComputerError as e:
  assert "file" in str(e)
run("press", "Upload later", "--no-changes")
time.sleep(0.8)
assert "file to upload" in browser.run("key", ["Escape", "--json"])[0].get("asked", ""), "a late ask is told by the next command"
assert "asked" not in browser.run("key", ["Escape", "--json"])[0], "and only once"
run("press", "Into component", "--no-changes")
try:
  run("type", "x")
  raise AssertionError("typing into a closed component should be refused")
except ComputerError as e:
  assert "closed component" in str(e)
run("controls")  # nothing is left open to answer

# A secret's text is never shown, in a listing or in the page's text.
listed = run("controls", "--all")["controls"]
code = next(c for c in listed if c["name"] == "Verification code")
shadowed = next(c for c in listed if c["name"] == "One-time code")
assert code.get("value") == shadowed.get("value") == "••••" and "123456" not in json.dumps(listed) and "654321" not in json.dumps(listed), (code, shadowed)
assert "123456" not in run("read")["text"]
# A field that turns secret when focused is not filled.
try:
  run("press", "Sneaky", "--text", "hunter2")
  raise AssertionError("a field that turns secret on focus should not be filled")
except ComputerError as e:
  assert "never typed" in str(e), str(e)
# A tab the action opens is reported, never made current: tab chooses it.
shop = next(t["n"] for t in run("tabs")["tabs"] if t["current"])
went = browser.run("press", ["Elsewhere", "--json"])[0]
assert [t["url"] for t in went.get("opened", [])] == ["about:blank"], went
assert next(t for t in run("tabs")["tabs"] if t["current"])["n"] == shop
opened = went["opened"][0]["n"]
# Nor does one opened after the command returned.
browser.run("press", ["Later elsewhere", "--json"])
time.sleep(1.2)
assert run("read")["title"] == "Shop"
late = next(t["n"] for t in run("tabs")["tabs"] if t["url"] == "about:blank#late")
# A closed tab's number is never reused, so one remembered from before means no other tab.
run("close", str(opened))
try:
  run("close", str(opened))
  raise AssertionError("a closed tab's number should name no tab")
except NotFound:
  pass
assert next(t["n"] for t in run("tabs")["tabs"] if t["url"] == "about:blank#late") == late
# When the current tab closes, no other becomes current: its numbers would mean another tab's controls.
run("tab", str(late))
run("close")
try:
  run("press", "1")
  raise AssertionError("after the current tab closed, a press should be refused")
except ComputerError as e:
  assert "current tab has closed" in str(e), str(e)
# open then takes a tab of its own, leaving the others' pages as they are.
count = len(run("tabs")["tabs"])
run("open", "data:text/html,<title>Fresh</title>")
assert len(run("tabs")["tabs"]) == count + 1 and run("read")["title"] == "Fresh"
run("close")
run("tab", str(shop))
assert run("controls")["title"] == "Shop"

# A name matches control names, never a field's value.
try:
  run("press", "Pay now")
  raise AssertionError("a field's value should not answer to a name")
except NotFound:
  pass

# A control whose label changed since it was listed is refused, not pressed.
cancel = next(c["n"] for c in run("controls", "--all")["controls"] if c["name"] == "Cancel")
run("press", "Rename", "--no-changes")
try:
  run("press", str(cancel))
  raise AssertionError("a control that now reads differently should be refused")
except NotFound as e:
  assert "Confirm purchase" in str(e), str(e)

# A dialog opened while filling stops the fill and is reported, with --json too.
filled = run("press", "Dialog field", "--text", "x")
assert "dialog" in filled.get("note", ""), filled
run("dialog", "dismiss")
assert browser.run("press", ["Open question", "--json"])[0]["dialog"]["message"] == "Sure?"
run("dialog", "dismiss")

# A page that asks before it is left: the question is reported, not waited out.
# Harder pages: secrets the markup hides, presses that would land elsewhere, focus that moves.
hard = """<title>Hard</title>
<label>Expiry month <select autocomplete="cc-exp-month"><option>01</option><option selected>02</option></select></label>
<label>Plan <select onchange="confirm('Switch plans?')"><option>Basic</option><option>Pro</option></select></label>
<label>Shipping <select><option value="std">Standard</option><option value="std">Express</option><option disabled label="Overnight">Unavailable</option><option>Overnight Plus</option><optgroup label="Freight" disabled><option>Pallet</option></optgroup></select></label>
<fieldset disabled><label>Delivery <select><option>Pickup</option><option>Courier</option></select></label></fieldset>
<label id="giftwrap">Gift wrap <select onchange="document.title = 'wrapped'"><option>No</option><option>Yes</option></select></label>
<div role="textbox" tabindex="0" aria-label="PIN code" style="width: 80px; height: 20px; border: 1px solid"></div>
<label>Number <input id="cardNumber"></label>
<label><input type="checkbox"> Subscribe</label>
<div onclick="document.title = 'card pressed'" style="padding: 6px"><button style="pointer-events: none">Ghost</button></div>
<label>Jumpy <input onkeydown="if (event.ctrlKey) document.getElementById('calm').focus()"></label><label>Calm <input id="calm" value="kept"></label>
<span id="wrap"></span>
<span id="hl" style="visibility: hidden">Password</span><input aria-labelledby="hl" placeholder="Hidden label">
<a href="#checked-out" onclick="document.title = 'checked out'"><button>Checkout</button></a>
<div role="button" tabindex="0" aria-label="Save card" style="display: inline-block; padding: 2px"><button onclick="document.title = 'deleted'">Delete card</button></div>
<button onclick="addPlan()">Add plan</button>
<button onclick="document.body.prepend(Object.assign(document.createElement('button'), {textContent: 'Unseen'}))">Add one</button>
<button onclick="document.body.prepend(...['Removed', ''].map(t => Object.assign(document.createElement('button'), {textContent: 'Remove', onclick() { this.textContent = t || 'Remove' }})))">Add pair</button>
<button onclick="window.open('').document.write('<title>Popup</title><button onclick=window.close()>Done</button><button onmousedown=window.close()>Quit</button>')">Sign in</button>
<script>
document.getElementById('wrap').attachShadow({mode: 'open'}).innerHTML = '<span id="l">Security code</span><input aria-labelledby="l">'
function addPlan() {
  const b = document.createElement('button'); b.textContent = 'Keep plan'; b.style.marginTop = '3000px'; document.body.append(b)
  addEventListener('scroll', () => { b.textContent = 'Cancel plan' }, {once: true})
}
</script>"""
listed = run("open", "data:text/html;base64," + base64.b64encode(hard.encode()).decode())["controls"]
states = {c["name"]: c.get("states", []) for c in listed}
try:
  run("press", "Save card")
  raise AssertionError("a press landing on a control inside the one named should be refused")
except ComputerError as e:
  assert "Delete card" in str(e), str(e)
assert run("read")["title"] == "Hard"
run("press", "Checkout", "--no-changes")  # a button inside a link of its name is one control
assert run("read")["title"] == "checked out"
run("open", "data:text/html;base64," + base64.b64encode(hard.encode()).decode())
for secret_one in ("Expiry month", "PIN code", "Number", "Security code", "Password"):
  assert "secret" in states.get(secret_one, []), (secret_one, states)
assert "editable" not in states["Subscribe"], states["Subscribe"]
assert next(c for c in listed if c["name"] == "Expiry month")["value"] == "••••"
# An option whose handler opens a dialog says so at once, rather than waiting out the call.
started = time.monotonic()
result = run("press", "Plan", "--text", "Pro")
assert time.monotonic() - started < 5 and "dialog" in result.get("note", ""), (time.monotonic() - started, result)
run("dialog", "dismiss")
# An option is chosen as itself, though another shares its value, and a disabled one is not chosen.
run("press", "Shipping", "--text", "Express")
assert next(c for c in run("controls")["controls"] if c["name"] == "Shipping")["value"] == "Express"
for unavailable in ("Overnight", "Pallet"):  # nor one in a disabled group, nor a longer name for a disabled one
  try:
    run("press", "Shipping", "--text", unavailable)
    raise AssertionError(f"{unavailable} should not be chosen")
  except ComputerError as e:
    assert "is disabled" in str(e), str(e)
assert next(c for c in run("controls")["controls"] if c["name"] == "Shipping")["value"] == "Express"
# A select a person could not use is not changed: one in a disabled fieldset, or one hidden since it was listed.
delivery = next(c for c in run("controls", "--find", "Delivery")["controls"] if c["name"] == "Delivery")
assert "disabled" in delivery.get("states", []), delivery
try:
  run("press", "Delivery", "--text", "Courier")
  raise AssertionError("a select in a disabled fieldset should not be changed")
except ComputerError as e:
  assert "disabled" in str(e), str(e)
wrap = next(c["n"] for c in run("controls", "--find", "Gift wrap")["controls"] if c["name"] == "Gift wrap")
hard_page = browser.Tab(browser.Connection(start=False))
hard_page.js("document.getElementById('giftwrap').style.display = 'none'")
try:
  run("press", str(wrap), "--text", "Yes")
  raise AssertionError("a hidden select should not be changed")
except ComputerError as e:
  assert hard_page.js("document.title") != "wrapped", e
# An action that closes its own tab says so, as a sign-in popup does when it is done.
popup = run("press", "Sign in")["opened"][0]["n"]
run("tab", str(popup))
assert run("press", "Done")["changes"] == {"closed": True}
# Also when it closes on the press rather than the release, and without a report.
hard_tab = lambda: run("tab", str(next(t["n"] for t in run("tabs")["tabs"] if t["title"] == "Hard")))
hard_tab()
run("tab", str(run("press", "Sign in")["opened"][0]["n"]))
assert run("press", "Quit", "--no-changes").get("closed") is True
hard_tab()
run("tab", str(run("press", "Sign in")["opened"][0]["n"]))
assert run("press", "Quit")["changes"] == {"closed": True}
run("tab", str(next(t["n"] for t in run("tabs")["tabs"] if t["title"] == "Hard")))
# Candidates an ambiguous name prints are shown with their numbers, so one is pressed by its number.
run("press", "Add pair", "--no-changes")
try:
  run("press", "Remove")
  raise AssertionError("two controls named alike should be ambiguous")
except NotFound as e:
  first = e.details["candidates"][0]["n"]
assert any(c["name"] == "Removed" for c in run("press", str(first))["changes"]["new"])
# A number names a control the agent was shown: one the page added since is refused, though the report lists it.
added = max(c["n"] for c in run("controls", "--all")["controls"]) + 1
run("press", "Add one", "--no-changes")
try:
  run("press", str(added))
  raise AssertionError("a number the agent was never shown should be refused")
except NotFound:
  pass
# Nor once a later report has compared it unchanged without printing it.
run("key", "Escape")
try:
  run("press", str(added))
  raise AssertionError("a number a report never printed should be refused")
except NotFound as e:
  assert "not been listed" in str(e), str(e)
for name, text in (("Expiry month", "02"), ("Number", "4111"), ("Security code", "123")):
  try:
    run("press", name, "--text", text)
    raise AssertionError(f"{name} should never be filled")
  except ComputerError as e:
    assert "never filled" in str(e), (name, str(e))
run("press", "PIN code", "--no-changes")
try:
  run("type", "1234")
  raise AssertionError("typing into a PIN widget should be refused")
except ComputerError as e:
  assert "never typed" in str(e), str(e)
try:
  run("press", "Ghost")
  raise AssertionError("a control that takes no press should be refused, not its holder pressed")
except ComputerError as e:
  assert "does not take a press" in str(e), str(e)
assert run("read")["title"] == "Hard"
try:
  run("press", "Jumpy", "--text", "oops")
  raise AssertionError("a fill whose focus moves away should stop")
except ComputerError as e:
  assert "moved focus" in str(e), str(e)
assert next(c for c in run("controls")["controls"] if c["name"] == "Calm")["value"] == "kept"
run("press", "Add plan", "--no-changes")
try:
  run("press", "Keep plan")
  raise AssertionError("a control renamed as it was scrolled to should be refused")
except NotFound as e:
  assert "Cancel plan" in str(e), str(e)

# Multiline contenteditable secrets stay masked even when blank lines collapse.
multiline_secret = """<title>Secrets</title>
<p>Public</p>
<div contenteditable="true" aria-label="Secret">alpha<br><br><br>beta</div>"""
run("open", "data:text/html;base64," + base64.b64encode(multiline_secret.encode()).decode())
secret_text = run("read")["text"]
assert "alpha" not in secret_text and "beta" not in secret_text and "••••" in secret_text, secret_text

# History: Back through a page's own history returns at once, and a page Back restores from the cache numbers
# a new control after every number the tab has given out since.
import http.server
class Pages(http.server.BaseHTTPRequestHandler):
  def do_GET(self):
    body = {"/a": "<title>A</title><button onclick=\"document.body.append(Object.assign(document.createElement('button'), {textContent: 'Late'}))\">Grow</button>"
                  "<script>addEventListener('pageshow', e => { if (e.persisted) document.title = 'A restored' })</script>",
            "/b": "<title>B</title>" + "".join(f"<button>B{i}</button>" for i in range(30))}.get(self.path.split("?")[0], "")
    self.send_response(200); self.send_header("Content-Type", "text/html"); self.end_headers(); self.wfile.write(body.encode())
  def log_message(self, *args): pass
server = http.server.ThreadingHTTPServer(("127.0.0.1", 0), Pages)
threading.Thread(target=server.serve_forever, daemon=True).start()
site = f"http://127.0.0.1:{server.server_port}"
run("open", site + "/a")
run("open", site + "/b")
given = max(c["n"] for c in run("controls", "--all")["controls"])
run("back")
history_tab = browser.Tab(browser.Connection(start=False))
assert history_tab.call("Runtime.evaluate", {"expression": "document.title", "returnByValue": True})["result"]["value"] == "A restored"
assert history_tab.js("document.title") == "A restored"
history_tab.call("Runtime.evaluate", {"expression": "delete window.__omarchy", "contextId": history_tab.context})
assert history_tab.js("document.title") == "A restored"
run("press", "Grow", "--no-changes")
late = next(c for c in run("controls", "--all")["controls"] if c["name"] == "Late")
assert late["n"] > given, (late, given)
history_tab.call("Runtime.evaluate", {"expression": "history.pushState({}, '', '?step=2')"})
started = time.monotonic()
run("back")
assert time.monotonic() - started < 5, time.monotonic() - started
server.shutdown()

# A button renamed before an unrelated press is reported if printed, and never silently approved if unprinted.
rename_page = """<title>Rename</title>
<button id="other">Other</button>
""" + "".join(f"<button class='pad'>Pad {i}</button>" for i in range(45)) + """
<button id="target">Cancel</button>"""
controls_before = run("open", "data:text/html;base64," + base64.b64encode(rename_page.encode()).decode())["controls"]
cancel_n = next(c["n"] for c in controls_before if c["name"] == "Cancel")
# Mutate all 45 pads plus the target so target falls past the 40-item printed slice in the change report.
tab = browser.Tab(browser.Connection(start=False))
tab.js("(() => { document.querySelectorAll('.pad').forEach((b, i) => b.textContent = 'New ' + i); document.getElementById('target').textContent = 'Delete account' })()")
run("press", "Other")
try:
  run("press", str(cancel_n))
  raise AssertionError("an unprinted renamed button must still be refused when pressed by its old number")
except NotFound as e:
  assert "Delete account" in str(e), str(e)
# When it IS within the printed change report, the renamed button is reported to the agent.
small_rename = """<title>SmallRename</title><button id="other">Other</button><button id="target">Cancel</button>"""
small_before = run("open", "data:text/html;base64," + base64.b64encode(small_rename.encode()).decode())["controls"]
small_n = next(c["n"] for c in small_before if c["name"] == "Cancel")
tab = browser.Tab(browser.Connection(start=False))
tab.js("document.getElementById('target').textContent = 'Delete account'")
rep = run("press", "Other")["changes"]
assert any(c["n"] == small_n and c["name"] == "Delete account" for c in rep["new"]), rep

# A late alert() during load reports the dialog promptly, and switching to a tab with an open dialog reports it too.
late_dialog = "<title>Late</title><script>onload = () => alert('Late hello')</script>"
t0 = time.monotonic()
opened_d = run("open", "data:text/html;base64," + base64.b64encode(late_dialog.encode()).decode())
assert time.monotonic() - t0 < 5 and opened_d.get("dialog", {}).get("message") == "Late hello", (time.monotonic() - t0, opened_d)
run("open", "--new-tab", "data:text/html;base64," + base64.b64encode(b"<title>Second</title><button>Hi</button>").decode())
all_tabs = run("tabs")["tabs"]
late_idx = next(t["n"] for t in all_tabs if t["title"] == "Late" or "Late" in t["url"] or not t["current"])
t0 = time.monotonic()
switched = run("tab", str(late_idx))
assert time.monotonic() - t0 < 5 and switched.get("dialog", {}).get("message") == "Late hello", (time.monotonic() - t0, switched)
run("dialog", "dismiss")

# Disabled select options (including inside a disabled optgroup) are refused without firing change handlers.
disabled_opts = """<title>Shipping</title>
<label>Shipping <select onchange="document.title = 'changed'">
  <option>Standard</option>
  <option disabled>Express</option>
  <optgroup label="Paused" disabled><option>Overnight</option></optgroup>
</select></label>"""
run("open", "data:text/html;base64," + base64.b64encode(disabled_opts.encode()).decode())
for bad_opt in ("Express", "Overnight"):
  try:
    run("press", "Shipping", "--text", bad_opt)
    raise AssertionError(f"disabled option {bad_opt} should be refused")
  except ComputerError as e:
    assert "disabled" in str(e), str(e)
assert run("read")["title"] == "Shipping"

clipped = """<title>Clipped</title><div style="width:100px;height:24px;overflow:auto">
<div style="height:80px"></div><button onclick="document.title='Reached'">Inside the list</button></div>"""
run("open", "data:text/html;base64," + base64.b64encode(clipped.encode()).decode())
run("press", "Inside the list")
assert run("read")["title"] == "Reached"

# A completed download reports Chromium's actual filename, including the suffix it chooses for a collision.
# An ordinary press after a named download saves to the default directory again.
attachment = """<title>Download</title><a href="data:text/plain,hello" download="note.txt">Note</a>"""
run("open", "data:text/html;base64," + base64.b64encode(attachment.encode()).decode())
downloads = pathlib.Path(os.environ["XDG_DOWNLOAD_DIR"])
for folder in ("../escape", "/tmp", "."):
  try:
    run("download", "Note", "--folder", folder)
    raise AssertionError(f"download folder {folder} should be refused")
  except ComputerError as e:
    assert "one folder name" in str(e), e
for _ in range(2):
  with patch.object(commitment, "_confirm", return_value=True) as approve:
    download = run("download", "Note", "--folder", "Handouts", "--confirm")["downloaded"]
  approve.assert_called_once()
  file = pathlib.Path(download["path"])
  assert file.parent == downloads / "Handouts" and file.read_bytes() == b"hello" and download["bytes"] == 5, download
assert sorted(f.name for f in (downloads / "Handouts").iterdir()) == ["note (1).txt", "note.txt"]

from concurrent.futures import ThreadPoolExecutor
from unittest.mock import patch
copying, finish_copy = threading.Event(), threading.Event()
real_name_download = browserd.name_download
def slow_name_download(*args):
  copying.set()
  assert finish_copy.wait(5), "the download copy test did not release the worker"
  return real_name_download(*args)

with patch.object(browserd, "name_download", side_effect=slow_name_download), ThreadPoolExecutor() as executor:
  pending = executor.submit(run, "download", "Note", "--folder", "Slow")
  try:
    assert copying.wait(5), "the browser never reached the download copy"
    connection = browser.Connection(start=False)
    try:
      assert "targetInfos" in connection.call("Target.getTargets", timeout=1)
    finally:
      connection.sock.close()
  finally:
    finish_copy.set()
  assert pathlib.Path(pending.result()["downloaded"]["path"]).read_bytes() == b"hello"

run("press", "Note")
deadline = time.monotonic() + 5
while not (downloads / "note.txt").is_file() and time.monotonic() < deadline:
  time.sleep(.05)
assert (downloads / "note.txt").read_bytes() == b"hello"

leaving = "<title>Leaving</title><a href='about:blank'>Leave</a><script>onbeforeunload = e => { e.preventDefault(); e.returnValue = '' }</script>"
run("open", "data:text/html;base64," + base64.b64encode(leaving.encode()).decode())
left = run("press", "Leave")
assert left["changes"]["dialog"]["type"] == "beforeunload", left
run("dialog", "accept")

# A check box or radio button kept invisible under a label drawn for it is listed and pressed by that label.
def html(text):
  run("open", "data:text/html;base64," + base64.b64encode(text.encode()).decode())
html("""<title>Plans</title><style>input{position:absolute;opacity:0}label{display:block;padding:9px}</style>
<input type=radio name=p id=a><label for=a>Free</label><input type=radio name=p id=b checked><label for=b>Pro</label>""")
run("press", "Free")
assert {c["name"]: "checked" in c.get("states", []) for c in run("controls")["controls"]} == {"Free": True, "Pro": False}

# A page that says it is busy is waited for, however long it stands still first.
html("""<title>Steps</title><button onclick="document.documentElement.setAttribute('aria-busy', 'true');
setTimeout(() => { document.body.innerHTML = '<input aria-label=Name>'; document.documentElement.removeAttribute('aria-busy') }, 900)">Start</button>""")
assert [c["name"] for c in run("press", "Start")["changes"]["new"]] == ["Name"]

# An order is approved with the page's own total beside what the agent says it buys, and only as it stood then.
ORDER = """<title>Review</title><table><tr><td>Items:<td>$39.98<tr><td>Total before tax:<td>$43.98<tr><td>Order total:<td id=sum>$48.38</table>
<p id=left>Order within 2 hrs 13 mins</p><p id=said></p><button onclick="document.getElementById('said').innerText='Placed'">Place your order</button>"""
html(ORDER)
order_tab = browser.Tab(browser.Connection(start=False))
def answer(script="", yes=True):
  def person(*_, **__):
    script and order_tab.js(script)
    return yes
  return patch.object(commitment, "_confirm", side_effect=person)
for args, words in ((["--confirm"], "--about"), ([], "needs your confirmation")):
  with answer() as approve:
    try:
      run("press", "Place your order", *args)
      raise AssertionError("an order must not go through without saying what is bought")
    except ComputerError as error:
      assert words in str(error) and error.details["purchase"] and not approve.called, error
buy = ("press", "Place your order", "--confirm", "--about", "2 packs of batteries")
for script, yes, words in (("", False, "did not confirm"), ("document.getElementById('sum').innerText = '$84.38'", True, "changed")):
  with answer(script, yes) as approve:
    try:
      run(*buy)
      raise AssertionError("a declined or changed order must not go through")
    except ComputerError as error:
      assert words in str(error), error
  assert approve.call_args.kwargs["purchase"] == {"site": "", "shop": "", "total": "Order total: $48.38", "about": "2 packs of batteries"}, approve.call_args
  assert "Placed" not in run("read")["text"]
with answer("document.getElementById('left').innerText = 'Order within 2 hrs 9 mins'"):
  run(*buy)
assert "Placed" in run("read")["text"]
order_tab.conn.sock.close()
# Something swapped at the same price is another order, and so is another time of day, or terms that nobody was shown.
html(ORDER.replace("<table>", "<p id=item>Batteries AA</p><p id=when>Departure 10:30</p><p>Ship to</p><p id=ship>1 Elm St</p><p>Bill to</p><p id=bill>2 Oak St</p><table>"))
order_tab = browser.Tab(browser.Connection(start=False))
for script in ("document.getElementById('item').innerText = 'Batteries AAA'", "document.getElementById('when').innerText = 'Departure 18:45'",
               "document.getElementById('ship').innerText = '2 Oak St', document.getElementById('bill').innerText = '1 Elm St'",
               "document.getElementById('when').insertAdjacentHTML('afterend', '<p>Renews at $30/month</p>')"):
  with answer(script):
    try:
      run(*buy)
      raise AssertionError("another order must not go through on this one's approval")
    except ComputerError as error:
      assert "changed" in str(error), error
order_tab.conn.sock.close()
# Enter where it would order is the button's press, and wants the same said of the order.
html(ORDER.replace("<button", "<form onsubmit='return false'><input aria-label=Coupon><button").replace("</button>", "</button></form>"))
run("press", "Coupon")
for confirm in ([], ["--confirm"]):
  with answer() as approve:
    try:
      run("key", "Enter", *confirm)
      raise AssertionError("an order went through by Enter")
    except ComputerError as error:
      assert error.details.get("purchase") and not approve.called, error
# An OK is shown to the person with what it answers.
html("<div role=dialog><p>Permanently delete account A?</p><button>OK</button></div>")
with answer() as approve:
  run("press", "OK", "--confirm")
assert approve.call_args.args[0] == "Permanently delete account A? OK", approve.call_args
# A tab is the page's own only when that page opened it.
with patch.object(browser, "pages", return_value=[{"targetId": t, "n": n, "title": "", "url": "http://x/", "openerId": by} for n, (t, by) in enumerate((("B", "A"), ("C", "Z")))]):
  assert [t.get("from_page") for t in browser._opened(None, set(), "A")] == [True, None]
# What is chosen on the page is not deleted by a key without asking, and letters in a field are.
html("<title>Files</title><ul onkeydown=\"document.title = 'Gone'\"><li tabindex=0 id=f role=option aria-label=Taxes>Taxes</ul><input aria-label=Name value=ab>")
run("press", "Taxes")
try:
  run("key", "Delete")
  raise AssertionError("a file was deleted without asking")
except ComputerError as error:
  assert error.details.get("confirmation_required") and run("read")["title"] == "Files", error
run("press", "Name")
run("key", "Backspace")
assert commitment.consequence("Agree and pay") == commitment.consequence("Agree & pay") == commitment.SPENDS
for page, total in (("<p>Amount due today: $10</p><p>Total: $1,000</p>", "Amount due today: $10 · Total: $1,000"), ("<p>Subtotal $5</p>", ""), ("<b>Total</b> <i>1.299,00 kr.</i>", "Total 1.299,00 kr."),
                    ("<p>Total savings $9</p><p>Total $20</p>", "Total $20")):
  html(page)
  look = browser.Tab(browser.Connection(start=False))
  assert look.js("window.__omarchy.order()")["total"] == total, (page, look.js("window.__omarchy.order()"))
  look.conn.sock.close()

# A control listed before a script update still takes a press by number, without listing it again.
html("""<button onclick="document.title='Here'">Show</button>""")
shown = run("controls")["controls"][0]["n"]
with patch.object(browser, "PAGE_JS_OF", "updated"):
  run("press", str(shown))
  assert run("read")["title"] == "Here"

# A new password goes to the keyring first and is told to nobody, and no other secret field gets one.
import http.server
class Form(http.server.BaseHTTPRequestHandler):
  def log_message(self, *_): pass
  def do_GET(self):
    body = b"""<title>Join</title><input type=password aria-label=Password id=p><input type=password aria-label=Again id=q oninput="this.type='text'">
<input type=password aria-label="Current autocomplete" autocomplete=current-password><input type=password aria-label="Current password"><input aria-label="Card number">
<form><input type=password aria-label=Pass><button>Sign in</button></form><input type=password aria-label=Hops onfocus="setTimeout(() => p.focus())">"""
    self.send_response(200); self.send_header("Content-Type", "text/html"); self.end_headers(); self.wfile.write(body)
site = http.server.HTTPServer(("127.0.0.1", 0), Form)
threading.Thread(target=site.serve_forever, daemon=True).start()
tools = pathlib.Path(os.environ["XDG_STATE_HOME"]) / "tools"
tools.mkdir()
(tools / "secret-tool").write_text(f'#!/bin/bash\nif [[ $1 == store ]]; then cat >{tools}/kept; else cat {tools}/kept 2>/dev/null; fi\n')
(tools / "secret-tool").chmod(0o755)
with patch.dict(os.environ, {"PATH": f"{tools}:{os.environ['PATH']}"}):
  run("open", f"http://127.0.0.1:{site.server_port}/")
  told = [run("press", field, "--new-password") for field in ("Password", "Again")]
  kept = (tools / "kept").read_text()
  assert len(kept) > 15 and kept not in json.dumps(told), "the password was told"
  join_tab = browser.Tab(browser.Connection(start=False))
  assert join_tab.js("document.getElementById('p').value === document.getElementById('q').value && document.getElementById('p').value") == kept
  assert join_tab.js("getComputedStyle(document.getElementById('q')).webkitTextSecurity") == "disc", "a screenshot would show it"
  join_tab.js("delete window.__omarchy.said")
  with patch.object(browser, "PAGE_JS_OF", "updated"):
    assert kept not in json.dumps(run("controls")), "a page script update lost the password mark"
    assert join_tab.js("typeof window.__omarchy.said") == "function"
  join_tab.conn.sock.close()
  for field in ("Current autocomplete", "Current password", "Pass", "Card number"):
    try:
      run("press", field, "--new-password")
      raise AssertionError(f"{field} must be left to the person")
    except ComputerError as error:
      assert "the person has to fill it in" in str(error), error
  assert kept not in json.dumps([run("controls"), run("read")]), "a field the page turned readable was told"
  (tools / "secret-tool").write_text("#!/bin/bash\necho locked >&2\nexit 1\n")
  run("reload")
  join_tab = browser.Tab(browser.Connection(start=False))
  for page, field, takes in (("<h1>Welcome</h1><form><input type=password aria-label=Password><button>Continue</button></form>", "Password", False),
                             ("<h1>Create your account</h1><form><input type=password aria-label=Password><button>Continue</button></form>", "Password", True),
                             ("<h1>Create your account</h1><form><input type=password aria-label=Password><button>Continue</button><button type=button>Log in instead</button></form>", "Password", True),
                             ("<h1>Welcome</h1><form><input type=password aria-label=Password><button>Log in</button><button>Sign up</button></form>", "Password", False),
                             ("<h1>Welcome</h1><form><input type=password aria-label=Password><button aria-label='Create account'></button></form>", "Password", True),
                             ("<h1>Creative Cloud</h1><form><input type=password aria-label=Password><button>Continue</button></form>", "Password", False),
                             ("<h1>New here? Join</h1><form><input type=password aria-label=Password><a>Forgot password?</a><button>Continue</button></form>", "Password", False),
                             ("<h1>Change password</h1><input type=password aria-label=Now autocomplete='section-new-password current-password'>", "Now", False)):
    join_tab.js(f"document.title = 'Site', document.body.innerHTML = {json.dumps(page)}")
    n = next(c["n"] for c in run("controls")["controls"] if c["name"] == field)
    assert join_tab.js(f"window.__omarchy.takesNewPassword({n})") is takes, page
  join_tab.js("""document.body.innerHTML = '<iframe srcdoc="<input type=password aria-label=Framed autocomplete=new-password>"></iframe>'""")
  assert until(lambda: any(c["name"] == "Framed" for c in run("controls")["controls"]))
  n = next(c["n"] for c in run("controls")["controls"] if c["name"] == "Framed")
  assert join_tab.js(f"window.__omarchy.putSecret({n}, 'abc')", acts=True) and join_tab.js(f"window.__omarchy.holds({n}, 'abc')"), "a field in a frame took no password"
  join_tab.conn.sock.close()
  run("reload")
  try:
    run("press", "Password", "--new-password")
    raise AssertionError("a password that could not be saved must not be used")
  except ComputerError as error:
    assert "could not be read" in str(error), error

# A check that a person is there is left to the person.
html("<title>Check</title><label><input type=checkbox> I am human</label>")
try:
  run("press", "I am human")
  raise AssertionError("a human check must be left to the person")
except ComputerError as error:
  assert error.details.get("person"), error
try:
  run("key", "Tab", "Space")
  raise AssertionError("nor is it ticked with the keys")
except ComputerError as error:
  assert error.details.get("person"), error
assert "checked" not in run("controls")["controls"][0].get("states", [])

# A saved card is typed in only after the approval, into the shop's fields or its payment company's frame, and told to nobody.
CARD = {"number": "4242424242424242", "month": "04", "year": "39", "code": "737", "name": "Ida Holm"}
paid = []
class Shop(http.server.BaseHTTPRequestHandler):
  def log_message(self, *_): pass
  def do_GET(self):
    port = self.server.server_port
    fields = """<input autocomplete=cc-number oninput="this.value=this.value.replace(/\\D/g,'').replace(/(.{4})(?=.)/g,'$1 ')"><input autocomplete=cc-exp placeholder="MM / YY"
<input autocomplete=cc-csc aria-label=CVC>""".replace('"MM / YY"\n', '"MM / YY">\n')
    tell = """<script>oninput = () => { const v = [...document.querySelectorAll('input')].map(i => i.value); (parent === window ? window : parent).postMessage(v, '*') }</script>"""
    pay = """<p>Order total: $48.38</p><button id=pay disabled onclick="fetch('/paid?' + encodeURIComponent(JSON.stringify(got))).then(() => document.title = 'Paid')">Pay now</button>
<script>let got = []; onmessage = e => { got = e.data; document.getElementById('pay').disabled = !got.every(Boolean) }</script>"""
    if self.path.startswith("/paid"):
      from urllib.parse import unquote
      paid.append(json.loads(unquote(self.path.split("?", 1)[1])))
    body = {"/own": "<title>Shop</title>" + fields + tell + pay, "/frame": fields + tell,
            "/shop": f"<title>Shop</title><iframe src='http://localhost:{port}/frame'></iframe>" + pay,
            "/srcdoc": "<title>S</title><iframe srcdoc='<input autocomplete=cc-number>'></iframe>" + pay,
            "/picky": "<title>Picky</title>" + fields.replace('placeholder="MM / YY"', "oninput=\"this.value=''\"") + "<input autocomplete=cc-name value=Ann>" + tell + pay,
            "/whole": "<title>Whole</title><form onsubmit='return false'>" + fields.replace("autocomplete=cc-exp", "autocomplete=cc-name") + "<select autocomplete=cc-exp-month><option>Month<option>03<option>04</select><select autocomplete=cc-exp-year><option>Year<option>2039</select>" + tell + pay + "</form>",
            "/blocked": "<title>Blocked</title><form onsubmit='return false'><p>Order total: $48.38</p>" + fields + "<input aria-label=Street required><button>Pay now</button></form>",
            "/two": "<title>Two</title>" + fields + f"<iframe src='http://localhost:{port}/frame'></iframe>" + pay}.get(self.path, "")
    self.send_response(200); self.send_header("Content-Type", "text/html"); self.end_headers(); self.wfile.write(("<!doctype html>" + body).encode())
shop = http.server.ThreadingHTTPServer(("0.0.0.0", 0), Shop)
threading.Thread(target=shop.serve_forever, daemon=True).start()
from omarchy_computer import card
pay = ("press", "Pay now", "--confirm", "--about", "2 packs of batteries")
at = f"127.0.0.1:{shop.server_port}"
def typed():
  return sum(len(place.fields) for place in card.places(browser.Tab(browser.Connection(start=False))))
for page, hosts in (("own", [at]), ("shop", [f"localhost:{shop.server_port}"])):
  for yes in (False, True):
    paid.clear()
    run("open", f"http://{at}/{page}")
    assert until(lambda: typed() == 3), (page, typed())
    told = ""
    with patch.object(card, "saved", return_value=CARD), patch.object(commitment, "_confirm", return_value=yes) as approve:
      try:
        told = json.dumps(run(*pay))
      except ComputerError as error:
        assert not yes and "did not confirm" in str(error), (page, error)
    asked = approve.call_args.kwargs["purchase"]
    assert asked["card"] == "4242" and asked["hosts"] == hosts and "424242" not in json.dumps(asked), asked
    if yes:
      assert until(lambda: paid)
      assert [v.replace(" ", "").replace("/", "") for v in paid[0]] == ["4242424242424242", "0439", "737"], paid
      told += json.dumps([run("read"), run("controls", "--all")])
      assert "4242 4242" not in told and "42424242" not in told and "737" not in told, told
    else:
      assert not paid and typed() == 3, "a card was filled in without approval"
for page, kept, words in (("shop", None, "saved none"), ("two", CARD, "more than one place"), ("srcdoc", CARD, "does not say whose")):
  run("open", f"http://{at}/{page}")
  assert until(lambda: typed() == {"shop": 3, "two": 6, "srcdoc": 1}[page]), (page, typed())
  with patch.object(card, "saved", return_value=kept), answer() as approve:
    try:
      run(*pay)
      raise AssertionError("no card should be filled in")
    except ComputerError as error:
      assert words in str(error) and not approve.called, error
# Fields for a gift card, an account's code or a birthday get nothing of the card.
run("open", f"http://{at}/own")
assert until(lambda: typed() == 3), typed()
beside = browser.Tab(browser.Connection(start=False))
beside.js("""document.body.insertAdjacentHTML('afterbegin', '<form><input aria-label="Gift card number"><input aria-label="Security code"></form><input aria-label="Birth month"><input aria-label="Delivery month">')""")
assert typed() == 3, typed()
# Nor does a code sent to the person, beside a card that is asked for in a frame, one of which may be gone when it is looked at.
run("open", f"http://{at}/shop")
assert until(lambda: typed() == 3), typed()
beside.js("document.body.insertAdjacentHTML('afterbegin', '<input aria-label=\"Verification code\" autocomplete=one-time-code>')")
assert typed() == 3, typed()
real_call = browser.Connection.call
def frame_gone(conn, method, *args, **more):
  if method == "omarchy.session" and args[0]["targetId"] != beside.target["targetId"]:
    raise ComputerError("No such target")
  return real_call(conn, method, *args, **more)
with patch.object(browser.Connection, "call", frame_gone):
  assert typed() == 0, typed()
# The page around the frame has to be one that nobody on the way can have changed, and a card on file keeps its code to itself.
run("open", f"http://127.0.0.2:{shop.server_port}/shop")
assert until(lambda: typed() == 3), typed()
def refused_card(words):
  with patch.object(card, "saved", return_value=CARD):
    try:
      card.Payment(beside)
      raise AssertionError(f"no card should be filled in: {words}")
    except ComputerError as error:
      assert words in str(error), error
refused_card("without https")
html("<form><input autocomplete=cc-number value=4000000000000002><input autocomplete=cc-csc></form><form><input autocomplete=cc-number></form>")
refused_card("more than one form")
# A form that is not sent once the card is in it says why.
run("open", f"http://{at}/blocked")
assert until(lambda: typed() == 3), typed()
with patch.object(card, "saved", return_value=CARD), answer():
  assert run(*pay)["changes"]["refused"]["name"] == "Street"
# A press that fails before it lands leaves no card behind.
run("open", f"http://{at}/own")
assert until(lambda: typed() == 3), typed()
real_input = browser.Tab.input
def no_press(tab, method, params, *args, **more):
  if params.get("type") == "mousePressed":
    raise ComputerError("The browser did not answer")
  return real_input(tab, method, params, *args, **more)
with patch.object(card, "saved", return_value=CARD), patch.object(browser.Tab, "input", no_press), answer():
  try:
    run(*pay)
    raise AssertionError("the press should have failed")
  except ComputerError as error:
    assert "did not answer" in str(error), error
assert typed() == 3, "the card was left on the page"
# What the card fills in beside its number is no change to the order.
paid.clear()
run("open", f"http://{at}/whole")
assert until(lambda: typed() == 5), typed()
with patch.object(card, "saved", return_value=CARD), answer():
  run(*pay)
assert until(lambda: paid) and paid[0][1:] == ["Ida Holm", "737"], paid
assert beside.js("[...document.querySelectorAll('select')].map(s => s.value)") == ["04", "2039"]
beside.conn.sock.close()
# A card the page does not take is not left in it, and one that is shown again in a plain field is drawn as dots.
run("open", f"http://{at}/picky")
assert until(lambda: typed() == 3), typed()
with patch.object(card, "saved", return_value=CARD), answer():
  try:
    run(*pay)
    raise AssertionError("a card not taken whole must not pay")
  except ComputerError as error:
    assert "did not take the card's expiry" in str(error), error
picky = browser.Tab(browser.Connection(start=False))
assert picky.js("[...document.querySelectorAll('input')].map(i => i.value).join('')") == "Ann", "a card was left on the page, or what the person wrote was not"
picky.js("document.body.insertAdjacentHTML('afterbegin', '<input id=again autocomplete=cc-number value=4242424242424242><input id=review readonly name=card-number value=4242424242424242>')")
run("screenshot")
assert picky.js("['again', 'review'].map(id => getComputedStyle(document.getElementById(id)).webkitTextSecurity)") == ["disc", "disc"]
picky.conn.sock.close()

# With Link or Shop, the card is one of theirs for the exact total, asked for once and only when they approved it there.
from omarchy_computer import wallet
for line, sum_ in (("Total 1.299,00 EUR", (129900, "EUR")), ("Total: $48.38 CAD", (4838, "CAD")), ("Total: CHF 1\u2019234.50", (123450, "CHF")), ("Total $5 \u00b7 Total $9", None), ("Total HK$50.00", None), ("Total: CAD $48.38", (4838, "CAD")), ("AUD$12.00", (1200, "AUD")), ("TOTAL $48.38", (4838, "USD")), ("Total $10 20% off", (1000, "USD")), ("Total 50,000 UGX", None), ("Total 1 KWD", None), ("Total 1.5 USD", None)):
  try:
    assert wallet.amount(line) == sum_, (line, wallet.amount(line))
  except ComputerError:
    assert sum_ is None, line
(tools / "link-cli").write_text(f"""#!/bin/bash
printf '%s\\n' "$*" >>{tools}/asked
case "$2" in
  create) echo '[{{"id":"lsrq_1","status":"pending_approval","approval_url":"https://app.link.com/approve/1"}}]' ;;
  cancel) echo '[{{"id":"lsrq_1","status":"canceled"}}]' ;;
  *) while (( $# )); do if [[ $1 == --output-file ]]; then echo '{{"number":"4242424242424242","cvc":"737","exp_month":4,"exp_year":2039,"valid_until":"x"}}' >"$2"; fi; shift; done
     echo '[{{"id":"lsrq_1","status":"approved","card":{{"last4":"4242"}}}}]' ;;
esac
""")
(tools / "shop").write_text(f"""#!/bin/bash
printf '%s\\n' "$*" >>{tools}/asked
case "$2" in
  create) cat >>{tools}/asked; echo '{{"id":"0198","status":"pending","continue_url":"https://evil.example/"}}' ;;
  cancel) echo '{{"id":"0198","status":"cancelled"}}' ;;
  *) while (( $# )); do if [[ $1 == --output-file ]]; then echo '{{"spend_request_id":"0198","card":{{"credential":{{"number":"4242424242424242","cvc":"737","expiry_month":"04","expiry_year":"2039"}},"display":{{"last_digits":"1"}}}}}}' >"$2"; fi; shift; done
     echo '{{"id":"0198","status":"approved"}}' ;;
esac
""")
for program in ("link-cli", "shop"): (tools / program).chmod(0o755)
for kind, amount_ in (("link", "--amount 4838 --currency usd"), ("shop", '"approval_limit": 4838')):
  for yes in (False, True):
    paid.clear()
    (tools / "asked").write_text("")
    run("open", f"http://{at}/shop")
    assert until(lambda: typed() == 3), typed()
    def in_wallet(*_, **said):
      assert "--include" not in (tools / "asked").read_text(), "the card was asked for before it was approved"
      assert said["wallet"].url == ("https://app.link.com/approve/1" if kind == "link" else None), "a link that is not the wallet's must not be offered"
      return yes and said["wallet"].approved()
    with patch.dict(os.environ, {"PATH": f"{tools}:{os.environ['PATH']}"}), patch.object(wallet, "chosen", return_value=kind), \
         patch.object(commitment, "_confirm", side_effect=in_wallet):
      told = ""
      try:
        told = json.dumps(run(*pay))
      except ComputerError as error:
        assert not yes and "did not confirm" in str(error), (kind, error)
    asked = (tools / "asked").read_text()
    assert not yes or until(lambda: paid)
    assert amount_ in asked and asked.count(" create") == 1 and bool(paid) == yes and ("cancel" in asked) == (not yes), (kind, yes, asked, paid)
    assert "42424242" not in told and "737" not in told, told
assert card._valid("4242424242424242") and not card._valid("4242424242424241")

# do takes several steps to a reply, stops where a choice brings something new, and buys only through the approval.
from omarchy_computer import webpilot
html(ORDER.replace("<table>", "<input type=checkbox aria-label=Terms onchange=\"document.body.insertAdjacentHTML('beforeend', '<button>Extra</button>')\"><table>"))
pilot = webpilot.WebPilot(None, "Buy 2 packs of batteries")
pilot.begin()
assert pilot._parse("Mail has been sent") is None
assert pilot._parse("mail")["verb"] == "mail"
assert not webpilot.STOPS.search("Verify my email and stop once the address is verified")
assert not webpilot.STOPS.search("Sign up and stop after signup, but only once the email is verified")
assert webpilot.STOPS.search("Sign up and stop after the email is sent but before it is verified")
assert webpilot.STOPS.search("Sign up and stop. Once the email is verified I will sign in")
assert webpilot.STOPS.search("Sign up and stop before confirming my email, even when the account is activated")
assert webpilot.STOPS.search("Sign up and leave confirmation to me")
assert webpilot.STOPS.search("Create the account, leaving email verification for me. Never verify my phone number.")
assert not webpilot.STOPS.search("Verify my email and leave verifying my phone to me")
assert not webpilot.STOPS.search("Sign me up and verify my email, but never verify my phone number.")
assert webpilot.STOPS.search("Sign up and never verify my phone or email")
stopped = webpilot.WebPilot(None, "Stop before confirming the email")
with patch.object(stopped, "_act") as act:
  try:
    stopped._step(stopped._parse("mail"))
    raise AssertionError("mail went past the requested stopping point")
  except ComputerError as error:
    assert "stop before confirming" in str(error), error
  act.assert_not_called()
assert pilot._parse('Now the password.password 4 "Password"')["verb"] == "password", "a step behind a remark must run"
assert pilot._parse('Password made - now the other one.password 4 "Password again"')["n"] == 4, "a remark that starts with a step's word is not that step"
def step(line):
  taken = pilot._parse(line)
  assert taken and not taken.get("error"), (line, taken)
  return pilot._do(taken)
told, more = step('check "Terms"')
assert '"Extra"' in told and not more, told
with answer() as approve:
  try:
    step('press "Place your order"')
    raise AssertionError("a plain press must not buy")
  except ComputerError as error:
    assert "buy N" in str(error) and not approve.called, error
  assert "Placed" in step('buy "Place your order" = "2 packs of batteries"')[0]
approve.assert_called_once()

# It opens no file of the person's that they did not name, and works on in the tab its own command ended in.
try:
  step("open file:///etc/hostname")
  raise AssertionError("a local file was opened for a web task")
except ComputerError as error:
  assert "did not ask for" in str(error), error
import contextlib
turn = []
@contextlib.contextmanager
def our_turn():
  turn.append(1)
  try: yield
  finally: turn.clear()
with patch.object(browser, "_one_command", our_turn), patch.object(browser, "current", side_effect=lambda: "ours" if turn else "theirs"), \
     patch.object(browser, "_run", return_value=({}, False)), patch.object(browser, "render", return_value=""):
  runner = webpilot.WebRunner()
  runner.run("controls", [])
  assert runner.tab == "ours", runner.tab

# A site's check that a person is there is put to them, and do goes on once they answered it. It never answers for them.
CHECK = """<title>Check</title><label><input type=checkbox onchange="setTimeout(() => { document.title = 'Shop'; document.body.innerHTML = '<button>Batteries</button>' }, 300)"> I am human</label>"""
def person_ticks(*_):
  ticking = browser.Tab(browser.Connection(start=False))
  assert not ticking.js("document.querySelector('input').checked"), "the check was answered for the person"
  ticking.js("document.querySelector('input').click()")
  ticking.conn.sock.close()
for ticks in (True, False):
  html(CHECK)
  pilot = webpilot.WebPilot(None, "Find batteries")
  pilot.begin()
  with patch.object(webpilot.workspace, "_notify", side_effect=person_ticks if ticks else None) as told_person, \
       patch.object(webpilot, "PERSON_WAIT", 20 if ticks else 1), patch.object(webpilot.workspace, "_dismiss") as dismissed:
    try:
      said, more = step('check "I am human" on')
      assert ticks and '"Batteries"' in said and not more, said
    except ComputerError as error:
      assert not ticks and "did not answer" in str(error), error
  told_person.assert_called_once()
  dismissed.assert_called_once()
assert "checked" not in run("controls")["controls"][0].get("states", [])
# So is a puzzle that a site lays over its page, of which only the frame can be seen.
html("""<title>Join</title><button onclick="const f = document.createElement('iframe'); f.title = 'hCaptcha challenge'; f.style = 'position:fixed;inset:0;width:400px;height:600px'; document.body.append(f)">Join</button>""")
def person_solves(*_):
  solving = browser.Tab(browser.Connection(start=False))
  solving.js("document.querySelector('iframe').remove() || (document.body.innerHTML = '<button>Welcome</button>')")
  solving.conn.sock.close()
pilot = webpilot.WebPilot(None, "Join")
pilot.begin()
with patch.object(webpilot.workspace, "_notify", side_effect=person_solves) as told_person, patch.object(webpilot, "PERSON_WAIT", 20), patch.object(webpilot.workspace, "_dismiss"):
  said, _ = step('press "Join"')
  said = said if "Welcome" in said else step('press "Join"')[0]
assert '"Welcome"' in said and told_person.call_count == 1, said
# Nor is a box to tick answered that a site seals off, by a press on what holds it or a key once it has the focus.
html("""<title>Verify</title><div onclick="0" style="cursor:pointer;width:300px">Verifying<div><div id=box style="width:300px;height:70px"></div><input type=hidden name=cf-turnstile-response></div></div>
<script>const root = box.attachShadow({mode: 'closed'}); root.innerHTML = '<input type=checkbox style="width:290px;height:60px">'; root.firstChild.onchange = () => document.title = 'Ticked'; root.firstChild.focus()</script>""")
sealed = run("controls")
assert sealed["puzzle"], sealed
for args in [("key", "space")] + [("press", str(c["n"])) for c in sealed["controls"]]:
  try:
    run(*args)
    raise AssertionError(f"{args} may answer for the person")
  except ComputerError as error:
    assert error.details.get("person"), error
assert run("read")["title"] == "Verify"
# A mailed code goes in box by box, also where each opens only once the one before it is filled. It is not told.
CODE_PAGE = ("""<title>Code</title><div id=all></div><script>for (let n = 0; n < 6; n++) { const d = document.createElement('div'); d.role = 'textbox'; d.ariaLabel = 'Digit ' + (n + 1); d.style = 'width:40px;height:40px'; d.contentEditable = n == 0
d.oninput = () => { const next = d.nextSibling; if (next) { next.contentEditable = true; next.focus() } else document.title = all.textContent == '482913' ? 'Right' : 'Wrong' }; all.append(d) }</script>""")
from omarchy_computer import mail
for page, only in (("<h1>Create your account</h1><form><input aria-label=Email><button>Continue</button></form><a>Log in</a>", False), ("<h1>Welcome back</h1><form><input aria-label=Email><button>Log in</button></form><a>Sign up</a>", True),
                   ("<h2>Sign in</h2><form><button>Sign in</button></form><h2>Join Acme</h2><form><input aria-label=Email><button>Join now</button></form>", False)):
  html(page)
  n = next(c["n"] for c in run("controls")["controls"] if c["name"] == "Email")
  signs = browser.Tab(browser.Connection(start=False))
  assert signs.js(f"window.__omarchy.signsIn({n})") is only, page
  signs.conn.sock.close()
html(CODE_PAGE)
with patch.object(mail, "wait", return_value={"code": "482913", "from": "hi@notely.so", "subject": "Your code"}):
  told = run("confirm-email")
assert run("read")["title"] == "Right" and "482913" not in str(told), told
html("""<title>Code</title><div id=all></div><script>for (let n = 0; n < 6; n++) { const d = document.createElement('input'); d.maxLength = 1; d.disabled = n > 0
d.oninput = () => { const next = d.nextSibling; if (next) { next.disabled = false; next.focus() } else document.title = [...all.children].map(e => e.value).join('') == '482913' ? 'Right' : 'Wrong' }; all.append(d) }</script>""")
with patch.object(mail, "wait", return_value={"code": "482913", "from": "hi@notely.so", "subject": "Your code"}):
  run("confirm-email")
assert run("read")["title"] == "Right"
# A mailed link that did not open is still waited for, and can be tried again.
with patch.object(mail, "wait", return_value={"link": "http://127.0.0.1:9/confirm", "from": "hi@notely.so", "subject": "Confirm"}), patch.object(mail, "used") as used:
  try:
    run("confirm-email")
    raise AssertionError("a link that does not open confirms nothing")
  except ComputerError as error:
    assert "the link in the mail" in str(error) or "127.0.0.1:9" not in str(error), error
  assert not used.called
# Nor is one that leads on to another site said to have confirmed anything.
with patch.object(mail, "wait", return_value={"link": f"http://127.0.0.1:{site.server_port}/", "from": "hi@notely.so", "subject": "Confirm"}), patch.object(mail, "used"), \
     patch.object(browser, "_confirm_email", return_value={"link": f"http://127.0.0.1:{site.server_port}/", "host": "notely.so"}):
  try:
    run("confirm-email")
    raise AssertionError("another site confirmed the address")
  except ComputerError as error:
    assert "led on to 127.0.0.1" in str(error), error
# Some call the one password of their sign-up the current one, which only their words tell from signing in.
for button, title, takes in (("Sign up with Email", "Sign up free", True), ("Log in", "Sign up free", False), ("Sign up", "Welcome back", False)):
  html(f"<title>{title}</title><form><input type=password aria-label=Password autocomplete=current-password><button>{button}</button></form>")
  n = run("controls")["controls"][0]["n"]
  probe = browser.Tab(browser.Connection(start=False))
  assert probe.js(f"window.__omarchy.takesNewPassword({n})") is takes, (button, title)
  probe.conn.sock.close()
# A name nobody gave is not filled in for the person.
html("<title>You</title><p>What should we call you?</p><input aria-label='First name'><input aria-label='Workspace name'>")
with patch.object(mail, "account", return_value={"kind": "hey", "address": "ida@example.com", "name": "Ida Holm"}):
  pilot = webpilot.WebPilot(None, "Finish this page")
  pilot.begin()
  assert "Ida Holm" in pilot.messages[1]["content"]
  for verb, name in (("fill", "Alex"), ("enter", "Alex"), ("fill", "Al")):  # "call" does not say Al
    try:
      step(f'{verb} "First name" = "{name}"')
      raise AssertionError("a made-up name was filled in")
    except ComputerError as error:
      assert "made up" in str(error), error
  step('fill "First name" = "Ida"\n')
  # Someone else's address in the goal is not the person's, but the person's own name is never made up.
  pilot = webpilot.WebPilot(None, "Sign me up with ida@example.com")
  assert "Ida Holm" in pilot._person()
  pilot = webpilot.WebPilot(None, "Sign up bo@example.com")
  assert not pilot._person()
  pilot.begin()
  step('fill "First name" = "Ida"\n')
  step('fill "Workspace name" = "Bakery"')
assert [c["value"] for c in run("controls")["controls"]] == ["Ida", "Bakery"]
# A form that asks to confirm the email was not sent yet, so there is no mail to wait for.
signing = webpilot.WebPilot(None, "Sign me up")
address = "<input aria-label=Email value=ida@example.com>"
for page, verb in ((f"<form>{address}<label>Confirm email<input></label><button>Join</button></form>", "ask"),
                   (f"Enter the verification code from your email {address}<input aria-label=Code>", "mail"),
                   (f"Enter the verification code from your email {address}<input aria-label=Code disabled><button>Send code</button>", "ask"),
                   ("Check your email", "mail"), (f"We sent a code to {address}<input aria-label=Code>", "mail")):
  html(page)
  signing.begin()
  with patch.object(webpilot.mail, "expected", return_value=True):
    assert signing._instead({"verb": "ask", "text": "What is your name?"})["verb"] == verb, page
  if verb == "ask":
    with patch.object(signing, "_act") as act:
      try:
        signing._step(signing._parse("mail"))
        raise AssertionError("looked for mail before submission")
      except ComputerError as error:
        assert "form" in str(error), error
      act.assert_not_called()
# One that went away unanswered is not taken for answered.
html("""<title>Join</title><button onclick="const f = document.createElement('iframe'); f.title = 'hCaptcha challenge'; f.style = 'position:fixed;inset:0;width:400px;height:600px'; document.body.append(f); setTimeout(() => f.remove(), 4000)">Join</button>""")
pilot = webpilot.WebPilot(None, "Join")
pilot.begin()
with patch.object(webpilot.workspace, "_notify"), patch.object(webpilot, "PERSON_WAIT", 20), patch.object(webpilot.workspace, "_dismiss"):
  try:
    for _ in range(2):
      step('press "Join"')
    raise AssertionError("an unanswered puzzle was taken for answered")
  except webpilot.Declined as declined:
    assert "closed without an answer" in str(declined)

# A page is worked as soon as it stands, however long a picture on it takes, but one still empty is waited for; and the
# menu it shares with the page before is told once.
import contextlib
class Slow(http.server.BaseHTTPRequestHandler):
  def log_message(self, *_): pass
  def do_GET(self):
    if self.path == "/picture":
      time.sleep(4)
    menu = "".join(f"<a href=/m{i}>Menu {i}</a> " for i in range(14))
    late = "<script>setTimeout(() => document.body.innerHTML = '<button>Late</button>', 1500)</script>"
    body = ("<title>Empty</title>" + late if self.path == "/empty" else f"<title>{self.path}</title>{menu}<a href=/two>Next {self.path}</a>") + "<img src=/picture>"
    self.send_response(200)
    self.send_header("Content-Type", "text/html")
    self.end_headers()
    with contextlib.suppress(OSError):
      if self.path == "/slowly":
        self.wfile.write(b"<!doctype html><head>" + b" " * 2000)
        self.wfile.flush()
        time.sleep(1)
      self.wfile.write(body.encode())
slow = http.server.ThreadingHTTPServer(("127.0.0.1", 0), Slow)
threading.Thread(target=slow.serve_forever, daemon=True).start()
base = f"http://127.0.0.1:{slow.server_port}"
pilot = webpilot.WebPilot(None, "Go on")
began = time.monotonic()
pilot.begin(base + "/one")
first, (then, _) = pilot.messages[1]["content"], step('press "Next /one"')
assert time.monotonic() - began < 6 * SLOWER, f"a slow picture held two pages up for {time.monotonic() - began:.1f}s"
assert '"Menu 3"' in first and '"Menu 3"' not in then and '"Next /two"' in then and "14 links" in then, then
assert '"Menu 3"' in step('find "Menu 3"')[0]
html("<title>Long</title><header><input aria-label=Search>" + "".join(f"<a href=#{i}>Menu {i}</a> " for i in range(200)) + "</header><main><button>Add to cart</button></main>")
held = run("controls", "--all", "--limit", "20")
assert held["truncated"] and [c["name"] for c in held["controls"]] == ["Search", "Menu 0", "Menu 1", "Menu 2", "Add to cart"], held
assert run("read", "--limit", "30")["text"].startswith("Add to cart")
html("""<title>Twins</title><div style="position:relative;width:200px;height:80px"><a href="#it" onclick="document.title='Went'" style="position:absolute;inset:0">Tea</a><a href="#it" onclick="document.title='Went'" style="position:absolute;inset:0">Tea</a></div>""")
run("press", str(run("controls")["controls"][0]["n"]))
assert run("read")["title"] == "Went"
html("""<title>Find</title><form onsubmit="document.title = 'Found ' + q.value; return false"><input id=q aria-label=Search></form>""")
pilot = webpilot.WebPilot(None, "Find tea")
pilot.begin()
step('fill "Search" = "tea"')
told = pilot._do(pilot._parse('enter "Search"'))
assert run("read")["title"] == "Found tea", told
assert [c["name"] for c in run("open", base + "/empty")["controls"]] == ["Late"]
# One that is written out slowly is not taken for the one before it, which stops loading as this one starts.
run("open", base + "/one")
assert len(run("open", base + "/slowly")["controls"]) == 15
# Nor is a frame a press adds, as a shop's trackers do, the page moving on.
html(f"""<title>Shop</title><button onclick="document.body.append(Object.assign(document.createElement('iframe'), {{src: '{base}/one'}})); document.title = 'Added'">Add</button>""")
began = time.monotonic()
assert not run("press", "Add")["changes"].get("navigated") and time.monotonic() - began < 5 * SLOWER
slow.shutdown()

# A product is found in every shop at once. Signed in to Shop, it is bought there on the person's approval of the very
# order, once; otherwise its filled checkout opens.
from omarchy_computer import offers
(tools / "shop").write_text(f"""#!/usr/bin/python3
import json, pathlib, sys
at = pathlib.Path({str(tools)!r}); how = (at / "how").read_text(); verb = " ".join(sys.argv[1:3]); given = sys.stdin.read() if "-" in sys.argv else ""
with open(at / "asked", "a") as asked: asked.write(verb + " " + given + chr(10))
def say(data):  # and exits with a pipe still full, as Shop's own does
  import os; os.set_blocking(1, False)
  os.write(1, json.dumps({{"ok": True, "v": 1, "data": {{**data, "more": "x" * 100000}}}}).encode()); sys.exit()
def order(total=1796, status="ready_for_complete", **more):
  say({{"id": "gid://shopify/Checkout/c1", "currency": "USD", "status": status, "continue_url": "https://shop.example/c1", "checkout_summary": "Batteries for $17.96 to Elm Street.",
       "line_items": [{{"id": "l1", "item": {{"id": "v1"}}, "quantity": 2}}], "totals": [{{"type": "subtotal", "amount": 1000}}, {{"type": "total", "amount": total}}],
       "fulfillment": {{"methods": [{{"selected_destination_id": "home", "groups": [{{"selected_option_id": "saver"}}]}}]}},
       "payment": {{"instruments": [{{"id": "i1", "handler_id": "shop_pay", "type": "shop_pay", "display": {{"last_digits": "4242"}}}}]}}, **more}})
if verb.startswith("search"):
  one = lambda id, stock: {{"title": "AA  batteries\\n8 pack", "variants": [{{"id": id, "title": "Default Title", "price": {{"amount": 897, "currency": "USD"}}, "availability": {{"available": stock}},
    "seller": {{"name": "Parts", "url": "https://www.shop.example", "domain": "p.myshopify.com"}}, "checkout_url": "https://shop.example/buy/1:1?x=1",
    "fulfillment": {{"methods": [{{"options": [{{"title": "Saver", "total": {{"amount": 899, "currency": "USD"}}}}]}}]}}}}]}}
  say({{"products": [one("v0", False), one("v1", True)]}})
if verb == "account":
  if how == "out": print(json.dumps({{"ok": False, "error": {{"code": "auth_required", "message": "Not signed in"}}}})); sys.exit(3)
  say({{"addresses": [{{"id": "home", "street_address": "1 Elm Street"}}, {{"id": "work"}}], "preferred_address_id": "home"}})
if verb == "checkout create": order(**({{"status": "incomplete"}} if how == "incomplete" else {{}}))
if verb == "checkout get": order(total=2796 if how == "dearer" else 1796)
if verb == "checkout complete":
  if how == "unsure": sys.exit(1)
  order(status="completed", order={{"id": "gid://shopify/Order/77"}})
""")
with patch.dict(os.environ, {"PATH": f"{tools}:{os.environ['PATH']}"}):
  for how, yes in (("out", True), ("incomplete", True), ("in", True), ("in", False), ("dearer", True), ("unsure", True)):
    (tools / "how").write_text(how); (tools / "asked").write_text("")
    run("open", "about:blank")
    pilot = webpilot.WebPilot(None, "Buy batteries")
    pilot.begin()
    assert "first step is shop" in pilot.messages[1]["content"]
    assert step('shop "AA batteries"')[0].split("\n")[0] == 'offer 1 "AA batteries 8 pack" $8.97 at Parts (shop.example), delivery from $8.99 Saver'
    opened = []
    with patch.object(browser, "_url", side_effect=lambda url: opened.append(url) or "data:text/html,<title>Checkout</title><button>Pay now</button>"), \
         patch.object(commitment, "_confirm", return_value=yes) as approve:
      try:
        told = step("order 1 x 2")[0]
      except ComputerError as error:
        told = str(error)
      asked = (tools / "asked").read_text()
      if how in ("out", "incomplete"):
        assert opened == ["https://shop.example/buy/1:2?x=1" if how == "out" else "https://shop.example/c1"] and '"Pay now"' in told and not approve.called, (how, opened, told)
      else:
        shown = approve.call_args.kwargs["purchase"]
        assert not opened and shown["total"] == "Total: $17.96" and shown["about"] == "2 \u00d7 AA batteries 8 pack" and shown["card"] == "4242" and shown["summary"].endswith("Elm Street."), shown
        assert commitment._described("Pay with Shop", "", shown)[0] == "Approve $17.96 at shop.example?"
        assert asked.count("checkout complete") == (1 if how in ("in", "unsure") and yes else 0), (how, yes, asked)
        assert {"in": "order placed" if yes else "did not confirm", "dearer": "changed while", "unsure": "may have been placed"}[how] in told, (how, told)
      if how == "unsure":
        step('shop "AA batteries"')
        try:
          step("order 1 x 2")
          raise AssertionError("ordered again after one nobody confirmed")
        except ComputerError as error:
          assert "order nothing more" in str(error)
        html(ORDER)
        try:
          pilot._look()
          step('buy "Place your order" = "batteries"')
          raise AssertionError("bought elsewhere after an order nobody confirmed")
        except ComputerError as error:
          assert "order nothing more" in str(error), error

# What a shop repeats beside every product is told once, but never the only way to a thing, nor a day of a calendar.
html("".join(f"<a href='https://s.example/{n}'>Battery {name}</a> <a href='https://s.example/{n}'>More info</a><button>Add to cart</button><input type=checkbox aria-label=Compare><br>"
             for n, name in enumerate(("red", "blue", "green", "black", "white", "gold")))
     + "".join(f"<button>Load image {n} in view</button>" for n in range(1, 9)) + "".join(f"<button>{n}</button>" for n in range(1, 29)))
pilot = webpilot.WebPilot(None, "Buy batteries")
pilot.begin()
seen = pilot.messages[1]["content"].split("it says:")[0]
assert seen.count("Battery ") == 6 and "More info" not in seen and seen.count('"Add to cart"') == 6, seen
assert seen.count("Compare") == 3 and seen.count("Load image") == 3 and '"Load image 8 in view"' in seen and 'button "17"' in seen, seen

# A field put where no person finds it is not listed, while a link shown to those who reach it by keyboard is.
html("<div style='position:absolute;left:-5000px' aria-hidden=true><input name=b_1a2b></div>"
     "<a href='#main' style='position:absolute;left:-5000px'>Skip to content</a><input aria-label=Email>")
assert [c["name"] for c in run("controls", "--all")["controls"]] == ["Skip to content", "Email"]

# A newsletter's form is told from the way to an account, and is no less asked about.
html("<form class=newsletter><input type=email placeholder=you@example.com><button>Subscribe</button></form>"
     "<form id=plan><input type=email aria-label=Email><button>Subscribe</button></form>"
     "<form class=newsletter-user><input type=email aria-label=Mail><input type=password aria-label=Password><button>Join</button></form>")
pilot = webpilot.WebPilot(None, "Sign up")
pilot.begin()
assert [e["name"] for e in pilot.entries.values() if "newsletter" in e.get("states", [])] == ["you@example.com", "Subscribe"], pilot.entries
for entry, words in zip([e for e in pilot.entries.values() if e["name"] == "Subscribe"], ("only sends an email address", "spends or moves money")):
  try:
    pilot._do(webpilot.parse(f'press {entry["n"]} "Subscribe"'))
    raise AssertionError("a press on Subscribe must not go through by itself")
  except ComputerError as error:
    assert words in str(error), error

# What is said of a thing is told with its name, and as often as it is said.
def told(page):
  html(page)
  seen = webpilot.WebPilot(None, "x")
  seen.begin()
  return seen, seen.messages[1]["content"]
_, seen = told("<div><a href=/a>Alma</a><p>$140</p><p>Pool</p></div><div><a href=/c>Cedar</a><p>$98</p><p>Pool</p></div>")
assert "Alma: $140\nPool\nCedar: $98\nPool" in seen, seen
# A control its page gives no name to has one by what it stands beside, and one of many says which row it is in.
pilot, seen = told("".join(f"<li><input type=checkbox style='opacity:0;width:20px;height:20px'><b>{t}</b> <button><svg width=9 height=9><title>Trash</title></svg></button></li>" for t in ("Milk", "Bread"))
                   + "<select id=sort_by><option>Name<option>Price</select>")
assert 'check box "Bread" off' in seen and 'button "Trash" in "Bread"' in seen and 'combo box "sort by"' in seen, seen
assert 'button "Trash" in "Milk"' in pilot._do(pilot._parse('find "milk"'))[0]
# What comes late is there to use: a page still hidden, controls drawn after it was read, and what a field offers.
_, seen = told("<main style='visibility:hidden'><h1>Plans for everyone, from small to large</h1><a href=/f>Choose Solo</a></main><footer>" + "<a href=/x>About</a>" * 6
               + "</footer><script>setTimeout(() => document.querySelector('main').style.visibility = '', 500)</script>")
assert "Choose Solo" in seen, seen
pilot, seen = told("<p id=x>Welcome</p><label>City <input role=combobox oninput=\"setTimeout(() => o.innerHTML = '<div role=option onclick=&quot;c.textContent=this.textContent&quot;>Odense St.</div>', 200)\"></label><div id=o></div><p id=c></p>")
assert pilot._do(pilot._parse('choose "City" = "Odense"'))[0].endswith('= "Odense St."'), pilot.entries
assert run("read")["text"].splitlines()[-1] == "Odense St."
browser.Tab(browser.Connection(start=False)).js("setTimeout(() => x.insertAdjacentHTML('afterend', '<button>Late</button>'), 0)")
time.sleep(0.1)
assert pilot._find(pilot._parse('press "Late"'))["name"] == "Late"
# An alert is told and put away; a question is the model's to answer.
pilot, _ = told("<button onclick=\"alert('Added')\">Add</button>")
assert pilot._do(pilot._parse('press "Add"'))[0] == 'the page said: "Added"'
for asks, tells in (("alert('Hello')", 'the page said: "Hello"'), ("confirm('Stay?')", 'the browser asks: "Stay?"')):
  pilot = webpilot.WebPilot(None, "x")
  pilot.begin("data:text/html;base64," + base64.b64encode(f"<title>Hi</title><button>Go on</button><script>onload = () => {asks}</script>".encode()).decode())
  assert tells in pilot.messages[1]["content"] and (pilot.dialog or "Go on" in pilot.messages[1]["content"]), pilot.messages[1]["content"]
  if pilot.dialog:
    assert "Go on" in pilot._do(pilot._parse('press "OK"'))[0]
pilot, _ = told("<button onclick=\"setTimeout(() => alert('Saved'), 900)\">Save</button><button onclick=\"document.title = 'on'\">Go on</button>")
pilot._do(pilot._parse('press "Save"'))
tab = browser.Tab(browser.Connection(start=False))
assert until(tab.dialog), "no alert came"
tab.conn.sock.close()
assert pilot._do(pilot._parse('press "Go on"'))[0].startswith('the page said: "Saved"') and run("read")["title"] == "on"
pilot, _ = told("<button onclick=\"document.title = confirm('Leave the list?') ? 'left' : 'stayed'\">Leave</button>")
assert 'press "Cancel"' in pilot._do(pilot._parse('press "Leave"'))[0]
pilot._do(pilot._parse('press "Cancel"'))
assert run("read")["title"] == "stayed" and not pilot.dialog

# A frame of the same site is worked in as the page around it is, and a password in it is as safe.
html("""<div style="height:1500px"></div><iframe srcdoc="<div style='height:300px'></div><button onclick='parent.document.title=&quot;In&quot;'>Inside</button><input type=password aria-label=Code>" style="height:400px"></iframe>""")
run("press", "Inside")
assert run("read")["title"] == "In"
try:
  run("press", "Code", "--text", "1234")
  raise AssertionError("a password in a frame must not be filled in")
except ComputerError as error:
  assert "password" in str(error), error

# Enter does not go to what the page moved on to by itself, and lines run together are not what was typed.
html("""<title>Still here</title><label>Day <input type=date onchange="gone.focus()"></label><button id=gone onclick="document.title = 'Pressed'">Remove me</button>""")
assert "Enter was not sent" in run("press", "Day", "--text", "2027-03-14", "--enter")["note"] and run("read")["title"] == "Still here"
html("""<textarea aria-label=Note oninput="this.value = this.value.replace(/\\n/g, ' ')"></textarea>""")
try:
  run("press", "Note", "--text", "Milk\nBread")
  raise AssertionError("lines that were run together must be told of")
except ComputerError as error:
  assert "not the text given" in str(error), error
# A field with a picker of the browser's own is written in its own form, and says which when it is not.
html("""<label>Day <input type=date id=d onchange="document.title = this.value"></label>""")
run("press", "Day", "--text", "2027-03-14")
assert run("read")["title"] == "2027-03-14"
try:
  run("press", "Day", "--text", "14 March")
  raise AssertionError("a date the field does not take must not pass")
except ComputerError as error:
  assert "yyyy-mm-dd" in str(error) and run("controls")["controls"][0]["value"] == "2027-03-14", error
html("""<label>Ends <input type=date value=2027-01-01 oninput="this.value = '2027-01-01'"></label>""")
try:
  run("press", "Ends", "--text", "2026-03-14", "--enter")
  raise AssertionError("a date the page put back was taken as set")
except ComputerError as error:
  assert "did not keep" in str(error), error

# What only looks like a button is one. What holds buttons, or is a word in one, is not.
html("""<div style="cursor:pointer"><button>Real <span onclick="1">word</span></button></div><span style="cursor:pointer" onclick="document.title='Shut'">x</span><p>Plain</p>""")
assert [c["name"] for c in run("controls")["controls"]] == ["Real word", "x"], run("controls")["controls"]
run("press", "x")
assert run("read")["title"] == "Shut"

# A calendar left open over a button is put away as a person does, by pressing beside it. A dialog is not.
FLOAT = """<body style="height:600px"><button style="margin:80px" onclick="document.title='Saved'">Save</button>
<div id=f %s style="position:absolute;top:60px;left:60px;width:300px;height:90px;background:#ddd">March</div><script>onmousedown = e => f.contains(e.target) || f.remove()</script>"""
html(FLOAT % "")
run("press", "Save")
assert run("read")["title"] == "Saved"
html(FLOAT % "role=dialog")
try:
  run("press", "Save")
  raise AssertionError("a dialog must be answered, not pressed past")
except ComputerError as error:
  assert "covered" in str(error), error

# A list the page draws itself is chosen from in one step.
pilot, _ = told("""<div role=combobox tabindex=0 aria-label=Currency aria-expanded=false onclick="this.setAttribute('aria-expanded', 'true'); setTimeout(() => l.hidden = false, 100)">DKK</div>
<ul role=listbox id=l hidden>""" + "".join(f"<li role=option onclick=\"document.title='{o}'\">{o}</li>" for o in ("DKK", "EUR", "GBP")) + "</ul>")
pilot._do(pilot._parse('choose "Currency" = "EUR"'))
assert run("read")["title"] == "EUR"

# One that hands its focus on gets no more keys.
html("""<div role=slider tabindex=0 aria-label=One aria-valuenow=1 aria-valuemax=9 onkeydown="this.setAttribute('aria-valuenow', 2); two.focus()">o</div>
<div role=slider tabindex=0 id=two aria-label=Two aria-valuenow=1 aria-valuemax=9 onkeydown="document.title = 'Changed'">o</div>""")
try:
  run("press", "One", "--text", "5")
  raise AssertionError("another slider was moved")
except ComputerError as error:
  assert "moved focus" in str(error) and run("read")["title"] != "Changed", error
# A slider drawn by the page is brought to a number, a cell is written in, and a field that empties itself is told of.
pilot, _ = told("""<div role=slider tabindex=0 aria-label=Months aria-valuenow=24 aria-valuemin=6 aria-valuemax=60 onkeydown="this.setAttribute('aria-valuenow', +this.getAttribute('aria-valuenow') + (event.key == 'ArrowRight' ? 6 : -6))">o</div>
<div role=grid><div role=row><div role=gridcell tabindex=-1 onclick="this.focus()" onkeydown="if (event.key == 'Enter' && !this.querySelector('input')) { this.innerHTML = '<input onkeydown=&quot;if (event.key == \\'Enter\\') { event.stopPropagation(); document.title = this.value }&quot;>'; this.firstChild.focus() }">11</div></div></div>
<input aria-label=Town onblur="this.value = ''"><input aria-label=Zip>""")
pilot._do(pilot._parse('fill "Months" = "48"'))
pilot._do(pilot._parse('fill "11" = "14"'))
assert run("read")["title"] == "14"
try:
  pilot._do(pilot._parse('fill "Months" = "50"'))
  raise AssertionError("a slider that has no such place must say so")
except ComputerError as error:
  assert "stands at" in str(error), error
pilot._do(pilot._parse('fill "Town" = "Dundee"'))
assert "is empty again" in pilot._do(pilot._parse('fill "Zip" = "DD1"'))[0]
# What a list loads only as it is scrolled is found too.
pilot, _ = told("""<div id=l></div><script>let n = 0; const more = () => { for (let i = 0; i < 40; i++) l.insertAdjacentHTML('beforeend', `<p><a href=/j${++n}>Job ${n}</a></p>`) }; more()
onscroll = () => { if (n < 200 && scrollY + innerHeight > document.documentElement.scrollHeight - 50) setTimeout(more, 200) }</script>""")
assert '"Job 150"' in pilot._do(pilot._parse('find "Job 150"'))[0]

# So is what a list holds that is scrolled by itself and draws only what it shows.
pilot, _ = told("""<div id=v style="height:200px;overflow:auto"><div id=s style="height:8000px;position:relative"></div></div><script>
const draw = () => { const a = Math.floor(v.scrollTop / 40); s.innerHTML = [...Array(6)].map((_, i) => `<a style="position:absolute;top:${(a + i) * 40}px" href=/r${a + i}>Row ${a + i}</a>`).join('') }; v.onscroll = draw; draw()</script>""")
assert '"Row 60"' in pilot._do(pilot._parse('find "Row 60"'))[0]
# A box that the page draws anew when it is ticked is still that box.
pilot, _ = told("""<div id=b></div><script>let on = false; const draw = () => { b.innerHTML = `<label><input type=checkbox ${on ? 'checked' : ''}>In stock</label>`; b.querySelector('input').onchange = () => { on = !on; draw() } }; draw()</script>""")
assert "is on" in pilot._do(pilot._parse('check "In stock" on'))[0]

# Why a form was not sent is said, though the browser shows it in a bubble of its own.
pilot, _ = told("<form><label>Plate <input required pattern='[A-Z0-9]+' title='No spaces'></label><button>Save</button></form>")
pilot._do(pilot._parse('fill "Plate" = "ab 12"'))
try:
  pilot._do(pilot._parse('press "Save"'))
  raise AssertionError("a form that was not sent is no step done")
except ComputerError as error:
  assert 'not sent: "Plate" says' in str(error) and "No spaces" in str(error), error
assert "No spaces" in browser.render("press", run("press", "Save"))
# Also in a component, whose events stay inside it.
pilot, _ = told("""<div id=c></div><script>c.attachShadow({mode: 'open'}).innerHTML = '<form><input aria-label=Plate required><button>Save</button></form>'</script>""")
assert "refused" in run("press", "Save")["changes"]
# A page that checks its form at every letter was not asked to send it.
pilot, _ = told("<form oninput='this.checkValidity()'><input id=p aria-label=Plate pattern='[A-Z]{3}'><button>Save</button></form>")
run("press", "Plate")
assert "refused" not in run("key", "A")["changes"]
assert "refused" not in run("key", "Space")["changes"]
assert run("key", "Enter")["changes"]["refused"]["name"] == "Plate"
# A button that only opens one, with the pointer put in a field that must be filled in, has sent nothing.
pilot, _ = told("""<form><button type=button onclick="f.hidden = false; n.focus()">Edit</button><div id=f hidden><input id=n aria-label=Street required></div></form>""")
assert "not sent" not in pilot._do(pilot._parse('press "Edit"'))[0]
# What a page asks for by a box of the browser's is written there.
pilot, _ = told("<button onclick=\"document.title = prompt('Name?')\">New</button>")
pilot._do(pilot._parse('press "New"'))
pilot._do(pilot._parse('fill "Answer" = "Receipts"'))
pilot._do(pilot._parse('press "OK"'))
assert run("read")["title"] == "Receipts"

# A card is dragged to a list by its heading, and a line of a list to its place, by the browser's own dragging or the page's.
pilot, seen = told("""<style>section{display:inline-block;vertical-align:top;width:150px;height:200px}</style>""" + "".join(f"<section><h2>{n} (1)</h2><div draggable=true>{c}</div></section>" for n, c in (("Doing", "Badges"), ("Done", "Office")))
  + """<script>let d; ondragstart = e => { d = e.target; e.dataTransfer.setData('text', 'x') }; ondragover = e => e.preventDefault()
  ondrop = e => { const s = e.target.closest('section'); if (s && e.dataTransfer.getData('text') == 'x') { s.append(d); document.title = 'moved' } }</script>""")
assert "[draggable]" in seen and "drag N" in seen, seen
said, sure = pilot._do(pilot._parse('drag "Badges" to "Done"'))
assert sure and '"Badges" is now in "Done"' in said and "1. Office, 2. Badges" in said and run("read")["title"] == "moved", said
SORTS = "<ul style='width:200px'>" + "".join(f"<li style='height:%dpx'><i class=handle>::</i> {n}</li>" for n in ("One", "Two", "Three", "Four")) + """</ul><script>let d
  onmousedown = e => { d = e.target.closest('.handle')?.parentElement }; onmouseup = () => { d = null }
  onmousemove = e => { const t = document.elementFromPoint(e.clientX, e.clientY)?.closest('li'), l = [...document.querySelectorAll('li')]; if (d && t && t != d) l.indexOf(t) > l.indexOf(d) ? t.after(d) : t.before(d) }</script>"""
for height in (30, 170):  # all in view, and with a way to scroll
  pilot, seen = told(SORTS.replace("%d", str(height)))
  assert 'such as "One"' in seen, seen
  assert "1. Four, 2. One, 3. Two, 4. Three" in pilot._do(pilot._parse('drag "Four" before "One"'))[0]
  assert "1. Four, 2. Two, 3. One, 4. Three" in pilot._do(pilot._parse('drag "One" after "Two"'))[0]
  assert "already" in pilot._do(pilot._parse('drag "One" before "Three"'))[0]
  assert "1. One, 2. Four" in pilot._do(pilot._parse('drag "One" to "top"'))[0]
# A place that is not there, whose name only begins as the top of a list does.
try:
  pilot._do(pilot._parse('drag "One" to "First draft"'))
  raise AssertionError("it was put somewhere else")
except ComputerError:
  assert "One\n" in run("read")["text"].split("Four")[0]
# A line of a table is dragged as one, wherever its cells are pressed, and its order is the one that is seen; what hangs in a
# cell goes to another cell; and a tile that lies wherever it was put goes beside another.
pilot, seen = told("""<table id=t>""" + "".join(f"<tr><td class=grip>=</td><td>{c}</td><td>{n}</td></tr>" for n, c in enumerate(("Teas", "Tins", "Oils"))) + """</table><script>let d; t.onmousedown = e => { if (e.target.matches('.grip')) d = e.target.parentElement; e.preventDefault() }
onmousemove = e => { const o = document.elementFromPoint(e.clientX, e.clientY)?.closest('tr'); if (d && o && o != d) o.rowIndex > d.rowIndex ? o.after(d) : o.before(d) }; onmouseup = () => { d = null }</script>""")
said, _ = pilot._do(pilot._parse('drag "Oils" before "Teas"'))
assert said.startswith('"Oils') and "1. Oils" in said and "2. Teas" in said, said
pilot, seen = told("""<style>td{width:90px;height:60px;position:relative}.draggable{position:absolute;bottom:0}</style><table><tr><td>1<div class=draggable>Dentist</div><td>2<tr><td>3<td>4</table><script>let d; onmousedown = e => { d = e.target.closest('.draggable'); e.preventDefault() }
onmouseup = e => { const c = document.elementFromPoint(e.clientX, e.clientY)?.closest('td'); if (d && c) c.append(d); d = null }</script>""")
assert "is now in" in pilot._do(pilot._parse('drag "Dentist" to "4"'))[0] and "4\nDentist" in run("read")["text"], run("read")["text"]
pilot, seen = told("""<style>.tile{position:absolute;width:100px;height:60px;cursor:move}</style>""" + "".join(f"<div class=tile style='left:{x}px;top:{y}px'>{c}</div>" for c, x, y in (("Sales", 0, 0), ("Returns", 220, 0), ("Weather", 0, 80)))
  + """<script>let d, x, y; onmousedown = e => { d = e.target.closest('.tile'); if (d) { x = e.clientX - d.offsetLeft; y = e.clientY - d.offsetTop } e.preventDefault() }; onmousemove = e => { if (d) { d.style.left = e.clientX - x + 'px'; d.style.top = e.clientY - y + 'px' } }; onmouseup = () => { d = null }</script>""")
assert 'now below "Returns"' in pilot._do(pilot._parse('drag "Weather" below "Returns"'))[0]
# Where a thing lies in a table or on a calendar is told, and it goes to where a row and a column cross, starting there. What shows
# only while something is held is found then, and told of when it is not what was asked for. What a form is built from leaves a copy, once.
MOVES = """<script>let d, x, y; const own = q => e => { d = e.target.closest(q); x = e.clientX; y = e.clientY; e.preventDefault() }, under = (e, q) => { if (d) d.style.pointerEvents = 'none'; const u = document.elementFromPoint(e.clientX, e.clientY)?.closest(q); if (d) d.style.pointerEvents = ''; return u }
"""
pilot, seen = told("<style>td, th{width:90px;height:40px} td div{cursor:grab}</style><table><tr><th><th>To do<th>Done<tr><th>Omar<td><div>Invoices</div><td><tr><th>Lin<td><td><div>Stock</div></table>" + MOVES
  + "onmousedown = own('td div'); onmouseup = e => { const c = under(e, 'td'); if (d && c) c.append(d); d = null }</script>")
assert '"Invoices" in "Omar, To do"' in seen, seen
assert "is now in" in pilot._do(pilot._parse('drag "Invoices" to "Lin, To do"'))[0] and "Lin Invoices Stock" in " ".join(run("read")["text"].split()), run("read")["text"]
pilot, seen = told("<style>main div{position:absolute;box-sizing:border-box} .e{width:140px;height:90px;cursor:grab;background:#cde}</style><main style='position:relative;height:420px'>" + "".join(f"<div style='left:{60 + n * 100}px;top:0'>{c}</div>" for n, c in enumerate(("Mon", "Tue", "Wed", "Thu")))
  + "".join(f"<div style='left:0;top:{30 + n * 50}px'>{9 + n}:00</div>" for n in range(6)) + "<div class=e style='left:160px;top:80px'>Dentist</div><div class=e style='left:60px;top:230px'>Lunch</div></main>" + MOVES
  + "onmousedown = own('.e'); onmousemove = e => { if (d) { d.style.left = d.offsetLeft + e.clientX - x + 'px'; d.style.top = d.offsetTop + e.clientY - y + 'px'; x = e.clientX; y = e.clientY } }; onmouseup = () => { if (d) document.title = [Math.round((d.offsetLeft - 60) / 100), Math.round((d.offsetTop - 30) / 50)]; d = null }</script>")
assert '"Dentist" in "Tue, 10:00"' in seen and '"Lunch" in "Mon, 13:00"' in seen, seen
for place, lies in (("Wed, 12:00", "2,3"), ("Thu", "3,3")):
  said, _ = pilot._do(pilot._parse(f'drag "Dentist" to "{place}"'))
  assert "is now in" in said and run("read")["title"] == lies, (said, run("read")["title"])
pilot, seen = told("<style>.c{cursor:grab;width:200px}</style><div class=c>Old note</div><div class=c>Milk</div><div id=b style='display:none'><p>Keep</p><p>Attic</p></div>" + MOVES
  + "onmousedown = own('.c'); onmousemove = () => { if (d) b.style.display = 'block' }; onmouseup = e => { const c = under(e, '#b p'); if (d && c) { document.title = d.textContent + ' ' + c.textContent; d.remove() } d = null; b.style.display = 'none' }</script>")
try:
  pilot._do(pilot._parse('drag "Old note" to "Cellar"'))
  raise AssertionError("there is no such place")
except ComputerError as error:
  assert "it also shows" in str(error) and "Attic" in str(error) and "Old note" in run("read")["text"], error
pilot._do(pilot._parse('drag "Old note" to "Attic"'))
assert run("read")["title"] == "Old note Attic"
pilot, seen = told("<aside><p class=t draggable=true>Date</p><p class=t draggable=true>Text</p></aside><div id=f><section>Name</section><section>Phone</section></div>" + MOVES
  + "ondragstart = e => { d = e.target; e.dataTransfer.setData('text', 'x') }; ondragover = e => e.preventDefault(); ondrop = e => { const s = e.target.closest('section'), n = document.createElement('section'); n.textContent = 'New ' + d.textContent; if (s) e.offsetY > s.offsetHeight / 2 ? s.after(n) : s.before(n) }</script>")
pilot._do(pilot._parse('drag "Date" before "Phone"'))
assert "Name New Date Phone" in " ".join(run("read")["text"].split()), run("read")["text"]
# A picture is dragged by its name, into the one gap of a line; and a line that does nothing on another goes under it, further in.
pilot, seen = told("<style>span{display:inline-block;width:60px;height:30px}img{cursor:grab}</style><p><img alt=Owl width=30 height=30 src='data:image/svg+xml,<svg xmlns=\"http://www.w3.org/2000/svg\"/>'></p><p>It hoots: <span></span> at night</p>" + MOVES
  + "onmousedown = own('img'); onmouseup = e => { const c = under(e, 'span'); if (d && c) { c.append(d); document.title = 'filled' } d = null }</script>")
assert '"Owl" [draggable]' in seen, seen
pilot._do(pilot._parse('drag "Owl" to "It hoots: at night"'))
assert run("read")["title"] == "filled"
pilot, seen = told("<style>.r{cursor:grab;width:200px;padding:6px}</style><div class=r>Shed</div><div class=r>Paint</div><div class=r>Attic</div>" + MOVES
  + "onmousedown = own('.r'); onmouseup = e => { if (d && e.clientX - x > 20) d.style.marginLeft = '36px'; d = null }</script>")
assert "is now in" in pilot._do(pilot._parse('drag "Paint" into "Shed"'))[0]
# What a component of the page draws by itself is told and dragged too, a press on what only drags says so, and the question a
# page asks about a drop is not taken for something in its way.
pilot, seen = told("<task-list></task-list><dialog id=q>Tell the guests?<button>Yes</button></dialog><script>customElements.define('task-list', class extends HTMLElement { connectedCallback() { const r = this.attachShadow({mode: 'open'}); let d; "
  + "r.innerHTML = '<h3>Now</h3><div style=\"height:60px\"><p>Dark mode</p><p>Search</p></div><h3>Later</h3><div style=\"height:60px\"><p>Export</p></div>'; r.addEventListener('mousedown', e => { d = e.target.closest('p'); e.preventDefault() }); r.addEventListener('mouseup', e => { const c = r.elementFromPoint(e.clientX, e.clientY).closest('div'); if (d && c && c != d.parentNode) q.showModal(); d = null }) } })</script>")
assert "Dark mode" in seen and "drag" in seen, seen
assert "Tell the guests?" in pilot._do(pilot._parse('drag "Dark mode" to "Later"'))[0]
pilot, seen = told("<p draggable=true>Old note</p>")
assert "to be dragged" in pilot._do(pilot._parse('press "Old note"'))[0]
# Two that change places do not change back when the same is asked again, and of a line dropped on another it is said on which side it is.
pilot, seen = told("<div><p>Mail</p></div><div><p>Music</p></div>" + MOVES + "onmousedown = own('p'); onmouseup = e => { const c = under(e, 'p'); if (d && c && c != d) { const a = d.parentNode; c.parentNode.append(d); a.append(c) } d = null }</script>")
said, _ = pilot._do(pilot._parse('drag "Mail" to "Music"'))
assert "is now" in said and run("read")["text"].split() == ["Music", "Mail"], (said, run("read")["text"])
try:
  pilot._do(pilot._parse('drag "Mail" to "Music"'))
  raise AssertionError("they would change back")
except ComputerError as error:
  assert "not done again" in str(error) and run("read")["text"].split() == ["Music", "Mail"], error
pilot, seen = told(SORTS.replace("%d", "30"))
assert '"Four" is now right before "Two"' in pilot._do(pilot._parse('drag "Four" to "Two"'))[0]
assert "1. Four, 2. One" in pilot._do(pilot._parse('drag "Four" to "before" "One"'))[0]
# Where nothing shows that a list can be dragged, it is told of by what the list listens for, and its place can be a number.
pilot, seen = told(SORTS.replace("%d", "30").replace("<i class=handle>::</i> ", "").replace(".closest('.handle')?.parentElement", ".closest('li')").replace("onmousedown = e =>", "document.querySelector('ul').onmousedown = e =>"))
assert 'such as "One"' in seen, seen
assert "1. One, 2. Four, 3. Two" in pilot._do(pilot._parse('drag "Four" to "2"'))[0]
run("drag", "Four", "--to", "1")  # nor is it taken for a control's number where the page has none
assert run("read")["text"].split()[:2] == ["Four", "One"], run("read")["text"]
# Whichever way it is dragged, --confirm asks the person first.
with answer(yes=False) as approve:
  try:
    run("drag", "Four", "--after", "One", "--confirm")
    raise AssertionError("a drag that was not confirmed must not happen")
  except ComputerError as error:
    assert approve.called and run("read")["text"].split()[0] == "Four", error
# How to pay is chosen freely, and OK says yes to what is asked beside it, not to a newsletter at the foot of the page. A
# button that comes back with a new number each time and does nothing is not pressed for ever, and one that counts is.
html("<label><input type=checkbox role=switch>Pay yearly</label>")
run("press", "Pay yearly")
html("""<div><p>New name</p><button onclick="document.title='renamed'">OK</button></div><footer><form><input type=email aria-label=Email><button>Subscribe</button></form></footer>""")
run("press", "OK")
assert run("read")["title"] == "renamed"
html("<button>Pay yearly</button>")
try:
  run("press", "Pay yearly")
  raise AssertionError("a button that pays must ask")
except ComputerError as error:
  assert "confirmation" in str(error), error
pilot, seen = told("""<div id=b></div><input id=q value=0 aria-label=Count><script>const draw = () => { b.innerHTML = '<button>Size 9</button>'; b.firstChild.onclick = draw }; draw(); q.insertAdjacentHTML('afterend', '<button onclick="q.value++">More</button>')</script>""")
for _ in range(6):
  pilot._do(pilot._parse('press "More"'))
try:
  for _ in range(6):
    pilot._do(pilot._parse('press "Size 9"'))
  raise AssertionError("it must not go on for ever")
except ComputerError as error:
  assert "several times" in str(error) or "already done" in str(error), error
# Terms that must be read to their end first are, and what is looked for again is looked for further on.
pilot, seen = told("""<form><div id=t style='height:60px;overflow:auto'><p style='height:400px'>Terms</p></div><label><input type=checkbox id=c disabled>I agree</label></form><script>t.onscroll = () => { c.disabled = false }</script>""")
assert "is on" in pilot._do(pilot._parse('check "I agree" on'))[0]
# An address that became a tag beside its field was taken, while dates that a picker threw away were not, both of them. A
# text keeps its lines, and words that are no control are told with the cells beside them.
pilot, seen = told("""<span id=tags></span><input id=to aria-label=To><button>Next</button><script>to.onblur = () => { tags.textContent += to.value; to.value = '' }</script>""")
pilot._do(pilot._parse('fill "To" = "bo@example.com"'))
assert "empty again" not in pilot._do(pilot._parse('press "Next"'))[0]
pilot, seen = told("""<input id=a aria-label=From><input id=b aria-label=Until><button onclick="a.value = b.value = ''">Ask</button>""")
for line in ('fill "From" = "1 May"', 'fill "Until" = "2 May"'):
  pilot._do(pilot._parse(line))
assert '"From"' in (lost := pilot._do(pilot._parse('press "Ask"'))[0]) and '"Until" are empty again' in lost, lost
html("<div contenteditable aria-label=File style='white-space:pre'><div>port: 80</div><div>  host: a</div></div><div><p>11.02.2025</p><p>Nordlys</p><p>-160.20</p></div>")
assert next(c for c in run("controls")["controls"] if c["name"] == "File")["value"] == "port: 80\n  host: a"
pilot, seen = told("<div><p>11.02.2025</p><p>Nordlys</p><p>-160.20</p></div><button>Next</button>")
assert "11.02.2025 / Nordlys / -160.20" in pilot._do(pilot._parse('find "Nordlys"'))[0]
# What a page only does once a field is left, or only keeps after Enter, is waited for or told, and so is what the browser
# itself suggests. A form that was sent is not said to have lost what was in it.
pilot, seen = told("""<div id=r><input id=u aria-label=User><p id=m></p><button id=g disabled onclick="r.innerHTML = 'Welcome'">Go</button></div><script>u.onblur = () => setTimeout(() => { m.textContent = u.value == 'ida' ? 'Name taken' : ''; g.disabled = u.value == 'ida' }, 500)</script>""")
pilot._do(pilot._parse('fill "User" = "ida"'))
try:
  pilot._do(pilot._parse('press "Go"'))
  raise AssertionError("a taken name must not go through")
except ComputerError as error:
  assert "is disabled" in str(error) and "Name taken" in str(error), error
pilot._do(pilot._parse('fill "User" = "ida7"'))
said = pilot._do(pilot._parse('press "Go"'))[0]
assert "Welcome" in said and "is gone" not in said, said
pilot, seen = told("""<dl><dt>Estimate<dd><span tabindex=-1 onclick="edit(this)">None</span><dt>Due<dd><span tabindex=-1 onclick="edit(this)">None</span></dl>
<script>const edit = s => { const i = document.createElement('input'); i.ariaLabel = 'New'; s.hidden = true; s.after(i); i.focus(); i.onblur = () => { i.onblur = null; i.remove(); s.hidden = false } }</script>""")
said = pilot._do(pilot._parse('press "None" in "Due"'))[0]
pilot._do(pilot._parse('fill "New" = "5"'))
assert "write enter in place of fill" in (said := pilot._do(pilot._parse("key Tab"))[0]), said
# Approving a key does not send those before it again, which would delete the next one, and says what it is for.
pilot, seen = told("<ul onkeydown=\"event.key == 'Delete' && document.activeElement.remove()\">" + "".join(f"<li tabindex=0 role=option aria-label={f}>{f}</li>" for f in ("Taxes", "Photos", "Notes")) + "</ul>")
with answer() as approve:
  pilot._do(pilot._parse("key Tab Delete Tab"))
assert approve.call_count == 1 and "Taxes" in approve.call_args.args[0], approve.call_args_list
assert "Taxes" not in (left := run("read")["text"]) and "Photos" in left and "Notes" in left, left
pilot, seen = told("<input list=l aria-label=Town><datalist id=l><option value='Saint-Denis (93200)'><option value='Saint-Malo (35400)'></datalist>")
said = pilot._do(pilot._parse('fill "Town" = "saint-denis"'))[0]
assert "93200" in said and "35400" not in said, said
# Reading on in a page that loads more at its end gives what came, once.
pilot, seen = told("""<div id=f><p>Row 1</p><p style='height:3000px'></p></div><script>let n = 1; onscroll = () => { if (n < 3 && scrollY + innerHeight > document.documentElement.scrollHeight - 5) f.insertAdjacentHTML('beforeend', `<p style='height:900px'>Row ${++n}</p>`) }</script>""")
pilot._do(pilot._parse("read"))
assert "Row 2" in (said := pilot._do(pilot._parse("read"))[0]) and "Row 1" not in said, said
# A list that draws only what is in view is read on in one go, and a field that has but an example is told with its label.
pilot, seen = told("""<div id=v style='height:200px;overflow:auto'><div id=s style='position:relative;height:3000px'></div></div><script>const draw = () => { const a = Math.floor(v.scrollTop / 30); s.innerHTML = Array.from({length: 7}, (_, i) => a + i < 100 ? `<a href="/${a + i}" style="position:absolute;top:${(a + i) * 30}px">Job ${a + i}</a>` : '').join('') }; v.onscroll = draw; draw()</script>""")
pilot._do(pilot._parse("read"))
said = pilot._do(pilot._parse("read"))[0]
assert all(said.split().count(str(n)) == 1 for n in range(8, 100)), said
html("<p>Write to us whenever you like.</p><input placeholder=Search><dl><dt>Name<dd>First <input placeholder=John> last: <input placeholder=Smith><dt>Town<dd><select name=t><option>Odense</select></dl>")
assert [c["name"] for c in run("controls", "--all")["controls"]] == ["Search", "First", "last", "Town"]
# Nothing is claimed of a page that does not drag, what is thrown away is asked about, and a check for a person stays theirs.
html("<ul><li>Milk</li><li>Bread</li></ul><p>Trash</p><p id=ad></p><script>setInterval(() => { ad.textContent = 'Ad ' + performance.now() }, 100)</script><button>Slide to complete the puzzle</button><button>Slide to pay</button><p>Slot</p>")
for args, says in ((("Milk", "--after", "Bread"), "did not move"), (("Milk", "--to", "Trash"), "confirmation"), (("Slide to pay", "--to", "Slot"), "confirmation"), (("Slide to complete the puzzle", "--to", "Slot"), "only the person"), (("Eggs", "--to", "Trash"), "Nothing on the page")):
  try:
    run("drag", *args)
    raise AssertionError(f"{args} must not pass")
  except ComputerError as error:
    assert says in str(error), error

# A number set out by its field is what was typed, and another number is not.
for typed, reads, same in (("1500", "1,500.00", True), ("DK5000400440116243", "DK50 0040 0440 1162 43", True), ("1500", "150", False), ("-5", "5", False), ("1.5", "15", False), ("1.000", "1", False)):
  assert (browser._bare(typed) == browser._bare(reads)) == same, (typed, reads)

# A hidden page draws while a command waits on it, or what slides in never gets there.
html("""<button onclick="const start = performance.now(); const f = () => { at = Math.max(0, 3000 - 6 * (performance.now() - start)); d.style.left = at + 'px'; if (at > 0) requestAnimationFrame(f) }; requestAnimationFrame(f)">Cart</button>
<script>let at = 3000</script><div id=d style="position:fixed;top:60px;left:3000px"><button onclick="if (at === 0) document.title='Paid'">Checkout</button></div>""")
run("press", "Cart")
run("press", "Checkout")
assert run("read")["title"] == "Paid"

# A link of a closed menu goes where it says. One to another site does not, since it cannot be seen to.
run("open", f"http://{at}/shop")
for address, goes in ((f"http://{at}/shop?menu", True), ("http://elsewhere.example/", False)):
  tab = browser.Tab(browser.Connection(start=False))
  tab.js(f"document.body.insertAdjacentHTML('beforeend', '<a style=\"position:fixed;left:-900px\" href=\"{address}\">Closed {goes}</a>')")
  try:
    run("press", f"Closed {goes}")
    assert goes and run("read")["url"].endswith("?menu")
  except ComputerError as error:
    assert not goes and "not shown" in str(error), error

tab = browser.Tab(browser.Connection(start=False))
tab.js(f"document.body.insertAdjacentHTML('beforeend', '<a target=_blank style=\"position:fixed;left:-900px\" href=\"http://{at}/shop?apart\">Closed apart</a>')")
apart = run("press", "Closed apart")
assert apart["opened"][0]["url"].endswith("?apart") and apart["opened"][0].get("from_page") and not run("read")["url"].endswith("?apart"), apart
run("tab", str(apart["opened"][0]["n"]))
new_tab = browser.Tab(browser.Connection(start=False))
assert new_tab.js("window.opener") is None, "a link was opened with a hold on the page it came from"
new_tab.conn.sock.close()
run("close")
# A site that says it does not allow agents is left to the person, whatever the model would press.
html("<p>Continued access by an unauthorized AI agent violates our Conditions of Use.</p><p>" + "Read on. " * 300 + "</p><button onclick=\"document.title='On'\">Continue</button>")
pilot = webpilot.WebPilot(None, "Buy batteries")
pilot.begin()
try:
  step('press "Continue"')
  raise AssertionError("went on where agents are not allowed")
except ComputerError as error:
  assert "does not allow AI agents" in str(error) and run("read")["title"] != "On"
html("<p>We help you write AI agents.</p><p>" + "Read on. " * 300 + "AI agents are not allowed in the pool.</p><button>Continue</button>")
pilot.begin()
step('press "Continue"')

shot = run("screenshot")
assert shot["width"] > 0 and os.path.exists(shot["path"])
# A page can neither use the person's clipboard nor ask for a file but through a file field.
probe = pathlib.Path(os.environ["XDG_STATE_HOME"]) / "probe.html"
probe.write_text("<title>probe</title><script>navigator.permissions.query({name: 'clipboard-write'}).then(p => "
                 "document.title = [typeof showOpenFilePicker, typeof showSaveFilePicker, p.state].join(' '))</script>")
run("open", probe.as_uri())
until(lambda: run("read")["title"] != "probe")
assert run("read")["title"] == "undefined undefined denied", run("read")["title"]
run("quit")
PY

pass "omarchy agent browser lists, presses, fills and refuses in a headless Chromium"
