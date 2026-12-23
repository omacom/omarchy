#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export PATH="$ROOT/bin:$PATH"

TMP_ROOT=$(mktemp -d)
trap 'rm -rf -- "$TMP_ROOT"' EXIT

# Bad arguments are refused with status 2 before anything asks for a phone.
expect_usage() {
  local what=$1 status=0
  shift
  "$@" >/dev/null 2>&1 || status=$?
  (( status == 2 )) || fail "$what should exit 2, got $status"
}
expect_usage "tap with a non-number" omarchy-phone-tap left 10
expect_usage "an incomplete combo" omarchy-phone-key "ctrl+"
expect_usage "an unknown modifier" omarchy-phone-key "hyper+a"
expect_usage "a scroll with no direction" omarchy-phone-scroll sideways
expect_usage "a negative limit" omarchy-phone-controls --limit -5
expect_usage "--no-changes on a verb that takes none" omarchy-phone-controls --no-changes
expect_usage "--enter without --text" omarchy-phone-press Search --enter
pass "phone verbs refuse bad arguments"

# A stand-in adb: one phone over USB, no forwards, and every shell command logged.
mkdir -p "$TMP_ROOT/bin"
cat >"$TMP_ROOT/bin/adb" <<'SH'
#!/bin/bash
echo "$*" >>"$ADB_LOG"
[[ $1 == -s ]] && shift 2
case "$1" in
  devices) printf 'List of devices attached\nfake-1\tdevice\n' ;;
  forward) [[ $2 == --list ]] || echo 0 ;;
  shell) [[ $2 == *"am start"* ]] && echo "Starting: Intent { act=android.intent.action.VIEW dat=${2##* } }" ;;
esac
exit 0
SH
chmod +x "$TMP_ROOT/bin/adb"
printf 'dex' >"$TMP_ROOT/server.dex"

export ADB_LOG="$TMP_ROOT/adb.log" XDG_RUNTIME_DIR="$TMP_ROOT/run" OMARCHY_PHONE_SERVER="$TMP_ROOT/server.dex"
mkdir -p "$XDG_RUNTIME_DIR"

PATH="$TMP_ROOT/bin:$PATH" PYTHONPATH="$ROOT/default/phone" python3 - <<'PY'
import hashlib, hmac, json, os, socket, subprocess, threading
from omarchy_phone import cli, screen
from omarchy_phone.errors import NotFound, PhoneError, Usage

# Keys: Android's names, the ones people say differently, modifiers as meta state, and the shade.
assert cli.parse_key("back") == ("back".upper(), 0)
assert cli.parse_key("recents") == ("APP_SWITCH", 0)
assert cli.parse_key("ctrl+a") == ("A", 0x3000)
assert cli.parse_key("notifications") == ("SHADE", "expand-notifications")
for bad in ("", "ctrl+", "hyper+a", "a b"):
  try:
    cli.parse_key(bad)
    raise AssertionError(f"{bad!r} should be refused")
  except Usage:
    pass

def node(key, parent, cls, bounds, text="", desc="", flags=(), hint="", id=""):
  return {"key": key, "parent": parent, "class": cls, "bounds": bounds, "text": text, "desc": desc,
          "flags": list(flags), "hint": hint, "id": id}

def tree(nodes, windows=None):
  return {"width": 1080, "height": 2400, "nodes": nodes, "windows": windows or [
    {"id": 1, "type": "system", "title": "", "package": "com.android.systemui", "active": False, "focused": False,
     "layer": 1, "bounds": [0, 0, 1080, 63]},
    {"id": 2, "type": "app", "title": "Network", "package": "com.example.settings", "active": True, "focused": True,
     "layer": 0, "bounds": [0, 0, 1080, 2400]}]}

network = tree([
  node("2:1", -1, "android.widget.FrameLayout", [0, 0, 1080, 2400]),
  node("2:2", 0, "androidx.recyclerview.widget.RecyclerView", [0, 200, 1080, 2400], flags=["scrollable"], id="com.example.settings:id/settings_list"),
  node("2:3", 1, "android.widget.LinearLayout", [0, 200, 1080, 400], flags=["clickable"]),
  node("2:4", 2, "android.widget.TextView", [40, 220, 800, 300], text="Airplane mode"),
  node("2:5", 2, "android.widget.Switch", [900, 250, 1040, 350], flags=["checkable", "unchecked", "clickable"]),
  node("2:6", 1, "android.widget.LinearLayout", [0, 400, 1080, 600], flags=["clickable", "disabled"]),
  node("2:7", 5, "android.widget.TextView", [40, 420, 800, 500], text="SIMs"),
  node("2:8", 1, "android.widget.EditText", [40, 600, 1040, 700], text="Search", flags=["editable", "clickable", "hintshown"], hint="Search"),
  node("2:9", 1, "android.widget.EditText", [40, 700, 1040, 800], text="hunter2", flags=["editable", "password"], hint="Wi-Fi password"),
  node("1:1", -1, "android.widget.TextView", [0, 0, 200, 63], text="12:41", flags=["clickable"]),
])

# Controls: the status bar is left out, a list with nothing else to go by is named by its view id,
# a row by its text, its switch by the row, a field
# by its hint with no value while the hint shows, and a password field never shows its text.
state = {}
snap = screen.snapshot(network, state)
lines = [f"{c['n']} {c['role']} {c['name']} {c.get('value')} {c.get('states')}" for c in snap["controls"]]
assert lines == [
  "1 list settings list None None",
  "2 item Airplane mode None None",
  "3 switch Airplane mode None ['unchecked']",
  "4 item SIMs None ['disabled']",
  "5 field Search None None",
  "6 field Wi-Fi password  ['password']",
], lines
assert snap["app"] == {"package": "com.example.settings", "title": "Network"}
assert "hunter2" not in screen.read(network, 10000)

# Numbers last while a control does, and a view showing something else gets a new one.
again = screen.snapshot(network, state)
assert [c["n"] for c in again["controls"]] == [1, 2, 3, 4, 5, 6]
renamed = json.loads(json.dumps(network))
renamed["nodes"][3]["text"] = "Bluetooth"
after = screen.snapshot(renamed, state)
assert [c["n"] for c in after["controls"]][1:3] == [7, 8], [c["n"] for c in after["controls"]]

# Finding: by number, exact name, then part of one; two matches are candidates, never a guess.
snap = screen.snapshot(network, {})
assert screen.find(snap, "5")["name"] == "Search"
assert screen.find(snap, "airplane mode", role="switch")["role"] == "switch"
assert screen.find(snap, "SIM")["name"] == "SIMs"
for query, kind in (("Airplane", NotFound), ("Nothing", NotFound), ("99", NotFound)):
  try:
    screen.find(snap, query)
    raise AssertionError(f"{query} should not match one control")
  except kind:
    pass
try:
  screen.check_pressable(screen.find(snap, "SIMs"))
  raise AssertionError("a disabled control should be refused")
except PhoneError:
  pass
try:
  screen.require_unlocked({"locked": True, "secure": True})
  raise AssertionError("a secure lock screen should be refused")
except PhoneError:
  pass
screen.require_unlocked({"locked": True, "secure": False})
try:
  screen.require_unlocked({})
  raise AssertionError("a phone that did not say whether it is locked should be taken as locked")
except PhoneError:
  pass

# Changes: what is new, changed or gone on the same screen, and the whole listing on another.
toggled = json.loads(json.dumps(network))
toggled["nodes"][4]["flags"] = ["checkable", "checked", "clickable"]
del toggled["nodes"][5:7]
for n in toggled["nodes"][5:]:
  n["parent"] = 1 if n["parent"] > 0 else n["parent"]
st = {}
diff = screen.changes(screen.snapshot(network, st), screen.snapshot(toggled, st))
assert [(c["name"], c["states"]) for c in diff["new"]] == [("Airplane mode", ["checked"])], diff["new"]
assert [c["name"] for c in diff["gone"]] == ["SIMs"]
moved = tree([node("3:1", -1, "android.widget.Button", [0, 0, 100, 100], text="OK", flags=["clickable"])], [
  {"id": 3, "type": "app", "title": "Dialog", "package": "com.example.other", "active": True, "focused": True,
   "layer": 0, "bounds": [0, 0, 1080, 2400]}])
assert screen.changes(screen.snapshot(network, st), screen.snapshot(moved, st))["moved"]

# The notification shade is in front when it is pulled down over the app.
shade = json.loads(json.dumps(network))
shade["windows"].append({"id": 4, "type": "system", "title": "", "package": "com.android.systemui", "active": True,
                         "focused": True, "layer": 2, "bounds": [0, 0, 1080, 2400]})
shade["nodes"] += [node("4:1", -1, "android.widget.FrameLayout", [0, 0, 1080, 2400]),
                   node("4:2", 0, "android.widget.Switch", [0, 0, 300, 200], desc="Wi-Fi", flags=["checked", "clickable"])]
assert screen.foreground(shade)["package"] == "com.android.systemui"
# and what it covers is out of reach, so a press cannot land behind it.
assert [c["name"] for c in screen.snapshot(shade, {})["controls"]] == ["Wi-Fi"]

# A recycled row showing another row's content is another control, under a new number.
rows = json.loads(json.dumps(network))
rows["nodes"].append(node("2:30", 2, "android.widget.ImageButton", [800, 250, 880, 350], desc="Delete", flags=["clickable"]))
recycled = json.loads(json.dumps(rows))
recycled["nodes"][3]["text"] = "Bluetooth"
st = {}
delete = [c for c in screen.snapshot(rows, st)["controls"] if c["name"] == "Delete"]
again = [c for c in screen.snapshot(recycled, st)["controls"] if c["name"] == "Delete"]
assert delete[0]["row"] == "Airplane mode" and again[0]["row"] == "Bluetooth", (delete, again)
assert delete[0]["n"] != again[0]["n"], (delete, again)

# So is one in a row that is not itself clickable, however far down a long list it is, and
# whether the rows are the list's own or sit in one layout inside it, as in a ScrollView.
for wrapped in (False, True):
  inbox = [node("2:1", -1, "android.widget.FrameLayout", [0, 0, 1080, 2400]),
           node("2:2", 0, "android.widget.ScrollView", [0, 200, 1080, 2400], flags=["scrollable"], id="com.example.mail:id/inbox")]
  if wrapped:
    inbox.append(node("2:3", 1, "android.widget.LinearLayout", [0, 200, 1080, 2400]))
  for r in range(6):
    inbox.append(node(f"2:{10 + r}", len(inbox) - 1 if r == 0 and wrapped else (2 if wrapped else 1),
                      "android.widget.LinearLayout", [0, 200 + r * 200, 1080, 400 + r * 200]))
    row = len(inbox) - 1
    inbox.append(node(f"2:{20 + r}", row, "android.widget.TextView", [40, 220 + r * 200, 800, 300 + r * 200], text=f"Message {r + 1}"))
    inbox.append(node(f"2:{30 + r}", row, "android.widget.ImageButton", [900, 250 + r * 200, 1040, 350 + r * 200], desc="Delete", flags=["clickable"]))
  inbox = tree(inbox)
  replaced = json.loads(json.dumps(inbox))
  next(n for n in replaced["nodes"] if n["text"] == "Message 5")["text"] = "Message 9"
  st = {}
  fifth = next(c for c in screen.snapshot(inbox, st)["controls"] if c.get("row") == "Message 5")
  now = next(c for c in screen.snapshot(replaced, st)["controls"] if c["key"] == fifth["key"])
  assert now["row"] == "Message 9" and now["n"] != fifth["n"], (wrapped, fifth, now)

# Text that appears without being a control, such as an error, is part of what changed.
errored = json.loads(json.dumps(network))
errored["nodes"].append(node("2:20", 0, "android.widget.TextView", [0, 2000, 1080, 2100], text="No connection"))
st = {}
assert screen.changes(screen.snapshot(network, st), screen.snapshot(errored, st))["text"] == ["No connection"]

# The whole command against a stand-in server: it proves the secret it was started with, serves
# the screen above, and the press switches the airplane mode it reports.
build = hashlib.sha256(b"dex").hexdigest()[:12]
secret = "s" * 64
def proof(side, nonce):
  return hmac.new(secret.encode(), f"{side}:{nonce}".encode(), hashlib.sha256).hexdigest()
server = socket.socket()
server.bind(("127.0.0.1", 0))
server.listen()
port = server.getsockname()[1]
calls = []
screens = {"now": network}

def serve():
  while True:
    conn, _ = server.accept()
    f = conn.makefile("rwb")
    for line in f:
      req = json.loads(line)
      calls.append(req)
      cmd = req["cmd"]
      reply = {"ok": True}
      if cmd == "hello":
        reply.update(build=build, proof=proof("server", req["nonce"]), nonce="n1")
      elif cmd == "auth":
        assert req["proof"] == proof("client", "n1"), "the client proves the secret back"
      elif cmd == "tree":
        reply.update(screens["now"])
      elif cmd == "info":
        reply.update(model="Pixel", sdk=34, release="14", width=1080, height=2400, rotation=0, awake=True, locked=False, secure=True)
      elif cmd == "mark":
        reply["mark"] = 1
      elif cmd == "settle":
        reply.update(changed=True, settled=True)
      elif cmd == "act":
        if req["action"] == "click" and req["key"] == "2:5":
          screens["now"] = toggled
        if req["action"] == "settext":
          reply["text"] = req["text"]
        reply["done"] = True
      elif cmd == "apps":
        reply["apps"] = [{"name": "Radio:FM", "package": "com.example.radio", "activity": "com.example.radio.Main"}]
      elif cmd == "key" and req["name"] == "NOPE":
        reply = {"ok": False, "error": "no key named NOPE", "kind": "usage"}
      f.write((json.dumps(reply) + "\n").encode())
      f.flush()

threading.Thread(target=serve, daemon=True).start()
os.makedirs(os.path.join(os.environ["XDG_RUNTIME_DIR"], "omarchy-phone"), mode=0o700, exist_ok=True)
with open(os.path.join(os.environ["XDG_RUNTIME_DIR"], "omarchy-phone", "fake-1.json"), "w") as f:
  json.dump({"port": port, "secret": secret}, f)

def phone(*args):
  done = subprocess.run(["omarchy-phone-" + args[0], *args[1:]], capture_output=True, text=True)
  return done.returncode, done.stdout, done.stderr

rc, out, err = phone("controls", "--role", "switch")
assert rc == 0 and out.splitlines() == ['com.example.settings "Network"', '3 switch "Airplane mode" [unchecked]'], (rc, out, err)

rc, out, err = phone("press", "Airplane mode", "--role", "switch")
assert rc == 0, (out, err)
assert out.splitlines()[0] == 'pressed 3 switch "Airplane mode" [unchecked] via action', out
assert '3 switch "Airplane mode" [checked]' in out and 'gone: item "SIMs"' in out, out
assert any(c["cmd"] == "settle" for c in calls), "an action waits for the screen to settle"

rc, out, err = phone("press", "Wi-Fi password", "--text", "secret")
assert rc == 1 and "password" in err and not any(c.get("action") == "settext" for c in calls), (rc, err)

rc, out, err = phone("press", "Search", "--text", "airplane", "--enter", "--json")
assert rc == 0 and json.loads(out)["entered"], (out, err)
assert [c["action"] for c in calls if c["cmd"] == "act"][-2:] == ["settext", "imeenter"]

rc, out, err = phone("press", "Airplane")
assert rc == 3 and "match" in err, (rc, err)

rc, out, err = phone("key", "home", "nope")
assert rc == 2 and "no key named" in err, (rc, err)
assert not any(c["cmd"] == "key" and not c.get("check") for c in calls), "no key is pressed before every name is known"

# State holding the phone's secret lives only in a directory no one else can open.
os.chmod(os.path.join(os.environ["XDG_RUNTIME_DIR"], "omarchy-phone"), 0o755)
rc, out, err = phone("status")
assert rc == 1 and "private directory" in err, (rc, err)
os.chmod(os.path.join(os.environ["XDG_RUNTIME_DIR"], "omarchy-phone"), 0o700)

rc, out, err = phone("open", "intent://x#Intent;component=a/b;end")
assert rc == 2, (rc, err)

rc, out, err = phone("status")
assert rc == 0 and out.startswith("Pixel (Android 14) fake-1 over USB, 1080x2400, awake"), out

# Links open with a VIEW intent; the words reach the phone's shell quoted, and a link that says
# Error is not taken for am's own error.
rc, out, err = phone("open", "https://example.com/?a=1&b=2", "--no-changes")
assert rc == 0, err
rc, out, err = phone("open", "https://example.com/Error", "--no-changes")
assert rc == 0, err

rc, out, err = phone("open", "spotify:track:6rqhFgbbKwnb9MLmUQDhG6", "--no-changes")
assert rc == 0, err
# An app named like a link is the app.
rc, out, err = phone("open", "Radio:FM", "--no-changes")
assert rc == 0, err
assert "com.example.radio/com.example.radio.Main" in open(os.environ["ADB_LOG"]).read()
rc, out, err = phone("open", "android-app://com.example/https/example.com")
assert rc == 2 and "android-app:" in err, (rc, err)

rc, out, err = phone("scroll", "down", "Search")
assert rc == 1 and "not a list" in err, (rc, err)

# A list scrolls only the way it runs: a swipe across a tall list's rows can archive one.
rc, out, err = phone("scroll", "right", "settings list", "--no-changes")
assert rc == 1 and "scrolls up and down" in err, (rc, err)
rc, out, err = phone("scroll", "right", "--no-changes")
assert rc == 1 and "Nothing on screen scrolls sideways" in err, (rc, err)
rc, out, err = phone("scroll", "down", "Sear")
assert rc == 1 and 'field "Search" is not a list' in err, (rc, err)
screens["now"] = json.loads(json.dumps(network))
screens["now"]["nodes"].append(node("2:41", 0, "androidx.recyclerview.widget.RecyclerView", [0, 2100, 1080, 2300], flags=["scrollable"], id="com.example.settings:id/photos"))
del calls[:]
rc, out, err = phone("scroll", "right", "photos", "--no-changes")
assert rc == 0, err
assert any(c["cmd"] == "act" and c["key"] == "2:41" and c["action"] == "scrollforward" for c in calls), calls
screens["now"] = network

# On a phone turned sideways that list is wider than tall, and still runs down the screen.
screens["now"] = json.loads(json.dumps(network))
screens["now"].update(width=2400, height=1080)
screens["now"]["nodes"][1]["bounds"] = [0, 200, 2400, 1080]
rc, out, err = phone("scroll", "down", "settings list", "--no-changes")
assert rc == 0, err
rc, out, err = phone("scroll", "right", "--no-changes")
assert rc == 1 and "Nothing on screen scrolls sideways" in err, (rc, err)

# A vertical ViewPager2 can advertise the same class as a horizontal pager.
screens["now"] = json.loads(json.dumps(network))
screens["now"]["nodes"].append(node("2:42", 0, "androidx.viewpager.widget.ViewPager", [0, 63, 1080, 2400], flags=["scrollable"], id="com.example.settings:id/pages"))
del calls[:]
rc, out, err = phone("scroll", "down", "--no-changes")
assert rc == 0 and [c["key"] for c in calls if c["cmd"] == "act"] == ["2:2"], (err, calls)
del calls[:]
for args in (("right",), ("down", "pages"), ("right", "pages")):
  rc, out, err = phone("scroll", *args, "--no-changes")
  assert rc == 1, (args, err)
assert not any(c["cmd"] in ("act", "swipe") for c in calls), calls

# Side-by-side controls in a single row do not make a vertical list horizontal.
single_row = tree([
  node("2:1", -1, "android.widget.FrameLayout", [0, 0, 1080, 2400]),
  node("2:2", 0, "androidx.recyclerview.widget.RecyclerView", [0, 200, 1080, 2400], flags=["scrollable"], id="com.example.settings:id/settings_list"),
  node("2:3", 1, "android.widget.LinearLayout", [0, 200, 1080, 400]),
  node("2:4", 2, "android.widget.Button", [40, 220, 500, 380], text="Cancel", flags=["clickable"]),
  node("2:5", 2, "android.widget.Button", [580, 220, 1040, 380], text="Save", flags=["clickable"]),
])
screens["now"] = single_row
for cls in ("androidx.recyclerview.widget.RecyclerView", "android.widget.ScrollView"):
  single_row["nodes"][1]["class"] = cls
  rc, out, err = phone("scroll", "down", "settings list", "--no-changes")
  assert rc == 0, (cls, err)
  rc, out, err = phone("scroll", "right", "settings list", "--no-changes")
  assert rc == 1 and "scrolls up and down" in err, (cls, rc, err)

# A horizontal carousel and a grid with one visible row can expose identical cells.
# Neither a tall nor a short container settles the direction. Avoid a fallback swipe too.
single_row["nodes"][1]["class"] = "androidx.recyclerview.widget.RecyclerView"
del single_row["nodes"][2]
for cell in single_row["nodes"][2:]:
  cell["parent"] = 1
del calls[:]
for bottom in (2400, 400):
  single_row["nodes"][1]["bounds"] = [0, 200, 1080, bottom]
  for args in (("down",), ("right",), ("down", "settings list"), ("right", "settings list")):
    rc, out, err = phone("scroll", *args, "--no-changes")
    assert rc == 1 and "Cannot tell" in err, (bottom, args, rc, err)
assert not any(c["cmd"] in ("act", "swipe") for c in calls), calls

# ViewPager2 keeps its pages in an inner list, which turns whichever way the pager does.
RECYCLER = "androidx.recyclerview.widget.RecyclerView"
screens["now"] = tree([
  node("2:1", -1, "android.widget.FrameLayout", [0, 0, 1080, 2400]),
  node("2:2", 0, "androidx.viewpager.widget.ViewPager", [0, 300, 1080, 2400], flags=["scrollable"], id="com.example:id/pager"),
  node("2:3", 1, RECYCLER, [0, 300, 1080, 2400], flags=["scrollable"], id="com.example:id/pager_list"),
  node("2:4", 2, "android.widget.LinearLayout", [0, 300, 1080, 2400]),
  node("2:5", 3, RECYCLER, [0, 400, 1080, 2400], flags=["scrollable"], id="com.example:id/chat_list"),
  node("2:6", 4, "android.widget.TextView", [0, 400, 1080, 600], text="Ann"),
  node("2:7", 4, "android.widget.TextView", [0, 600, 1080, 800], text="Bo"),
])
del calls[:]
rc, out, err = phone("scroll", "down", "--no-changes")
assert rc == 0 and [c["key"] for c in calls if c["cmd"] == "act"] == ["2:5"], (err, calls)

# Grid layouts report one class for both directions, so only a tall one is taken to run down.
def grid(cls, bounds, columns):
  cells = [node(f"2:{3 + i}", 1, "android.widget.TextView",
                [bounds[0] + 360 * (i % columns), bounds[1] + 300 * (i // columns),
                 bounds[0] + 360 * (i % columns + 1), bounds[1] + 300 * (i // columns + 1)],
                text=f"cell {i}", flags=["clickable"]) for i in range(2 * columns)]
  return tree([node("2:1", -1, "android.widget.FrameLayout", [0, 0, 1080, 2400]),
               node("2:2", 0, cls, bounds, flags=["scrollable"], id="com.example:id/grid")] + cells)

screens["now"] = grid("android.widget.GridView", [0, 800, 1080, 1400], 3)
del calls[:]
rc, out, err = phone("scroll", "down", "grid", "--no-changes")
assert rc == 1 and "Cannot tell" in err, (rc, err)
assert not any(c["cmd"] in ("act", "swipe") for c in calls), calls
for cls in ("android.widget.GridView", "androidx.recyclerview.widget.StaggeredGridLayoutManager"):
  screens["now"] = grid(cls, [0, 200, 1080, 2400], 2)
  rc, out, err = phone("scroll", "down", "grid", "--no-changes")
  assert rc == 0, (cls, err)
screens["now"] = network

# A list is found by its name even when a button shares it.
screens["now"] = json.loads(json.dumps(network))
screens["now"]["nodes"].append(node("2:40", 0, "android.widget.Button", [0, 100, 300, 190], text="Settings list", flags=["clickable"]))
del calls[:]
rc, out, err = phone("scroll", "down", "settings list", "--no-changes")
assert rc == 0, err
assert any(c["cmd"] == "act" and c["key"] == "2:2" and c["action"] == "scrollforward" for c in calls), calls
screens["now"] = network
log = open(os.environ["ADB_LOG"]).read()
assert "'https://example.com/?a=1&b=2'" in log, log
PY
pass "phone agent reads, numbers, finds, presses and reports changes"
