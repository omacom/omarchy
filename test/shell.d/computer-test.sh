#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export OMARCHY_PATH="$ROOT"
export PATH="$ROOT/bin:$PATH"
# The agent's desktop is a Hyprland of its own: these tests drive fakes, never a real one.
export OMARCHY_AGENT_DESKTOP=0

TMP_ROOT=$(mktemp -d)
trap 'rm -rf -- "$TMP_ROOT"' EXIT

# Bad arguments are refused with status 2 before anything touches the desktop.
status=0
omarchy-agent-computer click left 10 >/dev/null 2>"$TMP_ROOT/err" || status=$?
(( status == 2 )) || fail "click with a non-number should exit 2, got $status"
status=0
omarchy-agent-computer key "ctrl+" >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "an incomplete combo should exit 2, got $status"
status=0
omarchy-agent-computer scroll 100000 >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "a scroll past 100 notches should exit 2, got $status"
status=0
omarchy-agent-computer controls --limit -5 >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "a negative limit should exit 2, got $status"
status=0
omarchy-agent-computer controls --no-changes >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "--no-changes on a verb that takes none should exit 2, got $status"

# One process answers every request with a line of its own, a bad one included, and ends with its input.
printf '%s\n' 'nonsense' '{"id":1,"verb":"watch"}' '{"id":2,"verb":"click","args":["left","10"]}' '{"id":3,"verb":"type","args":["-"]}' \
  '{"id":4,"verb":"windows","args":["--fore"]}' |
  omarchy-agent-computer serve --foreground >"$TMP_ROOT/served"
jq -se 'length == 6 and .[0].ready and all(.[1:][]; .ok == false and .code == 2) and ([.[2:][].id] == [1, 2, 3, 4])' "$TMP_ROOT/served" >/dev/null ||
  fail "serve should answer each request in order: $(<"$TMP_ROOT/served")"

XDG_RUNTIME_DIR="$TMP_ROOT" PYTHONPATH="$ROOT/default/computer" python3 - <<'PY'
import os, socket, struct, threading
from omarchy_computer import hypr, keyboard, capture, pointer
from omarchy_computer.commitment import Confirmation, consequence
from omarchy_computer.errors import ComputerError, NotFound, Usage
from io import StringIO
from unittest.mock import patch
from omarchy_computer import cli as computer_cli

with patch("sys.stdin", StringIO("pipe text\r\n")):
  assert computer_cli._stdin_or("-") == "pipe text"
for commands in ('[["type","ok"],["press","Save","--enter"]]',
                 '[["type","ok"],["key","--hel"]]', '[["type","ok"],["key","ctrl+v"]]'):
  try:
    computer_cli._sequence(commands)
    raise AssertionError("the full sequence must be validated before acting")
  except ComputerError as error:
    assert str(error).startswith("Step 2:"), error

for label in ("Delete", "Delete this item permanently", "Send this message", "Purge archive", "Place order"):
  try:
    Confirmation().check(label)
    raise AssertionError(f"{label!r} needs a fresh desktop confirmation")
  except ComputerError as error:
    assert error.details.get("confirmation_required"), error.details
for label in ("Confirm & Pay", "Subscribe for $9/month", "Send invoice", "Send message history", "Cancel and delete", "Nicht gespeicherte \u00c4nderungen verwerfen"):
  assert consequence(label), label
for label in ("Purchase history", "Send a receipt", "Search", "Learn how to permanently delete your account"):
  assert consequence(label) is None, label

# The same labels in other languages, behind mnemonic marks or invisible characters, and after a yes.
for label in ("_Delete", "D\u200belete", "Yes, delete", "Discard changes", "Don\u2019t save", "Konto l\u00f6schen", "Supprimer le compte",
              "\u0423\u0434\u0430\u043b\u0438\u0442\u044c", "\u30a2\u30ab\u30a6\u30f3\u30c8\u3092\u524a\u9664", "Jetzt kaufen", "Slet fil", "Nachricht senden",
              "Nu verwijderen", "\u5220\u9664\u5df2\u9009", "\u6e05\u7a7a\u5df2\u5220\u9664\u90ae\u4ef6", "\u9001\u4fe1\u6e08\u307f\u3092\u524a\u9664", "Send (Ctrl+Enter)", "\u5c65\u6b74\u3092\u524a\u9664", "Nicht speichern"):
  assert consequence(label), label
for label in ("Save", "Cancel", "Delete key", "Post office", "Abbrechen", "\u8cfc\u5165\u5c65\u6b74", "Payment settings", "Silver",
              "Nicht senden", "Ne pas envoyer", "Nu trimite", "\u524a\u9664\u6e08\u307f", "\u5df2\u5220\u9664"):
  assert consequence(label) is None, label
from omarchy_computer.commitment import SPENDS
for label in ("Nu kopen", "Nu bestellen", "K\u00f8b nu", "Bestelling plaatsen"):
  assert consequence(label) == SPENDS, label
# A label that only says yes is judged by what its dialog asks, and a no never is.
for label, question, risky in (("OK", "Delete this file? This cannot be undone.", True), ("OK", "Settings saved", False),
                               ("Continue", "Your card will be charged $5", True), ("OK", "Payment received", False),
                               ("OK", "Send message?", True), ("Ja", "M\u00f6chten Sie die Datei l\u00f6schen?", True), ("Ja", "Soll das Konto gelöscht werden?", True),
                               ("Oui", "Votre compte sera supprimé", True), ("No", "Delete it?", False), ("OK", None, False)):
  assert bool(consequence(label, question)) is risky, (label, question)

# Whom a message goes to does not make it information, and Replace answers a question asked outside a dialog's role.
from omarchy_computer.commitment import answers
assert consequence("Send message to Help Desk") and consequence("Send options") is None
assert answers("Replace", False, "File already exists. Replace it?") and not answers("Remove", False, "Shopping list. Milk")

# Key combos: modifiers by their XKB names; a letter under a modifier stays lowercase.
assert keyboard.parse_combo("ctrl+shift+T") == (["Control", "Shift"], "t")
assert keyboard.parse_combo("super+space") == (["Mod4"], "space")
assert keyboard.parse_combo("enter") == ([], "Return")
assert keyboard.parse_combo("f5") == ([], "F5")
for bad in ("", "ctrl+", "hyper+a"):
  try:
    keyboard.parse_combo(bad)
    raise AssertionError(f"{bad!r} should be refused")
  except Usage:
    pass

# The virtual keyboard types through the person's layout: on US English, A is Shift plus the a key,
# Return has a key, and a character the layout lacks gets a keymap of its own that libxkbcommon accepts.
xkb = keyboard.Xkb()
us = xkb.compile_names({"layout": "us"})
by_sym, by_char = xkb.table(us)
shift = xkb.mod_mask(us, "Shift")
assert by_char["a"] == (30, 0, 0) and by_char["A"] == (30, shift, 0), (by_char["a"], by_char["A"])
assert by_sym[0xFF0D][0] == 28, "Return is KEY_ENTER"
assert "é" not in by_char

# Combos the desktop keeps for itself are refused before anything is sent; non-consuming binds are not.
keyboard.hyprland_layout = lambda: {"layout": "us"}
hypr.query = lambda what: [
  {"modmask": 64, "key": "W", "keycode": 0, "description": "Close window"},
  {"modmask": 64, "key": "", "keycode": 10, "description": "Switch to workspace 1"},
  {"modmask": 4, "key": "SPACE", "keycode": 0, "non_consuming": True},
]
for taken in ("super+w", "super+W", "super+1"):
  try:
    keyboard.resolve_keys([taken])
    raise AssertionError(f"{taken} should be refused as a desktop shortcut")
  except Usage:
    pass
assert keyboard.resolve_keys(["ctrl+w", "ctrl+space"]) == [(17, 4, 0), (57, 4, 0)]

# A bind on a shifted symbol needs its Shift too: SUPER, plus is super+shift+= on us.
hypr.query = lambda what: [{"modmask": 64, "key": "plus", "keycode": 0, "description": "Grow"}]
try:
  keyboard.resolve_keys(["super+plus"])
  raise AssertionError("super+plus should be refused as a desktop shortcut")
except Usage:
  pass
assert keyboard.resolve_keys(["super+shift+w"]) == [(17, 65, 0)]

# Characters come from the main keys before the keypad: + and * are shift+= and shift+8 on us.
assert by_char["+"] == (13, shift, 0) and by_char["*"] == (9, shift, 0) and by_char["/"] == (53, 0, 0), (by_char["+"], by_char["*"])
try:
  keyboard.send([], "a\x0bb")
  raise AssertionError("a control character should be refused")
except Usage:
  pass

# An app's accessibility frame stands for a window only when nothing else could.
from omarchy_computer import a11y
class Node:
  def __init__(self, name, *states):
    self.name, self.states = name, set(states)
  def get_name(self): return self.name
  def get_description(self): return ""
  def get_state_set(self):
    node = self
    return type("States", (), {"contains": lambda _, s: s in node.states})()
class App:
  def __init__(self, *frames): self.frames = frames
  def get_child_count(self): return len(self.frames)
  def get_child_at_index(self, i): return self.frames[i]
St = a11y.atspi().StateType
shown = lambda name, *more: Node(name, St.SHOWING, *more)
window = {"title": "Two", "focused": False, "class": "app"}
assert a11y._frame_for(App(shown("Main")), window, 1)[0] == 0
assert a11y._frame_for(App(shown("One"), shown("Two")), window, 2)[0] == 1
assert a11y._frame_for(App(shown("One", St.ACTIVE), shown("Renamed")), {**window, "focused": True}, 2)[0] == 0
for app, siblings in ((App(shown("Main")), 2), (App(shown("One"), shown("Other")), 2)):
  try:
    a11y._frame_for(app, window, siblings)
    raise AssertionError("a frame that could be another window's should be refused")
  except NotFound:
    pass

for secret in ("Password", "Passkey", "One-time code", "PIN", "Card number", "Verification code"):
  assert a11y._secret(Node(secret), "entry"), secret
for plain in ("Search", "Spinning", "Passenger name", "Pinned notes"):
  assert not a11y._secret(Node(plain), "entry"), plain
assert a11y._secret(Node("Anything"), "password text")

# Fake accessibility trees for the checks that keep a press from landing on the wrong thing.
class Tree:
  def __init__(self, role, name="", *children, text=None, states=()):
    self.role, self.name, self.children, self.text, self.states = role, name, list(children), text, states
    self.parent = None
    for child in children: child.parent = self
  def get_parent(self): return self.parent
  def get_role_name(self): return self.role
  def get_name(self): return self.name
  def get_description(self): return ""
  def get_child_count(self): return len(self.children)
  def get_child_at_index(self, i): return self.children[i]
  def get_interfaces(self): return ["Text", "EditableText"] if self.text is not None else []
  def get_state_set(self):
    return type("States", (), {"contains": lambda _, s: s in (St.SHOWING, St.ENABLED, St.SENSITIVE, *self.states)})()

from omarchy_computer.watch import Watch

main_frame, hidden_dialog = shown("Main"), Tree("dialog", "Hidden")
application = App(main_frame, hidden_dialog)
for frame in (main_frame, hidden_dialog):
  frame.get_application = frame.get_parent = lambda: application
  frame.get_role_name = lambda: "frame"
watcher = Watch(None, None, None)
watcher.by_pid = {1: [{"address": "0x1", "title": "Main", "focused": True}]}
watcher.windows = {"0x1": {}}
assert watcher._address(1, main_frame) == "0x1"
assert watcher._address(1, hidden_dialog) is None

real_target, real_find = a11y.Target, hypr.find

def fake_target(frame, title="Fake"):
  t = object.__new__(real_target)
  t.window = {"address": "0xf", "class": "fake", "title": title, "visible": False, "pid": 1}
  t.frame, t.frame_index, t.origin, t.complete, t.factor, t.sheets = frame, 0, (0, 0), True, 1.0, {}
  return t

hypr.find = lambda query, *rest: {"address": "0xf"}

# Chromium's cached snapshot misses a dialog opened since, so its tree is read without the cache; others keep it.
class CacheApp(App):
  def __init__(self, toolkit): super().__init__(shown("Main")); self.toolkit, self.masked = toolkit, False
  def get_toolkit_name(self): return self.toolkit
  def set_cache_mask(self, mask): self.masked = True
real_app_for, real_enabled, real_clients = a11y._app_for, a11y.ensure_enabled, hypr.clients
a11y.ensure_enabled, hypr.clients = lambda: False, lambda: []
for toolkit, masked in (("Chromium", False), ("Qt", True), ("gtk", True)):
  cached = CacheApp(toolkit)
  a11y._app_for = lambda pid, wait: cached
  real_target({"pid": 1, "class": "app", "title": "Main", "focused": False, "width": 0, "scale": 1, "address": "0xf"})
  assert cached.masked is masked, toolkit
a11y._app_for, a11y.ensure_enabled, hypr.clients = real_app_for, real_enabled, real_clients

# Firefox/Zen may mark page content VISIBLE but not SHOWING, unlike the enclosing web document.
class NotShowing(Tree):
  def get_state_set(self):
    return Node(self.name, St.ENABLED, St.SENSITIVE, *self.states).get_state_set()

active_link = NotShowing("link", "Active page link", states=(St.VISIBLE,))
active_link.get_interfaces = lambda: ["Action"]
active_page = Tree("document web", "",
  NotShowing("section", "",
    NotShowing("heading", "Active page heading", states=(St.VISIBLE,)),
    active_link,
    NotShowing("link", "Hidden page link"),
    NotShowing("link", "Defunct page link", states=(St.VISIBLE, St.DEFUNCT)),
    states=(St.VISIBLE,)))
active_pane = Tree("scroll pane", "", Tree("internal frame", "", active_page))
browser_frame = Tree("frame", "Browser", active_pane,
  NotShowing("scroll pane", "", Tree("internal frame", "", Tree("document web", "",
    Tree("heading", "Background page heading"), Tree("link", "Background page link"))), states=(St.VISIBLE,)),
  NotShowing("push button", "Hidden browser control", states=(St.VISIBLE,)))
browser_target = fake_target(browser_frame)
with patch.object(a11y, "Target", return_value=browser_target), \
     patch.dict(os.environ, XDG_RUNTIME_DIR=os.path.join(os.environ["XDG_RUNTIME_DIR"], "browser")), \
     patch.object(hypr, "windows", return_value=[browser_target.window]), patch.object(hypr, "may_act"), \
     patch.multiple(a11y.atspi().Action, get_n_actions=lambda node: 1, get_action_name=lambda node, i: "click"), \
     patch.object(a11y.atspi().Action, "do_action", return_value=True) as click:
  page = a11y.read("fake")["text"]
  assert page == "Active page heading", page
  listed = a11y.controls("fake")["controls"]
  assert [e["name"] for e in listed] == ["Active page link"], listed
  number = str(listed[0]["n"])
  assert a11y.press(number)["via"] == "action:click"
  click.assert_called_once_with(active_link, 0)
  with patch.object(active_pane, "get_state_set", return_value=Node("", St.VISIBLE).get_state_set()):
    try:
      a11y.press(number)
      raise AssertionError("a numbered link in a now-hidden tab should be refused")
    except NotFound as error:
      assert "changed since" in str(error), error
  click.assert_called_once_with(active_link, 0)

# A name is pressed only when the whole window was searched, so an unseen twin cannot exist.
frame = Tree("frame", "Fake", Tree("push button", "Delete"), Tree("push button", "Keep"))
a11y.Target = lambda w: fake_target(frame)
assert a11y._from_name("Delete", "fake", None)[1] is frame.children[0]
a11y.MAX_NODES = 2
try:
  a11y._from_name("Delete", "fake", None)
  raise AssertionError("a name found by an incomplete search should be refused")
except NotFound as e:
  assert "too large" in str(e)
a11y.MAX_NODES = 6000
# A name is pressed by the words it begins with, never by part of a word: "new" is not "Newsletter".
news = Tree("frame", "Fake", Tree("push button", "Hacker News"), Tree("push button", "Newsletter"), Tree("push button", "Save as…"))
a11y.Target = lambda w: fake_target(news)
assert a11y._from_name("Save", "fake", None)[1] is news.children[2]
try:
  a11y._from_name("new", "fake", None)
  raise AssertionError("part of a word should not press a control")
except NotFound as e:
  assert "ambiguous" in str(e) and len(e.details["candidates"]) == 2, (str(e), e.details)

# A repeated name should ask for the listing that can supply a usable number.
twins = Tree("frame", "Fake", Tree("push button", "Approve"), Tree("push button", "Approve"))
a11y.Target = lambda w: fake_target(twins)
workspace_mode, hypr.FOREGROUND = hypr.FOREGROUND, True
try:
  a11y._from_name("Approve", "fake", "push button")
  raise AssertionError("two controls with the same exact name should be refused")
except NotFound as e:
  assert "controls --window 0xf --foreground --find=Approve '--role=push button'" in str(e)
  assert len(e.details["candidates"]) == 2
finally:
  hypr.FOREGROUND = workspace_mode

# A number with --window follows the listing only if it was of that window and has that number:
# otherwise it is a control so named, as on a keypad.
import json as _json
keypad = Tree("frame", "Fake", Tree("push button", "0"), Tree("push button", "1"))
a11y.Target = lambda w: fake_target(keypad)
refs = capture.controls_file()
refs.parent.mkdir(parents=True, exist_ok=True)
refs.write_text(_json.dumps({"address": "0xother", "pid": 9, "frame": 0,
                             "elements": [{"n": 1, "path": [0], "role": "push button", "name": "Elsewhere"}]}))
assert a11y._from_digits("1", "fake")[1] is keypad.children[1]
own = capture.controls_file("0xf")  # a number with --window reads that window's own listing
own.write_text(_json.dumps({"address": "0xf", "pid": 1, "frame": 0, "elements": []}))
assert a11y._from_digits("0", "fake")[1] is keypad.children[0]
own.write_text(_json.dumps({"address": "0xf", "pid": 1, "frame": 0,
                            "elements": [{"n": 1, "path": [1], "trail": [], "role": "push button", "name": "1"}]}))
real_windows, hypr.windows = hypr.windows, lambda: [{"address": "0xf", "pid": 1}]
assert a11y._from_digits("1", "fake")[1] is keypad.children[1]
# Listed control 1 is the "0" key while another key is named "1": that is ambiguous, not a guess.
own.write_text(_json.dumps({"address": "0xf", "pid": 1, "frame": 0,
                            "elements": [{"n": 1, "path": [0], "trail": [], "role": "push button", "name": "0"}]}))
try:
  a11y._from_digits("1", "fake")
  raise AssertionError("a number that is one control listed and another named should be refused")
except NotFound as e:
  assert "both" in str(e)
  assert "controls --window 0xf --foreground" in str(e)
  assert "press --window 0xf --foreground 1 --role 'push button'" in str(e)
  assert "press --foreground NUMBER" in str(e)
own.write_text(_json.dumps({"address": "0xf", "pid": 1, "frame": 0,
                            "elements": [{"n": 1, "path": [1], "trail": [], "role": "push button", "name": "1"}]}))
a11y.MAX_NODES = 1
try:
  a11y._from_digits("1", "fake")
  raise AssertionError("a number whose name search was cut short should be refused")
except NotFound as e:
  assert "too large" in str(e)
a11y.MAX_NODES = 6000
hypr.windows = real_windows
# A window whose frame moved keeps its retired numbers retired.
own.write_text(_json.dumps({"address": "0xf", "pid": 1, "frame": 1, "top": 9,
                            "elements": [{"n": 4, "path": [0], "trail": [], "role": "push button", "name": "0"}]}))
assert a11y._saved(fake_target(keypad)) == {"top": 9}
refs.unlink()
own.unlink()

# A web table cell is not a control unless it can be selected or focused; a cell repeating the name of
# the button inside it folds into that button, in a listing and in a press by name.
cells = Tree("frame", "Fake", Tree("table", "", Tree("table row", "", Tree("table cell", "Delete 1", Tree("push button", "Delete 1")))))
a11y.Target = lambda w: fake_target(cells)
listed = [e for _, _, e in a11y._list(fake_target(cells), 10)]
assert [(e["role"], e["name"]) for e in listed] == [("push button", "Delete 1")], listed
assert a11y._from_name("Delete 1", "fake", None)[1] is cells.children[0].children[0].children[0].children[0]
items = Tree("frame", "Fake", Tree("list", "", Tree("list item", "Delete 1", Tree("push button", "Delete 1")), Tree("list item", "Keep")))
a11y.Target = lambda w: fake_target(items)
listed = [e for _, _, e in a11y._list(fake_target(items), 10)]
assert [(e["role"], e["name"]) for e in listed] == [("push button", "Delete 1"), ("list item", "Keep")], listed
# Asking for a role keeps a container of that role, since the control inside it is not listed.
listed = [e for _, _, e in a11y._list(fake_target(items), 10, role="list item")]
assert [(e["role"], e["name"]) for e in listed] == [("list item", "Delete 1"), ("list item", "Keep")], listed
assert a11y._from_name("Delete 1", "fake", None)[1] is items.children[0].children[0].children[0]
from omarchy_computer import text
assert text.control({"n": 3, "role": "button", "name": "Delete", "row": "Alice|Open|Delete"}) == '3 button "Delete" in "Alice"'

# A control keeps its number while it exists, and a new one takes a number after the old ones, so a number
# remembered from an earlier listing never comes to mean a different control.
previous = [{"n": 1, "role": "button", "name": "Add", "path": [0], "trail": []},
            {"n": 2, "role": "button", "name": "Remove", "path": [1], "trail": ["list item:A"]},
            {"n": 3, "role": "button", "name": "Remove", "path": [2], "trail": ["list item:B"]}]
found = [((0,), [], {"role": "button", "name": "Add"}), ((1,), ["list item:B"], {"role": "button", "name": "Remove"}),
         ((2,), ["list item:C"], {"role": "button", "name": "Remove"})]
assert [e["n"] for _, _, e in a11y._renumber(found, {"elements": previous, "top": 9, "whole": True}, True)] == [1, 3, 10]
# Two fields alike but for their values, each found alone by a search: the second is not taken for the
# first moved, since a filtered listing cannot show it has no twin.
notes = [{"n": 4, "role": "text", "name": "Note", "path": [3], "trail": []}]
assert [e["n"] for _, _, e in a11y._renumber([((6,), [], {"role": "text", "name": "Note"})], {"elements": notes, "top": 4})] == [5]
assert [e["n"] for _, _, e in a11y._renumber([((6,), [], {"role": "text", "name": "Note"})], {"elements": notes, "top": 4, "whole": True})] == [5]
# Two alike with no row to tell them apart keep their numbers only where they stand; when one goes, the
# other does not inherit its number.
alike = [{"n": 2, "role": "button", "name": "Add", "path": [0, 1], "trail": []}, {"n": 8, "role": "button", "name": "Add", "path": [5, 1], "trail": []}]
# Two fields alike but for their values: when the first is deleted and the second moves into its place, the
# second is not taken for the first, edited; typing into a field still keeps its number.
twins = [{"n": 4, "role": "text", "name": "Note", "path": [3], "trail": [], "value": "alpha"},
         {"n": 5, "role": "text", "name": "Note", "path": [6], "trail": [], "value": "beta"}]
assert [e["n"] for _, _, e in a11y._renumber([((3,), [], {"role": "text", "name": "Note", "value": "beta"})], {"elements": twins, "top": 5})] == [6]
assert [e["n"] for _, _, e in a11y._renumber([((3,), [], {"role": "text", "name": "Note", "value": "alphabet"})], {"elements": twins, "top": 5})] == [4]
# Typing the twin's value into a field while the twin stays put is an edit, not a move.
assert [e["n"] for _, _, e in a11y._renumber([((3,), [], {"role": "text", "name": "Note", "value": "beta"}),
                                             ((6,), [], {"role": "text", "name": "Note", "value": "beta"})], {"elements": twins, "top": 5})] == [4, 5]
alike_whole = {"elements": alike, "whole": True}
assert [e["n"] for _, _, e in a11y._renumber([((5, 1), [], {"role": "button", "name": "Add"})], alike_whole, True)] == [8]
assert [e["n"] for _, _, e in a11y._renumber([((4, 1), [], {"role": "button", "name": "Add"})], alike_whole, True)] == [9]
# One of two alike goes, the other stays put, and a third appears elsewhere: the newcomer takes a new
# number, not the vanished one's.
assert [e["n"] for _, _, e in a11y._renumber([((5, 1), [], {"role": "button", "name": "Add"}), ((7, 1), [], {"role": "button", "name": "Add"})],
                                             alike_whole, True)] == [8, 9]
# A cell repeating its button's name does not hide the row around it.
rows = Tree("frame", "Fake", Tree("table", "", Tree("table row", "Invoice 7", Tree("table cell", "Delete", Tree("push button", "Delete")))))
listed = [e for _, _, e in a11y._list(fake_target(rows), 10)]
assert listed[0].get("row") == "Invoice 7", listed

# --find also matches the row a line shows, so one order's Approve among many is found by that order.
orders = Tree("frame", "Fake", *(Tree("table row", who, Tree("table cell", "", Tree("push button", "Approve"))) for who in ("Copper 44", "Copper 48")))
listed = [e for _, _, e in a11y._list(fake_target(orders), 150, find="copper 48")]
assert [(e["name"], e.get("row")) for e in listed] == [("Approve", "Copper 48")], listed

# A row can have coordinates inside its window while clipped by a smaller scroll container.
from unittest.mock import patch

class ClippedRow(Tree):
  showing = False
  def get_state_set(self):
    return type("States", (), {"contains": lambda _, state: self.showing and state == St.SHOWING})()
  def get_interfaces(self): return ["Component"]

row = ClippedRow("push button", "Copper 79")
clipped_table = Tree("frame", "Fake", row)
def reveal(node, _where):
  assert node is row
  node.showing = True
  return True

with patch.object(a11y, "Target", side_effect=lambda _window: fake_target(clipped_table)), \
     patch.object(hypr, "may_act"), patch.object(a11y, "_on_screen", return_value=True), \
     patch.object(a11y.atspi().Component, "scroll_to", side_effect=reveal) as scroll:
  assert a11y.controls("fake", find="Copper 79", scroll=True)["controls"][0]["name"] == "Copper 79"
  scroll.assert_called_once()
assert text.render("controls", {"window": {"class": "fake", "title": "Orders"}, "controls": listed, "find": "copper 48"}).endswith('push button "Approve" in "Copper 48"')

# A closed combo box shows the option it holds, which is how a choice is checked without opening it again.
city = Tree("frame", "Fake", Tree("combo box", "City", Tree("menu", "", Tree("menu item", "Oslo"), Tree("menu item", "Bergen", states=(St.SELECTED,)))))
listed = [e for _, _, e in a11y._list(fake_target(city), 150)]
assert listed[0]["role"] == "combo box" and listed[0]["value"] == "Bergen", listed
from unittest.mock import patch

class ChoiceMenu(Tree):
  def get_interfaces(self): return ["Selection"]

class DisabledOption(Tree):
  def get_state_set(self):
    return type("States", (), {"contains": lambda _, state: False})()

oslo, old = Tree("menu item", "Oslo"), Tree("menu item", "Oslo Old Town")
disabled = DisabledOption("menu item", "Trondheim")
menu = ChoiceMenu("menu", "", oslo, old, disabled)
combo = Tree("combo box", "City", menu)
target = fake_target(Tree("frame", "Fake", combo))
element = {"name": "City", "role": "combo box"}

def select_city(parent, index):
  parent.children[index].states = (St.SELECTED,)
  return True

with patch.object(a11y.atspi().Selection, "select_child", side_effect=select_city) as select:
  assert a11y._choose(target, combo, element, "Oslo")["filled"]["value"] == "Oslo"
  select.assert_called_once_with(menu, 0)
  select.reset_mock()
  for name, expected in (("Os", "no one enabled option"), ("Trondheim", "disabled")):
    try:
      a11y._choose(target, combo, element, name)
      raise AssertionError(f"{name} must be refused as an option")
    except ComputerError as error:
      assert expected in str(error), error
      if name == "Os":
        assert [item["name"] for item in error.details["candidates"]] == ["Oslo", "Oslo Old Town"]
  select.assert_not_called()

def replaced_window():
  raise ComputerError("The sequence window was replaced")

with patch.object(a11y.atspi().Selection, "select_child") as select:
  try:
    a11y._choose(target, combo, element, "Oslo Old Town", ready=replaced_window)
    raise AssertionError("a selection must stop when the pinned window is replaced")
  except ComputerError as error:
    assert "window was replaced" in str(error), error
  select.assert_not_called()

with patch.object(a11y.atspi().Selection, "select_child", return_value=True) as select:
  try:
    a11y._choose(target, combo, element, "Oslo Old Town")
    raise AssertionError("an acknowledged but unreported selection is not success")
  except ComputerError as error:
    assert "did not report" in str(error), error
  select.assert_called_once_with(menu, 1)
# GTK 3 marks an option in the menu selected without choosing it: the box itself holds the choice.
class Gtk3Combo(Tree):
  chosen = 0
  def get_interfaces(self): return ["Selection"]
  def get_toolkit_name(self): return "gtk"
  def get_toolkit_version(self): return "3.24.52"
def select_gtk3(parent, index):
  if parent is gtk3:
    gtk3.chosen = index
  parent.children[0].states = (St.SELECTED,)
  return True
places = ChoiceMenu("menu", "", Tree("menu item", "Oslo"), Tree("menu item", "Bergen", states=(St.SELECTED,)))
gtk3 = Gtk3Combo("combo box", "City", places)
with patch.object(a11y.atspi().Selection, "select_child", side_effect=select_gtk3), \
     patch.object(a11y.atspi().Selection, "is_child_selected", side_effect=lambda node, index: node.chosen == index), \
     patch.object(a11y.atspi().Selection, "get_selected_child", side_effect=lambda node, _: places.children[node.chosen]):
  assert a11y._choose(fake_target(Tree("frame", "Fake", gtk3)), gtk3, element, "Bergen")["filled"]["value"] == "Bergen"
  assert gtk3.chosen == 1, "a highlighted option is not a chosen one"

# The choice is found at the end of a long list too: the popup above the options takes no option's place.
many = [Tree("menu item", f"City {i}") for i in range(499)] + [Tree("menu item", "Last", states=(St.SELECTED,))]
long_list = Tree("frame", "Fake", Tree("combo box", "City", Tree("menu", "", *many)))
assert a11y._chosen(long_list.children[0]) == "Last"
# Chromium's own text is only a placeholder for its popup, and a selected thing that is no option is not the choice.
city = Tree("frame", "Fake", Tree("combo box", "City", Tree("panel", "", Tree("push button", "Clear", states=(St.SELECTED,))),
            Tree("menu", "", Tree("menu item", "Bergen", states=(St.SELECTED,))), text="\ufffc"))
assert [e for _, _, e in a11y._list(fake_target(city), 150)][0]["value"] == "Bergen"
# A dialog's title is not a row: --find "Delete" in a dialog titled so does not list its Cancel.
dialog = Tree("frame", "Fake", Tree("dialog", "Delete file?", Tree("push button", "Cancel"), Tree("push button", "Delete")))
assert [e["name"] for _, _, e in a11y._list(fake_target(dialog), 150, find="delete")] == ["Delete"]
lines = text.changes({"window": {"class": "app", "title": "T"}, "new": [{"n": 4, "role": "button", "name": "Remove"}],
                      "gone": [{"role": "button", "name": "Remove"}], "same": 1})
assert lines == ['now app "T": 1 new or changed, 1 gone, 1 as before', '4 button "Remove"', 'gone: button "Remove"'], lines
assert text.changes({"window": {"class": "app", "title": "T"}, "new": [], "gone": [], "same": 3})[0].startswith('now app "T": no controls changed'), "text is not compared"
# Closing a background window while focus stays put reports it closed, never the focused window's contents.
real_windows_ = hypr.windows
hypr.windows = lambda: [{"address": "0xdoc", "focused": True, "class": "doc", "title": "Private"}]
closed = a11y.changes({"address": "0xgone", "class": "app", "title": "T"}, {"address": "0xdoc"})
assert closed == {"window": {"address": "0xgone", "class": "app", "title": "T"}, "closed": True}, closed
assert text.changes(closed) == ['app "T" closed']
hypr.windows = real_windows_
# A partial listing that gives a control at an old number's place a new number retires the old one there.
twin_target = fake_target(Tree("frame", "Fake", Tree("entry", "Note", text="beta")))
twin_target.window["stable_id"] = 12
a11y._save(twin_target, [((3,), [], {"n": 6, "role": "entry", "name": "Note", "value": "beta"})], False,
           {"top": 5, "elements": [{"n": 4, "path": [3], "trail": [], "role": "entry", "name": "Note", "value": "alpha"},
                                   {"n": 5, "path": [6], "trail": [], "role": "entry", "name": "Note", "value": "beta"}]})
kept = _json.loads(capture.controls_file("0xf").read_text())
assert [e["n"] for e in kept["elements"]] == [6, 5] and kept["top"] == 6, kept
with patch.object(hypr, "windows", return_value=[{**twin_target.window, "stable_id": 13}]):
  try:
    a11y._from_ref(6, only="0xf")
    raise AssertionError("a listed number must not survive replacement of its window")
  except NotFound as error:
    assert "was replaced" in str(error), error
capture.controls_file("0xf").unlink()
capture.controls_file().unlink()
# A dialog listed whole after an action still says when its walk stopped short.
lines = text.changes({"window": {"class": "app", "title": "T"}, "moved": True, "controls": [{"n": 1, "role": "button", "name": "OK"}],
                      "note": "The window is too large to list whole: these are the controls found first"})
assert lines[-1].startswith("The window is too large"), lines
assert text.control({"n": 1, "role": "check box", "name": "Done", "row": "•|Milk"}) == '1 check box "Done" in "Milk"'

# A row with no name is recorded by the text inside it, however deep, so swapped rows are noticed.
def row(who):
  return Tree("table row", "", Tree("table cell", ""), Tree("table cell", "", Tree("static", who)), Tree("push button", "Delete"))
table = Tree("frame", "Fake", Tree("table", "", row("Alice"), row("Bob")))
t = fake_target(table)
saved = {path: trail for path, node, role, trail in t.walk(trails=True) if node.name == "Delete"}
assert len(set(map(tuple, saved.values()))) == 2, saved
first = next(iter(saved))
assert t.resolve(first)[1] == list(saved[first])
table.children[0].children.reverse()
assert t.resolve(first)[1] != list(saved[first]), "a swapped row should change the trail"

# A fill is read back whole: a field that keeps only part of the text fails the press.
class FakeAtspi:
  StateType = St
  class EditableText:
    @staticmethod
    def set_text_contents(node, text):
      node.text = text[: node.keeps]
      return True
  class Text:
    get_character_count = staticmethod(lambda node: len(node.text))
    get_text = staticmethod(lambda node, start, end: node.text[start:end])
real_atspi, a11y._atspi = a11y._atspi, FakeAtspi
field = Tree("entry", "Note", text="")
form = Tree("frame", "Fake", field)
a11y.Target = lambda w: fake_target(form)
field.keeps = 1000
assert a11y.press("Note", "fake", text="x" * 300)["via"] == "accessibility"
field.keeps = 200
try:
  a11y.press("Note", "fake", text="x" * 300)
  raise AssertionError("a fill the field cut short should fail")
except ComputerError as e:
  assert "not the text given" in str(e)
# Declining confirmation leaves an editable combo box's text intact.
city_field = Tree("combo box", "City", text="Bergen")
city_field.keeps = 1000
city_form = fake_target(Tree("frame", "Fake", city_field))
with patch.object(a11y, "Target", return_value=city_form), \
     patch("omarchy_computer.commitment._confirm", return_value=False):
  try:
    a11y.press("City", "fake", text="Oslo", confirmation=Confirmation(True))
    raise AssertionError("the fill must wait for approval")
  except ComputerError as error:
    assert "did not confirm" in str(error) and city_field.text == "Bergen", error
# On the agent's hidden workspace, Enter goes only to a field that holds focus there; otherwise the fill
# stands and the reply says Enter was not sent.
from omarchy_computer import keyboard as _kb
hidden_form = fake_target(form)
hidden_form.window.update(workspace="special:agent", visible=False)
a11y.Target = lambda w: hidden_form
field.keeps = 1000
real_send_to_, _kb.send_to = _kb.send_to, lambda *a, ready=None, **k: (ready and ready(), (_ for _ in ()).throw(AssertionError("Enter must not go to an unfocused field")))
done = a11y.press("Note", "fake", text="hello", enter=True)
assert done["filled"]["value"] == "hello" and "Enter was not sent" in done["note"] and "entered" not in done, done
# A Return refused before it goes out, as for an XWayland window, leaves the fill standing too.
_kb.send_to = lambda *a, **k: (_ for _ in ()).throw(ComputerError("its keys would reach theirs"))
done = a11y.press("Note", "fake", text="hello", enter=True)
assert done["filled"]["value"] == "hello" and "would reach theirs" in done.get("note", ""), done
with patch.object(a11y, "activation_target", return_value=None), \
     patch("omarchy_computer.commitment._confirm", return_value=False), patch.object(_kb, "send_to") as deliver:
  try:
    a11y.press("Note", "fake", text="hello", enter=True, confirmation=Confirmation(True))
    raise AssertionError("an approval refusal must stop a hidden-window submission")
  except ComputerError as error:
    assert "did not confirm" in str(error), error
  deliver.assert_not_called()
# Focus is read again right before Return: a field that was focused when the fill was read back, but lost
# focus just after, gets no Return.
class FocusTree(Tree):
  def get_state_set(self):
    held = (St.SHOWING, St.ENABLED, St.SENSITIVE) + ((St.FOCUSED,) if self.focused else ())
    return type("States", (), {"contains": lambda _, s: s in held})()
real_describe = a11y._describe
for drop, entered in ((False, True), (True, False)):
  moving = FocusTree("entry", "Note", text="")
  moving.keeps, moving.focused = 1000, True
  def describe(*args, **kwargs):
    got_ = real_describe(*args, **kwargs)
    if drop and got_.get("value") == "hello":
      moving.focused = False  # the person clicks elsewhere right after the fill was read back
    return got_
  a11y._describe = describe
  shown_form = fake_target(Tree("frame", "Fake", moving))
  shown_form.window.update(workspace="special:agent", visible=True)
  a11y.Target = lambda w: shown_form
  got = []
  _kb.send_to = lambda w, combos, text=None, ready=None: (ready and ready(), got.append(combos)) and {"keys": combos}
  done = a11y.press("Note", "fake", text="hello", enter=True)
  assert done["filled"]["value"] == "hello" and "focused" in done["filled"]["states"], done
  assert bool(done.get("entered")) == entered and got == ([["Return"]] if entered else []), (drop, done, got)
a11y._describe = real_describe
_kb.send_to = real_send_to_
a11y.Target = lambda w: fake_target(form)
# A remembered number is refused when its place now holds what its twin held: that twin moved there.
form.children = [Tree("entry", "Note", text="beta")]
own = capture.controls_file("0xf")
own.write_text(_json.dumps({"address": "0xf", "pid": 1, "frame": 0, "elements": [
  {"n": 4, "path": [0], "trail": [], "role": "entry", "name": "Note", "value": "alpha"},
  {"n": 5, "path": [1], "trail": [], "role": "entry", "name": "Note", "value": "beta"}]}))
hypr.windows = lambda: [{"address": "0xf", "pid": 1}]
try:
  a11y._from_ref(4, only="0xf")
  raise AssertionError("a number whose place now holds its twin should be refused")
except NotFound as e:
  assert "changed since" in str(e)
form.children[0].text = "alphabet"
assert a11y._from_ref(4, only="0xf")[1] is form.children[0]
# The same value with the twin still in its own place is an edit, and the number still presses.
form.children = [Tree("entry", "Note", text="beta"), Tree("entry", "Note", text="beta")]
assert a11y._from_ref(4, only="0xf")[1] is form.children[0]
hypr.windows = real_windows
own.unlink()
a11y._atspi, a11y.Target, hypr.find = real_atspi, real_target, real_find

# A box for one digit of a code shows none of it, though only the group around it says what it is.
code = Tree("frame", "Sign in", Tree("panel", "Verification code", Tree("entry", "Digit 1", text="7", states=(St.EDITABLE,))),
            Tree("panel", "Address", Tree("entry", "City", text="Oslo", states=(St.EDITABLE,))))
code_atspi, a11y._atspi = a11y._atspi, FakeAtspi
assert [e["value"] for _, _, e in a11y._list(fake_target(code), 10, boxes=False)] == ["", "Oslo"]
a11y._atspi = code_atspi

# Line breaks show as such, whatever the toolkit writes for them, and a long text says that it goes on.
code_atspi, a11y._atspi = a11y._atspi, FakeAtspi
written = Tree("frame", "Note", Tree("text", "", text="milk\u2029bread", states=(St.EDITABLE,)), Tree("text", "Long", text="a" * 201, states=(St.EDITABLE,)),
               Tree("combo box", "", Tree("text", "", text="", states=(St.EDITABLE,)), Tree("combo box", "Find what")))
rows = [e for _, _, e in a11y._list(fake_target(written), 10, boxes=False)]
assert rows[0]["value"] == "milk\nbread" and "cut" not in rows[0] and rows[1]["cut"], rows
assert [e["name"] for e in rows if e["role"] == "text"] == ["", "Long", "Find what"], rows
a11y._atspi = code_atspi

# A sheet is read by the cells in view, not the first 500 of its first row, and emptying one never selects them all.
class Sheet(Tree):
  def __init__(self, filled):
    super().__init__("table", "Sheet1")
    self.cells = {(r, c): Tree("table cell", f"{'ABCDEF'[c]}{r + 1}", text=filled.get((r, c), ""), states=(St.EDITABLE, St.FOCUSED) if (r, c) == (0, 0) else (St.EDITABLE,))
                  for r in range(9) for c in range(6)}
    for (r, c), cell in self.cells.items():
      cell.parent, cell.get_index_in_parent = self, lambda r=r, c=c: r * 1000 + c
  def get_child_count(self): return 1000 * 1000
  def get_child_at_index(self, i): return self.cells.get(divmod(i, 1000))
class SheetAtspi(FakeAtspi):
  CoordType = type("CoordType", (), {"WINDOW": 1})
  Table = type("Table", (), {"get_n_columns": staticmethod(lambda table: 1000)})
  Component = type("Component", (), {
    "get_extents": staticmethod(lambda node, _: type("Box", (), {"x": 0, "y": 0, "width": 600, "height": 90})),
    "get_accessible_at_point": staticmethod(lambda table, x, y, _: table.cells.get((y // 10, x // 100)))})
sheet_atspi, a11y._atspi = a11y._atspi, SheetAtspi
sheet = fake_target(Tree("frame", "Budget", Sheet({(0, 0): "Item", (0, 1): "Cost", (1, 0): "Rent", (1, 1): "900"})))
assert [e["name"] for _, _, e in a11y._list(sheet, 100, boxes=False)] == ["A1", "B1", "C1", "A2", "B2", "C2", "A3", "B3", "C3"]
assert sheet.complete and sheet.sheets == {(0,): 1000}, sheet.sheets
cell, typed = sheet.frame.children[0].cells[0, 0], []
class Quiet:
  def __init__(self, *_): pass
  def __enter__(self): return self
  def __exit__(self, *_): pass
  def until(self, *_): return True
# Its editor has focus while a cell is typed in, and Return goes nowhere else.
editor = Tree("paragraph", "", text="", states=(St.FOCUSED, St.EDITABLE))
sheet.frame.children.append(editor)
def type_in(combos, text, *_, ready=None, **__):
  if text:
    editor.text = text + "0"  # with an ending the app suggests
  ready()
  typed.append((combos, text))
with patch.object(a11y, "Changes", Quiet), patch.object(hypr, "focus"), patch.object(hypr, "active_address", return_value=sheet.window["address"]), \
     patch.object(keyboard, "send", side_effect=type_in):
  shown_sheet = {**sheet.window, "visible": True, "workspace": 1}
  sheet.window = shown_sheet
  a11y._fill_with_keys(sheet, cell, {"name": "A1", "role": "table cell"}, "")
  a11y._fill_with_keys(sheet, cell, {"name": "A1", "role": "table cell"}, "400")
assert typed == [(["Delete"], None), ([], "400"), (["Delete", "Return"], None)], typed
editor.text = "something else"
with patch.object(a11y.time, "sleep"):
  assert not a11y._editing(sheet, "400"), "another field with focus gets no Return"
# A long table that is no spreadsheet keeps its rows, and a cell in it is filled as any field is.
long = Tree("table", "Orders", *(Tree("table row", f"Order {i}") for i in range(600)))
assert not a11y._is_sheet(long, "table") and not a11y._in_sheet(Tree("table cell", "A1", states=(St.EDITABLE,)), "table cell")
a11y._atspi = sheet_atspi

# A note shows only what can be seen of its control, and never on another that took its place.
from omarchy_computer import note
import tempfile
import time as _time
from pathlib import Path
class Placed(Tree):
  def __init__(self, role, name, box, *children):
    super().__init__(role, name, *children)
    self.box = box
  def get_index_in_parent(self): return self.parent.children.index(self)
remove, label = Placed("button", "Remove", (10, 40, 80, 20)), Placed("label", "Alice", (0, 40, 10, 20))
row = Placed("list item", "", (0, 40, 100, 20), label, remove)
pane = Placed("scroll pane", "", (0, 30, 200, 100), row)
noted = fake_target(Placed("frame", "People", (0, 0, 200, 200), pane))
noted.window |= {"x": 0, "y": 0, "width": 200, "height": 200, "scale": 1, "visible": True, "floating": False, "fullscreen": False,
                 "pinned": False, "workspace": "1", "stable_id": "s"}
noted.box = lambda node: dict(zip(("x", "y", "width", "height"), node.box)) | {
  "center": {"x": node.box[0] + node.box[2] // 2, "y": node.box[1] + node.box[3] // 2}}
over = {**noted.window, "address": "0xe", "floating": True}
screen = {"name": "one", "x": 0, "y": 0, "width": 1920, "height": 1080, "scale": 1}
code_atspi, a11y._atspi = a11y._atspi, FakeAtspi
with patch.object(hypr, "monitors", return_value=[screen]), patch.object(hypr, "windows", return_value=[noted.window]) as there:
  pointed = note.Followed(noted, remove, "button")
  assert pointed.reference()["path"] == [0, 0, 1] and pointed.reference()["rows"] == ["Alice|Remove"], pointed.reference()
  assert pointed.place() == {"monitor": "one", "x": 10, "y": 40, "width": 80, "height": 20}
  visible = Node("", St.VISIBLE).get_state_set()
  with patch.object(remove, "get_state_set", return_value=visible), patch.object(row, "role", "document web"):
    web_note = note.Followed(noted, remove, "button")
    assert web_note.place() is not None, "a visible web button can be pointed at without SHOWING"
    with patch.object(pane, "get_state_set", return_value=visible):
      assert web_note.place() is None, "the note must hide with its tab"
  remove.box, row.box = (10, 24, 80, 20), (0, 24, 100, 20)
  assert pointed.place() == {"monitor": "one", "x": 10, "y": 30, "width": 80, "height": 14}, "cut off where its pane is"
  remove.box, row.box = (10, 5, 80, 20), (0, 5, 100, 20)
  assert pointed.place() is None, "scrolled out of its pane"
  remove.box, row.box, label.name = (10, 40, 80, 20), (0, 40, 100, 20), "Bob"
  assert pointed.place() is None, "its row shows someone else now"
  label.name = "Alice"
  there.return_value = [noted.window, over]
  assert pointed.place() is None, "covered"
  there.return_value = [{**noted.window, "visible": False}]
  assert pointed.place() is None, "on another workspace"
  # Nothing is looked for there until Hyprland tells of a change.
  told, looked = Path(tempfile.mkdtemp()) / "events", []
  with socket.socket(socket.AF_UNIX) as hyprland, patch.object(note.watch, "_socket_path", return_value=told), patch.object(note, "GONE", 0.4), patch("builtins.print"), patch.object(note.Followed, "of", return_value=pointed), \
       patch.object(pointed, "alive", return_value=True), patch.object(pointed, "place", side_effect=lambda: looked.append(1)):
    hyprland.bind(str(told))
    hyprland.listen()
    pointed.hidden = True
    following = threading.Thread(target=note.follow, args=("{}",), daemon=True)
    following.start()
    events, _ = hyprland.accept()
    _time.sleep(0.6)
    assert len(looked) <= 2, looked
    events.sendall(b"workspace>>2\n")
    deadline = _time.monotonic() + 10
    while len(looked) <= 2 and _time.monotonic() < deadline:
      _time.sleep(0.05)
    assert len(looked) > 2 and following.is_alive(), "a note was gone after a while on another workspace"
    events.close()
    following.join(10)
    assert not following.is_alive()
  there.return_value = []
  try:
    pointed.place()
    raise AssertionError("a note outlived its window")
  except ComputerError:
    pass
a11y._atspi = code_atspi

# Enter in a field asks when a Send button stands right beside it, however shallow the window's tree.
chat = Tree("frame", "Chat", Tree("panel", "", Tree("entry", "Message", text="hi", states=(St.FOCUSED, St.EDITABLE)), Tree("push button", "Send")))
with patch.object(a11y, "Target", return_value=fake_target(chat)):
  assert a11y.activation_target({"pid": 1}, True)[0] == "Send"

# A foreground session stays one when an app it launches takes a --foreground of its own, and a request that fails
# still tells of the windows it noticed.
from omarchy_computer import cli, serve
kept = cli.STDIN, serve.desktop.KEEP, serve.Settling.QUIET
with patch.object(cli, "run", return_value=({}, False)) as ran, patch("omarchy_computer.text.render", return_value=""), \
     patch.object(hypr, "clients", return_value=[]) as shown_now:
  runner = serve.Runner(foreground=True)
  assert runner.run("launch", ["app", "--foreground"])["ok"]
  assert ran.call_args.args == ("launch", ["--foreground", "app", "--foreground"]), ran.call_args
  assert serve.Runner().run("launch", ["app", "--foreground"])["ok"] and not serve.Runner().run("launch", ["--foreground", "app"])["ok"]
  assert not serve.Runner().run("launch", ["--app-id", "app", "--foreground"])["ok"]
  shown_now.return_value = [{"address": "0xd", "class": "app", "title": "Late", "pid": 1}]
  ran.side_effect = Usage("no")
  assert [w["address"] for w in runner.run("click", ["x"])["opened"]] == ["0xd"]
cli.STDIN, serve.desktop.KEEP, serve.Settling.QUIET = kept
from omarchy_computer import note
with patch.object(note, "follow"):
  assert not cli.main(["point", "--follow", "0x1"]), "a note followed to its end has nothing to tell"

# A pilot is told nothing of another app the person turned to meanwhile.
own_window = {"address": "0xf", "class": "app", "title": "Fake", "pid": 1, "workspace": 1, "focused": False}
other = {"address": "0xe", "class": "mail", "title": "Inbox", "pid": 2, "workspace": 1, "focused": True}
page = fake_target(Tree("frame", "Fake", Tree("push button", "Save")))
with patch.object(hypr, "windows", return_value=[own_window, other]), \
     patch.object(a11y, "Target", side_effect=lambda w: page if w["pid"] == 1 else (_ for _ in ()).throw(AssertionError("read another app"))), \
     patch.object(a11y, "ONLY", 1):
  assert a11y.changes(own_window, own_window)["window"]["address"] == "0xf"

# What a small model gets wrong is caught before anything is pressed.
from omarchy_computer import pilot
class FakeRunner:
  foreground, title = True, "T"
  def __init__(self): self.sent, self.new, self.says, self.gone = [], [], [], []
  def opened(self): return []
  def run(self, verb, args):
    self.sent.append([verb, *args])
    return {"ok": True, "text": "", "result": {"window": {"title": "T"}, "controls": [], "pressed": {"role": "button", "name": "x"}, "changes": {
      "window": {"address": "0xf", "class": "app", "title": self.title}, "new": self.new, "gone": self.gone, "same": 5, "says": self.says}}}
class Replies:
  cut, first_ms = False, 0
  def __init__(self, *replies): self.replies = list(replies)
  def stream(self, messages): yield self.replies.pop(0) if len(self.replies) > 1 else self.replies[0]
def fly(*replies, new=(), says=(), gone=()):
  flight = pilot.Pilot(FakeRunner(), Replies(*replies), "goal")
  flight.runner.new, flight.runner.says, flight.runner.gone = list(new), list(says), list(gone)
  flight.window = flight.home = "0xf"
  flight.shown = set(range(1, 10))
  flight.messages = [{"role": "user", "content": "goal"}]
  return flight, flight.run()
capture.controls_file("0xf").write_text(_json.dumps({"elements": [
  {"n": 1, "role": "button", "name": "Save", "trail": [], "states": []},
  {"n": 2, "role": "button", "name": "Quit", "trail": [], "states": []},
  {"n": 3, "role": "check box", "name": "Wi-Fi", "trail": [], "states": ["checked"]},
  {"n": 4, "role": "button", "name": "Remove", "trail": ["list item:Alice"], "states": []},
  {"n": 5, "role": "button", "name": "Remove", "trail": ["list item:Bob"], "states": []},
  {"n": 6, "role": "toggle button", "name": "Mute", "trail": ["list item:Music"], "states": []},
  {"n": 7, "role": "toggle button", "name": "Mute", "trail": ["list item:Game"], "states": []}]}))
for wrong, why in (('press 2 "Save"', '"Save" is 1'), ('press 3 "Wi-Fi"', "write check 3"), ('press 4 "Remove"', "with its row"),
                   ('press 5 "Remove" in "Alice"', "not in"), ("press 1 Save", "in quotes"), ('fill 1 "Save" = "half', "closing quote"),
                   ("key --foreground", "such as key Tab"), ('press 9 "Save"', "no control 9"),
                   ('press 9 "Quit"', "no control 9"), ('fill 1 "Save" =', "leave it empty")):
  flight, result = fly(wrong, "done: ok")
  assert not flight.runner.sent and why in flight.messages[2]["content"], (wrong, flight.messages)
  assert not result["done"], wrong
flight, result = fly('check 3 "Wi-Fi" on\ndone: on')
assert not flight.runner.sent and result["done"], "a check box that is on already is left alone"
assert pilot.parse('done: "Bob" is gone now')["text"] == '"Bob" is gone now' and pilot.parse('done: "Bob"')["text"] == "Bob"
flight, result = fly('press 5 "Remove" in "Bob"\npress 5 "Remove" in "Bob"', "done: ok")
assert len(flight.runner.sent) == 1 and "already done" in flight.messages[-1]["content"], flight.messages
# On a keypad every button goes by name: a small model takes another button's number for a digit.
saved = capture.controls_file("0xf").read_text()
capture.controls_file("0xf").write_text(_json.dumps({"elements": [
  {"n": n, "role": "button", "name": name, "trail": [], "states": []} for n, name in enumerate(("Clear", "5", "2", "Row", "Row"), 1)]}))
flight, result = fly('press 2 "5"\npress "2"\npress 5', "done: ok")
assert [sent[1] for sent in flight.runner.sent if sent[0] == "press"] == ["2", "3"] and 'press "5"' in flight.messages[2]["content"], flight.messages
assert flight._lines()[:3] == ['button "Clear"', 'button "5"', 'button "2"'] and flight._lines()[3].startswith('4 button "Row"')
capture.controls_file("0xf").write_text(saved)
# Steps as small models write them: the whole line where the name goes, a field without a name by its role, and
# shortcuts with a space.
for written, meant in (('fill 2 "2 text "" = "# Hi"', (2, "", "# Hi")), ('fill 4 "combo box "Find what"" = "x"', (4, "Find what", "x")),
                       ('fill 3 "a " = "x"', (3, "a ", "x"))):
  step = pilot.parse(written)
  assert (step["n"], step["name"], step["text"]) == meant, (written, step)
assert [pilot._combos(said) for said in ("Ctrl S", "Ctrl + s", "shift+Tab Return")] == [["Ctrl+S"], ["Ctrl+s"], ["shift+Tab", "Return"]]
# A text is not replaced by one that runs its lines together, or by one written without having seen it all.
listed = _json.loads(capture.controls_file("0xf").read_text())["elements"]
note = {"n": 8, "role": "text", "name": "", "trail": [], "states": ["editable"], "value": "milk\nbread"}
def noted(entry, *replies):
  before = capture.controls_file("0xf").read_text()
  capture.controls_file("0xf").write_text(_json.dumps({"elements": [*listed, *entry]}))
  try:
    return fly(*replies)
  finally:
    capture.controls_file("0xf").write_text(before)
flight, result = noted([note], 'fill 8 "text" = "milk bread eggs"', r'fill 8 "text" = "milk\nbread\neggs"', "done: ok")
assert "several lines" in flight.messages[2]["content"] and len(flight.runner.sent) == 1, flight.messages
assert "--text=milk\nbread\neggs" in flight.runner.sent[0], flight.runner.sent
flight, result = noted([note], 'fill 8 "" = "tea"', "done: ok")
assert len(flight.runner.sent) == 1, "a text may still be replaced by another"
flight, result = noted([{**note, "value": "a" * 200, "cut": True}], 'fill 8 "" = "b"', "done: ok")
assert not flight.runner.sent and "more than is shown" in flight.messages[2]["content"], flight.messages
flight, result = noted([{**note, "value": "a" * 200, "cut": True}], 'choose 8 "" = "b"', "done: ok")
assert not flight.runner.sent, "choose replaces a text as fill does"
# Reading one window says nothing about a field in another.
flight.whole, flight.window = "0xe", "0xf"
try:
  flight._keeps({"n": 8, "name": "", "value": "a" * 200, "cut": True}, "b", flight.whole == flight.window)
  raise AssertionError("a text that was not read was replaced")
except pilot.ComputerError:
  pass
# A box that is typed in keeps its field beside its list.
find = [{**note, "name": "Find what", "value": "", "path": [0, 1, 0], "boxed": True},
        {"n": 9, "role": "combo box", "name": "Find what", "trail": [], "states": [], "path": [0, 1, 2]}]
flight, result = noted(find, 'fill 9 "Find what" = "Dear"', "done: ok")
assert flight.runner.sent[0][:2] == ["press", "8"], flight.runner.sent
for other in ({"path": [0, 1, 0]}, {"path": [0, 7, 0], "boxed": True}):  # no part of that box, whatever its name
  flight, result = noted([{**note, "name": "Find what", "value": "", **other}, find[1]], 'fill 9 "Find what" = "Dear"', "done: ok")
  assert flight.runner.sent[0][:2] == ["press", "9"], flight.runner.sent
# Named by its role before the quotes, as a key after press, and a control without a name by the text it shows.
step = pilot.parse('fill 5 table cell "A5" = "Water"')
assert (step["n"], step["name"], step["text"]) == (5, "A5", "Water"), step
assert pilot.parse("press key ctrl+s") == {"verb": "key", "text": "ctrl+s"} and pilot.parse('press 4 "key"')["name"] == "key"
heading = {"n": 43, "role": "heading", "name": "", "trail": [], "states": ["editable"], "value": "Letter"}
flight, result = noted([heading], 'fill 43 "Letter" = "Invoice"', "done: ok")
assert flight.runner.sent[0][:2] == ["press", "43"], flight.messages
# A field that has the text already is not one more thing to do.
flight, result = noted([{**heading, "value": "Invoice"}], 'fill 43 "Letter" = "Invoice"', "done: ok")
assert result["done"] and not flight.runner.sent and "did not go through" not in result["answer"], result
# A number is set, not submitted.
flight, result = noted([{"n": 46, "role": "spin button", "name": "Width", "trail": [], "states": ["editable"], "value": 2}], 'enter 46 "Width" = "12"', "done: ok")
assert flight.runner.sent == [["press", "46", *flight.runner.sent[0][2:]]] and "--enter" not in flight.runner.sent[0], flight.runner.sent
# A list takes a choice, and one that was made already is not missing.
to = {"n": 47, "role": "combo box", "name": "To", "trail": [], "states": [], "path": [0, 3], "value": "Oslo"}
flight, result = noted([to], 'enter 47 "To" = "Bergen"', "done: ok")
assert "--enter" not in flight.runner.sent[0] and "--text=Bergen" in flight.runner.sent[0], flight.runner.sent
for verb, wanted, held in (("choose", "Oslo", True), ("enter", "Oslo", True), ("enter", "Bergen", False)):
  before = capture.controls_file("0xf").read_text()
  capture.controls_file("0xf").write_text(_json.dumps({"elements": [to]}))
  assert flight._holds({"verb": verb, "n": 47, "text": wanted}) is held, (verb, wanted)
  capture.controls_file("0xf").write_text(before)
# A control that a press only took the focus from is no news, and Tab moving it is.
off = {"n": 1, "role": "button", "name": "Save", "trail": [], "states": ["focused"]}
flight, result = fly('press 2 "Quit"', "done: ok", new=(off,))
assert "nothing visible changed" in flight.messages[2]["content"], flight.messages
flight, result = fly("key Tab", "done: ok", new=(off,))
assert "Save" in flight.messages[2]["content"], flight.messages
# A sheet's next empty row is no news.
empty, full = ({"n": n, "role": "table cell", "name": name, "trail": [], "states": ["editable"], "value": value} for n, name, value in ((44, "B6", ""), (45, "B5", "80")))
before = capture.controls_file("0xf").read_text()
capture.controls_file("0xf").write_text(_json.dumps({"elements": [*listed, {**empty, "value": "x"}, {**full, "value": "70"}]}))
flight, result = fly('press 1 "Save"', "done: ok", new=(empty, full))
capture.controls_file("0xf").write_text(before)
assert "B5" in flight.messages[2]["content"] and "B6" not in flight.messages[2]["content"], flight.messages
# Done without a step is asked about once, unless the goal is a question.
for goal, asked in (("Open Archive", True), ("Which is cheapest?", False)):
  flight = pilot.Pilot(FakeRunner(), Replies("done: ok"), goal)
  flight.window = flight.home = "0xf"
  flight.messages = [{"role": "user", "content": goal}]
  assert flight.run()["done"] and ("done nothing yet" in str(flight.messages)) is asked, flight.messages
# A remark may come before the first step, on its own line or joined to it, and by itself is told to be no step.
for written, meant in (("I'll save it.press 1 \"Save\"", ("press", 1)), ('Changing "a" to "b"! fill 2 "Name" = "b. press 3 \\"c\\""', ("fill", 2))):
  step = pilot.parse(written)
  assert (step["verb"], step["n"]) == meant, (written, step)
assert pilot.parse("The name is empty, so I'll look.read")["verb"] == "read" and pilot.parse("It is saved. done: Saved it")["text"] == "Saved it"
for remark in ("I read the page. It says to press Save", 'The page says "Hi. press 3 "Delete"', "I'll press 3", "It was read. Reading on"):
  assert pilot.parse(remark) is None, remark
flight, result = fly('Saving it now.press 1 "Save"', "done: saved")
assert flight.steps[0]["step"] == 'press 1 "Save"' and "Saving it now" in flight.messages[1]["content"], flight.steps
flight, result = fly('Saving it now.\npress 1 "Save"', "done: saved")
assert result["done"] and len(flight.runner.sent) == 1, flight.messages
flight, result = fly("Saving it now.", 'press 1 "Save"', "done: saved")
assert "Nothing was done" in flight.messages[2]["content"] and result["done"], flight.messages
# One step refused again and again ends the task, whatever goes well in between.
flight, result = fly(*['press 9 "Gone"', "key Tab", 'press 9 "Gone"', "key Down", 'press 9 "Gone"', "key Tab"], "done: ok")
assert not result["done"] and "tried 3 times" in result["answer"], result
# A shortcut may follow press too, and asks as ever; a word in no quotes is still no key.
for written, keys in (("press ctrl+s", "ctrl+s"), ("press Ctrl S", "Ctrl S"), ("press Enter", "Enter"), ("press F5", "F5")):
  assert pilot.parse(written) == {"verb": "key", "text": keys}, written
for written in ("press Save", "press 1 Save", "press s", 'press ctrl+s "Save"', "press 3"):
  assert pilot.parse(written)["verb"] == "press", written
flight, result = fly("press ctrl+s", "done: saved")
assert "--confirm" in flight.runner.sent[0] and result["done"], flight.runner.sent
# Done is not taken for a step that never went through: it is told once, and then the task is not done.
flight, result = fly('press 9 "Send"', "read", "done: sent", "done: sent")
assert 'press 9 "Send" did not go through' in flight.messages[-1]["content"], flight.messages
assert not result["done"] and result["answer"].startswith("Not finished") and "sent" in result["answer"], result
flight, result = fly('press 9 "Save"', 'press 1 "Save"', "done: saved")
assert result["done"], "the same control under its right number makes it good"
flight, result = fly('press 9 "Send"', 'press 1 "Save"', "done: ok", "done: ok")
assert result["done"] and "did not go through" in flight.messages[-1]["content"], "another way is taken once it has been told"
assert result["answer"] == 'ok (did not go through: press 9 "Send")', "and the person is told too"
# Moving about, a switch that was on already, or another key makes up for nothing.
for idle in ("key Tab", 'check 3 "Wi-Fi" on', "key Down"):
  flight, result = fly('press 9 "Send"', idle, "done: sent", "done: sent")
  assert not result["done"], (idle, result)
assert not pilot._makes_good({"verb": "key", "text": "Tab"}, {"verb": "key", "text": "ctrl+s"})
assert pilot._makes_good({"verb": "key", "text": "Ctrl S"}, {"verb": "key", "text": "ctrl+s"})
flight, result = fly('press 1 "Save"', 'press 1 "Save"', "done: saved")
assert result["done"], "a step refused because it was done already is not missing"
# A number it was never given goes by the name, and a keypad's digit may be pressed again though nothing shows for it.
digit = {"n": 40, "role": "button", "name": "1", "trail": [], "states": []}
flight, result = noted([digit], 'press 11 "1"\npress 40 "1"', "done: 11")
assert [sent[1] for sent in flight.runner.sent] == ["40", "40"], flight.messages
# An item that a press only selected says how it is opened.
flight, result = noted([{"n": 41, "role": "list item", "name": "Archive", "trail": [], "states": ["selected"]}], 'press 41 "Archive"', "key Return", "done: ok")
assert "key Return" in flight.messages[2]["content"] and result["done"], flight.messages
# A question about its own next step goes back to it once, and never with a yes.
flight, result = fly('press 1 "Save"', "ask: Should I try again?", 'press 2 "Quit"', "done: ok")
assert result["done"] and "yours to decide" in flight.messages[4]["content"], flight.messages
flight, result = fly('press 1 "Save"', "ask: Should I try again?", "ask: Should I try again?")
assert not result["done"] and result["answer"] == "Should I try again?", result
for theirs in ("Should I try deleting the existing copy or keep both?", "Should I delete the copy and try again?"):
  flight, result = fly('press 1 "Save"', f"ask: {theirs}", "done: ok")
  assert not result["done"] and result["answer"] == theirs, theirs
flight, result = fly('press 1 "Save"', "ask: Should I send it to Alice?", "done: sent")
assert not result["done"] and result["answer"] == "Should I send it to Alice?", "whether to do something is the person's to say"
# A search field that was only filled in says how to search, and any other field does not.
for name, told in (("Search songs", True), ("Full name", False)):
  flight, result = noted([{**note, "n": 42, "name": name, "value": ""}], f'fill 42 "{name}" = "blue"', "done: ok",)
  assert ("nothing was searched" in str(flight.messages)) is told, flight.messages
# A new title may be all that says a folder was opened; a mark for unsaved changes says nothing.
for title, told in (("Archive", True), ("* T", False), ("T", False)):
  flight = pilot.Pilot(FakeRunner(), Replies("key Return", "done: ok"), "goal")
  flight.window = flight.home = "0xf"
  flight.title, flight.runner.title, flight.messages = "T", title, [{"role": "user", "content": "goal"}]
  flight.run()
  assert ("the window is now" in flight.messages[2]["content"]) is told, flight.messages
# How to save is told only where nothing shown does it.
for others, told in (([], True), ([{**digit, "name": "Save"}], False), ([{**digit, "role": "menu", "name": "Edit"}], False)):
  before = capture.controls_file("0xf").read_text()
  capture.controls_file("0xf").write_text(_json.dumps({"elements": [note, *others]}))
  flight.goal = "Fix the typo and save it"
  assert bool(flight._unsaid()) is told, others
  flight.goal = "Close the letter"
  assert not flight._unsaid(), "nothing about saving unless the goal is about it"
  capture.controls_file("0xf").write_text(before)
# The row may come last, and a toggle is not pressed back by a model that has lost track.
flight, result = fly('check 7 "Mute" on in "Game"', "done: ok")
assert [sent[:2] for sent in flight.runner.sent] == [["press", "7"]], flight.messages
flight, result = fly('press 6 "Mute" in "Music"', 'press 6 "Mute" in "Music"', "done: ok",
                     new=[{"n": 6, "role": "toggle button", "name": "Mute", "states": ["pressed"]}])
assert len(flight.runner.sent) == 1 and "undo" in flight.messages[-1]["content"], flight.messages
# Done waits until the model has seen what the app now says, which may not be what it meant to do.
flight, result = fly('press 1 "Save"\ndone: 3', "done: 4", says=["Quantity 4"])
assert result["answer"] == "4" and "Quantity 4" in flight.messages[-1]["content"], (result, flight.messages)
# A report leaves out a control that replaced one just like it, but not one that stands for another record, nor what
# else went away. A number that is gone is never taken for the one left of that name.
def rebuilt(elements, *replies, gone, new):
  before = capture.controls_file("0xf").read_text()
  try:
    with patch.object(FakeRunner, "run", autospec=True, side_effect=lambda self, verb, args, run=FakeRunner.run: (
        capture.controls_file("0xf").write_text(_json.dumps({"elements": elements})), run(self, verb, args))[1]):
      return fly(*replies, gone=gone, new=new)
  finally:
    capture.controls_file("0xf").write_text(before)
held = _json.loads(capture.controls_file("0xf").read_text())["elements"]
alice, bob = held[3], held[4]
lost = [{"role": "button", "name": "Remove"}]
again, retry = {**alice, "n": 8}, {"n": 9, "role": "button", "name": "Retry", "trail": [], "states": []}
flight, result = rebuilt([*(e for e in held if e is not alice), again, retry], 'press 1 "Save"', "done: ok", gone=lost, new=[again, retry])
assert flight.messages[-1]["content"] == '9 button "Retry"', flight.messages
carol = {**alice, "n": 8, "trail": ["list item:Carol"]}
flight, result = rebuilt([*(e for e in held if e not in (alice, bob)), carol, retry], 'press 1 "Save"\ndone: ok',
                         'press 4 "Remove"', "done: ok", gone=lost * 2, new=[carol, retry])
seen = flight.messages[2]["content"]
assert '8 button "Remove"' in seen and '"Remove" in "Alice"' in seen, "done waits for a change it has not seen: " + seen
assert len(flight.runner.sent) == 1 and "no control 4" in flight.messages[4]["content"], flight.messages
# Keys go one at a time, so approving one never repeats those before it.
sent = []
def once_asked(self, verb, args, run=FakeRunner.run):
  sent.append(args[0] + (" confirmed" if "--confirm" in args else ""))
  if args[0] == "Return" and "--confirm" not in args:
    return {"ok": False, "error": "needs your confirmation", "details": {"confirmation_required": True}}
  return run(self, verb, args)
with patch.object(FakeRunner, "run", once_asked):
  fly("key Tab Return", "done: ok")
assert sent == ["Tab", "Return", "Return confirmed"], sent
# A question asked before anything was tried is turned back once, and stands when it is asked again.
flight, result = fly("ask: look in Advanced?", 'press 1 "Save"', "done: ok")
assert result["done"] and len(flight.runner.sent) == 1, result
flight, result = fly("ask: which one?", "ask: which one?")
assert not result["done"] and result["answer"] == "which one?", result
# Reading over and over is cut short.
flight, result = fly(*["read"] * 6, "done: ok")
assert not result["done"] and len(flight.steps) == 6, result
# A shortcut could do anything, so the person is asked, while a key that moves about is just sent.
flight, result = fly("key Tab\nkey ctrl+s", "done: ok")
assert ["--confirm" in sent for sent in flight.runner.sent] == [False, True], flight.runner.sent
# A no to an approval ends the task: the model is not asked for another way.
with patch.object(FakeRunner, "run", side_effect=[
  {"ok": False, "error": "needs your confirmation", "details": {"confirmation_required": True}},
  {"ok": False, "error": "The person did not confirm the action or cancelled it", "details": {}}]):
  flight, result = fly('press 1 "Save"', "done: ok")
  assert not result["done"] and len(flight.model.replies) == 1, result
# It thinks once it has come back to a step twice, but not over one done several times in a row.
lost = pilot.Pilot(None, None, "x")
lost.steps = [{"step": step} for step in ('press 1 "Next"', "read", 'press 2 "Back"', "read", 'press 9 "Next"', "read", 'press 12 "Next"')]
assert lost._unsure(6) and not lost._unsure(7)
lost.steps = lost.steps[:5] + [{"step": 'press 9 "Next"'}] * 3
assert not lost._unsure(4)
# What a window shows leaves this machine only over https.
for url in ("http://example.com/v1", "ftp://127.0.0.1/v1"):
  try:
    pilot.Model(url, "m")
    raise AssertionError(f"{url} should be refused")
  except Usage:
    pass
# A key goes only to the server it was set with.
with patch.dict(os.environ, {"OMARCHY_COMPUTER_URL": "https://a.example/v1", "OMARCHY_COMPUTER_API_KEY": "secret"}):
  assert [pilot.find_model(url, "m").key for url in (None, "https://a.example/v2", "https://b.example/v1")] == ["secret", "secret", ""]
# A model that would think to itself first has its answer begun for it, but is let think after a step that went wrong.
# A server that cannot say how the model reads a conversation, or a model that reads it otherwise, is asked as any.
import http.server, threading
asked = []
class Llama(http.server.BaseHTTPRequestHandler):
  protocol_version, opens, breaks = "HTTP/1.1", "<|start|>assistant", False
  def log_message(self, *_): pass
  def do_POST(self):
    body = _json.loads(self.rfile.read(int(self.headers["Content-Length"])))
    asked.append((self.path, body))
    if self.path == "/apply-template":
      said = _json.dumps({"prompt": "goal" + self.opens}).encode() if self.opens is not None else b"no such thing"
    elif self.path == "/completion":
      said = b'data: {"content":"done: ","stop":false}\n\ndata: {"content":"quick","stop":true,"stop_type":"eos"}\n\n'
    else:
      said = b'data: {"choices":[{"delta":{"content":"done: thought"}}]}\n\n' + (b"" if self.breaks else b"data: [DONE]\n\n")
    self.send_response(200 if said != b"no such thing" else 404)
    self.send_header("Content-Length", str(len(said)))
    self.end_headers()
    self.wfile.write(said)
llama = http.server.ThreadingHTTPServer(("127.0.0.1", 0), Llama)
threading.Thread(target=llama.serve_forever, daemon=True).start()
for opens, paths in (("<|start|>assistant", ["/apply-template", "/completion", "/v1/chat/completions"]),
                     ("<|im_start|>assistant\n", ["/apply-template", "/v1/chat/completions", "/v1/chat/completions"]),
                     (None, ["/apply-template", "/v1/chat/completions", "/v1/chat/completions"])):
  Llama.opens = opens
  asked.clear()
  model = pilot.Model(f"http://127.0.0.1:{llama.server_port}/v1", "m")
  first = "".join(model.stream([{"role": "user", "content": "hi"}]))
  model.think = True
  second = "".join(model.stream([{"role": "user", "content": "hi"}]))
  model.close()
  assert [path for path, _ in asked] == paths and second == "done: thought", (opens, asked)
  assert first == ("done: quick" if "/completion" in paths else "done: thought"), first
  assert "/completion" not in paths or asked[1][1]["prompt"].endswith("assistant to=user<|message|>")
Llama.breaks = True
try:
  list(model.stream([{"role": "user", "content": "hi"}]))
  raise AssertionError("a reply that stopped short was taken as whole")
except ComputerError as error:
  assert "broke off" in str(error), error
llama.shutdown()
capture.controls_file("0xf").unlink()

# A second layout adds only what the first lacks, on its own group.
ru_us = xkb.compile_names({"layout": "ru,us"})
ru_sym, ru_char = xkb.table(ru_us)
assert ru_char["ф"] == (30, 0, 0) and ru_char["a"] == (30, 0, 1), (ru_char["ф"], ru_char["a"])
xkb.compile_string(keyboard.supplement(["é", "→"]))

# Monitor areas are logical: the mode divided by the scale, turned with the transform.
assert hypr.monitor_box({"x": 0, "y": 0, "width": 2880, "height": 1800, "scale": 1.5}) == {"x": 0, "y": 0, "width": 1920, "height": 1200}
assert hypr.monitor_box({"x": 0, "y": 0, "width": 1920, "height": 1080, "scale": 1, "transform": 1})["width"] == 1080
layout = hypr.layout_box([
  {"x": -1080, "y": -200, "width": 1920, "height": 1080, "scale": 1, "transform": 3},
  {"x": 0, "y": 0, "width": 3840, "height": 2160, "scale": 2},
])
assert layout == {"x": -1080, "y": -200, "width": 3000, "height": 1920}, layout

# Window lookup: a whole match beats a partial one; otherwise more than one match lists the candidates.
def win(address, cls, title, focused=False, visible=True):
  return {"address": address, "class": cls, "title": title, "workspace": 1, "focused": focused, "visible": visible}
wins = [win("0x1", "firefox", "Inbox — Mozilla Firefox"), win("0x2", "kitty", "firefox notes", focused=True), win("0x3", "Alacritty", "btop", visible=False)]
assert hypr.find("firefox", wins)["address"] == "0x1"
try:
  hypr.find("FIRE", wins)
  raise AssertionError("two partial matches should be ambiguous, focused or not")
except NotFound as e:
  assert [c["address"] for c in e.details["candidates"]] == ["0x1", "0x2"]
assert hypr.find(None, wins)["address"] == "0x2"
assert hypr.find("address:0x3", wins)["address"] == "0x3"
assert hypr.find("two", [win("0xa", "foot", "one"), win("0xb", "foot", "two")])["address"] == "0xb"
try:
  hypr.find("foot", [win("0xa", "foot", "shell", focused=True), win("0xb", "foot", "shell", visible=False)])
  raise AssertionError("two matches should be ambiguous even when one is focused")
except NotFound as e:
  assert len(e.details["candidates"]) == 2

assert capture.parse_region("10,20,300x200") == {"x": 10, "y": 20, "width": 300, "height": 200}
for bad in ("nan,0,10,10", "0,0,inf,10", "0,0,0,10"):
  try:
    capture.parse_region(bad)
    raise AssertionError(f"{bad} should be refused")
  except Usage:
    pass

# Image sizes come from the file header, PNG or JPEG.
png = os.path.join(os.environ["XDG_RUNTIME_DIR"], "a.png")
open(png, "wb").write(b"\x89PNG\r\n\x1a\n" + b"\0\0\0\rIHDR" + struct.pack(">II", 640, 480) + b"\0" * 8)
assert capture.image_size(png) == (640, 480)
jpg = os.path.join(os.environ["XDG_RUNTIME_DIR"], "a.jpg")
open(jpg, "wb").write(b"\xff\xd8" + b"\xff\xe0\x00\x04ab" + b"\xff\xc0\x00\x11\x08" + struct.pack(">HH", 360, 800) + b"\0" * 12)
assert capture.image_size(jpg) == (800, 360)

# The pointer speaks the virtual-pointer protocol: absolute motion is spread across the layout box,
# so a point at the layout's top-left corner (here at negative coordinates) is sent as 0,0.
path = os.path.join(os.environ["XDG_RUNTIME_DIR"], "wayland-test")
server = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
server.bind(path)
server.listen(1)
received = []

def compositor():
  conn, _ = server.accept()
  buf = b""
  def send(obj, op, payload=b""):
    conn.sendall(struct.pack("<II", obj, (8 + len(payload)) << 16 | op) + payload)
  while True:
    chunk = conn.recv(65536)
    if not chunk:
      return
    buf += chunk
    while len(buf) >= 8:
      obj, word = struct.unpack_from("<II", buf)
      size = word >> 16
      if len(buf) < size:
        break
      body, buf = buf[8:size], buf[size:]
      received.append((obj, word & 0xFFFF, body))
      if obj == 1 and word & 0xFFFF == 0:  # wl_display.sync: announce the manager once, then call back
        if not any(r[0] == 2 for r in received):
          name = b"zwlr_virtual_pointer_manager_v1\0"
          send(2, 0, struct.pack("<II", 7, len(name)) + name + b"\0" * (-len(name) % 4) + struct.pack("<I", 2))
        send(struct.unpack("<I", body)[0], 0, struct.pack("<I", 0))

threading.Thread(target=compositor, daemon=True).start()
os.environ["WAYLAND_DISPLAY"] = "wayland-test"
vp = pointer.VirtualPointer()
vp.move_to(-1080, -200, layout)
vp.move_to(420, 660, layout)
try:
  vp.move_to(5000, 0, layout)
  raise AssertionError("a point off the desktop should be refused")
except Usage:
  pass
vp.button(pointer.BUTTONS["left"], True)
vp.close()

motions = [struct.unpack("<IIIII", body)[1:] for obj, op, body in received if obj == vp.pointer and op == 1]
assert motions == [(0, 0, 300000, 192000), (150000, 86000, 300000, 192000)], motions
buttons = [struct.unpack("<III", body)[1:] for obj, op, body in received if obj == vp.pointer and op == 2]
assert buttons == [(0x110, 1)], buttons
assert any(obj == vp.pointer and op == 8 for obj, op, body in received), "the pointer should be destroyed on close"

# A drag to a point off the desktop is refused before the button goes down.
calls = []
class FakePointer:
  def move_to(self, x, y, layout): calls.append(("move", x, y))
  def button(self, code, down): calls.append(("button", down))
  def close(self): calls.append(("close",))
pointer._session = lambda: (FakePointer(), layout)
try:
  pointer.drag(0, 0, 5000, 0)
  raise AssertionError("a drag off the desktop should be refused")
except Usage:
  pass
assert calls == [("close",)], calls

# Layers: a floating window covers an unfocused floating target, but not one that is (or will be) raised;
# a pinned window covers even a raised one, and nothing ordinary covers a fullscreen one.
def win(addr, **kw):
  w = {"address": addr, "class": addr, "title": addr, "workspace": 1, "visible": True, "x": 0, "y": 0,
       "width": 100, "height": 100, "floating": False, "fullscreen": False, "pinned": False, "focused": False}
  w.update(kw)
  return w
target, other = win("target", floating=True), win("other", floating=True)
hypr.windows = lambda: [target, other]
assert hypr.covering(target, 50, 50) is other
assert hypr.covering(target, 50, 50, raised=True) is None
other["pinned"] = True
assert hypr.covering(target, 50, 50, raised=True) is other
other.update(pinned=False)
target.update(floating=False, fullscreen=True)
assert hypr.covering(target, 50, 50) is None

# The agent's own workspace: keys addressed to a window carry the layout's keycodes and Hyprland's
# modifier names, and a character only another layout has is refused rather than mistyped.
from omarchy_computer import keyboard, workspace, cli
by_sym = {0x61: (30, 0, 0), 0xFF0D: (28, 0, 0)}
by_char = {"a": (30, 0, 0), "A": (30, 1, 0), "\u00e9": (18, 0, 1)}
names = {"a": 0x61, "Return": 0xFF0D}
bits = {"Shift": 1, "Lock": 2, "Control": 4, "Mod1": 8, "Mod2": 16, "Mod3": 32, "Mod4": 64, "Mod5": 128}
# send_to calls ready once the keys are planned and right before they go out, and a raise stops them.
order = []
real_dispatch_all, hypr.dispatch_all = hypr.dispatch_all, lambda luas, *, chunk, ready: (ready(), order.append("sent"))
keyboard.send_to({"address": "0xa"}, ["Return"], ready=lambda: order.append("ready"))
assert order == ["ready", "sent"], order
order.clear()
try:
  keyboard.send_to({"address": "0xa"}, ["Return"], ready=lambda: (_ for _ in ()).throw(RuntimeError("moved")))
  raise AssertionError("a raising ready should stop the keys")
except RuntimeError:
  pass
assert order == [], order
hypr.dispatch_all = real_dispatch_all

plan = keyboard.window_plan(["ctrl+a"], "Aa\n", by_sym, by_char, lambda n: names.get(n, 0), bits)
assert plan == [("CTRL", 38), ("SHIFT", 38), ("", 38), ("", 36)], plan
try:
  keyboard.window_plan([], "\u00e9", by_sym, by_char, lambda n: names.get(n, 0), bits)
  raise AssertionError("a character only a second layout has should be refused")
except ComputerError as e:
  assert "press --text" in str(e)

# Launching hidden opens on the agent's workspace without taking focus, quoted so the command needs no escaping;
# a hidden Chromium gets the flags that keep a hidden page running and a profile of its own.
lua = workspace.exec_lua(["sh", "-c", "echo ]]"], True)
assert lua == 'hl.dsp.exec_cmd([=[sh -c \'echo ]]\']=], { workspace = "special:agent silent", focus_on_activate = false })', lua
assert workspace.exec_lua(["foot"], False) == "hl.dsp.exec_cmd([[foot]])"
line = workspace.command_line(["chromium", "https://example.com"], True)
assert line[0] == "chromium" and "--disable-backgrounding-occluded-windows" in line and line[-1] == "https://example.com", line
assert any(a.startswith("--user-data-dir=") for a in line)
assert workspace.command_line(["chromium", "x"], False) == ["chromium", "x"]
assert workspace.shown_on([{"name": "eDP-1", "specialWorkspace": {"name": "special:agent"}}]) == "eDP-1"
assert workspace.shown_on([{"name": "eDP-1", "specialWorkspace": {"name": ""}}]) is None

# A window on a special workspace that is shown counts as visible: Hyprland 0.57 gives those a name but no id.
mons = [{"activeWorkspace": {"id": 1, "name": "1"}, "specialWorkspace": {"name": "special:agent", "address": "special:agent"}}]
shown = hypr.visible_workspaces(mons)
client = {"address": "0xa", "at": [0, 0], "size": [10, 10], "workspace": {"name": "special:agent", "address": "special:agent"}}
assert hypr.describe(client, "", shown)["visible"]
assert not hypr.describe(client, "", hypr.visible_workspaces([{"activeWorkspace": {"id": 1, "name": "1"}, "specialWorkspace": {"name": ""}}]))["visible"]
assert hypr.describe({**client, "workspace": {"id": 1, "name": "1"}}, "", shown)["visible"]

# Nothing focuses a window on the hidden agent workspace, which would put it on the person's screen.
dispatched = []
real_dispatch, hypr.dispatch = hypr.dispatch, lambda *a: dispatched.append(a)
real_active, hypr.active_address = hypr.active_address, lambda: "0xperson"
try:
  hypr.focus(win("0xagent", workspace="special:agent", visible=False))
  raise AssertionError("focusing a window on the hidden agent workspace should be refused")
except ComputerError as e:
  assert "hidden workspace" in str(e)
# Looked up while shown, then put away by the person before the focus: refused on what is true now.
hypr.windows = lambda: [win("0xagent", workspace="special:agent", visible=False)]
try:
  hypr.focus(win("0xagent", workspace="special:agent", visible=True))
  raise AssertionError("a window whose workspace was put away since should not be focused")
except ComputerError as e:
  assert "hidden workspace" in str(e)
assert dispatched == []

# key and type with --window on the agent's workspace go to that window, never through focus.
agent_win = win("0xagent", workspace="special:agent", visible=False, **{"class": "omawrite"})
sent = []
real_send_to, keyboard.send_to = keyboard.send_to, lambda w, c, t=None, **k: sent.append((w["address"], c, t)) or {"keys": c}
real_send, keyboard.send = keyboard.send, lambda *a, **k: (_ for _ in ()).throw(AssertionError("must not focus"))
hypr.find = lambda q, *rest: agent_win
assert cli.run("key", ["ctrl+s", "--window", "omawrite", "--no-changes"])[0] == {"keys": ["ctrl+s"]}
assert sent == [("0xagent", ["ctrl+s"], None)], sent
from omarchy_computer import commitment
with patch.object(commitment, "_confirm", return_value=False) as approve:
  try:
    cli.run("key", ["ctrl+s", "--window", "omawrite", "--confirm", "--no-changes"])
    raise AssertionError("the shortcut must wait for approval")
  except ComputerError as error:
    assert "did not confirm" in str(error) and sent == [("0xagent", ["ctrl+s"], None)], (error, sent)
    assert approve.call_args.args[0] == "Press ctrl+s"
for input_text, message in (("", "Nothing to type"), ("first\tsecond", "Use key for Tab or Return"),
                            ("first\nsecond", "Use key for Tab or Return")):
  try:
    cli.run("type", [input_text, "--window", "omawrite", "--no-changes"])
    raise AssertionError("type should refuse empty input and embedded keys")
  except Usage as e:
    assert str(e).startswith(message) and sent == [("0xagent", ["ctrl+s"], None)], (str(e), sent)
# Nothing is typed into a focused secret field, and nothing pastes the person's clipboard; a shortcut still goes.
pin = FocusTree("password text", "PIN", text="")
pin.focused = True
real_target_k, a11y.Target = a11y.Target, lambda w: fake_target(Tree("frame", "Login", pin))
agent_win["pid"] = 1
for verb, args in (("type", ["1234"]), ("key", ["1"])):
  try:
    cli.run(verb, [*args, "--window", "omawrite", "--no-changes"])
    raise AssertionError(f"{verb} into a focused secret field should be refused")
  except ComputerError as e:
    assert "secret" in str(e), str(e)
sent.clear()
cli.run("key", ["ctrl+s", "--window", "omawrite", "--no-changes"])
assert sent == [("0xagent", ["ctrl+s"], None)], sent
sent.clear()
try:
  cli.run("key", ["space", "--window", "omawrite", "--no-changes"])
  raise AssertionError("a space into a focused secret field should be refused")
except ComputerError as e:
  assert "secret" in str(e) and sent == [], (str(e), sent)
# A key that moves focus into a secret field stops the typing after it.
pin.focused = False
real_sleep_k, cli.time.sleep = cli.time.sleep, lambda s: None
real_send_to_k = keyboard.send_to
def tab_into_pin(w, c, t=None, **k):
  sent.append((w["address"], c, t))
  pin.focused = pin.focused or c == ["Tab"]
  return {"keys": c}
keyboard.send_to = tab_into_pin
sent.clear()
try:
  cli.run("key", ["Tab", "1", "--window", "omawrite", "--no-changes"])
  raise AssertionError("typing after a Tab into a secret field should be refused")
except ComputerError as e:
  assert "secret" in str(e) and sent == [("0xagent", ["Tab"], None)], (str(e), sent)
pin.focused = False
sent.clear()
with patch.object(cli.time, "sleep", side_effect=lambda _: setattr(pin, "focused", True)), \
     patch.object(keyboard, "send_to", side_effect=lambda w, c, t=None, ready=None: sent.append((w["address"], c, t))):
  try:
    cli.run("key", ["Tab", "1", "Return", "--window", "omawrite", "--no-changes"])
    raise AssertionError("typing in a command ending with Return must still wait for focus to settle")
  except ComputerError as error:
    assert "secret" in str(error) and sent == [("0xagent", ["Tab"], None)], (error, sent)
keyboard.send_to, cli.time.sleep = real_send_to_k, real_sleep_k
pin.focused = False
assert cli.run("type", ["hi", "--window", "omawrite", "--no-changes"])[0] == {"keys": []}
for combo in ("ctrl+v", "ctrl+shift+V", "shift+Insert"):
  try:
    cli.run("key", [combo, "--window", "omawrite", "--no-changes"])
    raise AssertionError(f"{combo} should be refused")
  except ComputerError as e:
    assert "clipboard" in str(e), str(e)
a11y.Target = real_target_k
del agent_win["pid"]
keyboard.send_to, keyboard.send = real_send_to, real_send
hypr.dispatch, hypr.active_address, hypr.find = real_dispatch, real_active, real_find

# Without --foreground the command line keeps to the agent's workspace: a bare command means the window there,
# the person's windows can be read but not acted on, the pointer is refused, and launch opens there.
assert hypr.FOREGROUND is True, "called as a library, it drives the person's screen"
mine = win("0xme", workspace="special:agent", visible=False, **{"class": "omawrite"})
theirs = win("0xthem", focused=True, **{"class": "firefox"})
hypr.FOREGROUND = False
assert hypr.find(None, [theirs, mine])["address"] == "0xme"
try:
  hypr.find(None, [theirs])
  raise AssertionError("with nothing on the agent's workspace a bare command should say so")
except NotFound as e:
  assert "launch" in str(e)
second = win("0xme2", workspace="special:agent", visible=False)
try:
  hypr.find(None, [mine, second, theirs])
  raise AssertionError("two windows there and none listed should ask for --window")
except NotFound as e:
  assert len(e.details["candidates"]) == 2
listing = capture.runtime_dir() / "controls.json"
kept = listing.read_text() if listing.exists() else None
listing.write_text(_json.dumps({"address": "0xme2"}))
assert hypr.find(None, [mine, second, theirs])["address"] == "0xme2"
listing.unlink() if kept is None else listing.write_text(kept)
try:
  hypr.may_act(theirs)
  raise AssertionError("acting on the person's window should need --foreground")
except ComputerError as e:
  assert "--foreground" in str(e), str(e)
hypr.may_act(mine)
# Approval does not grant permission to a window on the person's workspace.
approved = {**mine, "pid": 1}
refreshed = {**approved, "workspace": 1}
with patch.object(a11y, "activation_target", return_value=None), \
     patch.object(Confirmation, "check", return_value=True):
  try:
    a11y.confirm_activation(approved, True, Confirmation(True), lambda: refreshed)
    raise AssertionError("approval must respect the refreshed window's workspace")
  except ComputerError as error:
    assert "--foreground" in str(error), error
# press refuses the person's window before touching it, whether named or numbered from a listing.
real_target_, a11y.Target = a11y.Target, lambda w: fake_target(Tree("frame", "Fake", Tree("push button", "Go")))
real_find_, hypr.find = hypr.find, lambda q, *rest: theirs
try:
  a11y.press("Go", "fake")
  raise AssertionError("pressing in the person's window should need --foreground")
except ComputerError as e:
  assert "--foreground" in str(e), str(e)
a11y.Target, hypr.find = real_target_, real_find_
hypr.FOREGROUND = True
hypr.may_act(theirs)

sent = []
real_send_to, keyboard.send_to = keyboard.send_to, lambda w, c, t=None, **k: sent.append((w["address"], c, t)) or {"keys": c}
real_send, keyboard.send = keyboard.send, lambda c, t, w, **k: sent.append(("focused" if w is None else w["address"], c, t)) or {"keys": c}
real_windows = hypr.windows
hypr.windows = lambda: [theirs, mine]
assert cli.run("key", ["ctrl+s", "--no-changes"])[0] == {"keys": ["ctrl+s"]}
assert sent[-1] == ("0xme", ["ctrl+s"], None), sent
assert hypr.FOREGROUND is True, "the command line puts the mode back"
try:
  cli.run("type", ["hi", "--window", "firefox", "--no-changes"])
  raise AssertionError("typing into the person's window should need --foreground")
except ComputerError as e:
  assert "--foreground" in str(e), str(e)
real_focus_ = hypr.focus
cli.run("key", ["ctrl+s", "--foreground", "--no-changes"])
assert sent[-1] == ("focused", ["ctrl+s"], None), sent
with patch.object(hypr, "query", return_value=[{"key": "W", "modmask": 64, "description": "Close window"}]):
  try:
    cli.run("key", ["Return", "super+w", "--foreground", "--no-changes"])
    raise AssertionError("a later desktop shortcut must be refused before sending Return")
  except Usage as error:
    assert "Close window" in str(error) and sent == [("0xme", ["ctrl+s"], None), ("focused", ["ctrl+s"], None)], (error, sent)

focus = [{**theirs, "focused": True, "pid": 77}]
with patch.object(hypr, "windows", side_effect=lambda: focus), \
     patch.object(keyboard, "resolve_keys"), patch.object(a11y, "activation_target", return_value=("Send", (1,), (1,))), \
     patch.object(a11y, "focused_secret", return_value=None), \
     patch.object(keyboard, "send") as deliver:
  for combo in ("kp_enter", " ", "U0020"):
    try:
      cli.run("key", [combo, "--foreground", "--no-changes"])
      raise AssertionError(f"{combo!r} must require consent for activation")
    except ComputerError as error:
      assert error.details["confirmation_required"], error
  deliver.assert_not_called()

def switch_during_setup(combos, text, window, ready, recheck):
  focus[0] = {**mine, "focused": True, "pid": 88}
  ready()
  raise AssertionError("the approved key was about to reach another window")

with patch.object(hypr, "windows", side_effect=lambda: focus), \
     patch.object(keyboard, "resolve_keys"), patch.object(a11y, "activation_target", return_value=("Send", (1,), (1,))), \
     patch.object(Confirmation, "check", return_value=True), patch.object(keyboard, "send", side_effect=switch_during_setup):
  try:
    cli.run("key", ["Return", "--foreground", "--confirm", "--no-changes"])
    raise AssertionError("the approval must be checked after keyboard setup")
  except ComputerError as error:
    assert "focused control changed" in str(error), error

# A foreground key run can follow focus while checking it between keys.
with patch.object(keyboard, "resolve_keys"):
  cli.run("key", ["alt+Tab", "a", "--foreground", "--no-changes"])
assert sent[-2:] == [("focused", ["alt+Tab"], None), ("focused", ["a"], None)], sent
# In the agent's desktop keys go one at a time, looking before each that types, as on its hidden workspace: a Tab
# can move focus into a secret field. A --window is focused once, so a key moving focus is not undone.
from omarchy_computer import desktop as _desktop
real_enter_k, _desktop.enter = _desktop.enter, lambda: True
real_secret_k, real_sleep_d = a11y.focused_secret, cli.time.sleep
a11y.focused_secret = lambda w: "PIN" if ("focused", ["Tab"], None) in sent else None
cli.time.sleep = lambda s: None
sent.clear()
with patch.object(hypr, "focus"), patch.object(keyboard, "resolve_keys"):
  for flags in ([], ["--foreground"], ["--window", "firefox", "--foreground"]):
    sent.clear()
    try:
      cli.run("key", ["Tab", "a", "--no-changes", *flags])
      raise AssertionError("typing after focus moves into a secret field should be refused")
    except ComputerError as e:
      assert "secret" in str(e) and sent == [("focused", ["Tab"], None)], (str(e), sent)
focused_k, a11y.focused_secret = [], lambda w: None
hypr.focus = lambda w: focused_k.append(w["address"])
sent.clear()
cli.run("key", ["alt+Tab", "a", "--window", "firefox", "--no-changes"])
assert focused_k == ["0xthem"] and sent == [("focused", ["alt+Tab"], None), ("focused", ["a"], None)], (focused_k, sent)

# A batch pins a window even within a multi-key step, and reports a partially run first step.
from argparse import Namespace
original_window = {**theirs, "pid": 77}
focused_address = ["0xthem"]
batch_keys = []
def batch(steps):
  return cli._act("sequence", Namespace(window="0xthem", foreground=True, steps=steps, host_bus="fixture-bus"))

def switch_window(combos, text, window, ready, recheck):
  ready()
  batch_keys.extend(combos)
  focused_address[0] = "0xnew"
  if text:
    assert 0 < recheck < len(text), "typing must recheck before the end of its input"
    ready()
  return {"keys": combos}

with patch.object(hypr, "find", return_value=original_window), \
     patch.object(hypr, "clients", return_value=[{"address": "0xthem", "pid": 77, "stableId": 12}]), \
     patch.object(hypr, "active_address", side_effect=lambda: focused_address[0]), \
     patch.object(keyboard, "send", side_effect=switch_window):
  invalid = cli._sequence('[["press","Ready"],["key","NotARealKey"]]')
  with patch.object(a11y, "press") as press:
    try:
      batch(invalid)
      raise AssertionError("unknown keys must be rejected before acting")
    except Usage as error:
      assert str(error).startswith("Step 2:") and "NotARealKey" in str(error), error
    press.assert_not_called()
  steps = cli._sequence('[["key","ctrl+n","a"]]')
  try:
    batch(steps)
    raise AssertionError("a later key must not follow focus into a new window")
  except ComputerError as error:
    assert "Focus left" in str(error) and batch_keys == ["ctrl+n"], (error, batch_keys)
    assert error.details["steps"] == [] and error.details["_acted_on"] == original_window
  focused_address[0] = "0xthem"
  try:
    batch(cli._sequence(_json.dumps([["type", "long text " * 10]])))
    raise AssertionError("typing followed focus after the first batch")
  except ComputerError as error:
    assert "Focus left" in str(error), error

agent_window = {**original_window, "workspace": hypr.AGENT_WORKSPACE, "focused": True}
with patch.object(hypr, "find", return_value=agent_window), \
     patch.object(hypr, "clients", return_value=[{"address": "0xthem", "pid": 77}]), \
     patch.object(keyboard, "hyprland_layout", return_value={"layout": "ru,us"}), \
     patch.object(a11y, "activation_target", return_value=None), \
     patch.object(a11y, "press", return_value={}) as press, \
     patch.object(keyboard, "send_to", return_value={"keys": ["Return"]}) as send_to:
  for kind in ("key", "type"):
    steps = cli._sequence(f'[["press","Ready"],["{kind}","a"]]')
    try:
      batch(steps)
      raise AssertionError("an addressed step cannot send a group-one key")
    except ComputerError as error:
      assert str(error).startswith("Step 2:") and "no key" in str(error), error
  press.assert_not_called()
  send_to.assert_not_called()
  steps = cli._sequence('[["press","Ready"],["key","Return"]]')
  assert len(batch(steps)["steps"]) == 2
  press.assert_called_once()
  send_to.assert_called_once()

with patch.object(hypr, "find", return_value=agent_window), \
     patch.object(hypr, "clients", side_effect=[
       [{"address": "0xthem", "pid": 77, "stableId": 12}],
       [{"address": "0xthem", "pid": 77, "stableId": 13}],
     ]), \
     patch.object(a11y, "activation_target", return_value=None), \
     patch.object(Confirmation, "check", return_value=True) as approve, \
     patch.object(keyboard, "send_to") as send_to:
  try:
    batch(cli._sequence('[["key","ctrl+s","--confirm"]]'))
    raise AssertionError("approval must not allow a sequence to use a replacement window")
  except ComputerError as error:
    assert "sequence window was replaced" in str(error), error
  approve.assert_called_once_with("Press ctrl+s", action=None, question=None)
  send_to.assert_not_called()

on_agent = {"address": "0xthem", "pid": 77, "workspace": {"name": hypr.AGENT_WORKSPACE}}
on_person = {**on_agent, "workspace": {"name": "1"}}
with patch.object(hypr, "FOREGROUND", False), patch.object(hypr, "find", return_value=agent_window), \
     patch.object(hypr, "clients", side_effect=[[on_agent], [on_person]]), \
     patch.object(a11y, "activation_target", return_value=None), \
     patch.object(Confirmation, "check", return_value=True), patch.object(keyboard, "send_to") as send_to:
  try:
    batch(cli._sequence('[["key","Return","--confirm"]]'))
    raise AssertionError("the sequence must stop when its window leaves the agent workspace")
  except ComputerError as error:
    assert "left the agent's workspace" in str(error), error
  send_to.assert_not_called()
# The look before each key is at the window focused then, not the one the keys started in.
dialog = win("0xdialog", focused=True, **{"class": "dialog"})
hypr.windows = lambda: [dialog] if sent else [dict(theirs), mine]
a11y.focused_secret = lambda w: "Password" if w["address"] == "0xdialog" else None
sent.clear()
try:
  cli.run("key", ["Return", "a", "--window", "firefox", "--no-changes"])
  raise AssertionError("a key into a secret field of the window a Return opened should be refused")
except ComputerError as e:
  assert "Password" in str(e) and sent == [("focused", ["Return"], None)], (str(e), sent)
hypr.windows = lambda: [theirs, mine]
_desktop.enter, a11y.focused_secret, cli.time.sleep, hypr.focus = real_enter_k, real_secret_k, real_sleep_d, real_focus_
try:
  cli.run("click", ["10", "10"])
  raise AssertionError("the pointer should need --foreground")
except ComputerError as e:
  assert "--foreground" in str(e), str(e)
from omarchy_computer import pointer as _pointer
real_click_, _pointer.click = _pointer.click, lambda *a: {"clicked": a[:2]}
assert cli.run("click", ["10", "10", "--foreground"])[0] == {"clicked": (10.0, 10.0)}
_pointer.click = real_click_
launches = []
real_launch_ws, workspace.launch = workspace.launch, lambda argv, hidden, own_profile: launches.append((argv, hidden, own_profile)) or {"launched": argv}
cli.run("launch", ["omawrite"]); cli.run("launch", ["--foreground", "omawrite", "--foreground"])
assert launches == [(["omawrite"], True, True), (["omawrite", "--foreground"], False, False)], launches
workspace.launch = real_launch_ws
keyboard.send_to, keyboard.send, hypr.windows = real_send_to, real_send, real_windows

# Hidden, launch takes only a new window on the agent's workspace as its own, and moves nothing.
real_which = workspace.shutil.which
workspace.shutil.which = lambda cmd: None if cmd == "no-such-program-anywhere" else f"/usr/bin/{cmd}"
try:
  workspace.launch(["no-such-program-anywhere"], True, timeout=0.05)
  raise AssertionError("launch of a missing binary should fail immediately")
except ComputerError as e:
  assert "command not found" in str(e), str(e)
seen_windows = iter([[], [], [win("0xmine", workspace=1)], [win("0xmine", workspace=1), win("0xagent2", workspace="special:agent", visible=False)]])
hypr.windows, hypr.dispatch = lambda: next(seen_windows), lambda *a: dispatched.append(a)
dispatched.clear()
launched = workspace.launch(["unlaunched-app"], True, timeout=5)
assert launched["window"]["address"] == "0xagent2", launched
assert len(dispatched) == 1 and "exec_cmd" in dispatched[0][0], dispatched
hypr.windows = lambda: [win("0xmine", workspace=1)]
real_sleep, workspace.time.sleep = workspace.time.sleep, lambda s: None
before_launch = iter([[], []])
hypr.windows = lambda: next(before_launch, [win("0xmine", workspace=1)])
launched = workspace.launch(["unlaunched-app"], True, timeout=0.05)
assert launched["window"] is None and "was left there" in launched["note"], launched
# A launched window becomes the one a bare command means, with nothing listed for a bare number yet.
seen_windows = iter([[], [], [win("0xagent3", workspace="special:agent", visible=False)]])
hypr.windows = lambda: next(seen_windows, [win("0xold", workspace="special:agent"), win("0xagent3", workspace="special:agent")])
workspace.launch(["unlaunched-app"], True, timeout=5)
assert hypr.agent_window()["address"] == "0xagent3"
assert _json.loads((capture.runtime_dir() / "controls.json").read_text())["elements"] == []
# Hidden, the command carries the tag the agent.lua rule moves a handed-over window to the agent's workspace by.
dispatched.clear()
seen_windows = iter([[], [], [win("0xwriter", workspace="special:agent")]])
hypr.windows = lambda: next(seen_windows, [win("0xwriter", workspace="special:agent")])
workspace.launch(["libreoffice", "--writer"], True, timeout=5)
import re
assert re.search(r"env OMARCHY_AGENT_LAUNCH=\d+ libreoffice --writer", dispatched[0][0]), dispatched

# A hidden launch of a program already running is refused; an app already on the agent's workspace says so,
# and a second hidden Chromium on the agent's workspace is refused rather than timing out.
workspace.shutil.which = real_which
hypr.windows = lambda: [win("0xrun", workspace=1, pid=os.getpid())]
try:
  workspace.launch([os.path.basename(os.readlink("/proc/self/exe"))], True, timeout=0.05)
  raise AssertionError("a hidden launch of a running program should be refused")
except ComputerError as e:
  assert "person's screen" in str(e), str(e)
hypr.windows = lambda: [
  win("0xperson", workspace=1, pid=os.getpid()),
  win("0xagent", workspace="special:agent", pid=os.getpid()),
]
try:
  workspace.launch([os.path.basename(os.readlink("/proc/self/exe"))], True, timeout=0.05)
  raise AssertionError("a hidden launch of a program already on special:agent should be refused")
except ComputerError as e:
  assert "agent's workspace" in str(e) and "person's screen" not in str(e), str(e)
# The agent browser's own Chromium is no running copy a hidden Chromium launch would open in.
hypr.windows = lambda: [win("0xbrowser", workspace="special:agent", pid=os.getpid(), **{"class": "omarchy-browser"})]
assert workspace._running(os.path.basename(os.readlink("/proc/self/exe")), agent_only=True) is None
real_runs_program = workspace._runs_program
workspace.shutil.which = lambda cmd: f"/usr/bin/{cmd}"
workspace._runs_program = lambda pid, prog: pid == 42
hypr.windows = lambda: [win("0xchr", workspace="special:agent", pid=42, **{"class": "chromium"})]
try:
  workspace.launch(["chromium", "https://example.com"], True, timeout=0.05)
  raise AssertionError("a second hidden Chromium on special:agent should be refused")
except ComputerError as e:
  assert "agent's workspace" in str(e), str(e)
workspace._runs_program = real_runs_program
# Running without a window, as an app resident in the tray, counts too.
workspace.shutil.which = real_which
hypr.windows = lambda: []
assert workspace._running(os.path.basename(os.readlink("/proc/self/exe")))["title"] == "running without a window"
assert workspace._running("no-such-program-anywhere") is None
assert workspace._running("python3") is None or workspace._running("python3")["title"] != "running without a window"
dispatched.clear()

# Two launches at once run one after the other, so neither takes the other's window.
import contextlib, tempfile
os.environ["XDG_RUNTIME_DIR"] = tempfile.mkdtemp()
inside, overlapped = [0], [False]
def fake_launch(argv, hidden, timeout):
  inside[0] += 1
  overlapped[0] |= inside[0] > 1
  _time.sleep(0.2)
  inside[0] -= 1
  return {"window": None}
import time as _time
real_launch_, workspace._launch = workspace._launch, fake_launch
workspace.time.sleep = real_sleep
threads = [threading.Thread(target=workspace.launch, args=(["omawrite"], False)) for _ in range(2)]
[t.start() for t in threads]; [t.join() for t in threads]
assert not overlapped[0], "launches overlapped"
workspace._launch = real_launch_
# The check for a running copy is made under the lock, so a launch that finished just before counts.
held, checked_held = [False], []
real_lock_, real_running_ = workspace._one_launch_at_a_time, workspace._running
workspace.shutil.which = lambda cmd: f"/usr/bin/{cmd}"
@contextlib.contextmanager
def watched_lock():
  held[0] = True
  yield
  held[0] = False
workspace._one_launch_at_a_time = watched_lock
workspace._running = lambda program, **kwargs: checked_held.append(held[0]) or {"class": "x", "title": "y"}
try:
  workspace.launch(["omawrite"], True, timeout=0.05)
except ComputerError:
  pass
assert checked_held == [True], checked_held
workspace._one_launch_at_a_time, workspace._running, workspace.shutil.which = real_lock_, real_running_, real_which
workspace.time.sleep = lambda s: None

real_shown_on_b, real_run_b = workspace.shown_on, workspace.subprocess.run
# ask passes --body-text so messages with flags or markup stay plain text, and targets omarchy-agent-computer.
asked_cmds = []
dismiss_request = ["omarchy-shell", "-q", "notifications", "dismissId", "42"]
def record_request(argv, **kwargs):
  if argv[0] == "busctl":
    return workspace.subprocess.CompletedProcess(argv, 0, "server")
  asked_cmds.append(argv)
  return workspace.subprocess.CompletedProcess(argv, 0, "42\n")
workspace.subprocess.run = record_request
workspace.agent = lambda: ("\ue905", "Codex")
states = iter([True, False, True, False])  # already up, put away, shown for this, put away
workspace.shown_on = lambda: "eDP-1" if next(states) else None
assert workspace.ask("--sticky <Sign & in>", True, 60)["answered"] is True
assert "-p" in asked_cmds[0] and "--body-text" in asked_cmds[0] and "omarchy-agent-computer" in asked_cmds[0], asked_cmds[0]
assert asked_cmds[-1] == dismiss_request, "a request nobody waits on must not stay up"
states = iter([True, True, False] + [False] * 1000)  # already up, then only put away
real_monotonic, workspace.time.monotonic = workspace.time.monotonic, iter(range(0, 10000)).__next__
asked_cmds.clear()
assert workspace.ask("Sign in", True, 5)["answered"] is False
assert asked_cmds[-1] == dismiss_request, asked_cmds
asked_cmds.clear()
workspace._dismiss(("previous server", "42"))
assert not asked_cmds, "a restarted shell can reuse the id for another notification"
# borrow asks to lend the screen and returns once the agent's workspace is up, or at the timeout with nothing lent.
asked_cmds.clear()
states = iter([False, False, True])
assert workspace.borrow("draw the chart", 60) == {"borrowed": True, "reason": "draw the chart"}
assert "Lend" in asked_cmds[0] and "show" in asked_cmds[0] and "\ue905" in asked_cmds[0], asked_cmds
assert asked_cmds[-1] == dismiss_request, asked_cmds  # not left over the window
states = iter([False] * 1000)
asked_cmds.clear()
assert workspace.borrow("draw the chart", 5)["borrowed"] is False
assert asked_cmds[-1] == dismiss_request, asked_cmds  # no Lend left to press
asked_cmds.clear()
states = iter([True])
assert workspace.borrow("draw the chart", 5)["borrowed"] is True and asked_cmds == [], asked_cmds  # already up: lent
# A stopped request must leave no Lend button.
states = iter([False, False])
previous = workspace.signal.getsignal(workspace.signal.SIGTERM)
with patch.object(workspace.time, "sleep", side_effect=lambda _: workspace.signal.raise_signal(workspace.signal.SIGTERM)):
  try:
    workspace.borrow("draw the chart", 5)
    assert False, "borrow ignored SIGTERM"
  except SystemExit as e:
    assert e.code == 143
assert asked_cmds[-1] == dismiss_request and workspace.signal.getsignal(workspace.signal.SIGTERM) == previous
states = iter([False, True, False])
with patch.object(workspace, "_dismiss", side_effect=OSError):
  assert workspace.ask("Sign in", True, 5)["answered"] is True
# Without --foreground the pointer moves only while the screen is lent, and only over the agent's own windows.
real_click, real_drag, real_windows_b = pointer.click, pointer.drag, hypr.windows
clicked = []
pointer.click = lambda x, y, *rest: clicked.append((x, y)) or {"clicked": {"x": x, "y": y, "button": "left", "count": 1}}
pointer.drag = lambda *a: clicked.append(a) or {"dragged": {}}
canvas = {"address": "0xc", "class": "gimp", "title": "Chart", "workspace": hypr.AGENT_WORKSPACE, "visible": True,
          "x": 100, "y": 100, "width": 400, "height": 300, "focused": False, "xwayland": False}
pip = {"address": "0xp", "class": "mpv", "title": "PiP", "workspace": "1", "visible": True, "pinned": True,
       "x": 450, "y": 100, "width": 100, "height": 60, "focused": False, "xwayland": False}  # the person's, over it
beside = {**canvas, "address": "0xd", "x": 560, "width": 340}  # another of the agent's, past a gap
hypr.windows = lambda: [canvas, beside, pip]
for lent, argv, refused in ((False, ["click", "150", "150"], "borrow"), (True, ["click", "50", "50"], "not on one of your windows"),
                            (True, ["drag", "150", "150", "700", "150"], "not on one of your windows"),  # crosses the gap
                            (True, ["scroll", "3"], "x and y"), (True, ["scroll", "3", "150"], "both x and y"),
                            (True, ["click", "470", "120"], "not on one of your windows")):
  workspace.shown_on = lambda: "eDP-1" if lent else None
  try:
    cli.run(argv[0], argv[1:])
    raise AssertionError(f"{argv} should be refused")
  except (ComputerError, Usage) as e:
    assert refused in str(e) and clicked == [], (argv, str(e), clicked)
workspace.shown_on = lambda: "eDP-1"
cli.run("click", ["150", "150"])
cli.run("drag", ["150", "150", "450", "350"])
assert clicked[0] == (150, 150) and clicked[1][:6] == (150, 150, 450, 350, "left", 12) and callable(clicked[1][6]), clicked
pointer.click, pointer.drag = real_click, real_drag
# A lent scroll or drag stops once the person takes the screen back, between notches or steps.
class FakePointer:
  def __init__(self): self.sent = []
  def move_to(self, x, y, layout): self.sent.append(("move", round(x), round(y)))
  def scroll(self, n, horizontal=False): self.sent.append(("scroll", n))
  def button(self, code, pressed): self.sent.append(("button", pressed))
  def close(self): pass
real_session, real_psleep, real_cursor, real_monitors_p = pointer._session, pointer.time.sleep, hypr.cursor, hypr.monitors
fake = FakePointer()
pointer._session, pointer.time.sleep = lambda: (fake, {"x": 0, "y": 0, "width": 1280, "height": 800}), lambda s: None
hypr.monitors = lambda: [{"x": 0, "y": 0, "width": 1280, "height": 800}]
def cursor_at_last_move():
  _, x, y = next(event for event in reversed(fake.sent) if event[0] == "move")
  return {"x": x, "y": y}
hypr.cursor = cursor_at_last_move
with patch.object(hypr, "cursor", return_value={"x": 145, "y": 150}):
  try:
    pointer.move(150, 150)
    raise AssertionError("a move must report when the pointer did not reach the target")
  except ComputerError as error:
    assert "left the target" in str(error), error
fake.sent.clear()
with patch.object(hypr, "monitors", return_value=[
  {"x": 0, "y": 0, "width": 300, "height": 800},
  {"x": 400, "y": 0, "width": 880, "height": 800},
]):
  try:
    pointer.drag(150, 150, 350, 150)
    raise AssertionError("a drag must refuse a drop in the monitor gap")
  except Usage as error:
    assert "end on a monitor" in str(error) and not fake.sent, (error, fake.sent)
answers = iter([True, True, True, False])
try:
  pointer.scroll(5, 150, 150, allowed=lambda: next(answers))
  raise AssertionError("a scroll should stop when the screen is taken back")
except ComputerError as e:
  assert "took the screen back" in str(e) and [s for s in fake.sent if s[0] == "scroll"] == [("scroll", 1)] * 2, fake.sent
fake.sent.clear()
answers = iter([True, True, True, False])
try:
  pointer.drag(150, 150, 450, 150, steps=4, allowed=lambda: next(answers))
  raise AssertionError("a drag should stop when the screen is taken back")
except ComputerError:
  assert fake.sent[-1] == ("button", False) and len([s for s in fake.sent if s[0] == "move"]) == 2, fake.sent  # released
fake.sent.clear()
positions = iter([{"x": 150, "y": 150}, {"x": 150, "y": 150}, {"x": 151, "y": 151}])
hypr.cursor = lambda: next(positions)
try:
  pointer.drag(150, 150, 450, 150, steps=4)
  raise AssertionError("a drag must yield if someone moves the shared pointer")
except ComputerError as e:
  assert "The pointer moved" in str(e) and fake.sent == [("move", 150, 150), ("button", True), ("button", False)], fake.sent
fake.sent.clear()
positions = iter([{"x": 150, "y": 150}] * 3 + [{"x": 200, "y": 175}] * 3)
hypr.cursor = lambda: next(positions)
with patch.object(hypr, "monitors", return_value=[{"x": 0, "y": 0, "width": 1280, "height": 800}]):
  try:
    pointer.drag(150, 150, 450, 150, steps=4)
    raise AssertionError("a takeover just after a drag step must stop the drag")
  except ComputerError as error:
    assert "left the target" in str(error) and fake.sent == [
      ("move", 150, 150), ("button", True), ("move", 225, 150), ("button", False)
    ], fake.sent
pointer._session, pointer.time.sleep, hypr.cursor, hypr.monitors = real_session, real_psleep, real_cursor, real_monitors_p
# A hidden window with no accessibility tree needs the screen, and says so.
canvas["visible"] = False
assert "borrow" in a11y._hint(canvas) and "borrow" not in a11y._hint({**canvas, "visible": True})
assert "--force-renderer-accessibility" in a11y._hint({**canvas, "class": "chromium"})  # the root cause stays first
# Keys that changed nothing in a hidden window point at press --text and borrow; in a shown one they do not.
real_act, real_changes = cli._act, a11y.changes
cli._act = lambda verb, a: {"keys": a.combos, "_acted_on": canvas}
a11y.changes = lambda *rest: {"window": canvas, "new": [], "gone": [], "same": 4}
cli._act = lambda verb, a: {"typed": 5, "_acted_on": canvas}
assert "borrow" in cli.run("type", ["hello"])[0]["changes"]["note"]
cli._act = lambda verb, a: {"keys": a.combos, "_acted_on": canvas}
assert "note" not in cli.run("key", ["ctrl+s"])[0]["changes"]  # a shortcut may rightly change nothing
cli._act = lambda verb, a: {"typed": 5, "_acted_on": canvas}
canvas["visible"] = True
assert "note" not in cli.run("type", ["hello"])[0]["changes"]
a11y.changes = lambda *rest: {"window": canvas, "new": [{"n": 1}], "gone": [], "same": 4}
canvas["visible"] = False
assert "note" not in cli.run("type", ["hello"])[0]["changes"]
cli._act, a11y.changes, hypr.windows = real_act, real_changes, real_windows_b
workspace.shown_on, workspace.subprocess.run = real_shown_on_b, real_run_b
workspace.time.sleep = real_sleep
workspace.time.monotonic = real_monotonic
hypr.dispatch = real_dispatch

# After an action on the agent's window, the report stays on it while the person switches their own windows,
# and follows only a window that opened on the agent's workspace.
agent_w = win("0xf", workspace="special:agent", visible=False, pid=1)
person_c = win("0xc", focused=True)
a11y.Target = lambda w: (lambda t: (t.window.update(w), t)[1])(fake_target(Tree("frame", "Fake", Tree("push button", "Save"))))
hypr.windows = lambda: [person_c, agent_w]
report = a11y.changes(agent_w, win("0xa"), {"0xf", "0xa", "0xc"})
assert report["window"]["address"] == "0xf" and not report.get("moved"), report
stranger = win("0xs", workspace="special:agent", visible=True, pid=2)  # the person's own, opened there meanwhile
hypr.windows = lambda: [person_c, agent_w, stranger]
report = a11y.changes(agent_w, win("0xa"), {"0xf", "0xa", "0xc"})
assert report["window"]["address"] == "0xf" and not report.get("moved"), report
dialog = win("0xd", workspace="special:agent", visible=False, pid=1, floating=True)
same_app = win("0xe", workspace="special:agent", visible=True, pid=1)  # the person's new window of the same app
hypr.windows = lambda: [person_c, agent_w, same_app]
report = a11y.changes(agent_w, win("0xa"), {"0xf", "0xa", "0xc"})
assert report["window"]["address"] == "0xf" and not report.get("moved"), report
hypr.windows = lambda: [person_c, agent_w, dialog]
report = a11y.changes(agent_w, win("0xa"), {"0xf", "0xa", "0xc"})
assert report["window"]["address"] == "0xd" and report.get("moved"), report
for f in capture.controls_file("0xf"), capture.controls_file("0xd"), capture.controls_file():
  f.unlink(missing_ok=True)
a11y.Target = real_target

# Nothing on the agent's workspace is clicked, even while it is shown.
hypr.covering, hypr.focus = lambda *a, **k: None, lambda w: None
agent_click = fake_target(Tree("frame", "Fake"))
agent_click.window = win("0xf", workspace="special:agent", visible=True, focused=True)
try:
  a11y._pointer_click(agent_click, {"name": "Go", "center": {"x": 50, "y": 50}}, "has no action")
  raise AssertionError("a click on the agent's workspace should be refused")
except ComputerError as e:
  assert "where nothing is clicked" in str(e)
# A pointer fallback rechecks the window inside the pointer driver, after it starts preparing the click.
shown_w = win("0xf", workspace=1, visible=True, focused=True)
looks = iter([[shown_w], [win("0xf", workspace=1, visible=False)]])
hypr.windows = lambda: next(looks)
real_covering, real_focus, real_click = hypr.covering, hypr.focus, a11y.pointer.click
hypr.covering, hypr.focus = lambda *a, **k: None, lambda w: None
a11y.pointer.click = lambda x, y, *, guard: guard()
clicked_target = fake_target(Tree("frame", "Fake"))
clicked_target.window = dict(shown_w)
try:
  a11y._pointer_click(clicked_target, {"name": "Go", "center": {"x": 50, "y": 50}}, "has no action")
  raise AssertionError("a click on a window that left the screen should be refused")
except ComputerError as e:
  assert "nothing was clicked" in str(e)
hypr.covering, hypr.focus, a11y.pointer.click = real_covering, real_focus, real_click

# Hidden Qt Quick windows have no activeFocusItem until a control holds focus internally: focus_for_keys
# focuses a sole non-secret editable field, leaves existing focus alone, refuses ambiguous multi-field
# typing, and press on an editable field uses its Set Focus action instead of failing to click.
class QtField(Tree):
  def __init__(self, name="", role="text", focused=False, actions=("Set Focus",)):
    super().__init__(role, name, text="")
    self.focused, self.actions = focused, list(actions)
  def get_interfaces(self):
    return ["Text", "EditableText", "Action", "Component"]
  def get_state_set(self):
    held = (St.SHOWING, St.ENABLED, St.SENSITIVE, St.FOCUSABLE, St.EDITABLE) + ((St.FOCUSED,) if self.focused else ())
    return type("States", (), {"contains": lambda _, s: s in held})()
  def clear_cache(self): pass

class FakeQtAtspi:
  StateType = St
  class Action:
    get_n_actions = staticmethod(lambda node: len(getattr(node, "actions", [])))
    get_action_name = staticmethod(lambda node, i: node.actions[i])
    @staticmethod
    def do_action(node, i):
      if node.actions[i].lower() == "set focus":
        node.focused = True
        return True
      return False
  class Text:
    get_character_count = staticmethod(lambda node: len(node.text or ""))
    get_text = staticmethod(lambda node, start, end: (node.text or "")[start:end])

real_atspi_, real_app_for_, real_target_, real_find_ = a11y._atspi, a11y._app_for, a11y.Target, hypr.find
a11y._atspi = FakeQtAtspi
a11y._app_for = lambda pid, wait: type("App", (), {"get_toolkit_name": lambda self: "Qt"})()
qt_win = win("0xqt", workspace="special:agent", visible=False, pid=1, **{"class": "omawrite"})
hypr.find = lambda q, *rest: qt_win

sole = QtField("")
a11y.Target = lambda w: (lambda t: (t.window.update(qt_win), t)[1])(fake_target(Tree("frame", "Write", sole)))
a11y.focus_for_keys(qt_win, typing=True)
assert sole.focused, "sole editable field in hidden Qt window should take focus before keys"

no_focus = QtField("Draft", actions=())
a11y.Target = lambda w: (lambda t: (t.window.update(qt_win), t)[1])(fake_target(Tree("frame", "Write", no_focus)))
try:
  a11y.focus_for_keys(qt_win, typing=True)
  raise AssertionError("typing should stop if the only field cannot take focus")
except ComputerError as e:
  assert "Could not focus" in str(e), str(e)

first, second = QtField("First"), QtField("Second", focused=True)
a11y.Target = lambda w: (lambda t: (t.window.update(qt_win), t)[1])(fake_target(Tree("frame", "Form", first, second)))
a11y.focus_for_keys(qt_win, typing=True)
assert not first.focused and second.focused, "already-focused control should keep focus"

f1, f2 = QtField("Username"), QtField("Password", role="password text", actions=())
a11y.Target = lambda w: (lambda t: (t.window.update(qt_win), t)[1])(fake_target(Tree("frame", "Login", f1, f2)))
try:
  a11y.focus_for_keys(qt_win, typing=True)
  raise AssertionError("two unfocused editable fields should not guess which to type into")
except ComputerError as e:
  assert "press one first" in str(e), str(e)
assert not f1.focused and not f2.focused

secret_only = QtField("Password", role="password text")
a11y.Target = lambda w: (lambda t: (t.window.update(qt_win), t)[1])(fake_target(Tree("frame", "Auth", secret_only)))
a11y.focus_for_keys(qt_win, typing=True)
assert not secret_only.focused, "a sole secret field must not be auto-focused"

# press on an editable field with only Set Focus focuses it without needing a pointer click.
f1, f2 = QtField("First"), QtField("Second")
a11y.Target = lambda w: (lambda t: (t.window.update(qt_win), t)[1])(fake_target(Tree("frame", "Form", f1, f2)))
pressed = a11y.press("Second", "omawrite")
assert pressed["via"] == "focus" and f2.focused and not f1.focused, pressed

# A toolkit can accept a focus request without leaving the field focused.
field = QtField("Search")
field.get_interfaces = lambda: ["Text", "Action", "Component"]
visible_form = fake_target(Tree("frame", "Form", field))
visible_form.window.update(qt_win, visible=True, workspace=1)
a11y.Target = lambda w: visible_form

def click_field(*args):
  field.focused = True

def send_fill(combos, value, window, *, ready, recheck):
  ready()
  field.text = value

with (patch.object(a11y, "Changes") as changes,
      patch.object(FakeQtAtspi.Action, "do_action", return_value=True) as request_focus,
      patch.object(hypr, "focus") as focus_window, patch.object(hypr, "active_address", return_value=qt_win["address"]),
      patch.object(a11y, "_pointer_click", side_effect=click_field) as click,
      patch.object(keyboard, "send", side_effect=send_fill) as send_keys):
  changes.return_value.__enter__.return_value.until.side_effect = lambda ready, seconds: ready()
  for text_with_keys in ("first\nsecond", "first\rsecond", "first\tsecond"):
    try:
      a11y.press("Search", "omawrite", text=text_with_keys)
      raise AssertionError("a keyboard fill must not send submission or focus keys")
    except Usage as error:
      assert "line breaks or tabs" in str(error), error
  focus_window.assert_not_called()
  click.assert_not_called()
  send_keys.assert_not_called()
  filled = a11y.press("Search", "omawrite", text="night light")
  request_focus.assert_called_once_with(field, 0)
  click.assert_called_once()
  assert filled["via"] == "keyboard" and filled["filled"]["value"] == "night light", filled
a11y._atspi, a11y._app_for, a11y.Target, hypr.find = real_atspi_, real_app_for_, real_target_, real_find_

# Hyprland sends addressed keys in group 0 even when a different layout is active on the keyboard.
real_layout, real_query, real_dispatch = keyboard.hyprland_layout, hypr.query, hypr.dispatch_all
keyboard.hyprland_layout = lambda: {"layout": "us,ru"}
hypr.query = lambda what: {"keyboards": [{"main": True, "active_layout_index": 1}]}
sent = []
def collect_keys(keys, *, chunk, ready):
  ready()
  sent.extend(keys)

hypr.dispatch_all = collect_keys
keyboard.send_to({"address": "0xa"}, ["Return", "Tab", "Escape"], "a")
assert [int(call.split('code:')[1].split('"')[0]) for call in sent] == [36, 36, 23, 23, 9, 9, 38, 38], sent
try:
  keyboard.send_to({"address": "0xa"}, [], "ф")
  raise AssertionError("a character only in the second group must be refused")
except ComputerError as e:
  assert "no key for" in str(e), str(e)
# Keys addressed to an XWayland window go to the focused one when that is XWayland too: refused then.
sent.clear()
hypr.query = lambda what: {"address": "0xperson", "class": "steam", "xwayland": True} if what == "activewindow" else {"keyboards": []}
try:
  keyboard.send_to({"address": "0xa", "class": "wine", "xwayland": True}, ["Return"])
  raise AssertionError("keys to an XWayland window while an XWayland one has focus should be refused")
except ComputerError as e:
  assert "XWayland" in str(e) and sent == [], (str(e), sent)
hypr.query = lambda what: {"address": "0xperson", "xwayland": False} if what == "activewindow" else {"keyboards": []}
keyboard.send_to({"address": "0xa", "class": "wine", "xwayland": True}, ["Return"])
assert len(sent) == 2, sent
keyboard.hyprland_layout, hypr.query, hypr.dispatch_all = real_layout, real_query, real_dispatch

# Bare screenshot without --foreground captures the agent's window rather than the person's monitor.
real_grim_, real_clients_, real_monitors_, real_find_cap = capture._grim, hypr.clients, hypr.monitors, hypr.find
cap_calls = []
def fake_grim(args, out):
  cap_calls.append(args)
  open(out, "wb").write(b"\x89PNG\r\n\x1a\n" + b"\0\0\0\rIHDR" + struct.pack(">II", 100, 100) + b"\0" * 8)
capture._grim = fake_grim
hypr.find = lambda q, *rest: win("0xag", workspace="special:agent", visible=False, **{"class": "omawrite"})
hypr.clients = lambda: [{"address": "0xag", "stableId": "stable-1"}]
hypr.monitors = lambda: [{"name": "eDP-1", "x": 0, "y": 0, "width": 100, "height": 100, "scale": 1, "focused": True}]
hypr.FOREGROUND = False
res = capture.screenshot()
assert res["window"]["address"] == "0xag" and "-T" in cap_calls[-1], (res, cap_calls)
hypr.FOREGROUND = True
res = capture.screenshot()
assert res["monitor"] == "eDP-1" and "-o" in cap_calls[-1], (res, cap_calls)
capture._grim, hypr.clients, hypr.monitors, hypr.find = real_grim_, real_clients_, real_monitors_, real_find_cap

# focus_for_keys also runs when special:agent is visible but unfocused (e.g. Super+U on another monitor).
focused_checks = []
real_focus_keys = a11y.focus_for_keys
real_send_to_, keyboard.send_to = keyboard.send_to, lambda w, c, t=None, **k: {"typed": len(t or "")}
real_find_cli = hypr.find
a11y.focus_for_keys = lambda w, typing=False: focused_checks.append((w["address"], typing))
hypr.find = lambda q, *rest: win("0xvis", workspace="special:agent", visible=True, focused=False, **{"class": "omawrite"})
cli.run("type", ["hi", "--no-changes"])
assert focused_checks == [("0xvis", True)], focused_checks
a11y.focus_for_keys, keyboard.send_to, hypr.find = real_focus_keys, real_send_to_, real_find_cli

# Long runs of keys go to Hyprland in chunks that fit in one argument.
batches = []
real_run, hypr.subprocess.run = hypr.subprocess.run, lambda argv, **k: batches.append(argv[2].count("dispatch ")) or type("P", (), {"returncode": 0, "stdout": "ok\n" * argv[2].count("dispatch "), "stderr": ""})()
hypr.dispatch_all(["hl.dsp.no_op()"] * 450)
assert batches == [200, 200, 50], batches
batches.clear()
with patch.object(keyboard, "resolve_window_keys", return_value=[("", 36)] * 40):
  def still_allowed():
    if batches:
      raise ComputerError("The sequence window left the agent's workspace")
  try:
    keyboard.send_to({"address": "0xa"}, [], "long input", ready=still_allowed)
    raise AssertionError("addressed input continued after the sequence lost its window")
  except ComputerError as error:
    assert "left the agent's workspace" in str(error) and batches == [64], (error, batches)
hypr.subprocess.run = real_run

assert text.render("show", {"agent_workspace": "shown"}) == "agent workspace shown"
assert text.render("launch", {"launched": "omawrite", "window": agent_win}).startswith("launched omawrite\n0xagent omawrite")
assert text.render("ask", {"asked": "Sign in", "answered": True}) == "asked: Sign in\nthe person looked at the agent workspace and left it"

# The agent's desktop: the verbs that act on apps enter it unless given --foreground, and there it is an ordinary
# screen to them; the person's Hyprland keeps show, hide, ask and borrow. Where it cannot run, nothing changes.
from omarchy_computer import desktop
entered, seen_foreground = [], []
real_enter, real_run_ = desktop.enter, cli._run
desktop.enter = lambda: entered.append(True) or True
from omarchy_computer import a11y as _a11y
hints = []
cli._run = lambda verb, a: seen_foreground.append((verb, hypr.FOREGROUND)) or hints.append(_a11y._window_command("controls")) or ({}, False)
for args in (["windows"], ["controls"], ["click", "1", "2"], ["launch", "foot"], ["windows", "--foreground"],
             ["click", "1", "2", "--foreground"], ["show"], ["hide"], ["ask", "hi"], ["borrow", "x"]):
  cli.run(args[0], args[1:])
assert len(entered) == 4, entered
assert [f for _, f in seen_foreground[:6]] == [True] * 6, seen_foreground
# What a hint tells the agent to run next stays in its desktop, and on the person's screen only when it was there.
assert "--foreground" not in hints[0] and "--foreground" in hints[4], hints
assert hypr.FOREGROUND and not hypr.DESKTOP, "a library caller drives the person's screen, as before"
desktop.enter = lambda: False
seen_foreground.clear()
cli.run("click", ["1", "2"])
assert seen_foreground == [("click", False)], seen_foreground
desktop.enter, cli._run = real_enter, real_run_
# In the desktop a launch has no hidden-workspace rules, and a Chromium still gets its own profile.
dispatched.clear()
seen_windows = iter([[], [], [win("0xnested", workspace=1)]])
hypr.windows, hypr.dispatch = lambda: next(seen_windows, [win("0xnested", workspace=1)]), lambda *a: dispatched.append(a)
real_which = workspace.shutil.which
workspace.shutil.which = lambda cmd: f"/usr/bin/{cmd}"
assert workspace.launch(["chromium"], False, timeout=5, own_profile=True)["window"]["address"] == "0xnested"
assert "special:agent" not in dispatched[0][0] and "--user-data-dir=" in dispatched[0][0], dispatched
workspace.shutil.which = real_which

# Off by the environment, the desktop is never started.
assert os.environ["OMARCHY_AGENT_DESKTOP"] == "0" and desktop.enter() is False
# Only a Hyprland started with desktop.lua for this login counts as the agent's desktop, never the person's own.
import subprocess as _sp
def desktop_process(host):
  return _sp.Popen(["sh", "-c", "echo ready; read _", str(desktop.CONFIG)], stdin=_sp.PIPE, stdout=_sp.PIPE,
                   env={**os.environ, "OMARCHY_AGENT_HOST": host})

with desktop_process("person") as mine, desktop_process("another") as theirs:
  assert mine.stdout.readline() == theirs.stdout.readline() == b"ready\n"
  listed = [{"instance": "person", "pid": mine.pid}, {"instance": "nested", "pid": mine.pid, "wl_socket": "wayland-2"},
            {"instance": "other-login", "pid": theirs.pid}, {"instance": "plain", "pid": os.getpid()}, {"instance": "odd"}]
  os.environ["HYPRLAND_INSTANCE_SIGNATURE"] = "person"
  with patch.object(desktop.subprocess, "run", return_value=_sp.CompletedProcess([], 0, _json.dumps(listed))):
    ours = desktop._ours()
    assert [i["instance"] for i in ours] == ["nested"], ours
# It is up only while that instance serves the saved socket with an output, and the saved state never names
# the person's own Hyprland, socket or bus.
state = desktop._state(); state.mkdir(exist_ok=True)
env = {"HYPRLAND_INSTANCE_SIGNATURE": "nested", "WAYLAND_DISPLAY": "wayland-2", "DBUS_SESSION_BUS_ADDRESS": "unix:path=/x"}
os.environ.update(WAYLAND_DISPLAY="wayland-1", DBUS_SESSION_BUS_ADDRESS="unix:path=/person")
real_width, real_ours, widths = desktop._monitor_width, desktop._ours, {"nested": 1280}
desktop._monitor_width = lambda instance: widths.get(instance, 0)
desktop._ours = lambda: [{"instance": "nested", "wl_socket": "wayland-2"}]
saved = lambda value: (state / "env.json").write_text(value if isinstance(value, str) else _json.dumps(value))
saved(env)
assert desktop._running() == env
for forged in ({"HYPRLAND_INSTANCE_SIGNATURE": "person"}, {"WAYLAND_DISPLAY": "wayland-1"},
               {"DBUS_SESSION_BUS_ADDRESS": "unix:path=/person"}, {"WAYLAND_DISPLAY": "wayland-3"}):
  saved({**env, **forged})
  assert desktop._running() is None, forged
for broken in ("[]", "{}", "not json", _json.dumps({"HYPRLAND_INSTANCE_SIGNATURE": "nested"})):
  saved(broken)
  assert desktop._running() is None, broken
saved(env)
widths["nested"] = 0
assert desktop._running() is None, "a desktop with no output is not up"
widths["nested"] = 1280
desktop._ours = lambda: []
assert desktop._running() is None, "a desktop another login started, or none at all, is not this one's"
# One that does not come up is asked to exit, and only one that had no output to draw on is not tried again
# that login, since each try costs seconds.
(state / "env.json").unlink()
exits = []
real_hyprctl, real_command = desktop._hyprctl, desktop._command
started = iter([])
desktop._ours = lambda: next(started, [{"instance": "stuck"}])
desktop._hyprctl = lambda instance, *args: exits.append((instance, args))
desktop._command = lambda: ["Hyprland"]
real_dsleep, desktop.time.sleep = desktop.time.sleep, lambda s: None
widths = {"stuck": 1280}
dispatched.clear()
started = iter([[]])
assert desktop.start(timeout=0.01) is None
started = iter([[]])
assert desktop.start(timeout=0.01) is None
assert len(dispatched) == 2, "a desktop that drew but did not get ready is tried again"
widths = {}
dispatched.clear(); exits.clear()
started = iter([[]])
assert desktop.start(timeout=0.01) is None
assert len(dispatched) == 1 and "special:agent silent" in dispatched[0][0], dispatched
assert exits == [("stuck", ("dispatch", "hl.dsp.exit()"))], exits
assert desktop.start(timeout=0.01) is None and len(dispatched) == 1, "tried again in the same login"
os.environ["HYPRLAND_INSTANCE_SIGNATURE"] = "next-login"
exits.clear()
desktop.start(timeout=0.01)
assert len(dispatched) == 2, "a new login tries again"
assert exits == [], "a desktop already running before the start is not the failed one, and is left alone"
desktop._hyprctl, desktop._command, desktop.time.sleep, desktop._ours = real_hyprctl, real_command, real_dsleep, real_ours
desktop._monitor_width = real_width
# Its command line carries the person's keyboard layout, and runs on a bus of its own.
real_option = desktop._option
desktop._option = lambda name: {"input:kb_layout": "dk", "input:kb_options": "ctrl:nocaps"}.get(name, "")
line = desktop._command()
assert "OMARCHY_AGENT_KB_LAYOUT=dk" in line and "OMARCHY_AGENT_KB_OPTIONS=ctrl:nocaps" in line, line
assert line[line.index("dbus-run-session") + 1] == "--" and str(desktop.CONFIG) in line, line
# Its exit cannot speak for the person's compositor unit, whose notify socket it would otherwise inherit.
import os, subprocess
prefix = line[:line.index("dbus-run-session")]
seen = subprocess.run(prefix + ["sh", "-c", 'echo "${NOTIFY_SOCKET-unset}"'], capture_output=True, text=True,
                      env={**os.environ, "NOTIFY_SOCKET": "/run/user/1000/systemd/notify"}).stdout.strip()
assert seen == "unset", seen
desktop._option = real_option
PY

pass "omarchy agent computer parses, maps and speaks the pointer protocol"

mkdir -p "$TMP_ROOT/data/applications"
cat >"$TMP_ROOT/data/applications/Encoded.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Encoded
Exec=omarchy-launch-webapp "https://example.com/s?q=a%%20b%%2520"
DESKTOP
cat >"$TMP_ROOT/data/applications/CustomWeb.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Web app with custom flags
Exec=omarchy-launch-webapp https://example.com --incognito
DESKTOP
cat >"$TMP_ROOT/data/applications/Editor.desktop" <<'DESKTOP'
[Desktop Entry]
Type=Application
Name=Editor
Exec=nvim %F
Terminal=true
DESKTOP
XDG_DATA_HOME="$TMP_ROOT/data" PYTHONPATH="$ROOT/default/computer" /usr/bin/python3 - <<'PY'
from unittest.mock import patch
from omarchy_computer import workspace
from omarchy_computer.errors import ComputerError

with patch("omarchy_computer.browserd.binary", return_value="chromium"):
  assert workspace.desktop_command("Encoded.desktop", True) == ["chromium", "--app=https://example.com/s?q=a%20b%2520"]
  try:
    workspace.desktop_command("CustomWeb.desktop", True)
    raise AssertionError("an unsupported desktop command must not silently drop its flags")
  except ComputerError as error:
    assert "Ask to use the person's screen" in str(error), error
assert workspace.desktop_command("Editor.desktop", True) == ["omarchy-launch-tui", "--app-id=Editor", "nvim"]
PY
pass "private desktop launches preserve web-app URL escapes and wrap terminal applications"

# The agent's desktop relays its notifications to the person's server: labelled as the agent's, without buttons,
# and replacing or closing only its own, never the person's.
if ! command -v dbus-run-session >/dev/null; then
  skip "the agent's desktop relays notifications on a private bus"
else
  if ! output=$(timeout 30 dbus-run-session -- /usr/bin/python3 - "$ROOT/default/computer" 2>&1 <<'PY'
import json, os, subprocess, sys, threading
from gi.repository import Gio, GLib

XML = """<node><interface name="org.freedesktop.Notifications">
<method name="Notify"><arg type="s" direction="in"/><arg type="u" direction="in"/><arg type="s" direction="in"/>
<arg type="s" direction="in"/><arg type="s" direction="in"/><arg type="as" direction="in"/><arg type="a{sv}" direction="in"/>
<arg type="i" direction="in"/><arg type="u" direction="out"/></method>
<method name="CloseNotification"><arg type="u" direction="in"/></method></interface></node>"""
calls, ids = [], iter(range(42, 100))  # 41 is the person's own

def serve(_c, _s, _p, _i, method, args, invocation):
  calls.append([method, *args.unpack()])
  invocation.return_value(GLib.Variant("(u)", (next(ids),)) if method == "Notify" else None)

person = Gio.bus_get_sync(Gio.BusType.SESSION)
person.register_object("/org/freedesktop/Notifications", Gio.DBusNodeInfo.new_for_xml(XML).interfaces[0], serve, None, None)
Gio.bus_own_name_on_connection(person, "org.freedesktop.Notifications", Gio.BusNameOwnerFlags.NONE, None, None)
threading.Thread(target=GLib.MainLoop().run, daemon=True).start()

agent = r"""
import json, threading, time
from gi.repository import Gio, GLib
from omarchy_computer import desktop
desktop._relay_notifications(Gio.bus_get_sync(Gio.BusType.SESSION))
threading.Thread(target=GLib.MainLoop().run, daemon=True).start()
app = Gio.DBusConnection.new_for_address_sync(Gio.dbus_address_get_for_bus_sync(Gio.BusType.SESSION, None),
  Gio.DBusConnectionFlags.AUTHENTICATION_CLIENT | Gio.DBusConnectionFlags.MESSAGE_BUS_CONNECTION, None, None)
def call(method, args, reply=None):
  for _ in range(50):
    try:
      return app.call_sync("org.freedesktop.Notifications", "/org/freedesktop/Notifications", "org.freedesktop.Notifications",
                           method, args, GLib.VariantType(reply) if reply else None, 0, 5000, None)
    except GLib.Error as e:
      if "ServiceUnknown" not in e.message: raise
      time.sleep(0.1)
notify = lambda replaces, summary: call("Notify", GLib.Variant("(susssasa{sv}i)", ("Writer", replaces, "", summary, "body",
  ["open", "Open"], {"urgency": GLib.Variant("y", 2), "transient": GLib.Variant("b", True), "x-app-thing": GLib.Variant("s", "dropped")}, -1)), "(u)").unpack()[0]
own = notify(0, "one")
notify(own, "two")
call("CloseNotification", GLib.Variant("(u)", (own,)))
call("CloseNotification", GLib.Variant("(u)", (own,)))  # closed already: the person's server may give the id to theirs
call("CloseNotification", GLib.Variant("(u)", (41,)))
notify(41, "three")
notify(own, "four")
print(json.dumps(own))
"""
env = {**os.environ, "PYTHONPATH": sys.argv[1], "OMARCHY_AGENT_HOST_BUS": Gio.dbus_address_get_for_bus_sync(Gio.BusType.SESSION, None)}
own = json.loads(subprocess.run(["dbus-run-session", "--", "/usr/bin/python3", "-c", agent], env=env, capture_output=True,
                                text=True, timeout=20, check=True).stdout)
assert own == 42, own
notifies = [c for c in calls if c[0] == "Notify"]
assert [(c[1], c[2], c[4], c[6]) for c in notifies] == [("Writer (agent)", 0, "one", []), ("Writer (agent)", 42, "two", []),
                                                      ("Writer (agent)", 0, "three", []), ("Writer (agent)", 0, "four", [])], notifies
assert all(c[7] == {"urgency": 2, "transient": True} for c in notifies), notifies
assert [c for c in calls if c[0] == "CloseNotification"] == [["CloseNotification", 42]], calls
PY
  ); then
    fail "the agent's desktop relays notifications on a private bus" "$output"
  fi
  pass "the agent's desktop relays notifications on a private bus"
fi
