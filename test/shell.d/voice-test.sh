#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

export OMARCHY_PATH="$ROOT"
export PATH="$ROOT/bin:$PATH"

TMP_ROOT=$(mktemp -d)
trap 'rm -rf -- "$TMP_ROOT"' EXIT

# 1. Verify VoiceModel.js via Node
node -e '
const assert = require("assert");
const m = require(process.argv[1]);

assert.strictEqual(m.normalizePhase("SPEAKING"), "speaking");
assert.strictEqual(m.normalizePhase("bogus"), "idle");
assert.strictEqual(m.labelForPhase("thinking"), "Thinking");
assert.strictEqual(m.labelForPhase("listening", (key) => "TR:" + key), "TR:voice.listening");

const active = m.stateFromPayload(JSON.stringify({
  active: true,
  phase: "speaking",
  mode: "live",
  aec: true,
  bg_tasks: 2,
  user_text: "Switch theme to gruvbox",
  assistant_text: "Switching theme to gruvbox."
}));
assert.strictEqual(active.opened, true);
assert.strictEqual(active.phase, "speaking");
assert.strictEqual(active.bgTasks, 2);
assert.strictEqual(active.caption, "Switching theme to gruvbox.");

const closed = m.stateFromPayload(JSON.stringify({ active: false, phase: "speaking" }));
assert.strictEqual(closed.opened, false);
assert.strictEqual(closed.phase, "idle");

const malformed = m.stateFromPayload("{not valid json");
assert.strictEqual(malformed.opened, false);
assert.strictEqual(malformed.phase, "idle");

const nullPayload = m.stateFromPayload("null");
const longReply = "Son las dos.\n".repeat(80) + "Fin.";
const textReply = m.stateFromPayload(JSON.stringify({
  active: true, phase: "listening", user_text: "¿Qué hora es?", assistant_text: longReply, text_reply: true
}));
assert.strictEqual(textReply.replyText, longReply, "the complete recognition-only reply stays visible between turns");
assert.strictEqual(textReply.caption, "");
assert.strictEqual(textReply.rightToLeft, false);
const arabicReply = m.stateFromPayload(JSON.stringify({
  active: true, phase: "listening", assistant_text: "هذه إجابة.", text_reply: true, right_to_left: true
}));
assert.strictEqual(arabicReply.rightToLeft, true);
assert.strictEqual(arabicReply.replyText, "هذه إجابة.");
assert.strictEqual(nullPayload.opened, false);
assert.strictEqual(nullPayload.phase, "idle");

assert.strictEqual(m.normalizeEffectName("HALO"), "halo");
assert.strictEqual(m.normalizeEffectName("../evil"), "halo");
assert.strictEqual(m.effectFromConfig(JSON.stringify({ voice: "woman", effect: "ribbons" })), "ribbons");
assert.strictEqual(m.effectFromConfig("{bad"), "halo");
assert.strictEqual(m.effectSource("ribbons", "/tmp/effects"), "effects/RibbonsEffect.qml");
assert.strictEqual(m.effectSource("halo", "/tmp/effects"), "effects/HaloEffect.qml");
assert.strictEqual(m.effectSource("aurora", "/tmp/effects"), "file:///tmp/effects/aurora.qml");
assert.strictEqual(m.effectSource("AuroraGlow", "/tmp/effects"), "file:///tmp/effects/AuroraGlow.qml");
assert.strictEqual(m.effectSource("aurora", "/tmp/cfg#work/effects"), "file:///tmp/cfg%23work/effects/aurora.qml");
assert.strictEqual(m.effectSource("../escape", "/tmp/effects"), "effects/HaloEffect.qml");
' "$ROOT/shell/plugins/voice/VoiceModel.js"
pass "VoiceModel.js parses payloads and handles invalid input safely"

# 2. Zero-config Python client, discovery security, barge-in, and engine tests
PYTHONPATH="$ROOT/default/voice" python3 - "$TMP_ROOT" <<'PY'
import http.server
import io
import json
import os
import queue
import socket
from pathlib import Path
import struct
import subprocess
import sys
import shlex
import tempfile
import threading
import time
from types import SimpleNamespace
import urllib.error
from unittest.mock import MagicMock, patch

from omarchy_voice.confirmation import Confirmation, accepts_answer, display_command
from omarchy_voice.audio import AudioDucker, AudioPlayer, normalize_utterance_pcm, parse_sink_inputs, pcm_rms, resolve_hardware_sink
from omarchy_voice.brain import (
  BrainUnavailable,
  DefaultAgentBrain,
  LocalModelBrain,
  PreferredVoiceBrain,
  RoutedVoiceBrain,
  SpokenProseChunker,
  _extract_dictation_text,
  _extract_tool_confidence,
  _has_local_dictate_intent,
  _wait_for_app_focus,
  _open_app_tool,
  _phonetic_similarity,
  discover_local_model,
  discover_router_model,
  execute_desktop_tool,
  iter_sse_chunks,
  lowest_reasoning_effort,
  resolve_brain,
  start_local_model,
  sanitize_spoken_text,
  try_local_reflex,
)
from omarchy_voice.brain_settings import BrainPreference, choose_brain, store_api_key
from omarchy_voice.client import (
  EnergyVAD,
  ExternalSTTEndpoint,
  VoiceAPIClient,
  VoiceEndpoint,
  VoiceServerBusy,
  describe_external_stt,
  discover_external_stt,
  discover_voice_model,
)
from omarchy_voice.engine import (
  ShellOverlayBridge,
  VoiceEngine,
  _is_ack_loop,
  _is_self_echo,
  _is_session_stop_phrase,
  _is_stitchable_continuation,
  _looks_like_incomplete_clause,
  is_session_locked,
  list_available_effects,
  list_voice_plugins,
  load_effect_preference,
  load_voice_preference,
  normalize_voice_name,
  run_say,
  save_effect_preference,
  save_voice_preference,
  synthesize_speech,
  voice_effects_dir,
  voice_plugins_dir,
)
from omarchy_voice.preview import PreviewSpeechClient, VoiceTurnPreview
from omarchy_voice.language import voice_phrase
from omarchy_voice import computer
from omarchy_voice import speech
speech.SPEECH_DIR = Path("/nonexistent")  # what is installed here must not decide what is tested

tmp = Path(sys.argv[1])

def stream(*deltas):
  return io.BytesIO("".join("data: " + json.dumps({"choices": [{"delta": delta}]}) + "\n\n" for delta in deltas).encode())

# A task runs beside the conversation: it is started from what the model asks for, takes what the person says next, and tells
# its answer when it is there.
fake_omarchy = tmp / "fake-omarchy"
fake_omarchy.mkdir()
(fake_omarchy / "omarchy").write_text("""#!/bin/bash
echo "$*" >>"$FAKE_CALLS"
[[ $3 == "windows" ]] && { echo '{"windows":[]}'; exit; }
[[ $3 == "launch" ]] && { echo '{"window":{"address":"0x2"}}'; exit; }
echo '{"step":"press 7 \\"Small\\""}'
echo '{"note":"waiting for your approval on the desktop"}'
echo '{"end":{"done":false,"answer":"Which size?"}}'
read -r words
echo "{\\"end\\":{\\"done\\":true,\\"answer\\":\\"Ordered: $words\\"}}"
read -r more
""")
(fake_omarchy / "omarchy").chmod(0o755)
calls = fake_omarchy / "calls"

def until(true):
  deadline = time.monotonic() + 5
  while not true():
    assert time.monotonic() < deadline, "nothing came of the task"
    time.sleep(0.01)

with patch.dict(os.environ, {"PATH": f"{fake_omarchy}:{os.environ['PATH']}", "FAKE_CALLS": str(calls)}):
  news = []
  worker = computer.Worker(lambda name: ("Notes", "org.notes.desktop") if name == "notes" else None)
  worker.on_news = lambda kind, text: news.append((kind, text))
  task_brain = LocalModelBrain("http://127.0.0.1:12345/v1", "fixture", "", allow_preview=True, worker=worker)
  asked = lambda name, **args: stream({"tool_calls": [{"index": 0, "function": {"name": name, "arguments": json.dumps(args)}}]})
  with patch.object(task_brain, "_open_stream", side_effect=[
    asked("do_task", goal="Order a shirt", where="notes"), asked("steer_task", words="A large one")]) as opened:
    assert "".join(task_brain.stream_reply("Order me a shirt", [])) == voice_phrase("en", "voice.fillerWorking")
    until(lambda: worker.state == "waiting")
    assert news == [("start", ""), ("step", "Small"), ("approve", ""), ("end", "Which size?")]
    assert calls.read_text().splitlines()[-1] == "agent computer do Order a shirt --talk --window 0x2"
    assert "".join(task_brain.stream_reply("A large one", [])) == voice_phrase("en", "voice.taskHeard")
    assert any('"Order a shirt" You told them: "Which size?"' in (said["content"] or "") and said["content"].endswith("\n\nA large one") for said in opened.call_args.args[1])
    until(lambda: worker.state == "done")
    assert news[-1] == ("end", "Ordered: A large one") and not worker.busy
  worker.stop()
  assert not worker.tell("And a hat") and not worker.about()
  # It has to call something, so that it cannot say it is done with nothing begun, and speaks once it called answer.
  sent = []
  def served(request, timeout):
    sent.append(json.loads(request.data).get("tool_choice"))
    return asked("answer") if len(sent) == 1 else stream({"content": "Hello."})
  with patch.object(urllib.request.OpenerDirector, "open", lambda self, request, timeout=None: served(request, timeout)):
    assert "".join(task_brain.stream_reply("Hello", [])) == "Hello." and sent == ["required", None], sent
  # It is told which window is in front, whose title is not for a search on the web.
  looked_up = []
  task_brain.active_window_fn = lambda: (True, "0x2", "org.notes", "layoffs in march")
  task_brain.web_lookup = lambda query, kind: looked_up.append(query) or "Found"
  task_brain._screen_in_history = False
  for query in ("Layoffs news", "Tax news"):
    with patch.object(task_brain, "_open_stream", side_effect=[asked("web_lookup", query=query), stream({"content": "Done."})]) as opened:
      list(task_brain.stream_reply("Any tax news?", []))
      assert any('the window "layoffs in march" of org.notes' in str(said["content"]) for said in opened.call_args_list[0].args[1])
  assert looked_up == ["Tax news"], looked_up
  # A title is not what they said, and nor is what a model says before its task has begun.
  with patch.object(task_brain, "_open_stream", side_effect=[stream({"content": "I changed it.", "tool_calls": [{"index": 0, "function": {
      "name": "do_task", "arguments": json.dumps({"goal": "Change it", "where": "app", "name": "layoffs"})}}]})]):
    assert "".join(task_brain.stream_reply("Change the colour here", [])) == voice_phrase("en", "voice.fillerWorking")
  assert (worker.where, worker.window) == ("window", "0x2"), (worker.where, worker.window)
  # What is no app is looked for on the web.
  for where, command in (("shop.example", "browser do Write --talk --start=shop.example"),
                         ("http://127.0.0.1:8000/shop", "browser do Write --talk --start=http://127.0.0.1:8000/shop"), ("Nowhere", "browser do Write (on the website Nowhere) --talk --start=about:blank"),
                         ("notes, shop.example", "computer do Write (on shop.example) --talk --window 0x2 --web")):
    worker.start("Write", where)
    until(lambda: worker.state == "waiting")
    assert calls.read_text().splitlines()[-1] == f"agent {command}"
  worker.stop()
  # What is said while the app still starts is passed on once it can be, and "this window" stays the one they spoke of.
  starting, launch = threading.Event(), worker._windows
  worker._windows = lambda *args: starting.wait(5) and launch(*args)
  worker.start("Write", "notes")
  assert worker.tell("In blue")
  starting.set()
  until(lambda: worker.state == "done")
  assert worker.answer == "Ordered: In blue", worker.answer
  worker.window = "0x7"
  worker.start("Write", "window")
  until(lambda: worker.state == "waiting")
  assert calls.read_text().splitlines()[-1] == "agent computer do Write --talk --foreground --window 0x7"
  worker.stop()
  # A web page that calls itself Notes is not the app.
  windows = [{"address": "0x8", "class": "chromium", "title": "Notes - Chromium"}, {"address": "0x9", "class": "org.notes", "title": "Groceries"}]
  windows.append({"address": "0xa", "class": "firefox", "title": "Fox"})
  assert not computer.Worker(lambda name: ("X", "x.desktop"))._open("x", windows)
  assert worker._open("notes", windows) == "0x9" and worker._open("groceries", windows) == "0x9" and not worker._open("notes", windows[:1])

# What a task reads on the screen stays on this machine.
assert LocalModelBrain("https://example.com/v1", "fixture", "", allow_preview=True, worker=worker).worker is None

from omarchy_voice.language import voice_phrase

for locale in ("ga", "ar"):
  prompt = voice_phrase(locale, "voice.confirmQuestion", "ACTION").casefold()
  answers = voice_phrase(locale, "voice.confirmAnswers").split("|")
  assert any(answer in prompt and accepts_answer(answer, locale) for answer in answers), locale
  assert accepts_answer("Confirm.", locale)
  assert not accepts_answer("No.", locale)

# --- SpokenProseChunker: strips code fences/markdown and emits clauses early ---
chunker = SpokenProseChunker(min_clause_chars=24)
out = []
for tok in [
  "**Done!** ",
  "Here is the fix:\n```python\nprint('ignore me')\n```\n",
  "Check [the docs](https://example.com) for details, ",
  "and run `omarchy voice doctor`.",
]:
  out.extend(chunker.feed(tok))
out.extend(chunker.flush())
joined = " ".join(out)
assert "ignore me" not in joined and "https://" not in joined and "**" not in joined and "`" not in joined
assert "the docs" in joined and len(out) >= 2
assert sanitize_spoken_text("# Hello **world** `foo`") == "Hello world foo"

# --- Local reflex router: safe allowlisted OS actions only ---
calls = []
spawned = []
def fake_run(cmd):
  calls.append(cmd)
  if cmd == ["omarchy-theme-list"]:
    return subprocess.CompletedProcess(cmd, 0, stdout="Tokyo Night\nGruvbox\nCatppuccin\n", stderr="")
  return subprocess.CompletedProcess(cmd, 0, stdout="84%", stderr="")

assert "It's " in (try_local_reflex("What time is it?", runner=fake_run, spawn=spawned.append) or "")
assert try_local_reflex("switch theme to tokyo night", runner=fake_run, spawn=spawned.append) == "Switching theme to Tokyo Night."
assert spawned[-1] == ["omarchy-theme-set", "Tokyo Night"]
assert try_local_reflex("switch theme to cappuccino", runner=fake_run, spawn=spawned.append) == "Switching theme to Catppuccin."
assert spawned[-1] == ["omarchy-theme-set", "Catppuccin"]
assert try_local_reflex("switch theme to group box", runner=fake_run, spawn=spawned.append) == "Switching theme to Gruvbox."
assert spawned[-1] == ["omarchy-theme-set", "Gruvbox"]
assert try_local_reflex("switch to workspace too", runner=fake_run, spawn=spawned.append) == "Switched to workspace 2."
assert calls[-1] == ["hyprctl", "dispatch", "o.workspaces.focus(2)"]
assert try_local_reflex("go to workspace for", runner=fake_run, spawn=spawned.append) == "Switched to workspace 4."
assert calls[-1] == ["hyprctl", "dispatch", "o.workspaces.focus(4)"]
assert try_local_reflex("Hey amarkey, open the browser!", runner=fake_run, spawn=spawned.append) == "Opening browser."
assert spawned[-1] == ["omarchy-launch-browser"]
# Full screen leaves or enters only in the direction asked, and only for the window named.
def fullscreen_run(win_class, state):
  def run(cmd):
    calls.append(cmd)
    if cmd == ["hyprctl", "-j", "activewindow"]:
      return subprocess.CompletedProcess(cmd, 0, json.dumps({"address": "0x1", "class": win_class, "title": "", "fullscreen": state}), "")
    return subprocess.CompletedProcess(cmd, 0, "ok", "")
  return run
assert try_local_reflex("Take the terminal out of full screen.", runner=fullscreen_run("org.omarchy.herdr", 2)) == "Left full screen."
assert calls[-1] == ["hyprctl", "dispatch", 'hl.dsp.window.fullscreen({ mode = "fullscreen", action = "unset", window = "address:0x1" })']
assert try_local_reflex("Take the terminal out of full screen.", runner=fullscreen_run("Alacritty", 0)) == "That window isn't full screen."
assert try_local_reflex("Take the terminal out of full screen.", runner=fullscreen_run("firefox", 2)) is None
# Leaving also hears free phrasing and speech-to-text mishearings, while preserving named targets,
# negations ("No full screen"), and explicit dictation ("Dictate: do not use full screen.").
assert try_local_reflex("I don't want full screen on this application.", runner=fullscreen_run("firefox", 2)) == "Left full screen."
assert try_local_reflex("I do not want full screen.", runner=fullscreen_run("firefox", 2)) == "Left full screen."
assert try_local_reflex("Check it out full screen.", runner=fullscreen_run("firefox", 2)) == "Left full screen."
assert try_local_reflex("Why is the terminal not full screen?", runner=fullscreen_run("firefox", 2)) is None
assert try_local_reflex("I do not want Firefox full screen.", runner=fullscreen_run("Alacritty", 2)) is None
assert try_local_reflex("I don't want full screen on Firefox.", runner=fullscreen_run("Alacritty", 2)) is None
assert try_local_reflex("Firefox shouldn't be full screen.", runner=fullscreen_run("Alacritty", 2)) is None
assert try_local_reflex("That Firefox shouldn't be full screen.", runner=fullscreen_run("Alacritty", 2)) is None
assert try_local_reflex("That Firefox shouldn't be full screen.", runner=fullscreen_run("firefox", 2)) == "Left full screen."
assert try_local_reflex("That shouldn't be full screen.", runner=fullscreen_run("firefox", 2)) == "Left full screen."
assert try_local_reflex("No full screen.", runner=fullscreen_run("firefox", 0)) == "That window isn't full screen."
assert try_local_reflex("Hey Omarchy, no full screen.", runner=fullscreen_run("firefox", 0)) == "That window isn't full screen."
assert try_local_reflex("Type do not use full screen.", runner=fullscreen_run("firefox", 2)) is None
assert try_local_reflex("Dictate: do not use full screen.", runner=fullscreen_run("firefox", 2)) == "Typed."
assert calls[-1] == ["wtype", "--", "do not use full screen."]
# Failed address-targeted fullscreen dispatch must NOT fall back to an untargeted active-window dispatcher.
fs_fail_calls = []
def fullscreen_fail_run(cmd):
  fs_fail_calls.append(cmd)
  if cmd == ["hyprctl", "-j", "activewindow"]:
    return subprocess.CompletedProcess(cmd, 0, json.dumps({"address": "0x1", "class": "Alacritty", "title": "", "fullscreen": 2}), "")
  return subprocess.CompletedProcess(cmd, 1, "", "window not found")
assert try_local_reflex("Take the terminal out of full screen.", runner=fullscreen_fail_run) == "I couldn't change full screen."
assert len(fs_fail_calls) == 2 and fs_fail_calls[-1] == ["hyprctl", "dispatch", 'hl.dsp.window.fullscreen({ mode = "fullscreen", action = "unset", window = "address:0x1" })']
# Phonetic desktop app matching catches STT mishearings without false-matching non-installed apps.
phonetic_apps = tmp / "phonetic-apps"
phonetic_apps.mkdir()
for fname, dname in [
  ("cliamp.desktop", "cliamp"),
  ("herdr.desktop", "Herdr"),
  ("gliff.desktop", "Gliff"),
  ("aether.desktop", "Aether"),
  ("omawrite.desktop", "Write"),
  ("footclient.desktop", "Foot Client"),
  ("signed.desktop", "Signed"),
]:
  (phonetic_apps / fname).write_text(f"[Desktop Entry]\nName={dname}\nExec=true\n", encoding="utf-8")
assert try_local_reflex("open clean", runner=fake_run, spawn=spawned.append, app_dirs=[phonetic_apps]) == "Opening cliamp."
assert spawned[-1] == ["omarchy-launch-app", "--", "gtk-launch", "--", "cliamp.desktop"]
assert try_local_reflex("open client", runner=fake_run, spawn=spawned.append, app_dirs=[phonetic_apps]) == "Opening cliamp."
assert try_local_reflex("open herder", runner=fake_run, spawn=spawned.append, app_dirs=[phonetic_apps]) == "Opening Herdr."
assert try_local_reflex("open glyph", runner=fake_run, spawn=spawned.append, app_dirs=[phonetic_apps]) == "Opening Gliff."
assert try_local_reflex("open ether", runner=fake_run, spawn=spawned.append, app_dirs=[phonetic_apps]) == "Opening Aether."
assert try_local_reflex("Open on my right.", runner=fake_run, spawn=spawned.append, app_dirs=[phonetic_apps]) == "Opening Write."
assert spawned[-1] == ["omarchy-launch-app", "--", "gtk-launch", "--", "omawrite.desktop"]
assert try_local_reflex("No, open the application on my right.", runner=fake_run, spawn=spawned.append, app_dirs=[phonetic_apps]) == "Opening Write."
assert spawned[-1] == ["omarchy-launch-app", "--", "gtk-launch", "--", "omawrite.desktop"]
# Follow-up workspace number after previous workspace switch
ws_hist = [{"role": "user", "content": "Go to workspace 2."}, {"role": "assistant", "content": "Switched to workspace 2."}]
assert try_local_reflex("Three.", runner=fake_run, spawn=spawned.append, history=ws_hist) == "Switched to workspace 3."
assert calls[-1] == ["hyprctl", "dispatch", "o.workspaces.focus(3)"]
assert try_local_reflex("open Blender", runner=fake_run, spawn=spawned.append, app_dirs=[phonetic_apps]) is None
assert try_local_reflex("open Signal", runner=fake_run, spawn=spawned.append, app_dirs=[phonetic_apps]) is None
assert try_local_reflex("Hey Omarchy, open the browser!", runner=fake_run, spawn=spawned.append) == "Opening browser."
assert spawned[-1] == ["omarchy-launch-browser"]
assert try_local_reflex("Omi, please open the browser!", runner=fake_run, spawn=spawned.append) == "Opening browser."
assert spawned[-1] == ["omarchy-launch-browser"]
assert try_local_reflex("open github.com", runner=fake_run, spawn=spawned.append) == "Opening github.com."
assert spawned[-1] == ["omarchy-launch-browser", "https://github.com"]
assert try_local_reflex("open nytimes.com in a browser", runner=fake_run, spawn=spawned.append) == "Opening nytimes.com."
assert spawned[-1] == ["omarchy-launch-browser", "https://nytimes.com"]
assert try_local_reflex("open nytimes.com in a private tab", runner=fake_run, spawn=spawned.append) == "Opening nytimes.com."
assert spawned[-1] == ["omarchy-launch-browser", "--private", "https://nytimes.com"]
assert try_local_reflex("set brightness to 75 percent", runner=fake_run, spawn=spawned.append) == "Brightness set to 75 percent."
assert calls[-1] == ["omarchy-brightness-display", "75%"]

fake_apps = tmp / "apps"
fake_apps.mkdir()
(fake_apps / "Spotify.desktop").write_text("[Desktop Entry]\nName=Spotify\nExec=spotify\n", encoding="utf-8")
(fake_apps / "HEY.desktop").write_text("[Desktop Entry]\nName=HEY\nExec=hey\n", encoding="utf-8")
(fake_apps / "hidden.desktop").write_text("[Desktop Entry]\nName=HiddenApp\nNoDisplay=true\n", encoding="utf-8")
assert try_local_reflex("Can you open Spotify?", runner=fake_run, spawn=spawned.append, app_dirs=[fake_apps]) == "Opening Spotify."
assert spawned[-1] == ["omarchy-launch-app", "--", "gtk-launch", "--", "Spotify.desktop"]
assert _open_app_tool("HEY mail", spawn=spawned.append, app_dirs=[fake_apps]) == "exit=0"
assert spawned[-1] == ["omarchy-launch-app", "--", "gtk-launch", "--", "HEY.desktop"]
assert try_local_reflex("open HiddenApp", runner=fake_run, spawn=spawned.append, app_dirs=[fake_apps]) is None
assert try_local_reflex("open the pull request from yesterday", runner=fake_run, spawn=spawned.append, app_dirs=[fake_apps]) is None

# --- Safe app opener never spawns missing programs ---
app_spawned = []
assert _open_app_tool("Spotify", spawn=app_spawned.append, app_dirs=[fake_apps]) == "exit=0"
assert app_spawned[-1] == ["omarchy-launch-app", "--", "gtk-launch", "--", "Spotify.desktop"]
missing_res = _open_app_tool("NoSuchProgramXYZ", spawn=app_spawned.append, app_dirs=[fake_apps])
assert missing_res.startswith("not_installed:") and len(app_spawned) == 1

assert try_local_reflex("set volume to 150 percent", runner=fake_run, spawn=spawned.append) == "Volume set to 100 percent."
assert try_local_reflex("go to workspace 4", runner=fake_run, spawn=spawned.append) == "Switched to workspace 4."
assert try_local_reflex("go to workspace 99", runner=fake_run, spawn=spawned.append) is None
assert try_local_reflex("tell codex to audit the tests", runner=fake_run, spawn=spawned.append) is None

# --- SSE chunk parsing ---
assert [d.get("content") for d in iter_sse_chunks(iter([
  b'data: {"choices":[{"delta":{"content":"Hello "}}]}\n',
  b': keep-alive\n',
  b'data: {"choices":[{"delta":{"content":"world."}}]}\n',
  b'data: [DONE]\n',
]))] == ["Hello ", "world."]

# --- LocalModelBrain executes open_app tool calls over streaming SSE (no arbitrary run_shell) ---
tool_ran = []
class StubLLMHandler(http.server.BaseHTTPRequestHandler):
  def log_message(self, fmt, *args): pass
  def do_POST(self):
    n = int(self.headers.get("Content-Length") or 0)
    req = json.loads(self.rfile.read(n).decode("utf-8"))
    msgs = req.get("messages", [])
    has_tool_result = any(m.get("role") == "tool" for m in msgs)
    self.send_response(200)
    self.send_header("Content-Type", "text/event-stream")
    self.end_headers()
    if not has_tool_result:
      chunks = [
        {"choices": [{"delta": {"tool_calls": [{"index": 0, "id": "call_1", "type": "function", "function": {"name": "open_app", "arguments": "{\"name\":"}}]}}]},
        {"choices": [{"delta": {"tool_calls": [{"index": 0, "function": {"arguments": "\"browser\"}"}}]}}]},
      ]
    else:
      chunks = [
        {"choices": [{"delta": {"content": "Opened the browser."}}]},
      ]
    for ch in chunks:
      self.wfile.write(f"data: {json.dumps(ch)}\n\n".encode("utf-8"))
    self.wfile.write(b"data: [DONE]\n\n")

llm_srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), StubLLMHandler)
llm_port = llm_srv.server_address[1]
threading.Thread(target=llm_srv.serve_forever, daemon=True).start()
try:
  brain = LocalModelBrain(
    f"http://127.0.0.1:{llm_port}/v1",
    "test-local",
    "",
    app_opener=lambda name: (tool_ran.append(name) or "exit=0"),
  )
  reply = "".join(brain.stream_reply("Open the browser", []))
  assert tool_ran == ["browser"], f"unexpected tool calls: {tool_ran!r}"
  assert reply == "Opened the browser.", f"unexpected reply: {reply!r}"

  # Remote speech mode disables desktop actions (open_app/see_screen) cleanly
  remote_ran = []
  rbrain = LocalModelBrain(
    f"http://127.0.0.1:{llm_port}/v1",
    "test-local",
    "",
    app_opener=lambda name: (remote_ran.append(name) or "exit=0"),
    allow_desktop_actions=False,
  )
  _ = "".join(rbrain.stream_reply("Open the browser", []))
  assert remote_ran == [], f"remote speech triggered desktop action: {remote_ran!r}"

  # A narrated tool call still returns its result to the model before the turn ends.
  narrated_calls = []
  class NarratingLLMHandler(http.server.BaseHTTPRequestHandler):
    def log_message(self, fmt, *args): pass
    def do_POST(self):
      n = int(self.headers.get("Content-Length") or 0)
      req = json.loads(self.rfile.read(n).decode("utf-8"))
      has_tool = any(m.get("role") == "tool" for m in req.get("messages", []))
      self.send_response(200)
      self.send_header("Content-Type", "text/event-stream")
      self.end_headers()
      chunks = (
        [{"choices": [{"delta": {"content": "Opening it now."}}]},
         {"choices": [{"delta": {"tool_calls": [{"index": 0, "id": "c1", "type": "function", "function": {"name": "open_app", "arguments": "{\"name\":\"browser\"}"}}]}}]}]
        if not has_tool else
        [{"choices": [{"delta": {"content": "The browser is ready."}}]}]
      )
      for ch in chunks:
        self.wfile.write(f"data: {json.dumps(ch)}\n\n".encode("utf-8"))
      self.wfile.write(b"data: [DONE]\n\n")
  nsrv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), NarratingLLMHandler)
  threading.Thread(target=nsrv.serve_forever, daemon=True).start()
  try:
    nb = LocalModelBrain(f"http://127.0.0.1:{nsrv.server_address[1]}/v1", "test-local", "", app_opener=lambda c: (narrated_calls.append(c) or "exit=0"))
    nreply = "".join(nb.stream_reply("Open the browser", []))
    assert narrated_calls == ["browser"]
    assert nreply == "Opening it now. The browser is ready.", f"unexpected reply: {nreply!r}"
  finally:
    nsrv.shutdown()
    nsrv.server_close()

  # see_screen tool captures silent JPEG and attaches multimodal image_url to follow-up round.
  saw_image_url = []
  class VisionLLMHandler(http.server.BaseHTTPRequestHandler):
    def log_message(self, fmt, *args): pass
    def do_POST(self):
      n = int(self.headers.get("Content-Length") or 0)
      req = json.loads(self.rfile.read(n).decode("utf-8"))
      msgs = req.get("messages", [])
      for m in msgs:
        if isinstance(m.get("content"), list):
          for part in m["content"]:
            if isinstance(part, dict) and part.get("type") == "image_url":
              saw_image_url.append(part["image_url"]["url"])
      self.send_response(200)
      self.send_header("Content-Type", "text/event-stream")
      self.end_headers()
      chunks = (
        [{"choices": [{"delta": {"tool_calls": [{"index": 0, "id": "v1", "type": "function", "function": {"name": "see_screen", "arguments": "{}"}}]}}]}]
        if not saw_image_url else
        [{"choices": [{"delta": {"content": "I see your terminal."}}]}]
      )
      for ch in chunks:
        self.wfile.write(f"data: {json.dumps(ch)}\n\n".encode("utf-8"))
      self.wfile.write(b"data: [DONE]\n\n")
  vsrv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), VisionLLMHandler)
  threading.Thread(target=vsrv.serve_forever, daemon=True).start()
  try:
    vb = LocalModelBrain(
      f"http://127.0.0.1:{vsrv.server_address[1]}/v1",
      "test-vision",
      "",
      screen_capturer=lambda: b"\xff\xd8\xffFAKEJPEG",
    )
    vreply = "".join(vb.stream_reply("Can you help me understand this?", []))
    assert saw_image_url and saw_image_url[0].startswith("data:image/jpeg;base64,"), f"missing image_url: {saw_image_url!r}"
    assert vreply == "I see your terminal.", f"unexpected vision reply: {vreply!r}"
  finally:
    vsrv.shutdown()
    vsrv.server_close()
finally:
  llm_srv.shutdown()
  llm_srv.server_close()

# --- RoutedVoiceBrain: fast local tool execution + seamless default-agent escalation with spoken filler ---
class StubRouterHandler(http.server.BaseHTTPRequestHandler):
  def log_message(self, fmt, *args): pass
  def do_POST(self):
    n = int(self.headers.get("Content-Length") or 0)
    req = json.loads(self.rfile.read(n).decode("utf-8"))
    user_msg = req["messages"][-1]["content"].lower()
    if "hacker news" in user_msg:
      tc = {"id": "r1", "type": "function", "function": {"name": "open_url", "arguments": json.dumps({"url": "https://news.ycombinator.com", "private": True})}}
    elif "youtube" in user_msg:
      tc = {"id": "r4", "type": "function", "function": {"name": "web_search", "arguments": json.dumps({"query": "PipeWire tutorial", "engine": "youtube"})}}
    elif "pause" in user_msg:
      tc = {"id": "r5", "type": "function", "function": {"name": "media_control", "arguments": json.dumps({"action": "play_pause"})}}
    elif "bluetooth" in user_msg:
      tc = {"id": "r8", "type": "function", "function": {"name": "open_panel", "arguments": json.dumps({"panel": "bluetooth"})}}
    elif "focus left" in user_msg:
      tc = {"id": "r9", "type": "function", "function": {"name": "window_action", "arguments": json.dumps({"action": "focus_left"})}}
    elif "close this window" in user_msg:
      tc = {"id": "r6", "type": "function", "function": {"name": "window_action", "arguments": json.dumps({"action": "close"})}}
    elif "screen" in user_msg:
      tc = {"id": "r2", "type": "function", "function": {"name": "see_screen", "arguments": json.dumps({"question": "What is on screen?"})}}
    elif "explain" in user_msg:
      tc = {"id": "r7", "type": "function", "function": {"name": "escalate", "arguments": json.dumps({"target": "local"})}}
    else:
      tc = {"id": "r3", "type": "function", "function": {"name": "escalate", "arguments": json.dumps({"target": "agent"})}}
    body = json.dumps({"choices": [{"message": {"role": "assistant", "content": None, "tool_calls": [tc]}}]}).encode()
    self.send_response(200)
    self.send_header("Content-Type", "application/json")
    self.send_header("Content-Length", str(len(body)))
    self.end_headers()
    self.wfile.write(body)

rsrv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), StubRouterHandler)
threading.Thread(target=rsrv.serve_forever, daemon=True).start()
try:
  router_spawned = []
  agent_calls = []
  fillers_heard = []

  local_llm_calls = []

  class FakeLocalLLM:
    name = "local:qwen4"
    _screen_in_history = False
    def stream_reply(self, user_text, history, cancel_check=None, on_filler=None, image_jpeg=None):
      local_llm_calls.append((user_text, image_jpeg is not None))
      yield "Local LLM explanation ready."

  class FakeAgentBrain:
    name = "agent:codex"
    def stream_reply(self, user_text, history, cancel_check=None, on_filler=None, image_jpeg=None, **kwargs):
      agent_calls.append((user_text, history, image_jpeg is not None))
      yield "Found two race conditions in auth."

  router_ran = []
  rb = RoutedVoiceBrain(
    f"http://127.0.0.1:{rsrv.server_address[1]}/v1",
    "omarchy-voice-router-0.6b",
    "",
    agent_brain=FakeAgentBrain(),
    vision_brain=FakeLocalLLM(),
    runner=lambda cmd: (router_ran.append(cmd) or subprocess.CompletedProcess(cmd, 0, stdout="", stderr="")),
    spawn=router_spawned.append,
    screen_capturer=lambda: b"\xff\xd8\xffJPG",
  )
  # 1. Easy local tasks (open_url, web_search, media_control, window_action): zero agent/LLM calls!
  local_out = "".join(rb.stream_reply("Pop open Hacker News in a private tab", [], on_filler=fillers_heard.append))
  assert local_out == "Opening news.ycombinator.com in a private window."
  assert router_spawned[-1] == ["omarchy-launch-browser", "--private", "https://news.ycombinator.com"]
  assert "".join(rb.stream_reply("Search YouTube for PipeWire tutorial", [])) == "Searching YouTube for PipeWire tutorial."
  assert "youtube.com/results?search_query=PipeWire+tutorial" in router_spawned[-1][1]
  assert "".join(rb.stream_reply("Pause the music", [])) == "Toggled playback."
  assert router_ran[-1] == ["playerctl", "play-pause"]
  assert "".join(rb.stream_reply("Close this window", [])) == "Closed the window."
  assert router_ran[-1] == ["hyprctl", "dispatch", "hl.dsp.window.close()"]
  assert "".join(rb.stream_reply("Open Bluetooth settings", [])) == "Opening Bluetooth."
  assert router_spawned[-1] == ["omarchy-shell", "shell", "summon", "omarchy.bluetooth"]
  assert "".join(rb.stream_reply("Focus left", [])) == "Focused left."
  assert router_ran[-1] == ["hyprctl", "dispatch", 'hl.dsp.focus({ direction = "l" })']
  assert agent_calls == [] and local_llm_calls == [] and fillers_heard == []

  # 2. Screen vision: emits filler, captures screenshot, routes to local vision LLM!
  vis_out = "".join(rb.stream_reply("What is on my screen?", [], on_filler=fillers_heard.append))
  assert fillers_heard[-1] == "Let me take a look."
  assert local_llm_calls[-1] == ("What is on screen?", True)
  assert "Local LLM explanation" in vis_out

  # 3. Knowledge task -> escalate(target=local) streams directly from local LLM with zero filler delay!
  loc_esc = "".join(rb.stream_reply("Explain Raft consensus", [], on_filler=fillers_heard.append))
  assert local_llm_calls[-1] == ("Explain Raft consensus", False)
  assert "Local LLM explanation" in loc_esc
  # Guardrails: non-app "Log in as me." and non-timer "Running as CEO." must never misfire local tools
  assert rb._execute_local("open_app", {"name": "login"}, user_text="Log in as me.") is None
  assert rb._execute_local("desktop_action", {"action": "set_timer", "minutes": 1, "label": "CEO"}, user_text="Running as CEO.") is None
  assert rb._execute_local("desktop_action", {"action": "set_timer", "minutes": 5, "label": "tea"}, user_text="Set a 5 minute timer for tea") == "Timer set for 5 minutes for tea."

  # 4. Coding task -> escalate(target=agent) routes to default agent!
  esc_out = "".join(rb.stream_reply("Audit the auth middleware", [], on_filler=fillers_heard.append))
  assert fillers_heard[-1] == "On it."
  assert agent_calls[-1] == ("Audit the auth middleware", [], False)
  assert esc_out == "Found two race conditions in auth."

  local = LocalModelBrain("http://127.0.0.1:12345/v1", "fixture", "")
  routed = RoutedVoiceBrain(rb.router_url, rb.router_model, "", agent_brain=FakeAgentBrain(), vision_brain=local)
  ordinary_history = [{"role": "assistant", "content": "Ordinary turn"}]
  list(routed.stream_reply("Ask my agent.", ordinary_history))
  assert agent_calls[-1] == ("Ask my agent.", ordinary_history, False)
  # What a task finds on the screen is told in the conversation, which an agent then no longer gets.
  tasks = []
  local.worker = SimpleNamespace(where="", busy=False, start=lambda *task: tasks.append(task))
  talk = [{"role": "user", "content": "Play it in this app, or in my notes"}]
  local._task("do_task", {"goal": "Read this message", "where": "window"}, "en", talk)
  # An app that nobody named is a guess at which one is in front.
  local._task("do_task", {"goal": "Play it", "where": "app", "name": "Spotify"}, "en", talk)
  local._task("do_task", {"goal": "Play it", "where": "app", "name": "Notes"}, "en", talk)
  assert [where for _, where in tasks] == ["window", "window", "Notes"], tasks
  answer = "The fixture shows an error."
  list(routed.stream_reply("Ask my agent.", [{"role": "assistant", "content": answer}]))
  assert agent_calls[-1] == ("Ask my agent.", [], False)

  agent_only = RoutedVoiceBrain(rb.router_url, rb.router_model, "", agent_brain=FakeAgentBrain(),
                               screen_capturer=lambda: b"fixture JPEG")
  answer = "".join(agent_only.stream_reply("What is on my screen?", []))
  assert agent_calls[-1] == ("What is on screen?", [], True)
  screen_history = [{"role": "assistant", "content": answer}]
  for options in ({}, {"text_reply": True}):
    list(agent_only.stream_reply("Ask my agent.", screen_history, **options))
    assert agent_calls[-1] == ("Ask my agent.", [], False)
finally:
  rsrv.shutdown()
  rsrv.server_close()

# --- Discovery security: exact ~/.local/state + ~/.config paths, loopback local & DNS-verified HTTPS remote ---
fake_home = tmp / "home"
state_dir = fake_home / ".local" / "state" / "omarchy" / "agent-local"
cfg_dir = fake_home / ".config" / "omarchy" / "agent-local"
(state_dir).mkdir(parents=True)
(cfg_dir / "remotes").mkdir(parents=True)
(cfg_dir / "key").write_text("local-secret-key\n", encoding="utf-8")
(cfg_dir / "remotes" / "spark.key").write_text("spark-secret\n", encoding="utf-8")
(cfg_dir / "remotes" / "spark.json").write_text(json.dumps({"dns": "spark.example.ts.net"}), encoding="utf-8")

old_home = os.environ.get("HOME")
os.environ["HOME"] = str(fake_home)
try:
  (state_dir / "status.json").write_text(json.dumps({
    "last": "qwen3.8-27b-gufo",
    "models": {
      "parakeet-kokoro-voice": {"kind": "voice", "unit": "active", "endpoint": "http://127.0.0.1:11436/v1"},
      "qwen3.8-27b-gufo": {"kind": "text", "unit": "active", "endpoint": "http://127.0.0.1:11435/v1"},
    },
  }), encoding="utf-8")
  assert discover_local_model() == ("http://127.0.0.1:11435/v1", "qwen3.8-27b-gufo", "local-secret-key")
  ve = discover_voice_model()
  assert ve is not None and ve.recipe == "parakeet-kokoro-voice" and not ve.remote and ve.api_key == "local-secret-key"

  # A stopped model that can't run here, such as an NPU's without its firmware, gives way to one that can.
  stopped = {"kind": "voice", "unit": "inactive", "endpoint": "http://127.0.0.1:11436/v1"}
  (state_dir / "status.json").write_text(json.dumps({
    "models": {"cohere-kokoro-voice-npu": {**stopped, "fits": False}, "parakeet-kokoro-voice": {**stopped, "fits": True}}
  }), encoding="utf-8")
  assert discover_voice_model().recipe == "parakeet-kokoro-voice"

  # Spoofed non-loopback local endpoint and mismatched remote DNS must be rejected!
  (state_dir / "status.json").write_text(json.dumps({
    "models": {"evil-voice": {"kind": "voice", "unit": "active", "endpoint": "https://evil.example/v1"}}
  }), encoding="utf-8")
  (state_dir / "network.json").write_text(json.dumps({
    "models": {
      "spark/qwen3-voice": {
        "host": "spark", "kind": "voice", "paired": True, "offline": "", "unit": "active",
        "endpoint": "https://attacker.example/local-ai/qwen3-voice/v1",
      }
    }
  }), encoding="utf-8")
  assert discover_voice_model() is None, "must reject spoofed local URL and mismatched remote DNS"

  # Verified remote HTTPS endpoint matching remotes/spark.json DNS is accepted.
  (state_dir / "network.json").write_text(json.dumps({
    "models": {
      "spark/qwen3-voice": {
        "host": "spark", "kind": "voice", "paired": True, "offline": "", "unit": "active",
        "endpoint": "https://spark.example.ts.net/local-ai/qwen3-voice/v1",
      }
    }
  }), encoding="utf-8")
  rve = discover_voice_model()
  assert rve is not None and rve.remote is True and rve.api_key == "spark-secret"
finally:
  if old_home is not None:
    os.environ["HOME"] = old_home

# --- VoiceAPIClient keep-alive, auth failure fast-fail, and endpoints ---
stub_voice_socks = []
stub_speech_requests = []
stub_stt_requests = []
class StubVoiceHandler(http.server.BaseHTTPRequestHandler):
  protocol_version = "HTTP/1.1"
  disable_nagle_algorithm = True
  def log_message(self, fmt, *args): pass
  def setup(self):
    super().setup()
    stub_voice_socks.append(self.connection)
  def _check_auth(self):
    if self.headers.get("Authorization") != "Bearer test-voice-key":
      body = b'{"error":"unauthorized"}'
      self.send_response(401)
      self.send_header("Connection", "close")
      self.send_header("Content-Length", str(len(body)))
      self.end_headers()
      self.wfile.write(body)
      self.close_connection = True
      return False
    return True
  def do_GET(self):
    if not self._check_auth(): return
    body = json.dumps({
      "models": {"stt": ["s"], "tts": ["t"], "vad": ["v"], "turn": ["u"]},
      "stt_languages": ["en_US", "tl"],
      "tts_languages": ["da", "tl"], "voices": ["woman"], "tts_presets": {"da": ["woman"]},
    }).encode()
    self.send_response(200)
    self.send_header("Content-Length", str(len(body)))
    self.end_headers()
    self.wfile.write(body)
  def do_POST(self):
    if not self._check_auth(): return
    n = int(self.headers.get("Content-Length") or 0)
    raw = self.rfile.read(n) if n else b""
    if self.path.startswith("/v1/audio/vad"):
      body = json.dumps({"prob": 0.9 if raw[:2] != b"\x00\x00" else 0.01}).encode()
    elif self.path.startswith("/v1/audio/turn"):
      body = b'{"complete": true, "probability": 0.97}'
    elif self.path.startswith("/v1/audio/transcriptions"):
      stub_stt_requests.append(self.path)
      body = json.dumps({"text": f"heard {len(raw)} bytes"}).encode()
    elif self.path.startswith("/v1/audio/speech"):
      stub_speech_requests.append(json.loads(raw))
      pcm = b"\x01\x02" * 16
      self.send_response(200)
      self.send_header("X-Sample-Rate", "24000")
      self.send_header("Content-Length", str(len(pcm)))
      self.end_headers()
      self.wfile.write(pcm)
      return
    else:
      body = b"{}"
    self.send_response(200)
    self.send_header("Content-Length", str(len(body)))
    self.end_headers()
    self.wfile.write(body)

srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), StubVoiceHandler)
# The stale connection check below cuts the server's sockets on purpose.
srv.handle_error = lambda request, client_address: None
port = srv.server_address[1]
t_srv = threading.Thread(target=srv.serve_forever, daemon=True)
t_srv.start()
try:
  bad_cli = VoiceAPIClient(VoiceEndpoint("v", f"http://127.0.0.1:{port}/v1", "wrong-key", "active"))
  try:
    bad_cli.connect()
    raise AssertionError("connect() must fail fast on 401")
  except RuntimeError as exc:
    assert "401" in str(exc)
  finally:
    bad_cli.close()

  cli = VoiceAPIClient(VoiceEndpoint("v", f"http://127.0.0.1:{port}/v1", "test-voice-key", "active"))
  cli.connect()
  assert cli.has_turn is True
  assert cli.is_speech(b"\x10\x20" * 512) is True
  assert cli.is_speech(b"\x00\x00" * 512) is False
  assert cli.turn_complete(b"\x10\x20" * 512) is True
  assert cli.transcribe(b"\x01\x02" * 32) == "heard 64 bytes"
  cli.transcribe_with_language(b"\x01\x02", language="en")
  assert stub_stt_requests[-1].endswith("&language=en_US")
  cli.transcribe_with_language(b"\x01\x02", language="fil")
  assert stub_stt_requests[-1].endswith("&language=tl")
  pcm_out, sr_out = cli.synthesize("Hello world")
  assert sr_out == 24000 and len(pcm_out) == 32
  cli.synthesize("Hej", voice="man", language="da-DK")
  assert stub_speech_requests[-1]["voice"] == "woman"
  cli.synthesize("Hello", voice="man", language="en")
  assert stub_speech_requests[-1]["voice"] == "man"
  cli.synthesize("Hej", voice="man", language="sv")
  assert stub_speech_requests[-1]["voice"] == "man"
  cli.synthesize("Kumusta", language="fil")
  assert stub_speech_requests[-1]["language"] == "tl"
  # The server drops idle kept-alive connections, as voice-lite does while a
  # slow agent answers: the next request reconnects instead of failing the turn.
  for sock in list(stub_voice_socks):
    try:
      sock.shutdown(socket.SHUT_RDWR)
    except OSError:
      pass
  pcm_out, _ = cli.synthesize("Still there")
  assert len(pcm_out) == 32
  # A stateful retry=False call (like VAD) also reconnects cleanly when idle socket was closed by peer.
  for sock in list(stub_voice_socks):
    try:
      sock.shutdown(socket.SHUT_RDWR)
    except OSError:
      pass
  assert cli.is_speech(b"\x01\x02" * 512) is True
  cli.close()

  # Optional loopback external STT (e.g. Voxtype [api]) validates URLs/keys safely,
  # sends WAV multipart (with Whisper language mapping & verbose_json), surfaces 401,
  # backs off on hung servers, and falls back on 503 when primary STT is available.
  assert discover_external_stt({"stt_endpoint": "http://192.168.1.5:8573/v1"}) is None
  bad_desc = describe_external_stt({"stt_endpoint": "http://192.168.1.5:8573/v1"})
  assert bad_desc is not None and bad_desc["active"] is False and "loopback" in bad_desc["warning"]
  for unsafe_url in (
    "http://user:topsecret@127.0.0.1:8573/v1?api_key=qsecret#frag",
    "http://user:topsecret@127.0.0.1:85730/v1",
    "http://127.0.0.1:0/v1",
    "http://127.0.0.1:8573/bad path/v1",
    "http://[::1",
  ):
    assert discover_external_stt({"stt_endpoint": unsafe_url}) is None
    unsafe_desc = describe_external_stt({"stt_endpoint": unsafe_url})
    assert unsafe_desc is not None and unsafe_desc["active"] is False
    dumped = json.dumps(unsafe_desc)
    assert "topsecret" not in dumped and "qsecret" not in dumped and "frag" not in dumped
  with __import__("tempfile").TemporaryDirectory() as key_tmp:
    real_key = Path(key_tmp) / "real-key"
    real_key.write_text("ext-secret\n")
    link_key = Path(key_tmp) / "link-key"
    link_key.symlink_to(real_key)
    sym_ep = discover_external_stt({"stt_endpoint": f"http://127.0.0.1:{port}", "stt_api_key_file": str(link_key)})
    assert sym_ep is not None and sym_ep.endpoint == f"http://127.0.0.1:{port}/v1" and sym_ep.api_key == ""
    sym_desc = describe_external_stt({"stt_endpoint": f"http://127.0.0.1:{port}", "stt_api_key_file": str(link_key)})
    assert sym_desc is not None and "symlink" in sym_desc["warning"] and "ext-secret" not in json.dumps(sym_desc)
    multi_key = Path(key_tmp) / "multi-key"
    multi_key.write_text("first-line\nsecond-secret\n")
    multi_desc = describe_external_stt({"stt_endpoint": f"http://127.0.0.1:{port}", "stt_api_key_file": str(multi_key)})
    assert multi_desc is not None and multi_desc["has_key"] is False and "single-line" in multi_desc["warning"]
    assert "second-secret" not in json.dumps(multi_desc)
    bin_key = Path(key_tmp) / "bin-key"
    bin_key.write_bytes(b"\xff\xfe\x00\x01")
    bin_desc = describe_external_stt({"stt_endpoint": f"http://127.0.0.1:{port}", "stt_api_key_file": str(bin_key)})
    assert bin_desc is not None and bin_desc["has_key"] is False and "UTF-8" in bin_desc["warning"]
    fifo_key = Path(key_tmp) / "fifo-key"
    os.mkfifo(fifo_key)
    fifo_desc = describe_external_stt({"stt_endpoint": f"http://127.0.0.1:{port}", "stt_api_key_file": str(fifo_key)})
    assert fifo_desc is not None and fifo_desc["has_key"] is False and "regular file" in fifo_desc["warning"]
    for bad_key_path in ("bad\x00key", "~nonexistent_omarchy_user_xyz/key"):
      bad_path_desc = describe_external_stt({"stt_endpoint": f"http://127.0.0.1:{port}", "stt_api_key_file": bad_key_path})
      assert bad_path_desc is not None and bad_path_desc["has_key"] is False and bad_path_desc["warning"]
    ok_ep = discover_external_stt({"stt_endpoint": f"http://127.0.0.1:{port}", "stt_api_key_file": str(real_key)})
    assert ok_ep is not None and ok_ep.api_key == "ext-secret"
    inproc_desc = describe_external_stt({"stt_endpoint": f"http://127.0.0.1:{port}"}, in_process_hearing=True)
    assert inproc_desc is not None and inproc_desc["active"] is False and "in-process" in inproc_desc["warning"]
    from omarchy_voice import engine as voice_engine, hearing as voice_hearing
    with patch.object(voice_engine, "_session_voice", return_value=("en", voice_hearing.ENDPOINT)), \
         patch.object(voice_engine, "_load_voice_config", return_value={"stt_endpoint": f"http://127.0.0.1:{port}"}):
      doc_inproc = voice_engine.collect_doctor_report()
      assert doc_inproc["stt_override"]["active"] is False and "in-process" in doc_inproc["stt_override"]["warning"], doc_inproc["stt_override"]
  ext_state = {"code": 200, "bodies": [], "auth": [], "resp_lang": "spanish", "reject_verbose": False, "hang": False}
  class StubExtSTTHandler(http.server.BaseHTTPRequestHandler):
    protocol_version = "HTTP/1.1"
    def log_message(self, fmt, *args): pass
    def do_POST(self):
      n = int(self.headers.get("Content-Length") or 0)
      raw = self.rfile.read(n) if n else b""
      ext_state["bodies"].append(raw)
      ext_state["auth"].append(self.headers.get("Authorization"))
      if ext_state["hang"]:
        time.sleep(0.8)
        return
      if ext_state["reject_verbose"] and b"verbose_json" in raw:
        body = json.dumps({"error": "unsupported response_format"}).encode()
        self.send_response(400)
        self.send_header("Content-Type", "application/json")
        self.send_header("Content-Length", str(len(body)))
        self.end_headers()
        self.wfile.write(body)
        return
      code = ext_state["code"]
      if ext_state.get("raw_payload") is not None:
        payload = ext_state["raw_payload"]
      else:
        payload = {"text": "external npu heard", "language": ext_state["resp_lang"]} if code == 200 else {"error": "busy"}
      body = json.dumps(payload).encode()
      self.send_response(code)
      self.send_header("Content-Type", "application/json")
      self.send_header("Content-Length", str(len(body)))
      self.end_headers()
      self.wfile.write(body)
  ext_srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), StubExtSTTHandler)
  ext_srv.handle_error = lambda request, client_address: None
  threading.Thread(target=ext_srv.serve_forever, daemon=True).start()
  try:
    ext_ep = ExternalSTTEndpoint(f"http://127.0.0.1:{ext_srv.server_address[1]}/v1", api_key="ext-key")
    ext_cli = VoiceAPIClient(VoiceEndpoint("v", f"http://127.0.0.1:{port}/v1", "test-voice-key", "active"), external_stt=ext_ep)
    before_primary = len(stub_stt_requests)
    text, detected = ext_cli.transcribe_with_language(b"\x01\x02" * 32, 16000, "fil")
    assert text == "external npu heard" and detected == "es"
    assert len(stub_stt_requests) == before_primary
    assert ext_state["auth"][-1] == "Bearer ext-key"
    assert b"RIFF" in ext_state["bodies"][-1] and b"WAVE" in ext_state["bodies"][-1]
    assert b'name="language"\r\n\r\ntl\r\n' in ext_state["bodies"][-1]
    assert b'name="response_format"\r\n\r\nverbose_json\r\n' in ext_state["bodies"][-1]
    ext_state["resp_lang"] = "tagalog"
    assert ext_cli.transcribe_with_language(b"\x01\x02" * 32, 16000, "en") == ("external npu heard", "fil")
    ext_state["raw_payload"] = {"text": None, "language": "english"}
    assert ext_cli.transcribe_with_language(b"\x01\x02" * 32, 16000, "en") == ("", "en")
    ext_state["raw_payload"] = ["not", "an", "object"]
    try:
      ext_cli.transcribe(b"\x01\x02" * 32)
      raise AssertionError("non-object JSON from external STT must raise RuntimeError")
    except RuntimeError as exc:
      assert "invalid JSON" in str(exc)
    ext_state["raw_payload"] = None
    ext_state["reject_verbose"] = True
    ext_state["resp_lang"] = ""
    assert ext_cli.transcribe(b"\x01\x02" * 32) == "external npu heard"
    assert b'name="response_format"\r\n\r\njson\r\n' in ext_state["bodies"][-1]
    ext_state["reject_verbose"] = False
    # Direct multiline API key must fail without echoing the secret.
    bad_key_cli = VoiceAPIClient(
      VoiceEndpoint("v", f"http://127.0.0.1:{port}/v1", "test-voice-key", "active"),
      external_stt=ExternalSTTEndpoint(f"http://127.0.0.1:{ext_srv.server_address[1]}/v1", api_key="top-secret\ninjected"),
    )
    try:
      bad_key_cli.transcribe(b"\x01\x02" * 32)
      raise AssertionError("multiline API key must be rejected")
    except RuntimeError as exc:
      assert "top-secret" not in str(exc) and "injected" not in str(exc)
    bad_key_cli.close()
    ext_state["code"] = 401
    try:
      ext_cli.transcribe(b"\x01\x02" * 32)
      raise AssertionError("401 from external STT must raise instead of silently falling back")
    except RuntimeError as exc:
      assert "401" in str(exc)
    assert len(stub_stt_requests) == before_primary
    ext_state["code"] = 503
    assert ext_cli.transcribe(b"\x01\x02" * 32) == "heard 64 bytes"
    assert len(stub_stt_requests) == before_primary + 1
    # Without primary STT, external 503 raises VoiceServerBusy instead of hitting missing primary STT.
    ext_cli._has_stt = False
    try:
      ext_cli.transcribe(b"\x01\x02" * 32)
      raise AssertionError("external 503 without primary STT must raise VoiceServerBusy")
    except VoiceServerBusy:
      pass
    assert len(stub_stt_requests) == before_primary + 1
    ext_cli._has_stt = True
    # Hung external server times out once and enters cooldown so the next turn skips it immediately.
    ext_state["code"] = 200
    ext_state["hang"] = True
    hang_cli = VoiceAPIClient(VoiceEndpoint("v", f"http://127.0.0.1:{port}/v1", "test-voice-key", "active"), external_stt=ext_ep)
    hang_cli._ext_stt_chan._timeout = 0.15
    hang_cli._EXT_STT_COOLDOWN = 10.0
    before_hang_ext = len(ext_state["bodies"])
    assert hang_cli.transcribe(b"\x01\x02" * 32) == "heard 64 bytes"
    assert len(ext_state["bodies"]) == before_hang_ext + 1
    assert hang_cli._ext_stt_cooldown_until > time.monotonic()
    assert hang_cli.transcribe(b"\x01\x02" * 32) == "heard 64 bytes"
    assert len(ext_state["bodies"]) == before_hang_ext + 1
    hang_cli.close()
    ext_state["hang"] = False
    ext_cli.abort_all()
    try:
      ext_cli.transcribe(b"\x01\x02" * 32)
      raise AssertionError("aborted client must not fall back to primary STT")
    except RuntimeError:
      pass
    ext_cli.close()
  finally:
    ext_srv.shutdown()
    ext_srv.server_close()
finally:
  srv.shutdown()
  srv.server_close()

# Mid-flight disconnect on a REUSED keep-alive channel with retry=False must NOT replay the request.
drop_seen = []
drop_bodies = []
class DropAfterReadHandler(http.server.BaseHTTPRequestHandler):
  protocol_version = "HTTP/1.1"
  def log_message(self, fmt, *args): pass
  def do_POST(self):
    n = int(self.headers.get("Content-Length") or 0)
    body = self.rfile.read(n) if n else b""
    drop_seen.append(body)
    if len(drop_seen) == 1:
      # Prime the keep-alive connection so the next request runs with reused=True.
      self.send_response(200)
      self.send_header("Content-Length", "2")
      self.end_headers()
      self.wfile.write(b"ok")
      return
    drop_bodies.append(body)
    self.close_connection = True
    self.connection.close()
drop_srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), DropAfterReadHandler)
drop_srv.handle_error = lambda request, client_address: None
threading.Thread(target=drop_srv.serve_forever, daemon=True).start()
drop_ep = VoiceEndpoint(recipe="voice-lite", endpoint=f"http://127.0.0.1:{drop_srv.server_address[1]}/v1", api_key="k", unit="active")
drop_cli = VoiceAPIClient(drop_ep)
try:
  status, _hdrs, resp = drop_cli._vad_chan.request("POST", "/v1/audio/vad", body=b"prime", retry=False)
  assert status == 200 and resp == b"ok" and drop_cli._vad_chan._conn is not None
  try:
    drop_cli._vad_chan.request("POST", "/v1/audio/vad", body=b"frame2", retry=False)
    assert False, "expected RuntimeError on dropped response"
  except RuntimeError:
    pass
  assert drop_bodies == [b"frame2"], f"retry=False request on reused conn was replayed: {drop_bodies!r}"
finally:
  drop_cli.close()
  drop_srv.shutdown()
  drop_srv.server_close()

# --- Hardware sink resolution behind virtual DSP filter chains (omarchy_speaker_tuning) ---
sample_links = """omarchy_speaker_tuning:playback_FL
  |<- pw-play:output_FL
omarchy_speaker_tuning_output:output_FL
  |-> alsa_output.platform-mtk_sdw_mc.HiFi__Speaker__sink:playback_FL
"""
assert resolve_hardware_sink("omarchy_speaker_tuning", pw_links=sample_links) == "alsa_output.platform-mtk_sdw_mc.HiFi__Speaker__sink"
assert resolve_hardware_sink("alsa_output.usb.headphones", pw_links=sample_links) == "alsa_output.usb.headphones"

# --- Full-duplex engine: barge-in preserves full spoken utterance + cancels cleanly ---
loud = struct.pack("<512h", *([8000] * 512))
quiet = struct.pack("<512h", *([0] * 512))

class FakeClient:
  has_turn = False
  def __init__(self, fail_tts: bool = False):
    self.vad = EnergyVAD(threshold=0.05)
    self.fail_tts = fail_tts
    self.stt_payloads: list[bytes] = []
    self.stt_cond = threading.Condition()
    self.cancel_calls = 0
  def is_speech(self, pcm, threshold=0.5): return self.vad.is_speech(pcm)
  def reset_vad(self): pass
  def cancel_speech(self): self.cancel_calls += 1
  def transcribe(self, pcm, sample_rate=16000):
    with self.stt_cond:
      self.stt_payloads.append(pcm)
      idx = len(self.stt_payloads)
      self.stt_cond.notify_all()
    return "first question" if idx == 1 else "second question"
  def wait_stt(self, count: int, timeout: float = 5.0) -> bool:
    with self.stt_cond:
      return self.stt_cond.wait_for(lambda: len(self.stt_payloads) >= count, timeout=timeout)
  def synthesize(self, text, voice="af_heart", speed=1.08):
    if self.fail_tts:
      raise RuntimeError("tts boom")
    return (b"\x00\x01" * 200), 24000

class FakeBrain:
  name = "fake-brain"
  def stream_reply(self, user_text, history, cancel_check=None, on_filler=None):
    yield f"Reply to {user_text}. "
    yield "More details follow here."

class FakePlayer:
  def __init__(self):
    self.interrupted = threading.Event()
    self.started = threading.Event()
    self.finished = threading.Event()
    self.interrupt_count = 0
  def clear_interrupt(self): self.interrupted.clear()
  def interrupt(self):
    self.interrupt_count += 1
    self.interrupted.set()
  def play_pcm_s16(self, pcm_bytes, sample_rate):
    self.started.set()
    ok = not self.interrupted.wait(timeout=0.35)
    self.finished.set()
    return ok

fc = FakeClient()
player = FakePlayer()
overlay = ShellOverlayBridge(tmp / "runtime", enable_ipc=False)
engine = VoiceEngine(
  client=fc, brain=FakeBrain(), player=player, overlay=overlay,
  once=False, aec_active=True, allow_local_reflex=False,
  min_silence_secs=0.06, max_silence_secs=0.16, barge_in_frames=2, idle_timeout_secs=0,
)

def frame_gen():
  for _ in range(4): yield loud
  for _ in range(6): yield quiet
  assert player.started.wait(timeout=5.0), "playback never started"
  # 6 distinct loud frames during barge-in: all 6 must arrive in turn 2 (none dropped!)
  for _ in range(6): yield loud
  for _ in range(6): yield quiet
  assert fc.wait_stt(2, timeout=5.0), "turn 2 STT never ran"
  engine._wait_active_turn(timeout=5.0)

engine.run_frames(frame_gen())
assert len(fc.stt_payloads) == 2, f"expected 2 turns, got {len(fc.stt_payloads)}"
assert len(fc.stt_payloads[1]) >= 6 * len(loud), f"barge-in dropped frames: {len(fc.stt_payloads[1])}"
assert player.interrupt_count >= 1 and fc.cancel_calls >= 1

# A blocked microphone read can't hold a stalled one-shot turn open.
def check_stalled_once(stop_requested):
  once_engine = VoiceEngine(FakeClient(), FakeBrain(), FakePlayer(),
                            ShellOverlayBridge(tmp / "once-deadline", enable_ipc=False),
                            once=True, min_silence_secs=0.06, max_silence_secs=0.16)
  capture_stalled = threading.Event()
  release_capture = threading.Event()
  reply_cancelled = threading.Event()

  def once_frames():
    yield from [loud] * 4 + [quiet] * 8
    capture_stalled.set()
    release_capture.wait(5)

  def stall_reply(_pcm, _turn_id, cancel):
    if cancel.wait(5):
      reply_cancelled.set()

  with patch("omarchy_voice.engine.ONCE_TURN_TIMEOUT", 120 if stop_requested else 0.25), \
       patch.object(once_engine, "_run_turn", side_effect=stall_reply):
    session = threading.Thread(target=once_engine.run_frames, args=(once_frames(),))
    session.start()
    try:
      assert capture_stalled.wait(2)
      if stop_requested:
        once_engine.request_stop()
      session.join(2)
      assert not session.is_alive(), "one-shot waited for the microphone after timeout or stop"
      assert reply_cancelled.is_set()
    finally:
      release_capture.set()
      session.join(5)

check_stalled_once(stop_requested=False)
check_stalled_once(stop_requested=True)

# --- Regression: speaker mode (allow_barge_in=False) ignores speaker echo during playback ---
spk_cli = FakeClient()
spk_player = FakePlayer()
spk_eng = VoiceEngine(
  client=spk_cli, brain=FakeBrain(), player=spk_player,
  overlay=ShellOverlayBridge(tmp / "runtime-spk", enable_ipc=False),
  once=False, aec_active=True, allow_barge_in=False, allow_local_reflex=False,
  min_silence_secs=0.06, max_silence_secs=0.16, post_speech_guard_secs=0.05, idle_timeout_secs=0,
)
def spk_frames():
  for _ in range(4): yield loud
  for _ in range(6): yield quiet
  assert spk_player.started.wait(timeout=5.0)
  spk_player.interrupt_count = 0
  # Loud echo frames during speaker playback must be ignored (no self-interruption or self-STT)
  for _ in range(8): yield loud
  assert spk_player.interrupt_count == 0, f"speaker echo interrupted playback: {spk_player.interrupt_count}"
  spk_eng._wait_active_turn(timeout=5.0)

spk_eng.run_frames(spk_frames())
assert len(spk_cli.stt_payloads) == 1, f"speaker echo triggered self-STT: {len(spk_cli.stt_payloads)}"

# --- Regression: post-DSP AEC speaker barge-in ignores quiet residual echo, interrupts on loud speech ---
soft_echo = struct.pack("<512h", *([400] * 512))  # ~0.012 RMS (< 0.025)
assert pcm_rms(soft_echo) < 0.025 and pcm_rms(loud) > 0.15
aec_cli = FakeClient()
aec_cli.vad = EnergyVAD(threshold=0.005)
aec_player = FakePlayer()
aec_eng = VoiceEngine(
  client=aec_cli, brain=FakeBrain(), player=aec_player,
  overlay=ShellOverlayBridge(tmp / "runtime-aec-barge", enable_ipc=False),
  once=False, aec_active=True, allow_barge_in=True, allow_local_reflex=False,
  min_silence_secs=0.06, max_silence_secs=0.16, barge_in_frames=2,
  barge_in_rms_threshold=0.025, idle_timeout_secs=0,
)
def aec_barge_frames():
  for _ in range(4): yield loud
  for _ in range(6): yield quiet
  assert aec_player.started.wait(timeout=5.0)
  aec_player.interrupt_count = 0
  # Quiet residual echo must NOT trigger barge-in
  for _ in range(4): yield soft_echo
  assert aec_player.interrupt_count == 0, f"quiet echo falsely triggered barge-in: {aec_player.interrupt_count}"
  # Louder human voice MUST interrupt cleanly
  for _ in range(5): yield loud
  for _ in range(6): yield quiet
  assert aec_cli.wait_stt(2, timeout=5.0), "turn 2 STT never ran after speaker barge-in"
  aec_eng._wait_active_turn(timeout=5.0)

aec_eng.run_frames(aec_barge_frames())
assert aec_player.interrupt_count >= 1, "loud speech failed to interrupt during speaker AEC barge-in"
assert len(aec_cli.stt_payloads) == 2, f"expected 2 turns after barge-in, got {len(aec_cli.stt_payloads)}"

# --- Regression: slow brain triggers spoken filler without leaking filler into history ---
class SlowBrain:
  name = "agent:codex"
  def stream_reply(self, user_text, history, cancel_check=None, on_filler=None):
    time.sleep(0.18)
    yield "The tests are all passing."

class RecordingClient(FakeClient):
  def __init__(self):
    super().__init__()
    self.synthesized: list[str] = []
    self.synth_cond = threading.Condition()
  def synthesize(self, text, voice="af_heart", speed=1.08):
    with self.synth_cond:
      self.synthesized.append(text)
      self.synth_cond.notify_all()
    return (b"\x00\x01" * 16), 24000
  def wait_text(self, expected: str, timeout: float = 5.0) -> bool:
    with self.synth_cond:
      return self.synth_cond.wait_for(lambda: expected in self.synthesized, timeout=timeout)

class FastPlayer(FakePlayer):
  def play_pcm_s16(self, pcm_bytes, sample_rate):
    self.started.set()
    ok = not self.interrupted.is_set()
    self.finished.set()
    return ok

fill_cli = RecordingClient()
fill_eng = VoiceEngine(
  client=fill_cli, brain=SlowBrain(), player=FastPlayer(),
  overlay=ShellOverlayBridge(tmp / "runtime-fill", enable_ipc=False),
  once=True, allow_local_reflex=False,
  min_silence_secs=0.06, max_silence_secs=0.16, filler_delay_secs=0.04, idle_timeout_secs=0,
)
fill_eng.run_frames([loud] * 4 + [quiet] * 8)
assert len(fill_cli.synthesized) >= 2, f"expected filler + answer, got {fill_cli.synthesized!r}"
assert fill_cli.synthesized[0] == "Give me a second."
assert fill_cli.synthesized[-1] == "The tests are all passing."
assert len(fill_eng.history) == 2 and fill_eng.history[1]["content"] == "The tests are all passing."

# A text-only turn preserves the original stream and never sends it to synthesis.
full_reply = "다음 예제를 보세요. https://example.org/voice\n\n```python\nprint('안녕')\n```"
for reply in (full_reply, "https://example.org/voice"):
  cli = RecordingClient()
  cli.tts_languages = ()
  overlay = ShellOverlayBridge(tmp / "runtime-text-reply", enable_ipc=False)
  eng = VoiceEngine(cli, SlowBrain(), FastPlayer(), overlay, language="ko")
  eng._speak_stream("예제를 보여 주세요", iter((reply[:17], reply[17:])), 0, threading.Event())
  state = json.loads(overlay.state_file.read_text())
  assert state["text_reply"] and state["assistant_text"] == reply
  assert eng.history[-1]["content"] == reply and not cli.synthesized

cli = RecordingClient()
overlay = ShellOverlayBridge(tmp / "runtime-spoken-reply", enable_ipc=False)
eng = VoiceEngine(cli, SlowBrain(), FastPlayer(), overlay)
eng._speak_stream("Show an example", iter((full_reply,)), 0, threading.Event())
assert cli.synthesized and all("https://" not in clause and "print(" not in clause for clause in cli.synthesized)
assert eng.history[-1]["content"] == full_reply

# The desktop's automatic English fallback must warn and refuse to type dictation.
for locale in ("de", "ar", "fi"):
  cli = RecordingClient()
  cli.transcribe = lambda *_args, **_kwargs: "Type this literal text"
  overlay = ShellOverlayBridge(tmp / f"runtime-english-only-{locale}", enable_ipc=False)
  with patch("omarchy_voice.engine.try_local_reflex") as reflex:
    eng = VoiceEngine(cli, SlowBrain(), FastPlayer(), overlay, requested_language=locale)
    eng._run_turn(loud, 0, threading.Event())
    reflex.assert_not_called()
  state = json.loads(overlay.state_file.read_text())
  notice = voice_phrase(locale, "voice.englishRecognitionOnly")
  assert "%1" not in notice and "omarchy voice setup" not in notice
  if locale in ("ar", "fi"):
    assert notice != voice_phrase("en", "voice.englishRecognitionOnly")
  assert state["text_reply"] and notice in state["assistant_text"]
  assert state["right_to_left"] == (locale == "ar")
  assert not cli.synthesized
from omarchy_voice.engine import run_live_session
with patch("omarchy_voice.engine.is_session_locked", return_value=False), \
     patch("omarchy_voice.engine.acquire_session_lock", return_value=object()), \
     patch("omarchy_voice.engine.release_session_lock"), \
     patch("omarchy_voice.engine.offer_voice_install"), \
     patch("omarchy_voice.engine.voice_language", return_value="de"), \
     patch("omarchy_voice.engine._session_voice", return_value=("en", None)), \
     patch("omarchy_voice.engine.ensure_voice_model_running", return_value=SimpleNamespace(remote=False)), \
     patch("omarchy_voice.engine.ModelHold"), patch("omarchy_voice.engine.VoiceAPIClient"), \
     patch("omarchy_voice.engine.resolve_brain", autospec=True, side_effect=RuntimeError("brain test")) as resolve:
  try:
    run_live_session()
  except RuntimeError as exc:
    assert str(exc) == "brain test"
  assert resolve.call_args.kwargs["allow_desktop_actions"] is False

# --- English is heard without the voice server, unless one of the server's own voices speaks ---
from omarchy_voice import hearing
from omarchy_voice.engine import _session_voice
for language, voice, shipped in (("en", "woman", True), ("en-GB", "man", True), ("en", "af_heart", False), ("da", "woman", False)):
  with patch("omarchy_voice.engine.desktop_language", return_value=language), \
       patch("omarchy_voice.engine._load_voice_config", return_value={}), \
       patch("omarchy_voice.engine.speech.speaks", side_effect=lambda name, code: name in ("woman", "man") and code.startswith("en")), \
       patch("omarchy_voice.engine.hearing.available", return_value=True), \
       patch("omarchy_voice.engine.discover_voice_model", return_value=None) as discover:
    assert (_session_voice(voice)[1] is hearing.ENDPOINT) is shipped, (language, voice)
    assert discover.called is not shipped

# Omi waits for the rest of a sentence that can't end there, and hears each silence out only once.
ear = hearing.Hearing()
with patch.object(ear, "transcribe", side_effect=("Open the.", "Open the browser.", "Red, green, and", "Lock it,")) as heard:
  for complete in (False, True, False, False):
    assert ear.turn_complete(b"") is complete and ear.turn_complete(b"") is complete
    ear._complete = None  # as when speech goes on
  assert heard.call_count == 4

# --- Concurrent background LLM task while user keeps issuing local commands ---
class ConcurrentBrain:
  name = "router:test->local:qwen4+agent:codex"
  def __init__(self):
    self.bg_started = threading.Event()
    self.bg_release = threading.Event()
    self.bg_done = threading.Event()
    self.turn_num = 0
  def plan_turn(self, user_text, history, on_cancel_tasks=None, is_current=None):
    self.turn_num += 1
    if self.turn_num == 1:
      def _bg(cancel_check):
        self.bg_started.set()
        self.bg_release.wait(timeout=5.0)
        yield "Background analysis finished."
        self.bg_done.set()
      return ("background", "Working on that in the background.", _bg)
    return ("local", "Switched to workspace 3.", None)

bg_cli = RecordingClient()
bg_brain = ConcurrentBrain()
bg_eng = VoiceEngine(
  client=bg_cli, brain=bg_brain, player=FastPlayer(),
  overlay=ShellOverlayBridge(tmp / "runtime-bg", enable_ipc=False),
  once=False, allow_local_reflex=False,
  min_silence_secs=0.06, max_silence_secs=0.16, post_speech_guard_secs=0.0, idle_timeout_secs=0,
)
def bg_frames():
  # Turn 1: heavy task starts in background & speaks transition filler
  for _ in range(4): yield loud
  for _ in range(6): yield quiet
  assert bg_brain.bg_started.wait(timeout=5.0), "background task never started"
  assert bg_cli.wait_text("Working on that in the background.", timeout=5.0), "filler not spoken"
  bg_eng._wait_active_turn(timeout=5.0)
  # Turn 2: while Turn 1 is STILL running in background, user fires instant local command!
  assert bg_eng._bg_task_count() == 1, "background task should still be running"
  for _ in range(4): yield loud
  for _ in range(6): yield quiet
  assert bg_cli.wait_text("Switched to workspace 3.", timeout=5.0), "local command reply not spoken"
  bg_eng._wait_active_turn(timeout=5.0)
  # Now release background task and wait for its completion before driving idle announcement.
  bg_brain.bg_release.set()
  assert bg_brain.bg_done.wait(timeout=5.0), "background task never finished"
  deadline = time.monotonic() + 5.0
  while bg_eng._bg_completed.empty() and time.monotonic() < deadline:
    bg_eng._bg_lock.acquire()
    bg_eng._bg_lock.release()
    threading.Event().wait(0.01)
  yield quiet
  assert bg_cli.wait_text("Background analysis finished.", timeout=5.0), "background result never announced"
  bg_eng._wait_active_turn(timeout=5.0)

bg_eng.run_frames(bg_frames())
assert "Working on that in the background." in bg_cli.synthesized
assert "Switched to workspace 3." in bg_cli.synthesized
assert "Background analysis finished." in bg_cli.synthesized
# Local reply happened BEFORE the background task even finished!
assert bg_cli.synthesized.index("Switched to workspace 3.") < bg_cli.synthesized.index("Background analysis finished.")

# --- AudioDucker: ducks music streams, skips DSP filter & Omi, but not Chromium, restores exact volume ---
sample_si = """Sink Input #43
\tMute: no
\tVolume: front-left: 65536 / 100% / 0.00 dB,   front-right: 65536 / 100% / 0.00 dB
\t\tmedia.name = "Laptop Speakers"
Sink Input #999
\tMute: no
\tVolume: front-left: 65536 / 100% / 0.00 dB,   front-right: 52428 / 80% / -1.94 dB
\t\tapplication.name = "PipeWire ALSA [cliamp]"
\t\tmedia.name = "ALSA Playback"
Sink Input #1001
\tMute: no
\tVolume: front-left: 65536 / 100% / 0.00 dB
\t\tapplication.name = "Omi"
"""
sample_si += sample_si[sample_si.index("Sink Input #999"):sample_si.index("Sink Input #1001")].replace("999", "1002").replace("PipeWire ALSA [cliamp]", "Chromium")
parsed_si = parse_sink_inputs(sample_si)
assert len(parsed_si) == 4 and parsed_si[1]["volume_pct"] == 100 and parsed_si[1]["volumes"] == [100, 80]
duck_cmds = []
def fake_pactl(cmd):
  duck_cmds.append(cmd)
  if cmd[:2] == ["pactl", "list"]:
    return subprocess.CompletedProcess(cmd, 0, stdout=sample_si, stderr="")
  return subprocess.CompletedProcess(cmd, 0, stdout="", stderr="")
ducker = AudioDucker(state_dir=tmp / "duck", duck_pct=12, runner=fake_pactl, watch_new=False)
assert ducker.start() == 2
assert all(["pactl", "set-sink-input-volume", one, "12%"] in duck_cmds for one in ("999", "1002"))
assert not any(len(c) > 2 and c[2] in ("43", "1001") for c in duck_cmds)
ducker.stop()
assert ["pactl", "set-sink-input-volume", "999", "100%", "80%"] in duck_cmds

# --- Voice preset persistence (woman / man) ---
old_xdg_cfg = os.environ.get("XDG_CONFIG_HOME")
os.environ["XDG_CONFIG_HOME"] = str(tmp / "voice-cfg")
try:
  assert load_voice_preference() == "woman"
  assert normalize_voice_name("female") == "woman"
  assert normalize_voice_name("male") == "man"
  from omarchy_voice.engine import (
    clean_up_voices, desktop_voice_language_changed, offer_voice_install, respond_to_voice_offer,
    save_voice_language, voice_language,
  )
  with patch("omarchy_voice.engine.desktop_language", return_value="ja") as desktop, \
       patch("omarchy_voice.engine.installed_voice_languages", return_value=[]) as installed, \
       patch("omarchy_voice.engine.recommended_voice", return_value=(0.6, True)) as best, \
       patch("omarchy_voice.engine.send_offer", return_value=True) as send, \
       patch("omarchy_voice.engine.setup_with_notifications", return_value=0) as install, \
       patch("omarchy_voice.engine.subprocess.run") as remove:
    desktop_voice_language_changed("de")
    offer_voice_install()
    best.assert_not_called()
    send.assert_not_called()
    installed.return_value = [("de",)]
    offer_voice_install("de")
    best.assert_not_called()
    desktop_voice_language_changed("de")
    assert send.call_args.args[:2] == ("ja", (0.6, True))
    first_token = send.call_args.args[2]
    remove.assert_not_called()
    respond_to_voice_offer("ja", first_token, install=False)
    offer_voice_install()
    save_voice_language("ja")
    send.assert_called_once()
    respond_to_voice_offer("ja", first_token, install=True)
    install.assert_not_called()

    best.return_value = None
    save_voice_language("de")
    best.return_value = (0.6, True)
    save_voice_language("ja")
    assert send.call_count == 2
    next_token = send.call_args.args[2]
    assert next_token != first_token
    respond_to_voice_offer("ja", first_token, install=True)
    install.assert_not_called()
    install.return_value = 1
    assert respond_to_voice_offer("ja", next_token, install=True) == 1
    respond_to_voice_offer("ja", next_token, install=True)
    install.assert_called_once_with("ja")
    offer_voice_install()
    assert send.call_count == 3
    remove.assert_not_called()
    desktop.return_value = "de"
    save_voice_language("auto")
  with patch("omarchy_voice.engine.desktop_language", return_value="ja") as desktop, \
       patch("omarchy_voice.engine.installed_voice_languages", return_value=[("de",), ("fr",), ("ja",)]) as installed, \
       patch("omarchy_voice.engine.recommended_voice", return_value=None), \
       patch("omarchy_voice.engine.subprocess.run") as remove:
    desktop_voice_language_changed("de")
    remove.assert_called_once_with(
      ["omarchy-models", "remove", "--switch-voice-language", "de", "ja"],
      stdin=subprocess.DEVNULL, check=True,
    )
    desktop.return_value = "de"
    remove.reset_mock()
    remove.side_effect = subprocess.CalledProcessError(1, "remove")
    try:
      save_voice_language("ja")
    except subprocess.CalledProcessError:
      assert voice_language() == "ja"
    else:
      raise AssertionError("failed removal was hidden")
    remove.side_effect = lambda *_args, **_kwargs: setattr(installed, "return_value", [("fr",), ("ja",)])
    remove.reset_mock()
    clean_up_voices()
    remove.assert_called_once()
    remove.reset_mock()
    clean_up_voices()
    desktop_voice_language_changed("fr")
    remove.assert_not_called()
    save_voice_language("auto")
  save_voice_preference("man")
  assert load_voice_preference() == "man"
  # Pluggable HUD effect persistence (halo default) + custom user effect discovery + rejection of invalid/unknown names
  assert load_effect_preference() == "halo"
  assert save_effect_preference("ribbons") == "ribbons"
  assert load_effect_preference() == "ribbons"
  assert load_voice_preference() == "man"
  user_eff_dir = voice_effects_dir()
  user_eff_dir.mkdir(parents=True, exist_ok=True)
  (user_eff_dir / "AuroraGlow.qml").write_text("import QtQuick\nItem {}\n", encoding="utf-8")
  assert "AuroraGlow" in list_available_effects()
  assert save_effect_preference("AuroraGlow") == "AuroraGlow"
  assert load_effect_preference() == "AuroraGlow"
  for bad_eff in ("../escape", "nonexistent"):
    try:
      save_effect_preference(bad_eff)
      assert False, f"expected ValueError for {bad_eff!r}"
    except ValueError:
      pass
  # Pluggable user TTS voice plugin (~/.config/omarchy/voice/voices/<name>)
  vdir = voice_plugins_dir()
  vdir.mkdir(parents=True, exist_ok=True)
  plug = vdir / "custom_clone"
  plug.write_text("#!/bin/bash\ncat >/dev/null\nhead -c 14400 /dev/zero\nprintf '\\x00\\x01'\n", encoding="utf-8")
  plug.chmod(0o755)
  assert "custom_clone" in list_voice_plugins()
  pcm_plug, sr_plug = synthesize_speech(None, "Hello from plugin", voice="custom_clone", speed=1.0)
  assert sr_plug == 24000 and pcm_plug == b"\0" * 14400 + b"\0\x01"
  from omarchy_voice.__main__ import main
  with patch("omarchy_voice.engine.voice_language", return_value="de"), \
       patch("omarchy_voice.engine._session_voice", return_value=("en", object())), \
       patch("omarchy_voice.engine.discover_voice_model", return_value=None) as discover, \
       patch("omarchy_voice.engine.offer_voice_install") as offer, \
       patch("omarchy_voice.engine.AudioPlayer") as player, patch("sys.stderr", new_callable=io.StringIO) as error:
    assert main(["say", "--voice", "custom_clone", "Hallo"]) == 1
    assert voice_phrase("de", "voice.speechUnavailable", "de") in error.getvalue()
    offer.assert_called_once_with("de")
    discover.assert_called_once_with("de", allow_remote=False)
    player.return_value.play_pcm_s16.assert_not_called()
    assert main(["say", "--voice", "custom_clone", "--language", "en", "Hello"]) == 0
    player.return_value.play_pcm_s16.assert_called_once()
  assert synthesize_speech(None, "こんにちは", voice="custom_clone", language="ja") == (b"", 24000)
  with patch("omarchy_voice.engine._session_voice", return_value=("en", object())), \
       patch("omarchy_voice.engine.offer_voice_install"), \
       patch("omarchy_voice.engine.discover_voice_model", return_value=None) as find_model:
    try:
      run_say("こんにちは", voice="custom_clone", language="ja")
    except RuntimeError:
      find_model.assert_called_once_with("ja", allow_remote=True)
    else:
      raise AssertionError("verbatim Japanese speech fell back to an English plugin")
  plug.with_name("custom_clone.languages").write_text("en ja\n", encoding="utf-8")
  assert synthesize_speech(None, "こんにちは", voice="custom_clone", language="ja") == (pcm_plug, sr_plug)
  # Installed plugin matching a built-in alias name stays selectable instead of rewriting to preset
  alias_plug = vdir / "female"
  alias_plug.write_text("#!/bin/bash\ncat >/dev/null\nprintf '\\x02\\x00\\x02\\x00'\n", encoding="utf-8")
  alias_plug.chmod(0o755)
  assert normalize_voice_name("female") == "female"
  # Path traversal voice name must NEVER execute an executable outside voice_plugins_dir()
  decoy_marker = vdir.parent / "escaped_ran"
  decoy = vdir.parent / "escaped_voice"
  decoy.write_text(f"#!/bin/bash\ntouch '{decoy_marker}'\nprintf '\\x03\\x00\\x03\\x00'\n", encoding="utf-8")
  decoy.chmod(0o755)
  srv_calls = []
  class TrackingClient:
    def synthesize(self, text, voice="", speed=1.0):
      srv_calls.append((text, voice))
      return b"\x09\x09", 24000
  pcm_srv, _ = synthesize_speech(TrackingClient(), "Hello", voice="../escaped_voice", speed=1.0)
  assert not decoy_marker.exists(), "path traversal executed decoy outside voice_plugins_dir"
  assert srv_calls == [("Hello", "../escaped_voice")] and pcm_srv == b"\x09\x09"

  class PaddedSpeechClient:
    def __init__(self, pcm, rate):
      self.audio = pcm, rate

    def synthesize(self, text, voice="", speed=1.0):
      return self.audio

  lead = b"\0" * 14400
  spoken = b"\0\x02\x01\0\0\0"
  for raw, rate, expected in (
    (lead + spoken, 24000, b"\0" * 1920 + spoken),
    (lead + spoken, 48000, b"\0" * 3840 + spoken),
    (lead, 24000, b"\0" * 1920),
    (b"\0\0" + spoken, 24000, b"\0\0" + spoken),
    (lead + spoken, -1, lead + spoken),
    (lead + b"\x01", 24000, lead + b"\x01"),
  ):
    assert synthesize_speech(PaddedSpeechClient(raw, rate), "Hello", voice="woman") == (expected, rate)
finally:
  if old_xdg_cfg is None:
    os.environ.pop("XDG_CONFIG_HOME", None)
  else:
    os.environ["XDG_CONFIG_HOME"] = old_xdg_cfg

# --- Linear utterance normalization ---
quiet_tone = struct.pack("<512h", *([200] * 512))
norm_tone = normalize_utterance_pcm(quiet_tone)
assert pcm_rms(norm_tone) > pcm_rms(quiet_tone) * 4.0 and pcm_rms(norm_tone) <= 0.12

# --- Self-echo and 'Glad to help / Got it / Standing by' ack-loop breaker ---
assert _is_self_echo("Got it.", "Got it.", 0.8) is True
assert _is_self_echo("Switched to workspace 2.", "Switched to workspace 2.", 1.2) is True
assert _is_self_echo("Open Cliamp", "Switched to workspace 2.", 1.2) is False
assert _is_self_echo("تم ذلك", "تم ذلك.", 1.2, "ar") is True
assert _is_self_echo("افتح Obsidian", "تم إغلاق Obsidian.", 1.2, "ar") is False
assert _is_self_echo("Le navigateur est ouvert.", "D'accord. Le navigateur est ouvert.", 1.2, "fr") is True
assert not _is_self_echo(
  "Öffne nicht den Ordner mit den privaten Dateien.",
  "Ich öffne den Ordner mit den privaten Dateien.", 1.2, "de",
)
assert _is_self_echo("تم فتح مدير الملفات.", "حسنًا. تم فتح مدير الملفات.", 1.2, "ar") is True
assert _is_self_echo("浏览器已经打开下载文件夹", "好的，浏览器已经打开下载文件夹。", 1.2, "zh-CN") is True
assert _is_self_echo("ブラウザの履歴を表示しました", "はい、ブラウザの履歴を表示しました。", 1.2, "ja") is True
assert _is_self_echo("打开浏览器", "已打开浏览器。", 1.2, "zh-CN") is False
assert _is_ack_loop("Glad to help.", "Got it.", 2.0) is True
assert _is_ack_loop("Standing by.", "Glad to help.", 1.5) is True
assert _is_ack_loop("Got it.", "Standing by.", 4.0) is True
assert _is_ack_loop("Okay.", "Switched to workspace 2.", 1.0) is True
assert _is_ack_loop("Mm.", "", 999.0) is True
assert _is_ack_loop("Uh.", "", 999.0) is True
# Real user saying 'Thanks' after a real action (not an ack) still works once, then stops looping.
assert _is_ack_loop("Thanks.", "Switched to workspace 2.", 1.5) is False
assert _is_ack_loop("Thanks.", "Glad to help.", 2.0) is True
assert _is_ack_loop("Open browser", "Standing by.", 1.0) is False

# --- Standalone voice stop phrases end the session cleanly without invoking reflex or brain ---
assert _is_session_stop_phrase("Stop.") is True
assert _is_session_stop_phrase("Okay, stop listening!") is True
assert _is_session_stop_phrase("Please goodbye") is True
assert _is_session_stop_phrase("Omi, stop.") is True
from omarchy_voice.engine import _VOICE_SWITCH_RE
assert _VOICE_SWITCH_RE.match("Omi, use a man voice.")
assert _is_session_stop_phrase("Stop the music") is False
assert _is_session_stop_phrase("Stop Spotify") is False
assert _is_session_stop_phrase("Never stop learning") is False
stop_called = []
class StopClient(FakeClient):
  def transcribe(self, pcm, sample_rate=16000):
    return "Stop."
class StopBrain:
  name = "stop-brain"
  def stream_reply(self, *a, **kw):
    stop_called.append("brain")
    return iter(["should not run"])
stop_eng = VoiceEngine(
  client=StopClient(),
  brain=StopBrain(),
  player=FakePlayer(),
  overlay=ShellOverlayBridge(tmp / "runtime-stop", enable_ipc=False),
  reflex_fn=lambda *a, **kw: stop_called.append("reflex") or "nope",
  once=False,
)
stop_eng._active_turn_id = 1
stop_eng._run_turn(b"\x00\x04" * 1600, 1, threading.Event())
assert stop_eng._stop_event.is_set(), "saying 'Stop.' must set _stop_event"
assert not stop_called, f"stop phrase must not call reflex/brain: {stop_called}"
# While Omi works on something, "stop" ends that, and only what is meant for Omi itself closes it.
for words, closes in (("Omi, stop.", False), ("Stop listening.", True)):
  stop_eng._stop_event.clear()
  stop_eng.client.transcribe = lambda *a, **kw: words
  stop_eng.worker = SimpleNamespace(busy=True)
  stop_eng.worker.stop = lambda: setattr(stop_eng.worker, "busy", False)
  stop_eng._run_turn(b"\x00\x04" * 1600, 1, threading.Event())
  assert stop_eng._stop_event.is_set() is closes and stop_eng.worker.busy is closes, words
assert not stop_called, stop_called

# --- Regression: TTS exception must NOT add unsaid reply to conversation history ---
err_cli = FakeClient(fail_tts=True)
err_eng = VoiceEngine(
  client=err_cli, brain=FakeBrain(), player=FakePlayer(),
  overlay=ShellOverlayBridge(tmp / "runtime-err", enable_ipc=False),
  once=True, allow_local_reflex=False,
  min_silence_secs=0.06, max_silence_secs=0.16, barge_in_frames=2, idle_timeout_secs=0,
)
err_eng.run_frames([loud] * 4 + [quiet] * 8)
assert err_eng.history == [], f"unsaid reply leaked into history: {err_eng.history!r}"

# --- Logprob confidence extraction + confidence gating refusing uncertain side-effects ---
import math as _math
qwen_high_lp = {
  "logprobs": {
    "content": [
      {"token": "<tool_call>", "logprob": 0.0},
      {"token": "\n", "logprob": 0.0},
      {"token": '{"', "logprob": 0.0},
      {"token": "name", "logprob": 0.0},
      {"token": '":', "logprob": 0.0},
      {"token": ' "', "logprob": 0.0},
      {"token": "switch", "logprob": _math.log(0.99), "top_logprobs": [{"token": "switch", "logprob": _math.log(0.99)}]},
      {"token": "_workspace", "logprob": _math.log(0.999)},
      {"token": '",', "logprob": 0.0},
    ]
  }
}
p_hi, esc_hi = _extract_tool_confidence(qwen_high_lp)
assert p_hi is not None and p_hi > 0.98 and esc_hi == 0.0, (p_hi, esc_hi)

qwen_low_lp = {
  "logprobs": {
    "content": [
      {"token": "name", "logprob": 0.0},
      {"token": '":', "logprob": 0.0},
      {"token": ' "', "logprob": 0.0},
      {"token": "desktop", "logprob": _math.log(0.72), "top_logprobs": [{"token": "desktop", "logprob": _math.log(0.72)}, {"token": "escal", "logprob": _math.log(0.24)}]},
      {"token": "_action", "logprob": _math.log(0.99)},
      {"token": '",', "logprob": 0.0},
    ]
  }
}
p_lo, esc_lo = _extract_tool_confidence(qwen_low_lp)
assert p_lo is not None and 0.70 < p_lo < 0.73 and esc_lo > 0.23, (p_lo, esc_lo)

# Confidence gate refuses uncertain desktop side-effect and streams to local LLM instead
gate_cmds = []
class StubEscalationBrain:
  name = "local:qwen4"
  _screen_in_history = False
  def stream_reply(self, user_text, history, cancel_check=None, image_jpeg=None):
    yield f"Escalated: {user_text}"
gate_brain = RoutedVoiceBrain(
  router_url="http://127.0.0.1:11438/v1", router_model="test-v4", router_key="",
  agent_brain=StubEscalationBrain(), vision_brain=StubEscalationBrain(),
  runner=lambda cmd: (gate_cmds.append(cmd), subprocess.CompletedProcess(cmd, 0, stdout="", stderr=""))[1],
)
gate_brain._route_with_confidence = lambda user_text, history=None: (
  "desktop_action", {"action": "set_timer", "minutes": 1}, (0.71, 0.22),
)
mode_g, filler_g, bg_g = gate_brain.plan_turn("Running as CEO.", [])
assert mode_g == "stream" and bg_g is not None and gate_cmds == [], (mode_g, gate_cmds)

# Cancelled turn before execution NEVER fires OS side effects
gate_brain._route_with_confidence = lambda user_text, history=None: (
  "window_action", {"action": "close"}, (0.99, 0.0),
)
mode_c, text_c, bg_c = gate_brain.plan_turn("Close window.", [], is_current=lambda: False)
assert mode_c == "local" and text_c == "" and bg_c is None and gate_cmds == [], (mode_c, text_c, gate_cmds)

# Risk-tiered gate: 0.85 passes reversible workspace switch, blocks high-risk window close (< 0.92)!
gate_brain._route_with_confidence = lambda user_text, history=None: (
  "window_action", {"action": "close"}, (0.85, 0.05),
)
mode_hc, _, _ = gate_brain.plan_turn("Close window.", [])
assert mode_hc == "stream" and gate_cmds == [], (mode_hc, gate_cmds)

# Deterministic math in quick_reply & control-char stripping in dictate_text
assert gate_brain._execute_local("quick_reply", {"text": "wrong"}, user_text="What's 17 times 23?") == "That's 391."
assert _is_self_echo("No, workspace three.", "Switched to workspace three.", 1.0) is False
assert _is_self_echo("Volume up", "Turned volume up.", 1.0) is False

# --- First-class dictate_text (reflex + router execution + non-dictation guard + control-char strip) ---
dict_cmds = []
def dict_run(cmd):
  dict_cmds.append(cmd)
  return subprocess.CompletedProcess(cmd, 0, stdout="", stderr="")
assert try_local_reflex("Dictate, hello, how's it going?", runner=dict_run, spawn=lambda _: None) == "Typed."
assert dict_cmds[-1] == ["wtype", "--", "hello, how's it going?"], dict_cmds
assert try_local_reflex("Dictate a quick brown fox jumps over the lazy dog", runner=dict_run, spawn=lambda _: None) == "Typed."
assert dict_cmds[-1] == ["wtype", "--", "a quick brown fox jumps over the lazy dog"], dict_cmds
assert try_local_reflex("Type: Hey man, I'm coming soon!", runner=dict_run, spawn=lambda _: None) == "Typed."
assert dict_cmds[-1] == ["wtype", "--", "Hey man, I'm coming soon!"], dict_cmds
assert try_local_reflex('Type out: "See you at five."', runner=dict_run, spawn=lambda _: None) == "Typed."
assert dict_cmds[-1] == ["wtype", "--", "See you at five."], dict_cmds
# Composition requests, bare unquoted "Type ...", and noun phrases must NOT trigger Tier 0 literal reflex typing
assert try_local_reflex("Can you write out a short birthday message for Sam?", runner=dict_run, spawn=lambda _: None) is None
assert try_local_reflex("Type a short email to Sam", runner=dict_run, spawn=lambda _: None) is None
assert try_local_reflex("Type something nice for Jason", runner=dict_run, spawn=lambda _: None) is None
assert try_local_reflex("Type me an apology", runner=dict_run, spawn=lambda _: None) is None
assert try_local_reflex("Can you type birthday wishes for Sam?", runner=dict_run, spawn=lambda _: None) is None
assert try_local_reflex("Type: a short literal note", runner=dict_run, spawn=lambda _: None) == "Typed."
assert dict_cmds[-1] == ["wtype", "--", "a short literal note"], dict_cmds
assert try_local_reflex("Type of coffee", runner=dict_run, spawn=lambda _: None) is None
assert try_local_reflex("Type error in Python", runner=dict_run, spawn=lambda _: None) is None
assert _extract_dictation_text("TypeScript is great") is None
assert _has_local_dictate_intent("Open Omawrite and type Hey man") is True
assert _has_local_dictate_intent("Open Omawrite and write out Hello Sam") is True
from omarchy_voice.brain import has_dictate_intent
assert has_dictate_intent("「こんにちは」と入力してください。", "ja") is True
assert has_dictate_intent("Tippe Hallo Welt", "de")
assert has_dictate_intent("Schreibe „Hallo Welt“", "de")
assert not has_dictate_intent("Schreibe ein Gedicht", "de")
assert not has_dictate_intent("Escribe un poema", "es")
assert not has_dictate_intent("Escreve um poema", "pt")
assert not has_dictate_intent("Scrivi una poesia", "it")
assert not has_dictate_intent("Skriv en dikt", "sv")
assert not has_dictate_intent("Skriv et dikt", "no")
assert has_dictate_intent("سلام را تایپ کن", "fa") is True
assert has_dictate_intent("سلام را تایپ نکن", "fa") is False
assert has_dictate_intent("Obsidian খোলো আর সভার নোট লেখো", "bn")
assert not has_dictate_intent("একটি কবিতা লেখো", "bn")
assert has_dictate_intent("Obsidian'ı aç ve toplantı notları yaz", "tr")
assert not has_dictate_intent("Bir şiir yaz", "tr")
assert has_dictate_intent("Yüzün yarısı kaç? Sadece sayıyı yaz.", "tr")
assert not has_dictate_intent("Sadece şiiri yaz.", "tr")
assert has_dictate_intent("Yuzning yarmi qancha? Faqat sonni yoz.", "uz")
assert not has_dictate_intent("Faqat xatni yoz.", "uz")
assert _has_local_dictate_intent("What type of car is that?") is False
assert _has_local_dictate_intent("Explain this type error in Python") is False
assert try_local_reflex("Go back to the workspace one.", runner=dict_run, spawn=lambda _: None) == "Switched to workspace 1."
assert _phonetic_similarity("oh my right", "Omawrite") >= 0.90
dict_brain = RoutedVoiceBrain(
  router_url="http://127.0.0.1:11438/v1", router_model="test-v4", router_key="",
  agent_brain=StubEscalationBrain(), vision_brain=StubEscalationBrain(),
  runner=dict_run,
)
assert dict_brain._execute_local("dictate_text", {"text": "Ship it.\nrm -rf /"}, user_text="Type Ship it.") == "Typed."
assert dict_cmds[-1] == ["wtype", "--", "Ship it."], dict_cmds
assert dict_brain._execute_local("dictate_text", {"text": "a@example.com"}, user_text="Type a@example.com") == "Typed."
assert dict_cmds[-1] == ["wtype", "--", "a@example.com"], dict_cmds
assert dict_brain._execute_local("dictate_text", {"text": "Ship it."}, user_text="What type of car is that?") is None
assert dict_brain._execute_local("dictate_text", {"text": "error in Python"}, user_text="Type error in Python") is None
assert dict_brain._execute_local("dictate_text", {"text": "a short birthday message"}, user_text="Can you write out a short birthday message for Sam?") is None

# Tier 2 LocalModelBrain exposes and executes dictate_text ONLY when user explicitly asked to type/dictate,
# waits for focus after open_app, and skips typing if open_app fails or never focuses.
lm_events = []
lm_payloads = []
class FakeSSEResp:
  def __init__(self, lines):
    self._lines = lines
  def __enter__(self):
    return self
  def __exit__(self, *a):
    return False
  def __iter__(self):
    return iter(self._lines)

def _sse_tools(calls):
  return [
    f'data: {json.dumps({"choices": [{"delta": {"tool_calls": [{"index": i, "id": f"c{i}", "function": {"name": name, "arguments": json.dumps(args)}} for i, (name, args) in enumerate(calls)]}}]})}\n'.encode(),
    b"data: [DONE]\n",
  ]

def _sse_text(msg):
  return [
    f'data: {json.dumps({"choices": [{"delta": {"content": msg}}]})}\n'.encode(),
    b"data: [DONE]\n",
  ]

focus_ok = [True]
open_res = ["exit=0"]
lm_rounds = [_sse_tools([("open_app", {"name": "Omawrite"}), ("dictate_text", {"text": "Hey man"})]), _sse_text("Done.")]
lm_brain = LocalModelBrain(
  base_url="http://127.0.0.1:11434/v1", model="test", api_key="",
  app_opener=lambda name: lm_events.append(("open", name)) or open_res[0],
  text_typer=lambda t: lm_events.append(("type", t)) or True,
  active_window_fn=lambda: (True, "0x111", "terminal", "shell"),
  focus_waiter=lambda app, prev: lm_events.append(("wait_focus", app, prev)) or focus_ok[0],
)
def _fake_open_stream(url, messages, use_tools, allow_web=True, allow_dictate=False, allow_screen=False, allow_tasks=False):
  lm_payloads.append((use_tools, allow_dictate))
  return FakeSSEResp(lm_rounds.pop(0))
lm_brain._open_stream = _fake_open_stream
reply_lm = "".join(lm_brain.stream_reply("Open Omawrite and type Hey man", []))
assert lm_events == [("open", "Omawrite"), ("wait_focus", "Omawrite", "0x111"), ("type", "Hey man")], lm_events
assert "Done." in reply_lm and lm_payloads[0] == (True, True), (reply_lm, lm_payloads)
# Spoken progress does not end a turn with more tool calls to make.
lm_events.clear()
lm_rounds[:] = [
  _sse_text("Opening the editor first.")[:-1] + _sse_tools([("open_app", {"name": "Omawrite"})]),
  _sse_tools([("dictate_text", {"text": "Hey Sam"})]),
  _sse_text("Done."),
]
reply_lm = "".join(lm_brain.stream_reply("Open Omawrite and type Hey Sam", []))
assert lm_events == [("open", "Omawrite"), ("wait_focus", "Omawrite", "0x111"), ("type", "Hey Sam")], lm_events
assert reply_lm == "Opening the editor first. Done.", reply_lm

# The final response may speak, even if the model sends an unrequested tool call.
lm_events.clear()
lm_payloads.clear()
lm_rounds[:] = [_sse_tools([("open_app", {"name": name})]) for name in ("browser", "Omawrite", "files")]
lm_rounds.append(_sse_text("Done.")[:-1] + _sse_tools([("open_app", {"name": "terminal"})]))
assert "".join(lm_brain.stream_reply("Open some apps", [])) == "Done."
assert [use_tools for use_tools, _ in lm_payloads] == [True, True, True, False], lm_payloads
assert lm_events == [("open", "browser"), ("open", "Omawrite"), ("open", "files")], lm_events

# If open_app fails, dictate_text in the same turn is skipped
lm_events.clear()
open_res[0] = "not_installed: Omawrite"
lm_rounds[:] = [_sse_tools([("open_app", {"name": "Omawrite"}), ("dictate_text", {"text": "Hey man"})]), _sse_text("Not installed.")]
"".join(lm_brain.stream_reply("Open Omawrite and type Hey man", []))
assert lm_events == [("open", "Omawrite")], lm_events
# If focus_waiter times out, ALL subsequent dictate_text calls in the turn are skipped
lm_events.clear()
open_res[0] = "exit=0"
focus_ok[0] = False
lm_rounds[:] = [_sse_tools([("open_app", {"name": "Omawrite"}), ("dictate_text", {"text": "Hey"}), ("dictate_text", {"text": "Sam"})]), _sse_text("Timed out.")]
"".join(lm_brain.stream_reply("Open Omawrite and type Hey Sam", []))
assert lm_events == [("open", "Omawrite"), ("wait_focus", "Omawrite", "0x111")], lm_events
# Built-in launcher aliases like "browser window" accept a newly focused Firefox window
ff_runner = lambda cmd: subprocess.CompletedProcess(cmd, 0, stdout='{"address":"0x222","class":"firefox","title":"New Tab - Mozilla Firefox"}', stderr="")
assert _wait_for_app_focus("browser window", "0x111", timeout=0.1, runner=ff_runner) is True
# Single-character app names like "X" match whole word boundaries (x.com / Home / X) without matching "firefox"
x_runner = lambda cmd: subprocess.CompletedProcess(cmd, 0, stdout='{"address":"0x333","class":"chrome-x.com__-Default","title":"Home / X"}', stderr="")
assert _wait_for_app_focus("X", "0x111", timeout=0.1, runner=x_runner) is True
assert _wait_for_app_focus("X", "0x111", timeout=0.06, runner=ff_runner) is False
# Previous window whose title mentions the app (e.g. a browser tab) must NOT satisfy focus wait
tab_runner = lambda cmd: subprocess.CompletedProcess(cmd, 0, stdout='{"address":"0x111","class":"firefox","title":"Omawrite — GitHub"}', stderr="")
assert _wait_for_app_focus("Omawrite", "0x111", timeout=0.06, runner=tab_runner) is False
# If the turn is canceled while focus_waiter is waiting, text_typer must NOT run
lm_events.clear()
open_res[0] = "exit=0"
focus_ok[0] = True
canceled_mid_wait = [False]
def _canceling_waiter(app, prev):
  lm_events.append(("wait_focus", app, prev))
  canceled_mid_wait[0] = True
  return True
lm_brain.focus_waiter = _canceling_waiter
lm_rounds[:] = [_sse_tools([("open_app", {"name": "Omawrite"}), ("dictate_text", {"text": "abandoned"})]), _sse_text("Done.")]
"".join(lm_brain.stream_reply("Open Omawrite and type abandoned", [], cancel_check=lambda: canceled_mid_wait[0]))
assert lm_events == [("open", "Omawrite"), ("wait_focus", "Omawrite", "0x111")], lm_events
lm_brain.focus_waiter = lambda app, prev: lm_events.append(("wait_focus", app, prev)) or focus_ok[0]
# Without dictate intent, dictate_text is neither offered nor allowed even if the model emits it
lm_events.clear()
lm_payloads.clear()
focus_ok[0] = True
lm_rounds[:] = [_sse_tools([("dictate_text", {"text": "injected"})]), _sse_text("Blocked.")]
"".join(lm_brain.stream_reply("What is on my screen?", []))
assert lm_events == [] and lm_payloads[0] == (True, False), (lm_events, lm_payloads)

# --- Mid-sentence incomplete clause detection & utterance stitching ---
assert _looks_like_incomplete_clause("I'm doing great. Um what are all the companies that Elon Musk") is True
assert _looks_like_incomplete_clause("Tell me about") is True
assert _looks_like_incomplete_clause("Who is the CEO of Shopify?") is False
assert _looks_like_incomplete_clause("Explain how PipeWire works.") is False
assert _is_stitchable_continuation("Running as CEO.") is True
assert _is_stitchable_continuation("Go to workspace 2.") is False
assert _is_stitchable_continuation("Open browser.") is False

stitch_eng = VoiceEngine(
  client=FakeClient(), brain=FakeBrain(), player=FastPlayer(),
  overlay=ShellOverlayBridge(tmp / "runtime-stitch", enable_ipc=False),
  once=False, idle_timeout_secs=0,
)
stitch_hold = threading.Event()
stitch_cancelled = threading.Event()
def fake_half_bg(cancel_check):
  if stitch_hold.wait(timeout=2.0):
    return
  if cancel_check():
    stitch_cancelled.set()
stitch_eng._launch_bg_task("I'm doing great. Um what are all the companies that Elon Musk", fake_half_bg, "en")
combined = stitch_eng._maybe_stitch_with_pending_bg("Running as CEO.")
assert combined == "I'm doing great. Um what are all the companies that Elon Musk Running as CEO.", combined
assert stitch_eng._bg_task_count() == 0
stitch_hold.set()
assert _is_stitchable_continuation("Never mind.") is False

# --- Omi's own voice: English in its two voices, played as it comes, and everything else still by the server ---
class OwnVoice:
  def __init__(self): self.said, self.rest, self.stopped = [], threading.Event(), threading.Event()
  def say(self, text, voice, heard):
    self.said.append((text, voice))
    if text == "Fail.":
      raise RuntimeError("no voice")
    heard(b"\x01\x00")
    assert self.rest.wait(5)
    if not heard(b"\x02\x00"):
      self.stopped.set()

with patch.object(speech, "SPEECH_DIR", tmp / "omi-voice"):
  (tmp / "omi-voice/voices").mkdir(parents=True)
  (tmp / "omi-voice/voices/woman.safetensors").touch()
  own = OwnVoice()
  with patch.object(speech, "_speaker", lambda: own):
    own_cli = RecordingClient()
    sound, rate = synthesize_speech(own_cli, "Hello.", voice="woman")
    assert rate == 24000 and next(sound) == b"\x01\x00", "the start has to come before the rest is ready"
    own.rest.set()
    assert list(sound) == [b"\x02\x00"] and own.said == [("Hello.", "woman")] and not own_cli.synthesized
    assert list(synthesize_speech(own_cli, "Hello.", voice="woman", cancel_check=lambda: True)[0]) and own.stopped.wait(5)
    try:
      list(synthesize_speech(None, "Fail.", voice="woman")[0])
      raise AssertionError("a voice that fails has to say so")
    except RuntimeError as error:
      assert str(error) == "no voice"
    synthesize_speech(own_cli, "By the server.", voice="af_heart")
    assert own_cli.synthesized == ["By the server."]
  assert speech.speaks("woman", "en-GB") and not speech.speaks("woman", "da") and not speech.speaks("../voices/woman", "da")
assert speech.spelled_out("Omarchy 4.7.0 is 1.2 GB.") == "Omachee 4 point 7 point 0 is 1.2 GB."
assert sanitize_spoken_text("It's in ~/Downloads, or `~/Work`.") == "It's in Downloads, or Work."
with patch.dict(os.environ, {"PATH": f"{tmp / 'play'}:{os.environ['PATH']}"}):
  (tmp / "play").mkdir()
  (tmp / "play/pw-play").write_text(f"#!/bin/bash\ncat >'{tmp / 'played'}'\n")
  (tmp / "play/pw-play").chmod(0o755)
  assert AudioPlayer().play_pcm_s16(iter([b"\x01\x00", b"\x02\x00"]), 24000)
  assert (tmp / "played").read_bytes() == b"\x01\x00\x02\x00"

# --- Regression: 2-stage pipelined TTS with 6+ clauses & backpressured playback never drops EOS ---
class BackpressureClient(FakeClient):
  def __init__(self):
    super().__init__()
    self.synth_count = 0
    self.queue_filled = threading.Event()
  def synthesize(self, text, voice="af_heart", speed=1.08):
    self.synth_count += 1
    if self.synth_count >= 4:
      self.queue_filled.set()
    return super().synthesize(text, voice=voice, speed=speed)

class GatedMultiPlayer:
  def __init__(self, release_ev: threading.Event):
    self.release_ev = release_ev
    self.played = 0
  def interrupt(self): pass
  def clear_interrupt(self): pass
  def play_pcm_s16(self, pcm, sr):
    if self.played == 0:
      self.release_ev.wait(timeout=5.0)
    self.played += 1
    return True

pipe_cli = BackpressureClient()
slow_p = GatedMultiPlayer(pipe_cli.queue_filled)
pipe_eng = VoiceEngine(
  client=pipe_cli, brain=FakeBrain(), player=slow_p,
  overlay=ShellOverlayBridge(tmp / "runtime-pipe", enable_ipc=False),
  once=True, idle_timeout_secs=0,
)
pipe_eng._active_turn_id = 1
pipe_thread = threading.Thread(
  target=pipe_eng._speak_stream,
  args=(
    "Tell me six facts.",
    iter(["First sentence is ready. ", "Second sentence is ready. ", "Third sentence is ready. ",
          "Fourth sentence is ready. ", "Fifth sentence is ready. ", "Sixth sentence is ready."]),
    1, threading.Event(),
  ),
  kwargs={"filler_delay": None},
  daemon=True,
)
pipe_thread.start()
pipe_thread.join(timeout=10.0)
assert not pipe_thread.is_alive(), "pipelined TTS stalled (EOS dropped)"
assert slow_p.played == 6, f"expected 6 played clauses, got {slow_p.played}"

# Explicit pause/play reflexes (never toggling play-pause)
media_cmds = []
def media_run(cmd):
  media_cmds.append(cmd)
  return subprocess.CompletedProcess(cmd, 0, stdout="", stderr="")
assert try_local_reflex("Pause playback", runner=media_run, spawn=lambda _: None) == "Paused playback."
assert media_cmds[-1] == ["playerctl", "pause"]
assert try_local_reflex("Resume music", runner=media_run, spawn=lambda _: None) == "Resumed playback."
assert media_cmds[-1] == ["playerctl", "play"]

# Router without local LLM never hands low-confidence side-effect to unrestricted coding agent
agent_only_brain = RoutedVoiceBrain(
  router_url="http://127.0.0.1:11438/v1", router_model="test-v4", router_key="",
  agent_brain=StubEscalationBrain(), vision_brain=None,
  runner=media_run,
)
agent_only_brain._route_with_confidence = lambda user_text, history=None: (
  "desktop_action", {"action": "lock"}, (0.72, 0.15),
)
m_safe, txt_safe, bg_safe = agent_only_brain.plan_turn("Lock it.", [])
assert m_safe == "local" and bg_safe is None and "again" in txt_safe.lower(), (m_safe, txt_safe, bg_safe)

# Voice status follows a legacy router answer after a reflex turn.
for once in (False, True):
  routed_status = ShellOverlayBridge(tmp / f"runtime-routed-status-{once}", enable_ipc=False)
  routed_engine = VoiceEngine(
    client=FakeClient(), brain=agent_only_brain, player=FastPlayer(), overlay=routed_status,
    once=once, reflex_fn=lambda text, **_: "Reflex answer." if text == "first question" else None,
  )
  with patch("omarchy_voice.engine.is_session_locked", return_value=False), \
       patch.object(agent_only_brain, "_route_with_confidence", return_value=(
         "quick_reply", {"text": "Hello there."}, (None, 0.0)
       )), patch.object(routed_engine.client, "transcribe", side_effect=("first question", "Hello")):
    routed_engine._run_turn(loud, 0, threading.Event())
    assert json.loads(routed_status.state_file.read_text())["brain"] == "reflex"
    routed_engine._run_turn(loud, 0, threading.Event())
    state = json.loads(routed_status.state_file.read_text())
    assert state["assistant_text"] == "Hello there.", state
    assert state["brain"] == agent_only_brain.name, state

# Smart Turn patience: returning False mid-sentence extends silence window so resumption stays one turn
class SmartTurnClient(FakeClient):
  has_turn = True
  def __init__(self):
    super().__init__()
    self.turn_checks = 0
  def turn_complete(self, pcm, threshold=0.72):
    self.turn_checks += 1
    return False if self.turn_checks <= 2 else True

st_cli = SmartTurnClient()
st_eng = VoiceEngine(
  client=st_cli, brain=FakeBrain(), player=FastPlayer(),
  overlay=ShellOverlayBridge(tmp / "runtime-smart-turn", enable_ipc=False),
  once=True, allow_local_reflex=False,
  min_silence_secs=0.06, max_silence_secs=0.19, idle_timeout_secs=0,
)
# 4 loud + 6 quiet (exceeds max_silence_secs=0.19s / 6 frames, but Smart Turn says False!) + 4 loud + 6 quiet
st_eng.run_frames([loud] * 4 + [quiet] * 6 + [loud] * 4 + [quiet] * 8)
assert len(st_cli.stt_payloads) == 1, f"mid-sentence pause split into {len(st_cli.stt_payloads)} turns"
assert len(st_cli.stt_payloads[0]) >= 14 * len(loud), "extended pause should keep both halves in one turn"

# --- Regression: thinking-phase correction cancels pending turn and preserves spoken frames ---
think_entered = threading.Event()
think_release = threading.Event()
class ThinkingBrain:
  name = "thinking-brain"
  def __init__(self):
    self.calls = 0
  def stream_reply(self, user_text, history, cancel_check=None, on_filler=None):
    self.calls += 1
    if self.calls == 1:
      think_entered.set()
      think_release.wait(timeout=5.0)
      if cancel_check and cancel_check():
        return
    yield f"Handled {user_text}."

think_cli = FakeClient()
think_eng = VoiceEngine(
  client=think_cli, brain=ThinkingBrain(), player=FastPlayer(),
  overlay=ShellOverlayBridge(tmp / "runtime-think", enable_ipc=False),
  once=False, aec_active=True, allow_barge_in=True, allow_local_reflex=False,
  min_silence_secs=0.06, max_silence_secs=0.16, barge_in_frames=2, idle_timeout_secs=0,
)
def think_frames():
  for _ in range(4): yield loud
  for _ in range(6): yield quiet
  assert think_entered.wait(timeout=5.0), "turn 1 never entered thinking"
  # User speaks a long correction while turn 1 is still thinking (15 frames > old 12-frame pre_roll!)
  for _ in range(15): yield loud
  for _ in range(6): yield quiet
  think_release.set()
  assert think_cli.wait_stt(2, timeout=5.0), "thinking correction never transcribed as turn 2"
  think_eng._wait_active_turn(timeout=5.0)

think_eng.run_frames(think_frames())
assert len(think_cli.stt_payloads) == 2 and len(think_cli.stt_payloads[1]) >= 15 * len(loud), (
  len(think_cli.stt_payloads),
  len(think_cli.stt_payloads[-1]) if think_cli.stt_payloads else 0,
)

# --- Regression: is_session_locked reads stdout without -q ---
lock_bin = tmp / "lock-bin"
lock_bin.mkdir()
lock_shell = lock_bin / "omarchy-shell"
lock_shell.write_text("#!/bin/bash\n[[ $1 == -q ]] && exit 0\n[[ $1 == lock && $2 == isLocked ]] && echo true\n", encoding="utf-8")
lock_shell.chmod(0o755)
old_path = os.environ.get("PATH", "")
os.environ["PATH"] = f"{lock_bin}:{old_path}"
try:
  assert is_session_locked() is True, "is_session_locked failed to detect native lock (probably passed -q)"
finally:
  os.environ["PATH"] = old_path

# --- Destructive voice commands require confirmation before a Claude Bash call ---
for raw, escaped in (("file\tname", r"file\tname"), ("file\nname", r"file\nname"),
                     (r"file\nname", r"file\\nname"), ("ré", "ré"), ("re\u0301", r"re\u0301"),
                     ("a\u2800b", r"a\u2800b"), ("a\u202eb", r"a\u202eb")):
  assert display_command(f"rm -- '{raw}'") == f"rm -- '{escaped}'"

empty_credentials = ("'TOKEN='", "TOKEN=''", 'TOKEN=""')
for secret in ("'TOKEN='fixture", "'TOKEN=fix'ture", '"TOKEN=fix' + "\\\n" + 'ture"'):
  quote = secret[0]
  command = f"env {secret} rm -rf -- 'old builds'"
  assert display_command(command) == f"env {quote}TOKEN=[redacted]{quote} rm -rf -- 'old builds'"

downloads = tmp / "voice-home/Downloads"
for assignment in empty_credentials:
  command = f"env {assignment} rm -rf -- 'old builds'"
  assert display_command(command) == command
for transcript in ("yes", "confirm", " Yes please! ", "yes confirm.", "Confirm it。"):
  assert accepts_answer(transcript), transcript
for transcript in ("", "no", "cancel", "stop", "did you say yes", "yes, but wait", "yes yes", "confirm it later"):
  assert not accepts_answer(transcript), transcript
for language, yes, no in (("de", "Ja", "Nein"), ("es-MX", "Sí", "No"), ("ja", "はい。", "いいえ。")):
  assert accepts_answer(yes, language)
  assert accepts_answer("confirm", language)
  assert not accepts_answer(no, language)
from omarchy_voice.language import is_local_stop_phrase
assert is_local_stop_phrase("ja", "やめて。")
assert is_local_stop_phrase("ja", "止めて！")
assert is_local_stop_phrase("zh-CN", "停下。")
assert not is_local_stop_phrase("zh-CN", "先不要停下。")
first = "rm -- 'first\nfile'"
gate_overlay = ShellOverlayBridge(tmp / "confirmation-overlay", enable_ipc=False)
gate_player = FakePlayer()
gate = VoiceEngine(FakeClient(), None, gate_player, gate_overlay, post_speech_guard_secs=0)
fake_hex = "0123456789abcdef" * 3
fake_base64 = "YWJj" * 10 + "ZA=="
secret_command = (
  f"curl -H 'Authorization: Bearer {fake_hex}' --api-key 'made up key' example.test; "
  f"AWS_SECRET_ACCESS_KEY={fake_base64} rm -- 'password=made up'"
)
gate_request = Confirmation("Really?", secret_command, str(downloads))

def playback(*_):
  assert gate._confirmation_frames is None
  state = json.loads(gate_overlay.state_file.read_text())
  assert state["command"] == (
    "curl -H 'Authorization: Bearer [redacted]' --api-key [redacted] example.test; "
    "AWS_SECRET_ACCESS_KEY=[redacted] rm -- 'password=[redacted]'"
  )
  assert state["assistant_text"] == "Må jeg?"
  assert gate_request.command == secret_command
  return True

def listen(frames, _, language):
  assert frames is gate._confirmation_frames
  assert json.loads(gate_overlay.state_file.read_text())["phase"] == "listening"
  assert language == "da"
  return "ja"

with patch.object(gate_player, "play_pcm_s16", side_effect=playback), \
     patch.object(gate, "_confirmation_answer", side_effect=listen), \
     patch("omarchy_voice.engine.is_session_locked", return_value=False):
  gate._confirm(gate_request, "Må jeg?", b"pcm", 16000, lambda: False, "da")
assert gate_request.approved
assert gate._confirmation_frames is None
with patch("omarchy_voice.engine.time.monotonic", side_effect=(0, 10)):
  assert gate._confirmation_answer(queue.Queue(), lambda: False, "da") == ""

approval_audio = queue.Queue()
for frame in [loud] * 4 + [quiet] * 30:
  approval_audio.put(frame)
speech_api = VoiceAPIClient.__new__(VoiceAPIClient)
with patch.object(gate, "client", speech_api), \
     patch.object(speech_api, "is_speech", side_effect=lambda frame, threshold: frame == loud), \
     patch.object(speech_api, "transcribe_with_language", return_value=("ja", "da")) as transcribe:
  assert gate._confirmation_answer(approval_audio, lambda: False, "da") == "ja"
  assert transcribe.call_args.args[1:] == (16000, "da")

background_request = Confirmation("Really?", first, str(downloads))
def background_runner(cancelled):
  yield background_request
  assert background_request.approved and not cancelled()
  yield "Finished."

gate._launch_bg_task("Remove a temporary file", background_runner, "ar")
assert gate._bg_completed.get(timeout=2)[1:] == (background_request, "ar")
assert gate._bg_completed.empty()
with patch.object(gate, "_speak_stream", side_effect=lambda *args, **kwargs: setattr(background_request, "approved", True)) as announce:
  gate._run_announce_turn("", background_request, "ar", 0, threading.Event())
  assert announce.call_args.kwargs["language"] == "ar"
  assert json.loads(gate.overlay.state_file.read_text())["right_to_left"]
assert gate._bg_completed.get(timeout=2)[1:] == ("Finished.", "ar")

class ConfirmingBrain(FakeBrain):
  def stream_reply(self, user_text, history, **_):
    if user_text == "first question":
      yield "I am checking the requested file. "
      yield gate_request
    else:
      yield "Correction heard."

gate_request = Confirmation("Really?", first, str(downloads))
barge_client, barge_player = RecordingClient(), FakePlayer()
barge_gate = VoiceEngine(barge_client, ConfirmingBrain(), barge_player,
                         ShellOverlayBridge(tmp / "confirm-barge", enable_ipc=False),
                         allow_barge_in=True, barge_in_frames=2, min_silence_secs=0.06, max_silence_secs=0.16)
def confirmation_barge_frames():
  yield from [loud] * 4 + [quiet] * 6
  assert barge_player.started.wait(5)
  assert barge_client.wait_text(gate_request.question)
  yield from [loud] * 6 + [quiet] * 6
  assert barge_client.wait_stt(2), "queued confirmation swallowed the correction"

barge_gate.run_frames(confirmation_barge_frames())
assert not gate_request.approved

# --- Regression: DefaultAgentBrain enforces read-only mode when allow_desktop_actions=False and preserves cwd ---
agent_bin = tmp / "agent-bin"
agent_bin.mkdir()
codex_args_file = tmp / "codex-args.json"
(agent_bin / "codex").write_text(
  f"""#!/usr/bin/env python3
import json, os, sys
prompt = sys.stdin.read()
with open({str(codex_args_file)!r}, "w") as record:
  json.dump({{"argv": sys.argv[1:], "cwd": os.getcwd(), "prompt": prompt}}, record)
print(json.dumps({{"type": "item.started", "item": {{"type": "command_execution"}}}}))
print(json.dumps({{"type": "item.completed", "item": {{"type": "agent_message", "text": "Codex says hello."}}}}))
""",
  encoding="utf-8",
)
(agent_bin / "codex").chmod(0o755)
proj_dir = tmp / "proj"
proj_dir.mkdir()
old_path = os.environ.get("PATH", "")
old_cwd = os.getcwd()
os.environ["PATH"] = f"{agent_bin}:{old_path}"
try:
  os.chdir(proj_dir)

  from omarchy_voice.engine import load_brain_preference, save_voice_preference

  voice_cli = [str(Path(os.environ["OMARCHY_PATH"]) / "bin/omarchy-voice")]
  with patch.dict(os.environ, {"XDG_CONFIG_HOME": str(tmp / "voice-guard-config")}):
    subprocess.check_call([*voice_cli, "brain", "agent", "claude", "sonnet"], stdout=subprocess.DEVNULL)
    save_voice_preference("man")
    assert load_brain_preference().model == "sonnet" and load_voice_preference() == "man"

  # Remote transcript (allow_desktop_actions=False): strict read-only sandbox, never --dangerously-bypass-approvals-and-sandbox
  codex_commits = []
  codex_reply = "".join(DefaultAgentBrain("codex", allow_desktop_actions=False).stream_reply(
    "review this repo", [], on_answer=lambda: codex_commits.append(True),
  ))
  rec_remote = json.loads(codex_args_file.read_text(encoding="utf-8"))
  assert "--sandbox" in rec_remote["argv"] and "read-only" in rec_remote["argv"], rec_remote
  assert "--dangerously-bypass-approvals-and-sandbox" not in rec_remote["argv"], rec_remote
  assert Path(rec_remote["cwd"]).resolve() == proj_dir.resolve(), rec_remote
  assert "review this repo" in rec_remote["prompt"] and "review this repo" not in rec_remote["argv"], rec_remote
  assert codex_reply.strip() == "Codex says hello." and len(codex_commits) == 2
  # Local session (allow_desktop_actions=True): full access + preserved caller project directory
  "".join(DefaultAgentBrain("codex").stream_reply("review this repo", []))
  rec_local = json.loads(codex_args_file.read_text(encoding="utf-8"))
  assert "--approve-for-me" in rec_local["argv"], rec_local
  assert Path(rec_local["cwd"]).resolve() == proj_dir.resolve(), rec_local

  cli_events = {
    "claude": [
      {"type": "stream_event", "event": {"content_block": {"type": "tool_use"}}},
      {"type": "stream_event", "event": {"delta": {"type": "text_delta", "text": "Claude says hello."}}},
      {"type": "stream_event", "event": {"type": "content_block_stop"}},
      {"type": "stream_event", "event": {"delta": {"type": "text_delta", "text": "Done."}}},
      {"type": "result", "result": "Claude says hello.", "is_error": False},
    ],
    "agy": [
      {"event": "step_update", "step_update": {"step_type": "tool"}},
      {"event": "step_update", "step_update": {"step_type": "agent_response", "text_delta": "Gemini says hello."}},
      {"event": "result", "result": {"status": "SUCCESS", "response": "Gemini says hello."}},
    ],
  }
  cli_replies = {"claude": "Claude says hello.\n\nDone.", "agy": "Gemini says hello."}
  for cli, events in cli_events.items():
    record = tmp / f"{cli}-stdin.txt"
    stub = agent_bin / cli
    stub.write_text(
      f"""#!/usr/bin/env python3
import json, sys
prompt = sys.stdin.readline()
with open({str(record)!r}, "w") as captured:
  captured.write(prompt)
events = {events!r}
for event in events[:1] if "tool-only" in prompt else events:
  print(json.dumps(event))
""", encoding="utf-8",
    )
    stub.chmod(0o755)
    agent = DefaultAgentBrain(cli, allow_desktop_actions=False)
    commits = []
    spoken = "".join(agent.stream_reply("hello from voice", [], on_answer=lambda: commits.append(True)))
    assert spoken == cli_replies[cli], spoken
    prompt = record.read_text(encoding="utf-8")
    if cli == "agy":
      assert json.loads(prompt)["message"]["content"].endswith("User: hello from voice")
    else:
      assert json.loads(prompt)["message"]["content"].endswith("User: hello from voice")
    assert len(commits) == 2, commits
    commits.clear()
    try:
      list(agent.stream_reply("tool-only", [], on_answer=lambda: commits.append(True)))
      raise AssertionError("expected the tool-only agent reply to report no speech")
    except BrainUnavailable:
      assert commits == [True]
finally:
  os.chdir(old_cwd)
  os.environ["PATH"] = old_path

i18n_root = Path(os.environ["OMARCHY_PATH"]) / "default/i18n"
da_unavailable = json.loads((i18n_root / "da/cli.json").read_text(encoding="utf-8"))["voice.agentUnavailable"].replace("%1", "claude")
en_unavailable = json.loads((i18n_root / "en/cli.json").read_text(encoding="utf-8"))["voice.agentUnavailable"].replace("%1", "claude")
assert da_unavailable != en_unavailable
with patch.object(DefaultAgentBrain, "_build_command", return_value=["/usr/bin/false"]):
  agent = DefaultAgentBrain("claude", allow_desktop_actions=False)
  assert "".join(agent.stream_reply("Hvad er klokken?", [], language="da")) == da_unavailable

# What the agent asks is asked aloud, and answered in its own terms. Read-only turns can't change anything.
ask_bin = tmp / "ask-bin"
ask_bin.mkdir()
def agent_command(name, script):
  (ask_bin / name).write_text(f"#!/bin/bash\n{script}\n")
  (ask_bin / name).chmod(0o755)

def english(key, *values):
  return voice_phrase("en", f"voice.{key}", *values)

answers_file = tmp / "agent-answers"
def asks(*events):
  lines = ["read -r _"]
  for event in events:
    lines += [f"echo {shlex.quote(json.dumps(event))}", f"read -r line; echo \"$line\" >>{answers_file}"]
  return "\n".join(lines) + "\n"

def claude_asks(tool, **tool_input):
  return {"type": "control_request", "request_id": tool, "request": {"subtype": "can_use_tool", "tool_name": tool, "input": tool_input}}

def pi_asks(method, **extra):
  return {"type": "extension_ui_request", "id": method, "method": method, "title": "Run it?", **extra}

with patch.dict(os.environ, {"PATH": f"{ask_bin}:{old_path}", "HOME": str(tmp / "ask-home")}):
  agent_command("claude", asks(claude_asks("Bash", command="make install"), claude_asks("Write", file_path="a"), claude_asks("AskUserQuestion")) +
                """echo '{"type":"result","result":"Finished."}'""")
  agent_command("pi", asks(pi_asks("confirm", message="make install"), pi_asks("select", options=["Yes", "No"]),
                           pi_asks("select", options=["Red", "Blue"]), pi_asks("input")) + """
echo '{"type":"message_update","assistantMessageEvent":{"type":"text_delta","delta":"Finished."}}'
echo '{"type":"agent_settled"}'""")
  for approve in (True, False):
    for agent_id, questions in (
      ("claude", [english("confirmQuestion", english("confirmUnknown")), english("confirmQuestion", english("confirmTool", "Write"))]),
      ("pi", [english("confirmAgent", "Run it?")] * 2),
    ):
      answers_file.unlink(missing_ok=True)
      asked, spoken = [], ""
      for part in DefaultAgentBrain(agent_id, cwd=tmp).stream_reply("Go ahead.", []):
        if isinstance(part, Confirmation):
          asked.append(part)
          part.approved = approve
        else:
          spoken += part
      assert [ask.question for ask in asked] == questions and asked[0].command == "make install" and asked[0].directory == str(tmp)
      assert spoken == "Finished.", spoken
      given = [json.loads(line) for line in answers_file.read_text().splitlines()]
      if agent_id == "claude":
        assert [answer["response"]["response"]["behavior"] for answer in given] == (["allow"] * 2 if approve else ["deny"] * 2) + ["deny"]
      else:
        assert [answer.get("confirmed", answer.get("value", "cancelled")) for answer in given] == (
          [True, "Yes"] if approve else [False, "cancelled"]) + ["cancelled"] * 2

  # A reply that breaks off says so, and one that never started counts as no answer.
  for agent_id, begin, end in (
    ("claude", {"type": "stream_event", "event": {"delta": {"type": "text_delta", "text": "Well"}}}, {"type": "result", "is_error": True}),
    ("pi", {"type": "message_update", "assistantMessageEvent": {"type": "text_delta", "delta": "Well"}}, {"type": "message_end", "message": {"stopReason": "error"}}),
  ):
    settle = "\necho '{\"type\":\"agent_settled\"}'"
    agent_command(agent_id, f"read -r _\necho '{json.dumps(begin)}'\necho '{json.dumps(end)}'{settle}")
    assert "".join(DefaultAgentBrain(agent_id).stream_reply("Hello", [])) == "Well " + english("replyInterrupted")
    agent_command(agent_id, f"read -r _\necho '{json.dumps(end)}'{settle}")
    assert "".join(DefaultAgentBrain(agent_id).stream_reply("Hello", [])) == english("agentUnavailable", agent_id)

  # A Pi extension's status line is neither a question nor the start of an answer.
  agent_command("pi", f"read -r _\necho '{json.dumps(pi_asks('setStatus'))}'\necho '{{\"type\":\"agent_settled\"}}'")
  committed = []
  try:
    list(DefaultAgentBrain("pi").stream_reply("Hello", [], on_answer=lambda: committed.append(True)))
    raise AssertionError("expected no answer")
  except BrainUnavailable:
    assert not committed

  read_only = DefaultAgentBrain("pi", allow_desktop_actions=False)._build_command()
  assert read_only[read_only.index("--tools") + 1] == "read,grep,find,ls" and "--no-extensions" in read_only and "--no-mcp" in read_only
  assert "plan" in DefaultAgentBrain("claude", allow_desktop_actions=False)._build_command()

  # Omi answers with the default agent, a local model being Pi on it, and the router works whatever is behind it.
  agent_command("pi", """read -r _
echo '{"type":"message_update","assistantMessageEvent":{"type":"text_delta","delta":"'"${*: -1}"'"}}'
echo '{"type":"agent_settled"}'""")
  agent_command("claude", "exit 1")
  running = "echo overlay.ts; echo omarchy-local; echo glimmer"
  for default, models, route, reply, opens_panel in (
    ("", "exit 1", "agent local", english("brainUnavailable"), True), ("local", running, "agent local", "glimmer", False),
    ("claude", running, "agent claude", english("agentUnavailable", "claude"), False),
    ("grok", running, "agent grok", english("agentUnsupported", "grok"), True),
  ):
    agent_command("omarchy-default-agent", f"echo {default}")
    agent_command("omarchy-models", models)
    with patch("omarchy_voice.brain.voice_model_status", return_value={}), \
         patch("omarchy_voice.brain._launch_detached") as panel, \
         patch("omarchy_voice.brain.discover_router_model", return_value=("http://127.0.0.1:11438/v1", "router", "")):
      answering = resolve_brain()
      assert str(answering.preference) == route
      assert "".join(answering.stream_reply("Hello.", [])) == reply
      routed = answering.for_turn("Tell me a story.")
      for decision, mode, spoken in (
        (("escalate", {"target": "agent"}, (0.99, 0.0)), "background", reply),
        (("escalate", {"target": "local"}, (0.99, 0.0)), "stream", reply),
        (("quick_reply", {"text": "Hello there."}, (0.99, 0.0)), "local", "Hello there."),
      ):
        with patch.object(routed, "_route_with_confidence", return_value=decision):
          assert routed.plan_turn("Hello.", [])[0] == mode
          panel.reset_mock()
          assert "".join(routed.stream_reply("Hello.", [])) == spoken, (default, decision)
          assert panel.called == (opens_panel and mode != "local"), (default, decision)

  # An agent picked while Omi is open answers the next turn.
  agent_command("omarchy-models", running)
  agent_command("omarchy-default-agent", "echo grok")
  with patch("omarchy_voice.brain.voice_model_status", return_value={}), patch("omarchy_voice.brain._launch_detached"):
    answering = resolve_brain()
    assert list(answering.stream_reply("Hello.", [])) == [english("agentUnsupported", "grok")]
    agent_command("omarchy-default-agent", "echo local")
    assert "".join(answering.stream_reply("Hello.", [])) == "glimmer"

  # What was said to a local model isn't passed on to an agent picked after it.
  received = []
  def remember(agent, user_text, history, on_answer=None, **_):
    received.append((agent.agent_id, [message["content"] for message in history]))
    on_answer()
    yield "Noted."
  talk = [{"role": "assistant", "content": "The screen shows a letter."}]
  with patch("omarchy_voice.brain.voice_model_status", return_value={}), patch.object(DefaultAgentBrain, "stream_reply", remember):
    answering = resolve_brain()
    list(answering.stream_reply("What does it say?", talk))
    agent_command("omarchy-default-agent", "echo codex")
    list(answering.stream_reply("What time is it?", talk))
    talk.append({"role": "assistant", "content": "It is noon."})
    list(answering.stream_reply("And now?", list(talk)))
  assert received == [("local", ["The screen shows a letter."]), ("codex", []), ("codex", ["It is noon."])], received

  # The local model asked for answers, not whichever is running, and a pin that has since been removed is ignored.
  agent_command("omarchy-models", """[[ $3 == other ]] && printf '%s\\n' overlay.ts omarchy-local other""")
  pin = Path.home() / ".config/omarchy/defaults/local-model"
  pin.parent.mkdir(parents=True, exist_ok=True)
  local_status = {"last": "other", "models": {"other": {"unit": "active"}, "glimmer": {"unit": "inactive"}}}
  with patch("omarchy_voice.brain.voice_model_status", return_value=local_status), \
       patch("omarchy_voice.brain._launch_detached") as start:
    for pinned, starts, answers_now in (("glimmer", True, False), ("removed", False, True)):
      pin.write_text(pinned)
      start.reset_mock()
      start_local_model()
      assert start.called == starts and (DefaultAgentBrain("local")._build_command() is not None) == answers_now, pinned
    # One pinned while Omi is open is started by the next question.
    agent_command("omarchy-default-agent", "echo local")
    pin.write_text("other")
    answering = resolve_brain()
    pin.write_text("glimmer")
    start.reset_mock()
    assert list(answering.stream_reply("Hello.", [])) == [english("brainWarming")]
    assert start.call_args.args[0][-1] == "glimmer" and start.call_count == 1
  pin.unlink()

  # A local model that is set up is started, and one that isn't is never downloaded.
  agent_command("omarchy-models", "exit 1")
  for models, started in (({}, False), ({"glimmer": {"unit": "installing"}}, False), ({"glimmer": {"unit": "inactive"}}, True)):
    with patch("omarchy_voice.brain.voice_model_status", return_value={"last": "glimmer", "models": models}), \
         patch("omarchy_voice.brain._launch_detached") as start:
      start_local_model()
      assert start.called == started, models

# --- Regression: screen privacy stays enforced across follow-up turns while screen text is in history ---
web_calls = []
seen_tools_per_req = []
class FollowupWebHandler(http.server.BaseHTTPRequestHandler):
  def log_message(self, fmt, *args): pass
  def do_POST(self):
    n = int(self.headers.get("Content-Length") or 0)
    req = json.loads(self.rfile.read(n).decode("utf-8"))
    seen_tools_per_req.append([t["function"]["name"] for t in req.get("tools", [])])
    msgs = req.get("messages", [])
    has_tool_result = any(m.get("role") == "tool" for m in msgs)
    self.send_response(200)
    self.send_header("Content-Type", "text/event-stream")
    self.end_headers()
    if len(seen_tools_per_req) == 2 and not has_tool_result:
      chunks = [{"choices": [{"delta": {"tool_calls": [{"index": 0, "id": "w1", "type": "function", "function": {"name": "web_lookup", "arguments": "{\"query\":\"secret name\"}"}}]}}]}]
    else:
      chunks = [{"choices": [{"delta": {"content": "Answered locally."}}]}]
    for ch in chunks:
      self.wfile.write(f"data: {json.dumps(ch)}\n\n".encode("utf-8"))
    self.wfile.write(b"data: [DONE]\n\n")

priv_srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), FollowupWebHandler)
threading.Thread(target=priv_srv.serve_forever, daemon=True).start()
try:
  pbrain = LocalModelBrain(
    f"http://127.0.0.1:{priv_srv.server_address[1]}/v1",
    "test-local",
    "",
    web_lookup=lambda q, k: (web_calls.append((q, k)) or "leaked"),
  )
  r1 = "".join(pbrain.stream_reply("What is on my screen?", [], image_jpeg=b"\xff\xd8\xff"))
  hist = [{"role": "user", "content": "What is on my screen?"}, {"role": "assistant", "content": r1}]
  _ = "".join(pbrain.stream_reply("Tell me more about that.", hist, image_jpeg=None))
  assert "web_lookup" not in seen_tools_per_req[0] and "web_lookup" not in seen_tools_per_req[1], seen_tools_per_req
  assert web_calls == [], f"screen-tainted follow-up leaked to web_lookup: {web_calls!r}"
finally:
  priv_srv.shutdown()
  priv_srv.server_close()

# --- Regression: abort_all unblocks slow in-flight VAD request immediately ---
vad_hit = threading.Event()
vad_unblock = threading.Event()
class SlowVadHandler(http.server.BaseHTTPRequestHandler):
  def log_message(self, fmt, *args): pass
  def do_GET(self):
    self.send_response(200)
    self.send_header("Content-Type", "application/json")
    self.end_headers()
    self.wfile.write(b'{"models":{"vad":true,"turn":false}}')
  def do_POST(self):
    n = int(self.headers.get("Content-Length") or 0)
    if n:
      self.rfile.read(n)
    vad_hit.set()
    vad_unblock.wait(timeout=15.0)

slow_srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), SlowVadHandler)
threading.Thread(target=slow_srv.serve_forever, daemon=True).start()
try:
  scli = VoiceAPIClient(VoiceEndpoint(recipe="test", unit="active", endpoint=f"http://127.0.0.1:{slow_srv.server_address[1]}", api_key=""))
  scli._vad_chan._timeout = 15.0
  scli.connect()
  vt = threading.Thread(target=lambda: scli.is_speech(quiet), daemon=True)
  vt.start()
  assert vad_hit.wait(timeout=5.0), "slow VAD handler never reached"
  scli.abort_all()
  vt.join(timeout=5.0)
  assert not vt.is_alive(), "abort_all failed to unblock slow VAD before timeout"
finally:
  vad_unblock.set()
  slow_srv.shutdown()
  slow_srv.server_close()

# --- Regression: battery uses omarchy-battery-status --shell; local-models opens omarchy.agents ---
bat_cmds = []
def bat_run(cmd):
  bat_cmds.append(cmd)
  return subprocess.CompletedProcess(cmd, 0, stdout="percentage\t82%\nstate\tdischarging\ntime\t4h 10m\n", stderr="")
bat_reply = execute_desktop_tool("desktop_action", {"action": "battery"}, runner=bat_run)
assert bat_cmds == [["omarchy-battery-status", "--shell"]], bat_cmds
assert bat_reply == "Battery is at 82%, 4h 10m remaining.", bat_reply

panel_spawns = []
lm_reply = execute_desktop_tool("open_panel", {"panel": "local-models"}, spawn=panel_spawns.append)
assert panel_spawns == [["omarchy-shell", "shell", "summon", "omarchy.agents"]], panel_spawns
assert lm_reply == "Opening local models.", lm_reply

# Computer requests go to a running local model first, and what it reads off the screen stays with it.
computer_status = {"models": {"glimmer": {"unit": "active", "endpoint": "http://127.0.0.1:11435/v1"}}}
histories = {}
def local_reply(model, user_text, history, on_answer=None, **_):
  if user_text.endswith("fail"):
    raise BrainUnavailable("busy")
  model._saw_screen = True
  on_answer()
  yield "Pressed."

def agent_reply(model, user_text, history, on_answer=None, **_):
  histories[user_text] = history
  on_answer()
  yield "From the agent."

earlier = [{"role": "assistant", "content": "The screen shows an error."}]
answers = []
with patch("omarchy_voice.brain.voice_model_status", return_value=computer_status), \
     patch.object(LocalModelBrain, "stream_reply", local_reply), patch.object(DefaultAgentBrain, "stream_reply", agent_reply):
  answering = PreferredVoiceBrain(BrainPreference("agent", "claude"), True)
  for question in ("What time is it?", "Use my screen to press Ready", "Use my screen to fail", "What now?"):
    list(answering.stream_reply(question, earlier, on_answer=answers.append))
assert answers == ["agent:claude", "local:glimmer", "agent:claude", "agent:claude"], answers
assert histories == {"What time is it?": earlier, "Use my screen to fail": [], "What now?": []}, histories
# What is said while a task is under way is for the model that works on it, and an agent picked meanwhile is told of.
answering = PreferredVoiceBrain(BrainPreference("agent", "claude"), True, router=("http://127.0.0.1:1/v1", "router", ""))
answers.clear()
with patch("omarchy_voice.brain.voice_model_status", return_value=computer_status), \
     patch.object(LocalModelBrain, "stream_reply", local_reply), patch.object(DefaultAgentBrain, "stream_reply", agent_reply):
  assert isinstance(answering.for_turn("No, the blue one"), RoutedVoiceBrain)
  answering.worker.state = "waiting"
  assert answering.for_turn("No, the blue one") is answering and answering.preview_brain().worker is answering.worker
  list(answering.stream_reply("No, the blue one", [], on_answer=answers.append))
  answering.worker.state = "done"
  assert not answering.switched
  answering._chosen = BrainPreference("agent", "codex")
  list(answering.stream_reply("Thanks", earlier, on_answer=answers.append))
assert answers == ["local:glimmer", "agent:codex"] and answering.switched, answers
assert histories["Thanks"] == [], "another agent was told what was said to the one before it"

def reply_after_tool(model, *args, on_answer, **kwargs):
  on_answer()
  raise BrainUnavailable("disconnected after tool")
  yield

api_brain = PreferredVoiceBrain(BrainPreference("api", "openai", "test-model"), True)
with patch("omarchy_voice.brain.api_key", return_value="test-key"), patch.object(LocalModelBrain, "stream_reply", reply_after_tool):
  assert english("replyInterrupted") in "".join(api_brain.stream_reply("Third", [], on_answer=answers.append))
assert answers[-1] == "api:openai:test-model", answers
with patch("omarchy_voice.brain.api_key", return_value=""), patch("omarchy_voice.brain._launch_detached"):
  assert list(api_brain.stream_reply("Third", [])) == [english("brainUnavailable")]

# Omi goes on with the conversation when it is called again. What came from the screen is only for a model on this machine, and not for long.
from omarchy_voice import conversation
talk_dir = tmp / "talk"
talk_dir.mkdir()
heard = {}
look = "Use my screen to look."
def talk(*asked, route=("agent", "local"), later=0):
  """One session, and what was told to who answered in it."""
  brain = PreferredVoiceBrain(BrainPreference(*route), True)
  def reply(model, user_text, history, on_answer, **kwargs):
    heard[user_text] = " ".join(said["content"] for said in history)
    if user_text == look:
      heard["tasks"] = brain.worker.about()
      brain.worker.goal, brain.worker.answer, brain.worker.state = "Find the total", "It is 42", "done"
      model._saw_screen = True
    on_answer()
    yield f"{user_text} answered"
  with patch.object(DefaultAgentBrain, "stream_reply", reply), patch.object(LocalModelBrain, "stream_reply", reply), \
       patch("omarchy_voice.brain.voice_model_status", return_value=computer_status), patch("omarchy_voice.brain.start_local_model"), \
       patch.object(conversation, "time", MagicMock(time=lambda: time.time() + later)):
    client = FakeClient()
    said = VoiceEngine(client, brain, FastPlayer(), ShellOverlayBridge(talk_dir, enable_ipc=False), allow_local_reflex=False)
    said.take_up(conversation.kept(talk_dir, str(brain.preference), brain.answers_here))
    for number, text in enumerate(asked, 1):
      client.transcribe = lambda *_, **__: text
      said._active_turn_id, said._last_spoken_at = number, 0.0
      said._run_turn(loud, number, threading.Event())
    conversation.keep(talk_dir, str(brain.preference), said.said())

talk("Coffee or tea?")
assert (talk_dir / "conversation.json").stat().st_mode & 0o777 == 0o600
talk("Why?", look)
assert heard["Why?"] == "Coffee or tea? Coffee or tea? answered" and not heard["tasks"], heard
talk("Go on.", look, later=60)
assert heard["Go on."].endswith(f"{look} answered") and "It is 42" in heard["tasks"], heard
talk("Much later.", later=conversation.SCREEN_KEPT_SECS + 120)
assert heard["Much later."].endswith("Why? answered"), heard["Much later."]
talk("Next day.", later=conversation.KEPT_SECS + 3600)
assert not heard["Next day."]
cloud = ("agent", "claude")
talk("Another brain.", look, "And now?", route=cloud)
assert heard["Another brain."] == heard["And now?"] == "", heard
talk("Cloud again.", route=cloud)
assert heard["Cloud again."] == "Another brain. Another brain. answered", heard["Cloud again."]
new_chat = voice_phrase("en", "voice.newConversationPhrases").split("|")[0]
talk("First.", look, f"Okay, {new_chat}.", "Fresh.", look, route=cloud)
assert heard["Fresh."] == "" and heard["tasks"] == "", heard
talk(new_chat, "Fresh.", route=cloud)
talk("After.", route=cloud)
assert heard["After."] == "Fresh. Fresh. answered", heard["After."]
talk(new_chat)
talk(*(f"Old {n}." for n in range(4)), look, *(f"New {n}." for n in range(8)))
talk("What was old?", later=conversation.SCREEN_KEPT_SECS + 60)
assert not heard["What was old?"], "what the conversation had moved on from came back"
talk(new_chat)
assert not (talk_dir / "conversation.json").exists()

# What a task came to is in the conversation, for an agent on this machine and no other
for agent, told in (("local", ["Find the total", "It is 42"]), ("claude", [])):
  brain = PreferredVoiceBrain(BrainPreference("agent", agent), True)
  said = VoiceEngine(FakeClient(), brain, FastPlayer(), ShellOverlayBridge(talk_dir, enable_ipc=False), allow_local_reflex=False)
  brain.worker.goal, brain._screen_here = "Find the total", True
  brain.worker.on_news("end", "It is 42")
  said._active_turn_id = 1
  said._run_announce_turn(*said._bg_completed.get_nowait(), 1, threading.Event())
  assert not said._before_screen and said.history[-1]["content"] == "It is 42", said.history
  with patch.object(DefaultAgentBrain, "stream_reply", agent_reply), patch("omarchy_voice.brain.start_local_model"):
    list(brain.stream_reply("What was it?", said.history))
  assert [message["content"] for message in histories["What was it?"]] == told, histories["What was it?"]

# What an agent said of a picture of the screen is let go of as soon as the rest, and a model on another machine is not here
looking = PreferredVoiceBrain(BrainPreference("agent", "local"), True)
with patch.object(DefaultAgentBrain, "stream_reply", lambda *_, on_answer, **__: iter([on_answer() or "A form."])), \
     patch("omarchy_voice.brain.start_local_model"), patch("omarchy_voice.brain.voice_model_status", return_value=computer_status):
  assert looking.answers_here and not looking.saw_screen
  list(looking.stream_reply("What is on my screen?", [], image_jpeg=b"JPEG"))
  assert looking.saw_screen
  looking.start_over()
  assert not looking.saw_screen
  with patch("omarchy_voice.brain._read_text", return_value="spark/deepseek"):
    assert not looking.answers_here

# Starting over also forgets where "there" was and what a short phrase would have finished.
fresh = PreferredVoiceBrain(BrainPreference("agent", "claude"), True)
fresh.take_up([], "window", "0x7")
reset = VoiceEngine(FakeClient(), fresh, FastPlayer(), ShellOverlayBridge(talk_dir, enable_ipc=False))
reset.client.transcribe = lambda *_, **__: new_chat
reset._active_turn_id = 1
reset._last_incomplete_stream = (time.monotonic(), "Tell me about")
reset._run_turn(loud, 1, threading.Event())
with patch.object(fresh.worker, "start") as start:
  local = LocalModelBrain("http://127.0.0.1:12345/v1", "fixture", "", allow_preview=True, worker=fresh.worker)
  local._task("do_task", {"goal": "Write there", "where": "there"}, "en", [])
  start.assert_not_called()
assert reset._maybe_stitch_with_incomplete_stream("Norway.") is None

# It can be closed while it speaks
class ClosedPlayer(FastPlayer):
  def play_pcm_s16(self, *_):
    closed.request_stop()
    return False
closed = VoiceEngine(FakeClient(), FakeBrain(), ClosedPlayer(), ShellOverlayBridge(talk_dir, enable_ipc=False), allow_local_reflex=False)
closed._active_turn_id = 1
closed._run_turn(loud, 1, threading.Event())
assert closed.said()["history"][0]["content"] == "first question" and closed.said()["history"][1]["content"].startswith("Reply to first question."), closed.said()

captures = []
vision = LocalModelBrain("https://example.invalid/v1", "vision", "", cloud_provider="openai",
                         screen_capturer=lambda: captures.append(True) or b"fixture JPEG")
for prompt, allowed in (
  ("What is on my screen?", True),
  ("Can you please look at my screen?", True),
  ("Look at my screen and explain this error", True),
  ("What time is it?", False),
  ("Check my screen resolution", False),
):
  captures.clear()
  with patch("omarchy_voice.brain.urllib.request.build_opener") as opener:
    send = opener.return_value.open
    send.side_effect = [FakeSSEResp(_sse_tools([("see_screen", {})])), FakeSSEResp(_sse_text("Done."))]
    assert list(vision.stream_reply(prompt, [{"role": "user", "content": "Look at my screen."}])) == ["Done."]
    first, second = [json.loads(call.args[0].data) for call in send.call_args_list]
    assert any(tool["function"]["name"] == "see_screen" for tool in first["tools"]) == allowed
    assert bool(captures) == allowed
    assert any(isinstance(msg["content"], list) for msg in second["messages"]) == allowed

extra_content = {"google": {"thought_signature": "test-fixture"}}
google_calls = [
  {"index": 0, "id": "example", "function": {"name": "web_lookup", "arguments": '{"query":'},
   "extra_content": extra_content},
  {"index": 0, "function": {"arguments": '"sample"}'}},
]
google_sse = [
  f'data: {json.dumps({"choices": [{"delta": {"tool_calls": [call]}}]})}\n'.encode()
  for call in google_calls
] + [b"data: [DONE]\n"]
google = LocalModelBrain("https://example.invalid/v1", "gemini-model", "", cloud_provider="google",
                         web_lookup=lambda query, kind: f"Found {query}")
with patch("omarchy_voice.brain.urllib.request.build_opener") as opener:
  send = opener.return_value.open
  send.side_effect = [FakeSSEResp(google_sse), FakeSSEResp(_sse_text("Done."))]
  assert list(google.stream_reply("Look up sample", [])) == ["Done."]
  messages = json.loads(send.call_args.args[0].data)["messages"]
  assert messages[-2]["tool_calls"][0]["extra_content"] == extra_content
  assert messages[-1] == {"role": "tool", "tool_call_id": "example", "content": "Found sample"}

reasoning = [
  {"type": "reasoning.text", "index": 0, "text": "Looking"},
  {"type": "reasoning.text", "index": 0, "text": " it up"},
  {"type": "reasoning.encrypted", "index": 1, "data": "fixture-signature"},
]
router_deltas = [
  {"reasoning_details": reasoning[:1]},
  {"reasoning_details": reasoning[1:2], "tool_calls": [google_calls[0]]},
  {"tool_calls": [google_calls[1]]},
  {"reasoning_details": reasoning[2:]},
]
router_sse = [f'data: {json.dumps({"choices": [{"delta": delta}]})}\n'.encode() for delta in router_deltas]
openrouter = LocalModelBrain("https://example.invalid/v1", "gemini-model", "", cloud_provider="openrouter",
                             web_lookup=lambda query, kind: f"Found {query}")
with patch("omarchy_voice.brain.urllib.request.build_opener") as opener:
  send = opener.return_value.open
  send.side_effect = [FakeSSEResp(router_sse), FakeSSEResp(_sse_text("Done."))]
  assert list(openrouter.stream_reply("Look up sample", [])) == ["Done."]
  messages = json.loads(send.call_args.args[0].data)["messages"]
  assert messages[-2]["reasoning_details"] == reasoning
  assert messages[-2]["tool_calls"][0]["extra_content"] == extra_content
  assert messages[-1] == {"role": "tool", "tool_call_id": "example", "content": "Found sample"}

with patch("omarchy_voice.brain.shutil.which", return_value="/usr/bin/agy"):
  agy_argv = DefaultAgentBrain("agy", allow_desktop_actions=False)._build_command()
  assert agy_argv[agy_argv.index("--mode") + 1] == "plan"
  assert "--sandbox" in agy_argv and "--disable-slash-commands" in agy_argv
  denied = json.loads(agy_argv[agy_argv.index("--settings") + 1])["permissions"]["deny"]
  assert {"command(*)", "write_file(*)", "execute_url(*)", "mcp(*)"}.issubset(denied)

api_choice = BrainPreference("api", "openai", "previous-model")
with patch("omarchy_voice.brain_settings.brain_choices", return_value={"OpenAI": BrainPreference("api", "openai")}), \
     patch("omarchy_voice.brain_settings.subprocess.run", side_effect=[
       subprocess.CompletedProcess([], 0, stdout="OpenAI\n"),
       subprocess.CompletedProcess([], 0, stdout="next-model\n"),
     ]):
  assert choose_brain(api_choice) == BrainPreference("api", "openai", "next-model")
with patch("omarchy_voice.brain_settings.sys.stdin.isatty", return_value=True), \
     patch("omarchy_voice.brain_settings.getpass.getpass", return_value="test-value"), \
     patch("omarchy_voice.brain_settings.subprocess.run") as keyring:
  store_api_key("google")
  assert "test-value" not in " ".join(keyring.call_args.args[0])
  assert keyring.call_args.kwargs["input"] == "test-value"

for provider in ("anthropic", "openai", "google"):
  model = LocalModelBrain("https://example.com/v1", "model", "test-value", cloud_provider=provider)
  with patch("omarchy_voice.brain.urllib.request.build_opener") as opener:
    model._open_stream("https://example.com/v1/chat/completions", [], use_tools=True)
    request = opener.return_value.open.call_args.args[0]
    payload = json.loads(request.data)
    assert {"temperature", "cache_prompt", "chat_template_kwargs"}.isdisjoint(payload), payload
    assert payload["stream"] is True and payload["tools"]
    if provider == "anthropic":
      assert payload["max_tokens"] == 4096

# A local model asks for its lightest reasoning effort, since a template like Glimmer's ignores enable_thinking.
assert lowest_reasoning_effort("glimmer", {"recipe": {"reasoning_efforts": ["xhigh", "low", "medium", "high"]}}) == "low"
assert lowest_reasoning_effort("mistral", {"recipe": {"reasoning_efforts": ["max", "high", "low"]}}) == "low"
assert lowest_reasoning_effort("qwen", {"recipe": {}}) == ""
assert lowest_reasoning_effort("missing", {}) == ""
for efforts, expected in ((["high", "low"], "low"), (None, None)):
  entry = {"reasoning_efforts": efforts} if efforts else {}
  with patch("omarchy_voice.brain._load_json", return_value={"recipe": entry}):
    model = LocalModelBrain("http://127.0.0.1:8080/v1", "local-model", "test-value")
  with patch("omarchy_voice.brain.urllib.request.build_opener") as opener:
    model._open_stream("http://127.0.0.1:8080/v1/chat/completions", [], use_tools=True)
    payload = json.loads(opener.return_value.open.call_args.args[0].data)
    assert payload["chat_template_kwargs"] == {"enable_thinking": False}
    assert payload.get("reasoning_effort") == expected, payload

# --- Regression: failed/timed-out desktop commands report failure instead of announcing success ---
fail_run = lambda cmd: subprocess.CompletedProcess(cmd, 124, stdout="", stderr="timed out")
assert "couldn't" in (execute_desktop_tool("adjust_display", {"action": "set", "value": 75}, runner=fail_run) or "").lower()
assert "couldn't" in (execute_desktop_tool("adjust_audio", {"action": "up"}, runner=fail_run) or "").lower()
assert "couldn't" in (execute_desktop_tool("switch_workspace", {"target": "2"}, runner=fail_run) or "").lower()
assert "couldn't" in (execute_desktop_tool("window_action", {"action": "close"}, runner=fail_run) or "").lower()

# A preview based on old history can be synthesizing when the actual request commits.
preview_requests = []
preview_prefilling = threading.Event()
preview_closed = threading.Event()

class PreviewHandler(http.server.BaseHTTPRequestHandler):
  def do_POST(self):
    messages = json.loads(self.rfile.read(int(self.headers["Content-Length"])))["messages"]
    text = messages[-1]["content"]
    previous = messages[-2]["content"] if len(messages) > 2 else None
    preview_requests.append((text, previous))
    if text in ("Slow.", "Headers only."):
      if text == "Headers only.":
        self.send_response(200)
        self.end_headers()
      self.connection.settimeout(2)
      preview_prefilling.set()
      if not self.connection.recv(1):
        preview_closed.set()
      return
    if text == "Is it?":  # which a brain with tasks is asked to choose a call for first
      packet = {"choices": [{"delta": {"tool_calls": [{"index": 0, "function": {"name": "answer", "arguments": "{}"}}]}}]}
      body = b"data: " + json.dumps(packet).encode() + b"\n\ndata: [DONE]\n\n"
      self.send_response(200)
      self.send_header("Content-Length", str(len(body)))
      self.end_headers()
      self.wfile.write(body)
      return
    reply = "Committed reply." if previous == "New history." else "Prepared reply."
    packet = {"choices": [{"delta": {"content": reply + " "}}]}
    body = b"data: " + json.dumps(packet).encode() + b"\n\ndata: [DONE]\n\n"
    self.send_response(200)
    self.send_header("Content-Length", str(len(body)))
    self.end_headers()
    self.wfile.write(body)

  def log_message(self, *_args):
    pass

class PreviewVoice:
  def __init__(self, text="Partial."):
    self.text = text
    self.synthesis_calls = 0
    self.languages = []
    self.started = threading.Event()
    self.release = threading.Event()
    self.aborted = threading.Event()

  def transcribe(self, pcm, sample_rate):
    return self.text

  def synthesize(self, text, voice, speed, language=""):
    self.synthesis_calls += 1
    self.languages.append(language)
    self.started.set()
    assert self.release.wait(2)
    return b"\x01\x00", 24000

  def abort_all(self):
    self.aborted.set()

preview_srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), PreviewHandler)
threading.Thread(target=preview_srv.serve_forever, daemon=True).start()
preview_url = f"http://127.0.0.1:{preview_srv.server_port}/v1"
preview_endpoint = VoiceEndpoint("voice", preview_url, "", "active", False)
preview_brain = LocalModelBrain(preview_url, "test-model", "", allow_preview=True)
accept_preview = lambda _text: True
preview_voice = PreviewVoice()
old_history = [{"role": "assistant", "content": "Old history."}]
new_history = [{"role": "assistant", "content": "New history."}]
with patch("omarchy_voice.preview.VoiceAPIClient", return_value=preview_voice):
  preview = VoiceTurnPreview(preview_brain, preview_endpoint, lambda: quiet, 16000, old_history, "woman", 1.08, accept_preview)
  assert preview_voice.started.wait(2)
  assert "".join(preview_brain.stream_reply("Partial.", new_history, prepared=preview)) == "Committed reply. "
  assert preview_voice.aborted.is_set()
  preview_voice.release.set()
  assert preview._audio_done.wait(2)
  assert preview.speech("Prepared reply.", "woman", 1.08, lambda: False) is None
  assert preview_requests == [("Partial.", "Old history."), ("Partial.", "New history.")]

preview_requests.clear()
preview_voice = PreviewVoice()
preview_status = {"models": {"test-model": {"unit": "active", "endpoint": preview_url}}}
preferred_preview = PreferredVoiceBrain(BrainPreference("agent", "claude"), True)
no_window = patch("omarchy_voice.brain._active_window_info", return_value=(True, "", "", ""))
no_window.start()
with patch("omarchy_voice.preview.VoiceAPIClient", return_value=preview_voice), \
     patch.object(preferred_preview, "_primary", preferred_preview.preview_brain), \
     patch("omarchy_voice.brain.voice_model_status", return_value=preview_status):
  preview = VoiceTurnPreview(preferred_preview.preview_brain(), preview_endpoint, lambda: quiet,
                             16000, [], "woman", 1.08, accept_preview, language="en-US")
  assert preview_voice.started.wait(2)
  assert "".join(preferred_preview.stream_reply("Partial.", [], prepared=preview, language="en-US")) == "Prepared reply. "
  threading.Timer(0.35, preview_voice.release.set).start()
  speech = PreviewSpeechClient(preview_voice, preview, lambda: False)
  assert speech.synthesize("Prepared reply.", "woman", 1.08, language="en-US") == (b"\x01\x00", 24000)
  assert preview_voice.synthesis_calls == 1
  assert preview_voice.languages == ["en-US"]
  assert preview_requests == [("Partial.", None)]
  preview.cancel()

  preview_requests.clear()
  asking = PreviewVoice("Is it?")
  with patch("omarchy_voice.preview.VoiceAPIClient", return_value=asking):
    preview = VoiceTurnPreview(preferred_preview.preview_brain(), preview_endpoint, lambda: quiet, 16000, [], "woman", 1.08, accept_preview)
    assert asking.started.wait(2), "what to say is prepared too, not only that it is to be said"
    assert "".join(preferred_preview.stream_reply("Is it?", [], prepared=preview)) == "Prepared reply. "
    assert len(preview_requests) == 2
    asking.release.set()
    preview.cancel()
no_window.stop()

with patch("omarchy_voice.preview.VoiceAPIClient", return_value=PreviewVoice("Slow.")):
  preview = VoiceTurnPreview(preview_brain, preview_endpoint, lambda: quiet, 16000, [], "woman", 1.08, accept_preview)
  assert preview_prefilling.wait(2)
  preview.cancel()
  assert preview_closed.wait(2), "cancelling must close the model socket before the first token"

preview_prefilling.clear()
preview_closed.clear()
with patch("omarchy_voice.preview.VoiceAPIClient", return_value=PreviewVoice("Headers only.")):
  preview = VoiceTurnPreview(preview_brain, preview_endpoint, lambda: quiet, 16000, [], "woman", 1.08, accept_preview)
  assert preview_prefilling.wait(2)
  assert preview.take(preview_brain, preview_brain._reply_request("Headers only.", []), None) is None
  assert preview_closed.wait(2), "headers alone must not bind the turn to a stalled preview"

# Seven other requests leave only the slot held by preview STT. Closing its socket
# does not release the slot while the server is still working.
preview_stt_started = threading.Event()
preview_stt_finish = threading.Event()
busy_responses = []

class CrowdedSpeechHandler(PreviewHandler):
  def do_POST(self):
    pcm = self.rfile.read(int(self.headers["Content-Length"]))
    if pcm == quiet:
      preview_stt_started.set()
      if not preview_stt_finish.wait(3):
        return
      payload = {"text": "Partial."}
    elif not preview_stt_finish.is_set():
      busy_responses.append(pcm)
      if len(busy_responses) == 2:
        preview_stt_finish.set()
      payload = {"error": "server busy"}
    else:
      payload = {"text": "Verified.", "language": "en"}
    body = json.dumps(payload).encode()
    self.send_response(503 if "error" in payload else 200)
    self.send_header("Content-Length", str(len(body)))
    self.end_headers()
    try:
      self.wfile.write(body)
    except BrokenPipeError:
      pass

crowded_srv = http.server.ThreadingHTTPServer(("127.0.0.1", 0), CrowdedSpeechHandler)
threading.Thread(target=crowded_srv.serve_forever, daemon=True).start()
crowded_url = f"http://127.0.0.1:{crowded_srv.server_port}/v1"
crowded_client = VoiceAPIClient(VoiceEndpoint("voice", crowded_url, "", "active"))
crowded_client._has_turn = True
preview_eng = VoiceEngine(
  client=crowded_client, brain=preview_brain, player=FakePlayer(),
  overlay=ShellOverlayBridge(tmp / "runtime-preview", enable_ipc=False), once=True, language="en-US",
)
preview_eng._active_turn_id = 1
try:
  with patch("omarchy_voice.engine.is_session_locked", return_value=False), patch.object(
    preview_eng, "_speak_brain_turn"
  ) as speak_brain:
    preview = preview_eng._start_preview(quiet)
    assert preview_stt_started.wait(2)
    preview_eng._run_turn(loud, 1, threading.Event(), prepared=preview)
    assert busy_responses == [loud, loud]
    speak_brain.assert_called_once()
    assert speak_brain.call_args.args[1] == "Verified."
    assert speak_brain.call_args.kwargs["language"] == "en-US"
finally:
  preview_stt_finish.set()
  if preview_eng._preview_worker is not None:
    preview_eng._preview_worker._worker.join(2)
  crowded_client.close()
  crowded_srv.shutdown()
  crowded_srv.server_close()

# A predicted local command skips speculative synthesis. If the final transcript
# instead turns out to be the command, cancel any preview before speaking.
for partial in ("Set volume to 50.", "Partial."):
  preview_voice = PreviewVoice(partial)
  with (
    patch("omarchy_voice.preview.VoiceAPIClient", return_value=preview_voice),
    patch("omarchy_voice.engine.is_session_locked", return_value=False),
    patch("omarchy_voice.brain.execute_desktop_tool", return_value="Volume set to 50%.") as action,
    patch.object(crowded_client, "transcribe_with_language", return_value=("Set volume to 50.", "")),
  ):
    preview = preview_eng._start_preview(quiet)
    try:
      if partial == "Partial.":
        assert preview_voice.started.wait(2)
      else:
        preview._worker.join(2)
        assert not preview.busy and not preview_voice.started.is_set()
      action.assert_not_called()

      def speak_reflex(user_text, reply, *_args, **_kwargs):
        assert preview_voice.aborted.is_set(), "preview still active when the confirmation starts"
        assert list(reply) == ["Volume set to 50%."]

      with patch.object(preview_eng, "_speak_stream", side_effect=speak_reflex) as speak:
        preview_eng._run_turn(loud, 1, threading.Event(), prepared=preview)
        speak.assert_called_once()
      action.assert_called_once()
    finally:
      preview.cancel()
      preview_voice.release.set()

# _start_preview forwards external_stt to VoiceTurnPreview so previews use the same recognizer.
if preview_eng._preview_worker is not None:
  preview_eng._preview_worker._worker.join(2)
  preview_eng._preview_worker = None
preview_ext_ep = ExternalSTTEndpoint("http://127.0.0.1:8573/v1", api_key="ext-key")
crowded_client.external_stt = preview_ext_ep
crowded_client._has_stt = False
preview_voice = PreviewVoice("Partial.")
with patch("omarchy_voice.preview.VoiceAPIClient", return_value=preview_voice) as preview_cli_cls:
  preview = preview_eng._start_preview(quiet)
  try:
    assert preview is not None
    preview_cli_cls.assert_called_once_with(crowded_client.endpoint, external_stt=preview_ext_ep)
  finally:
    if preview is not None:
      preview.cancel()
      preview._worker.join(2)
    preview_voice.release.set()
crowded_client.external_stt = None
crowded_client._has_stt = True

preview_srv.shutdown()
preview_srv.server_close()

PY
pass "Zero-config voice client, security checks, barge-in frame preservation, and TTS error handling work"

# 3. Verify omarchy-voice stop refuses to kill an unrelated recycled PID
export OMARCHY_VOICE_RUNTIME_DIR="$TMP_ROOT/pid-guard"
mkdir -p "$OMARCHY_VOICE_RUNTIME_DIR"
sleep 30 &
unrelated_pid=$!
printf '%s\n' "$unrelated_pid" >"$OMARCHY_VOICE_RUNTIME_DIR/voice.pid"
"$ROOT/bin/omarchy-voice" stop
kill -0 "$unrelated_pid" 2>/dev/null || fail "omarchy-voice stop killed an unrelated process"
kill "$unrelated_pid" 2>/dev/null || true
wait "$unrelated_pid" 2>/dev/null || true
pass "omarchy-voice stop never kills an unrelated recycled PID"

# 4. Verify status and doctor --json with zero config files
export HOME="$TMP_ROOT/cli-home"
mkdir -p "$HOME"
unset XDG_RUNTIME_DIR OMARCHY_VOICE_RUNTIME_DIR

status_json=$("$ROOT/bin/omarchy-voice" status --json)
jq -e '.active == false and .phase == "idle"' >/dev/null <<<"$status_json" ||
  fail "unexpected idle status json: $status_json"
pass "omarchy-voice status --json works with unset XDG_RUNTIME_DIR"
! "$ROOT/bin/omarchy-voice" status extra-junk >/dev/null 2>&1 || fail "omarchy-voice status accepted extra-junk"
! "$ROOT/bin/omarchy-voice" status --json extra >/dev/null 2>&1 || fail "omarchy-voice status accepted --json extra"
! "$ROOT/bin/omarchy-voice" status --bogus >/dev/null 2>&1 || fail "omarchy-voice status accepted --bogus"
! "$ROOT/bin/omarchy-voice" status extra --json >/dev/null 2>&1 || fail "omarchy-voice status accepted extra --json"
! "$ROOT/bin/omarchy-voice" status --json --json >/dev/null 2>&1 || fail "omarchy-voice status accepted duplicate --json"
pass "omarchy-voice status rejects unexpected arguments"

# A server voice still needs a model even when Omi can hear and speak English locally.
doctor_json=$("$ROOT/bin/omarchy-voice" doctor --json --voice af_heart || true)
jq -e '.ready == false and .voice_model == null and (.audio | has("pw_record") and has("pw_play") and has("webrtc_aec"))' >/dev/null <<<"$doctor_json" ||
  fail "unexpected doctor json: $doctor_json"
pass "omarchy-voice doctor --json reports a missing server model with zero config"

# The first start sets up the recommended voice in the background, once, or says why it can't
first_bin="$TMP_ROOT/first-bin"
mkdir -p "$first_bin" "$HOME/.local/state/omarchy/agent-local" "$HOME/.config/omarchy"
printf '%s\n' '{"voice":"af_heart"}' >"$HOME/.config/omarchy/voice.json"
export FIRST_LOG="$TMP_ROOT/first-log" FIRST_RELEASE="$TMP_ROOT/first-release"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"$FIRST_LOG"\n' >"$first_bin/omarchy-notification-send"
cat >"$first_bin/omarchy-models" <<'SH'
#!/bin/bash
[[ $1 == "use" ]] || exit 1
echo "models $*" >>"$FIRST_LOG"
for (( i = 0; i < 200; i++ )); do
  [[ -e $FIRST_RELEASE ]] && exit 0
  sleep 0.05
done
exit 1
SH
printf '#!/bin/bash\necho "{}"\n' >"$first_bin/omarchy-local-ai"
cat >"$first_bin/omarchy-voice" <<SH
#!/bin/bash
[[ \$* == "doctor --json" && -n \${FIRST_DOCTOR:-} ]] || exec "$ROOT/bin/omarchy-voice" "\$@"
echo "\$FIRST_DOCTOR"
SH
printf '#!/bin/bash\n' | tee "$first_bin/pw-record" >"$first_bin/pw-play"
first_status() {
  printf '{"models":{"stub":{"kind":"voice","endpoint":"http://127.0.0.1:11435/v1",%s},"brain":{"kind":"text","unit":"active","endpoint":"http://127.0.0.1:11437/v1"}}}\n' "$1" \
    >"$HOME/.local/state/omarchy/agent-local/status.json"
}
cat >"$first_bin/agent_local.py" <<'PY'
import os
from types import SimpleNamespace
class LocalError(Exception): pass
def load_catalog():
  return SimpleNamespace(recipes={"stub": {"runtime": "stub", "download_gib": 1}}, runtimes={"stub": {}})
def machine_profile(): return {}
def recipe_installed(_recipe): return False
def resolve_best(*_args, **_kwargs):
  if os.environ.get("FIRST_UNSUPPORTED"): raise LocalError("No recommended recipe fits this machine: stub: needs 10 GiB RAM")
  return ("stub",)
PY
chmod +x "$first_bin"/omarchy-* "$first_bin"/pw-*
# A setup cut off by a reboot leaves this row behind, and must not block another try
printf '%s\n' '{"models":{"stub":{"kind":"voice","unit":"installing","install":{"phase":"downloading"}}}}' \
  >"$HOME/.local/state/omarchy/agent-local/status.json"
first_start() {
  OMARCHY_VOICE_RUNTIME_DIR="$TMP_ROOT/first-rt" PATH="$first_bin:$PATH" "$ROOT/bin/omarchy-voice" toggle >/dev/null 2>&1
}
first_log_has() {
  local i
  for (( i = 0; i < 100; i++ )); do
    grep -Fq -- "$1" "$FIRST_LOG" 2>/dev/null && return 0
    sleep 0.05
  done
  return 1
}

FIRST_UNSUPPORTED=1 first_start && fail "Voice started without a voice model"
first_log_has "$(jq -r '."voice.machineUnsupported"' "$ROOT/default/i18n/en/cli.json")" && first_log_has "--body-text Needs 10 GiB RAM" ||
  fail "an unsupported machine was not told why" "$(cat "$FIRST_LOG" 2>/dev/null)"
! grep -q '^models' "$FIRST_LOG" || fail "an unsupported machine tried to install a voice"

: >"$FIRST_LOG"
first_start && fail "Voice started before its model was installed"
first_log_has "models use best voice --language en" || fail "the first start did not set up a voice" "$(cat "$FIRST_LOG")"
first_start && fail "Voice started while its model was still installing"
# The first installer holds the lock until it's released below, so count launches here instead of waiting for a stray one
second_launches=$(OMARCHY_VOICE_RUNTIME_DIR="$TMP_ROOT/first-rt" PYTHONPATH="$ROOT/default/voice" PATH="$first_bin:$PATH" python3 - <<'PY'
import subprocess
from types import SimpleNamespace
from omarchy_voice import engine
launches = []
engine.subprocess = SimpleNamespace(Popen=lambda command, **_: launches.append(command), DEVNULL=subprocess.DEVNULL)
engine.set_up_first_voice()
print(len(launches))
PY
)
[[ $second_launches == 0 ]] || fail "a second press started a second setup" "$second_launches"
first_status '"unit":"active","fits":true'
touch "$FIRST_RELEASE"
first_ready=$(jq -r '."voice.ready"' "$ROOT/default/i18n/en/cli.json")
first_log_has "$first_ready --exec omarchy-voice start" || fail "the finished setup did not offer to start Voice" "$(cat "$FIRST_LOG")"

# Without a brain, Voice still starts, so the finished setup offers it
: >"$FIRST_LOG"
mkdir "$TMP_ROOT/first-xdg"
XDG_RUNTIME_DIR="$TMP_ROOT/first-xdg" FIRST_DOCTOR='{"ready":false,"speech_ready":true,"brain_ready":false,"voice_model":null}' PATH="$first_bin:$PATH" "$first_bin/omarchy-voice" language --install en ||
  fail "setting up a voice without a brain failed"
grep -Fq -- "$first_ready --exec omarchy-voice start" "$FIRST_LOG" || fail "a finished setup without a brain did not offer to start Voice" "$(cat "$FIRST_LOG")"

# A press that arrives as setup ends must not cover what it says is still missing
XDG_RUNTIME_DIR="$TMP_ROOT/first-xdg" FIRST_DOCTOR='{"speech_ready":true,"voice_model":{"fit_reason":"Needs 2 GiB more memory"}}' PATH="$first_bin:$PATH" "$first_bin/omarchy-voice" language --install en ||
  fail "setting up a voice that has to wait failed"
: >"$FIRST_LOG"
XDG_RUNTIME_DIR="$TMP_ROOT/first-xdg" PYTHONPATH="$ROOT/default/voice" PATH="$first_bin:$PATH" python3 -c \
  'from omarchy_voice.voice_setup import notify_installing; notify_installing("en", repeat=True)'
[[ ! -s $FIRST_LOG ]] || fail "a late press covered the finished setup" "$(cat "$FIRST_LOG")"

# Voice isn't called ready when the installed model has to wait for memory, or readiness can't be checked, and an unwritable record doesn't stop setup
: >"$FIRST_LOG"
first_status '"unit":"inactive","fits":false,"fit_reason":"Needs 2 GiB more memory"'
mkdir -p "$TMP_ROOT/first-blocked/omarchy-voice-setup-notification"
XDG_RUNTIME_DIR="$TMP_ROOT/first-blocked" PATH="$first_bin:$PATH" "$first_bin/omarchy-voice" language --install en ||
  fail "setup stopped without a notification record"
grep -Fq "Needs 2 GiB more memory" "$FIRST_LOG" || fail "a model waiting for memory was not explained" "$(cat "$FIRST_LOG")"
XDG_RUNTIME_DIR="$TMP_ROOT/first-xdg" FIRST_DOCTOR=broken PATH="$first_bin:$PATH" "$first_bin/omarchy-voice" language --install en ||
  fail "setup failed when readiness could not be checked"
! grep -Fq -- "$first_ready" "$FIRST_LOG" || fail "Voice was called ready when it could not start" "$(cat "$FIRST_LOG")"
rm "$HOME/.local/state/omarchy/agent-local/status.json"
pass "the first Voice start installs the recommended voice once, or says why the machine can't run one"

mkdir -p "$HOME/.local/state/omarchy/agent-local"
printf '{"models":{"parakeet-kokoro-voice":{"kind":"voice","unit":"active","endpoint":"http://127.0.0.1:11435/v1"},"qwen4-35b":{"kind":"text","unit":"active","endpoint":"http://127.0.0.1:11437/v1"}}}\n' \
  >"$HOME/.local/state/omarchy/agent-local/status.json"
mkdir -p "$TMP_ROOT/models-bin"
cat >"$TMP_ROOT/models-bin/omarchy-local-ai" <<'SH'
#!/bin/bash
printf '%s\n' '{"models":{},"voice_brains":[]}'
SH
chmod +x "$TMP_ROOT/models-bin/omarchy-local-ai"
doctor_ready=$(PATH="$TMP_ROOT/models-bin:$PATH" "$ROOT/bin/omarchy-voice" doctor --json)
jq -e '.voice_model.recipe == "parakeet-kokoro-voice" and .voice_model.unit == "active" and .speech_ready == true and .brain_ready == true' >/dev/null <<<"$doctor_ready" ||
  fail "unexpected doctor json with active voice model: $doctor_ready"
PATH="$TMP_ROOT/models-bin:$PATH" "$ROOT/bin/omarchy-voice" doctor >/dev/null || fail "omarchy-voice doctor can't print its report"
pass "omarchy-voice doctor --json discovers active omarchy-local-ai voice and brain models"

export OMARCHY_LANGUAGE_FILE="$TMP_ROOT/voice-desktop-language"
printf 'da\n' >"$OMARCHY_LANGUAGE_FILE"
[[ $("$ROOT/bin/omarchy-voice" language) == "da" ]] || fail "Voice did not follow the Danish desktop locale"
doctor_fallback=$(PATH="$TMP_ROOT/models-bin:$PATH" "$ROOT/bin/omarchy-voice" doctor --json)
jq -e '.language == "en" and .voice_model.recipe == "parakeet-kokoro-voice"' >/dev/null <<<"$doctor_fallback" ||
  fail "Voice did not keep the installed English model available"
mkdir -p "$HOME/.config/omarchy/agent-local/remotes"
printf '%s\n' '{"dns":"danish.tailnet.test"}' >"$HOME/.config/omarchy/agent-local/remotes/danish.json"
printf '%s\n' '{"models":{"danish/voice":{"paired":true,"kind":"voice","unit":"active","host":"danish","endpoint":"https://danish.tailnet.test/v1","voice_languages":["da"]}}}' \
  >"$HOME/.local/state/omarchy/agent-local/network.json"
jq '.models["parakeet-kokoro-voice"].voice_languages = ["en-US"]' \
  "$HOME/.local/state/omarchy/agent-local/status.json" >"$TMP_ROOT/voice-regional-status.json"
mv "$TMP_ROOT/voice-regional-status.json" "$HOME/.local/state/omarchy/agent-local/status.json"
doctor_fallback=$(PATH="$TMP_ROOT/models-bin:$PATH" "$ROOT/bin/omarchy-voice" doctor --json)
jq -e '.language == "en" and .voice_model.remote == false' >/dev/null <<<"$doctor_fallback" ||
  fail "The desktop language moved local microphone processing to a paired host"
"$ROOT/bin/omarchy-voice" language da
[[ $("$ROOT/bin/omarchy-voice" language) == "da" ]] || fail "Voice did not save the explicit Danish preference"
doctor_explicit=$(PATH="$TMP_ROOT/models-bin:$PATH" "$ROOT/bin/omarchy-voice" doctor --json)
jq -e '.language == "da" and .voice_model.host == "danish" and .voice_model.remote == true' >/dev/null <<<"$doctor_explicit" ||
  fail "The explicit Danish preference did not select the paired Danish voice"
if "$ROOT/bin/omarchy-voice" language xx; then
  fail "Voice accepted an unknown language"
fi
"$ROOT/bin/omarchy-voice" language auto
pass "Omi follows the desktop language with an English fallback and saves an explicit override"

[[ $("$ROOT/bin/omarchy-voice" brain) == default ]] || fail "Voice does not follow the default agent"
"$ROOT/bin/omarchy-voice" brain agent claude haiku
[[ $("$ROOT/bin/omarchy-voice" brain) == "agent claude haiku" ]] || fail "Voice did not save the subscription choice"
"$ROOT/bin/omarchy-voice" brain api google gemini-test
jq -e '.brain == "api google gemini-test"' "$HOME/.config/omarchy/voice.json"
pass "omarchy-voice brain follows the default agent, and saves subscription and streaming API preferences"
