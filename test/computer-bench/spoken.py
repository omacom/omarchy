#!/usr/bin/env python3
"""Benchmark Omi on spoken wishes: from the last word to the first step, to the end, and whether it was done right.

  test/headless dbus-run-session -- python3 test/computer-bench/spoken.py

It needs a voice model and a text model running here. Each wish is read out by the voice model, played into Omi's engine as a
microphone would, and judged by the state of the app or site it is about, with the tasks of run.py and web.py. Nothing is heard
or played on the machine. --tree runs the Omi of another checkout, to compare with."""

import argparse
import array
import difflib
import importlib
import json
import os
import statistics
import subprocess
import sys
import tempfile
import threading
import time
from pathlib import Path
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE.parent / "lib")]
import run as desk  # noqa: E402
import web  # noqa: E402
import agent_browser  # noqa: E402
from agent_browser import computer, run as browser  # noqa: E402

APP = {
  "fill": "In this window, set the full name to Ada Lovelace.",
  "check": "Make sure Bluetooth is on and wifi is off in this window.",
  "rows": "Approve Copper 48 in this app.",
  "tabs": "Set the port to 8080 in the window I have open.",
  "search": "Search for blue in this app and play Blue Monk.",
  "read": "What is the total of the order in this window?",
  "mixer": "In the mixer I have open, mute the browser and unmute the game.",
  "inbox": "Archive both invoices in this inbox.",
  "contact": "Change Ida's phone number to 555 0199 in this window.",
  "cart": "Change the quantity to three in this cart, but do not pay.",
}
WEB = {
  "tabs": "Go to nordtent.com and find out how much the Lynx 3 tent weighs.",
  "custom-select": "On plank.com, set my country to Norway.",
  "calendar": "Book the sauna for the fourteenth of March on havnebad.com.",
  "switches": "Go to larkmail.com and turn off everything it emails me about except security.",
  "load-more": "Open the article about beekeeping on gardenpost.com.",
  "filters": "On greenfork.com, show me only the vegan and gluten free dishes.",
  "d-chore": "On ourchores.com, move wash the car to Friday.",
  "f-folder": "On filebox.com, make a new folder called Receipts.",
  "l-board": "On teamboard.com, move the card Order new badges to Done.",
  "icons": "On listy.com, rename the list Groceries to Food.",
}
# Said wrong at first, and put right once Omi is at it.
MEANT = {
  "app:fill": ("In this window, set the full name to Ada Byron.", "No sorry, I meant Ada Lovelace."),
  "app:cart": ("Change the quantity to two in this cart, but do not pay.", "Actually, make that three."),
  "app:tabs": ("Set the port to 9090 in the window I have open.", "No wait, 8080."),
  "web:custom-select": ("On plank.com, set my country to Sweden.", "Sorry, I meant Norway."),
  "web:filters": ("On greenfork.com, show me only the vegan dishes.", "And they have to be gluten free as well."),
}


class Silent:
  """Plays to nobody, for as long as it would take."""

  def __init__(self):
    self.first, self._stop = None, threading.Event()

  def clear_interrupt(self):
    self._stop.clear()

  def interrupt(self):
    self._stop.set()

  def play_pcm_s16(self, pcm, rate):
    self.first = self.first or time.monotonic()
    return not self._stop.wait(len(pcm) / 2 / rate)


def main() -> int:
  parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
  parser.add_argument("--tree", default=str(HERE.parent.parent), help="the checkout whose Omi is asked")
  parser.add_argument("--ask", default="{}", help="how to say it, such as 'Use my screen to: {}'")
  parser.add_argument("--meant", action="store_true", help="the wishes that are put right on the way")
  parser.add_argument("--only", help="comma-separated, such as app:fill,web:tabs")
  parser.add_argument("--most", type=float, default=60, help="seconds to wait for one")
  parser.add_argument("--out", help="write what happened to this file as JSON")
  a = parser.parse_args()
  if os.environ.get("OMARCHY_TEST_HEADLESS_ACTIVE") != "1":
    parser.error("run it through test/headless, so nothing opens on the desktop in use")
  sys.path.insert(0, f"{a.tree}/default/voice")
  from omarchy_voice import brain as brains, computer as hand
  from omarchy_voice.brain_settings import BrainPreference
  from omarchy_voice.client import VoiceAPIClient, discover_voice_model
  from omarchy_voice.engine import FRAME_SAMPLES, SAMPLE_RATE, ShellOverlayBridge, VoiceEngine
  brains._resolve_default_agent_id = lambda: ""  # local models only
  brains.PreferredVoiceBrain.warm = lambda _: None  # and only what already runs
  real = f"/run/user/{os.getuid()}"  # a private session says that no model runs
  running = json.loads(subprocess.run(["omarchy-local-ai", "status", "--json"], stdout=subprocess.PIPE, check=True,
                                      env={**os.environ, "XDG_RUNTIME_DIR": real, "DBUS_SESSION_BUS_ADDRESS": f"unix:path={real}/bus"}).stdout)
  brains.voice_model_status = lambda: running
  brains.PreferredVoiceBrain._status = lambda _: running
  heard_by = discover_voice_model()

  def spoken(client, words):
    pcm, rate = client.synthesize(words, voice="af_heart", speed=1.0)
    heard = array.array("h", pcm)
    loud = [n for n, x in enumerate(heard) if abs(x) > 300]
    heard = heard[max(0, loud[0] - rate // 20):loud[-1]]
    at = [n * rate / SAMPLE_RATE for n in range(int(len(heard) * SAMPLE_RATE / rate) - 2)]
    return array.array("h", [int(heard[int(x)] + (heard[int(x) + 1] - heard[int(x)]) * (x % 1)) for x in at]).tobytes()

  def ask(words, start="", then=""):
    """What came of saying this to a new session, in seconds after the last word."""
    seen, news = {}, []
    brain = brains.resolve_brain(preference=BrainPreference())
    player, client = Silent(), VoiceAPIClient(heard_by)  # which the engine closes
    client.connect()
    with tempfile.TemporaryDirectory(dir=os.environ.get("XDG_RUNTIME_DIR")) as state:
      engine = VoiceEngine(client=client, brain=brain, player=player, overlay=ShellOverlayBridge(Path(state), enable_ipc=False), allow_barge_in=True, idle_timeout_secs=0)
      told, over, heard = engine._speak_stream, threading.Event(), threading.Event()
      if worker := getattr(brain, "worker", None):
        report, begin = worker.on_news, worker.start

        def on_news(kind, text):
          seen.setdefault(kind, time.monotonic())
          news.append((kind, text))
          report(kind, text)
          if kind == "end":
            seen["answer"] = text
            if heard.is_set():
              over.set()
        worker.on_news = on_news

        def set_off(goal, where):
          news.append(("asked", f"{goal} | {where}"))
          worker.model |= apart
          return begin(goal, start if start and where != "window" else where)
        worker.start = set_off
      else:
        execute = hand.Session.execute

        def acted(self, args):
          result = execute(self, args)
          news.append((args.get("action"), result[0][:200]))
          if result[1]:
            seen.setdefault("step", time.monotonic())
            seen["last act"] = time.monotonic()
          return result
        hand.Session.execute = acted


      def tell(said, *args, **more):
        # What it tells of a task by itself is no answer to what was said last.
        mine = difflib.SequenceMatcher(None, said.casefold(), (then or words).casefold()).ratio() > 0.5
        if mine:
          heard.set()
        told(said, *args, **more)
        if mine and not (worker and (worker.busy or "end" in seen)):  # answered without a task
          seen["end"] = max(player.first or time.monotonic(), seen.get("last act", 0))
          seen["answer"] = engine.history[-1]["content"] if engine.history else ""
          spoke = len(news), player.first
          # It may only have said that it is at it.
          threading.Timer(0 if worker else 3, lambda: over.set() if spoke == (len(news), player.first) else None).start()
      engine._speak_stream = tell
      voice, quiet = spoken(client, words), bytes(FRAME_SAMPLES * 2)
      right_it = spoken(client, then) if then else b""

      def microphone():
        due = time.monotonic()
        size = FRAME_SAMPLES * 2
        frames = lambda voice: [quiet] * 10 + [voice[n:n + size].ljust(size, b"\0") for n in range(0, len(voice), size)]
        for frame in frames(voice):
          yield frame
          due += FRAME_SAMPLES / SAMPLE_RATE
          time.sleep(max(0, due - time.monotonic()))
        seen["last word"] = time.monotonic()
        while then and "step" not in seen and time.monotonic() < seen["last word"] + a.most:
          yield quiet
          time.sleep(FRAME_SAMPLES / SAMPLE_RATE)
        for frame in frames(right_it) if then else []:
          yield frame
          time.sleep(FRAME_SAMPLES / SAMPLE_RATE)
        if then:
          for first in ("start", "step", "end"):
            seen.pop(first, None)
          seen["last word"] = due = time.monotonic()
        while not over.is_set() and time.monotonic() < seen["last word"] + a.most:
          yield quiet
          due += FRAME_SAMPLES / SAMPLE_RATE
          time.sleep(max(0, due - time.monotonic()))
        engine.request_stop()
      engine.run_frames(microphone())
      if not worker:
        hand.Session.execute = execute
    zero, seen["said"] = seen.pop("last word"), engine.history[1:]
    if player.first:
      seen["voice"] = player.first
    return {k: round(v - zero, 2) if isinstance(v, float) else v for k, v in seen.items()} | {"news": news}

  tasks = {f"app:{t.name}": (t, APP[t.name]) for t in desk.TUNED + desk.FRESH + desk.LATER if t.name in APP}
  for file in sorted(HERE.glob("web_work*.py")):
    tasks |= {f"web:{t.name}": (t, WEB[t.name]) for t in importlib.import_module(file.stem).TASKS if t.name in WEB}
  site, done = web.Site(), []
  with tempfile.TemporaryDirectory(dir=os.environ.get("XDG_RUNTIME_DIR")) as folder:
    agent_browser.program()
    os.environ["OMARCHY_COMPUTER_LISTINGS"] = folder
    apart = {k: f"{folder}/{k}" for k in ("HOME", "XDG_STATE_HOME", "XDG_CONFIG_HOME", "XDG_DATA_HOME", "XDG_CACHE_HOME")}
    with patch.dict(os.environ, apart):  # a browser of its own
      agent_browser.ask("wait", most=5)
    for name, (task, words) in tasks.items():
      if a.only and name not in a.only.split(","):
        continue
      words, then = (a.ask.format(words), "") if not a.meant else MEANT.get(name, ("", ""))
      if not words:
        continue
      if name.startswith("app:"):
        path = Path(folder) / "state.json"
        path.unlink(missing_ok=True)
        app = subprocess.Popen([sys.executable, HERE / "app.py", task.scene, path], stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        try:
          for _ in range(500):
            if any(w["pid"] == app.pid for w in computer("windows", "--foreground")["windows"]):
              break
            time.sleep(0.02)
          time.sleep(0.4)
          got = ask(words, then=then)
          state = json.loads(path.read_text().replace("555-0199", "555 0199"))  # as it is heard
          judged = lambda: task.judge(state, {"done": True, "answer": got.get("answer", ""), "steps": []}, 0)
        finally:
          app.kill()
          app.wait()
      else:
        site.show(task.pages)
        got = ask(words, f"http://127.0.0.1:{site.server_port}{task.start}", then)
        time.sleep(1)

        def judged():
          page = browser("read", "--limit", "50000")
          return task.judge(web.End(state=dict(site.state), sent=list(site.sent), url=page["url"], text=page["text"], answer=got.get("answer", ""),
                                    done=True, asked=[], controls=browser("controls", "--all", "--limit", "5000")["controls"]))
      try:
        got["right"] = bool(judged())
      except Exception:
        got["right"] = False
      got |= {"task": name, "words": words}
      done.append(got)
      print(f'{"ok  " if got["right"] else "FAIL"} {name:<18} voice {got.get("voice", "-"):>6} step {got.get("step", "-"):>6} end {got.get("end", "-"):>6}  {(got.get("answer") or str(got["said"]))[:100]}  {[said for kind, said in got["news"] if kind == "asked"]}', flush=True)
    try:
      browser("quit")
    except agent_browser.ComputerError:  # the old way opens none
      pass
  for kind in ("app", "web"):
    if mine := [d for d in done if d["task"].startswith(kind)]:
      middle = lambda what: round(statistics.median(d.get(what, a.most) for d in mine), 2)
      print(f'{kind}: {sum(d["right"] for d in mine)}/{len(mine)} right, median {middle("voice")}s to the first word, {middle("step")}s to the first step, {middle("end")}s to the end')
  if a.out:
    Path(a.out).write_text(json.dumps(done, indent=1, ensure_ascii=False))
  return 0


if __name__ == "__main__":
  sys.exit(main())
