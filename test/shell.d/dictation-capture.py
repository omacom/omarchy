"""Drive the foreground command with a private wake socket and synthetic PCM."""

import fcntl
import json
import os
from pathlib import Path
import runpy
import select
import signal
import socket
import subprocess
import sys

root = Path(os.environ["ROOT"])
runtime = Path(os.environ["XDG_RUNTIME_DIR"])
command = root / "bin/omarchy-dictation-capture"
turn = "opaque-0123456789"

if sys.argv[1:]:
  # Model cooperating providers only inside this isolated test process.
  main = runpy.run_path(str(command))["main"]
  main.__globals__.update(WAKE=sys.executable, MODELS=(), RECORDER=str(runtime / "record"),
                          DICTATE=str(runtime / "engine"))
  if sys.argv[1] == "unsupported":
    del sys.argv[1]
  else:
    main.__globals__["PROVIDERS_COOPERATE"] = True
  if sys.argv[1].endswith("_SECONDS"):
    main.__globals__[sys.argv.pop(1)] = 0.5
  main()
  sys.exit()

sys.path.insert(0, str(root / "default/voice"))
from omarchy_voice.audio import _start_listener

for name, script in {
  "record": """
    echo $$ > "$XDG_RUNTIME_DIR/started"
    [[ -f $XDG_RUNTIME_DIR/silent ]] || printf '\\1\\2'
    exec sleep 20
  """,
  "engine": """
    if [[ $1 == "status" ]]; then echo idle; exit 0; fi
    [[ -z $DICTATE_WINDOW$DICTATE_LIVE && $* == "file /dev/stdin" ]] || exit 1
    cmp /dev/stdin <(printf '\\1\\2') || exit 1
    echo $$ > "$XDG_RUNTIME_DIR/started"
    read -r text < "$XDG_RUNTIME_DIR/release"
    printf '%b\\n' "$text"
  """,
}.items():
  path = runtime / name
  path.write_text("#!/bin/bash\n" + script)
  path.chmod(0o700)

os.environ.update(DICTATE_WINDOW="false", DICTATE_LIVE="1")
os.environ.pop("OMARCHY_VOICE_RUNTIME_DIR", None)
assert not json.loads(subprocess.check_output([command, "--capabilities"]))["exclusive"]
(runtime / "omawake").mkdir()
server = socket.socket(socket.AF_UNIX)
server.settimeout(4)
server.bind(str(runtime / "omawake/control.sock"))
server.listen()
for name in ("started", "release"):
  os.mkfifo(runtime / name)
started = os.open(runtime / "started", os.O_RDWR)
release = os.open(runtime / "release", os.O_RDWR)
fixture = [sys.executable, "-I", "-B", __file__]


def respond(command, change=None, cancel=None):
  peer, _ = server.accept()
  peer.settimeout(3)
  request = json.loads(peer.makefile("rb").readline())
  assert request["type"] == command
  if cancel:
    cancel()
  reply = dict(protocol=1, id=request["id"], type="state", state="paused",
               details=dict(capture_lock="omarchy-microphone.lock"))
  peer.sendall(json.dumps(reply | (change or {})).encode() + b"\n")
  return peer


def launch(crash=False, timeout=None):
  argv = fixture + ([timeout] if timeout else []) + ["--turn", turn]
  if crash:
    # Keep both pipes open in this test even after the direct caller dies.
    argv = [sys.executable, "-c", "import subprocess,sys; sys.exit(subprocess.call(sys.argv[1:]))", *argv]
  proc = subprocess.Popen(argv, stdin=subprocess.PIPE, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
  respond("status").close()
  return proc


def child_pid():
  assert select.select([started], [], [], 4)[0], "child didn't start"
  return os.pidfd_open(int(os.read(started, 64)))


def refused(proc):
  assert proc.wait(timeout=3) != 0 and proc.stdout.read() == b""
  assert not select.select([started], [], [], 0)[0]


def excluded():
  refused(launch())
  with (runtime / "omarchy-voice/voice.lock").open("a") as busy:
    fcntl.flock(busy, fcntl.LOCK_EX)
    for action in ("start", "toggle", "once"):
      assert subprocess.run(["omarchy-voice", action], timeout=2).returncode != 0
  for argv in (["omarchy-dictation", "toggle"], ["omarchy-dictation-dictate", "start"],
               ["flock", "-sn", runtime / "omarchy-microphone.lock", "true"]):
    assert subprocess.run(argv, timeout=2).returncode != 0, argv
  try:
    _start_listener(["true"]).wait()
  except BlockingIOError:
    return
  raise AssertionError("Voice opened a competing listener")


# A cooperating wake endpoint alone must never enable capture.
assert not json.loads(subprocess.check_output(fixture + ["unsupported", "--capabilities"], timeout=3))["exclusive"]
refused(subprocess.Popen(fixture + ["unsupported", "--turn", turn], stdin=subprocess.PIPE,
                         stdout=subprocess.PIPE, stderr=subprocess.PIPE))
assert not select.select([server], [], [], 0)[0]
for details, available in (({}, True), ({"details": {}}, False)):
  probe = subprocess.Popen(fixture + ["--capabilities"], stdout=subprocess.PIPE)
  respond("status", details).close()
  assert json.loads(probe.communicate(timeout=3)[0])["exclusive"] is available
for invalid in ({"id": "stale"}, {"state": "armed"}, {"details": {}}, {"protocol": True}):
  proc = launch()
  with respond("hold_pause", invalid):
    refused(proc)

with _start_listener(["sleep", "10"]) as competing:
  proc = launch()
  with respond("hold_pause"):
    refused(proc)
  competing.kill()

# A delivery can outlive its recording process. The paste must hold the
# guard, but a surviving clipboard owner must release it.
stub = runtime / "bin/dictate"
stub.write_text('''#!/bin/bash
(
  echo "$BASHPID" > "$XDG_RUNTIME_DIR/desktop"
  "${@:2}" words &
  wait
) &
''')
for name, script in {
  "wl-paste": "exit 1",
  "wl-copy": 'cat >/dev/null; sleep 20 & echo $! > "$XDG_RUNTIME_DIR/clipboard"',
  "hyprctl": 'echo $$ > "$XDG_RUNTIME_DIR/started"; read -r _ < "$XDG_RUNTIME_DIR/release"',
}.items():
  path = runtime / "bin" / name
  path.write_text("#!/bin/bash\n" + script + "\n")
  path.chmod(0o700)
subprocess.run(["omarchy-dictation", "start"], check=True, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
paste = child_pid()
desktop = os.pidfd_open(int((runtime / "desktop").read_text()))
clipboard = os.pidfd_open(int((runtime / "clipboard").read_text()))
try:
  signal.pidfd_send_signal(desktop, signal.SIGKILL)
  assert select.select([desktop], [], [], 2)[0]
  proc = launch()
  with respond("hold_pause"):
    refused(proc)
  os.write(release, b"done\n")
  assert select.select([paste], [], [], 2)[0]
  subprocess.run(["flock", "-w", "2", runtime / "omarchy-microphone.lock", "true"], check=True)
finally:
  signal.pidfd_send_signal(clipboard, signal.SIGKILL)
  os.close(clipboard)
  os.close(paste)
  os.close(desktop)

proc = launch()
with respond("hold_pause", cancel=proc.stdin.close):
  refused(proc)

(runtime / "silent").touch()
proc = launch(timeout="START_SECONDS")
with respond("hold_pause"):
  silent = child_pid()
  refused(proc)
  assert select.select([silent], [], [], 2)[0]
  os.close(silent)
(runtime / "silent").unlink()

for stage, timer in (("recording", "RECORD_SECONDS"), ("transcribing", "TRANSCRIBE_SECONDS")):
  cases = ["disconnect", "replace", "eof", "terminate", "crash", "timeout"]
  cases += ["duplicate", "multiline", "finish"] if stage == "transcribing" else []
  for stop in cases:
    proc = launch(crash=stop == "crash", timeout=timer if stop == "timeout" else None)
    with respond("hold_pause") as hold:
      recorder = child_pid()
      expected = dict(version=1, turn=turn, state="recording", exclusive=True, listeners=["dictation", "voice", "wake"])
      assert select.select([proc.stdout], [], [], 3)[0] and json.loads(proc.stdout.readline()) == expected
      active = recorder
      if stage == "transcribing":
        if stop == "finish":
          excluded()
        proc.stdin.write(b"finish\n")
        proc.stdin.flush()
        active = child_pid()
        assert select.select([recorder], [], [], 1)[0]
        os.close(recorder)
      if stop == "finish":
        excluded()
        os.write(release, b"local words\n")
        assert proc.wait(timeout=4) == 0, proc.stderr.read()
        assert json.loads(proc.stdout.read()) == expected | dict(state="final", text="local words")
      else:
        if stop == "disconnect":
          hold.close()
        elif stop == "replace":
          server.close()
          (runtime / "omawake/control.sock").unlink()
          server = socket.socket(socket.AF_UNIX)
          server.settimeout(4)
          server.bind(str(runtime / "omawake/control.sock"))
          server.listen()
        elif stop == "duplicate":
          proc.stdin.write(b"finish\n")
          proc.stdin.flush()
        elif stop == "multiline":
          os.write(release, b"first\\nsecond\n")
        elif stop == "eof":
          proc.stdin.close()
        elif stop == "terminate":
          proc.terminate()
        elif stop == "crash":
          proc.kill()
        refused(proc)
      assert select.select([active], [], [], 2)[0], "child survived cancellation"
      os.close(active)
      assert subprocess.run(["flock", "-n", runtime / "omarchy-microphone.lock", "true"]).returncode == 0
