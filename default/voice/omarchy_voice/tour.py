"""Omi shows the desktop around: she opens apps and moves them, then has the person try."""

from __future__ import annotations

from contextlib import ExitStack
import json
import os
import re
import signal
import socket
import subprocess
import sys
import threading
import time
from typing import Callable

from .audio import AudioPlayer
from .brain import SpokenProseChunker
from .client import ModelHold, VoiceAPIClient, discover_voice_model, ensure_voice_model_running
from .engine import (
  ShellOverlayBridge, acquire_session_lock, find_voice_plugin, is_session_locked, load_mute_preference, load_voice_preference,
  release_session_lock, runtime_dir, synthesize_speech, voice_language, voice_plugin_speaks,
)
from .language import language_matches, voice_phrase
from . import speech

PATIENCE_SECS = 20  # before she asks again, and then before she does it herself
LAUNCH_SECS = 15
QUIET_PERCENT, HEARD_PERCENT = 10, 30
CHARACTERS_A_SECOND = 14  # read, where she can't speak
ENDINGS = (signal.SIGTERM, signal.SIGINT, signal.SIGHUP)
TAUGHT = {"Close window": "W"}  # of several hotkeys for one action, where the first listed isn't the one to learn
ARROWS = {"LEFT": "←", "RIGHT": "→", "UP": "↑", "DOWN": "↓"}


class Stopped(Exception):
  pass


def key_chords(listing: str) -> dict[str, list[str]]:
  """The first hotkey of each action, as `omarchy-menu-keybindings --print` lists them."""
  chords: dict[str, list[str]] = {}
  for line in listing.splitlines():
    keys, arrow, action = line.partition("→")
    modifiers, _, key = keys.split(" / ")[0].strip().rpartition(" + ")
    action, key = action.strip(), key.strip()
    if arrow and (action not in chords or key == TAUGHT.get(action)):
      chords[action] = [*modifiers.split(), key]
  return chords


def hyprland(what: str):
  return json.loads(subprocess.run(["hyprctl", "-j", what], capture_output=True, text=True, timeout=5, check=True).stdout)


def dispatch(action: str) -> None:
  subprocess.run(["hyprctl", "dispatch", action], stdout=subprocess.DEVNULL, timeout=5)


class Desktop:
  """What Hyprland reports as it happens."""

  def __init__(self) -> None:
    self._changed = threading.Condition()
    self._seen: list[tuple[str, str]] = []
    self._socket = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
    self._socket.connect(f"{os.environ['XDG_RUNTIME_DIR']}/hypr/{os.environ['HYPRLAND_INSTANCE_SIGNATURE']}/.socket2.sock")
    threading.Thread(target=self._listen, daemon=True).start()

  def _listen(self) -> None:
    with self._socket.makefile(encoding="utf-8", errors="replace") as events:
      for line in events:
        name, _, data = line.rstrip("\n").partition(">>")
        with self._changed:
          self._seen.append((name, data))
          self._changed.notify_all()

  def now(self) -> int:
    return len(self._seen)

  def happened(self, since: int, event: str, about: Callable[[str], bool] = lambda data: True) -> bool:
    return any(name == event and about(data) for name, data in self._seen[since:])

  def wait(self, done: Callable[[], bool], seconds: float) -> bool:
    with self._changed:
      return self._changed.wait_for(done, seconds)

  def nudge(self) -> None:
    with self._changed:
      self._changed.notify_all()


class Tour:
  def __init__(self, desktop: Desktop, overlay, player: AudioPlayer, chords: dict[str, list[str]], voice: str, language: str, client) -> None:
    self.desktop, self.overlay, self.player, self.chords = desktop, overlay, player, chords
    self.voice, self.language, self.client = voice, language, client
    self.speaks = client is not None or _speaks_alone(voice, language)
    self._praised = 0
    self._tag = f"omi-tour-{time.monotonic_ns()}"

  def keys(self, action: str) -> str:
    return " ".join(key.capitalize() for key in self.chords[action])

  def say(self, phrase: str, *actions: str, done: Callable[[], bool] = lambda: False, launch: Callable[[], None] | None = None) -> None:
    """Says it with the keys of these actions in it, until it is `done`."""
    if is_session_locked():
      raise Stopped
    if launch:
      launch()
    text = voice_phrase(self.language, phrase, *(self.keys(action) for action in actions))
    self._speak(text, done)

  def _speak(self, text: str, done: Callable[[], bool] = lambda: False) -> None:
    aloud = self.speaks and not load_mute_preference()
    self.overlay.update(active=True, phase="speaking", assistant_text=text, text_reply=not aloud)
    if aloud:
      aloud = self._speak_aloud(text, done)
    if not aloud:
      self.overlay.update(text_reply=True)
      self.desktop.wait(done, max(2.5, len(text) / CHARACTERS_A_SECOND))
    self.overlay.update(phase="idle")

  def _speak_aloud(self, text: str, done: Callable[[], bool]) -> bool:
    """Whether it was said, rather than muted on the way."""
    finished, muted = threading.Event(), threading.Event()
    over = lambda: finished.is_set() or muted.is_set() or done()

    def cut_short() -> None:  # she needn't finish asking for what they already did
      for _ in range(480):
        if self.desktop.wait(over, 0.25):
          break
        if load_mute_preference():
          muted.set()
          break
      if not finished.is_set():
        self.player.interrupt()

    self.player.clear_interrupt()
    watch = threading.Thread(target=cut_short, daemon=True)
    watch.start()
    try:
      chunker = SpokenProseChunker()
      for clause in chunker.feed(text) + chunker.flush():
        if over():
          break
        pcm, rate = synthesize_speech(self.client, clause, voice=self.voice, cancel_check=over, language=self.language)
        self.player.play_pcm_s16(pcm, rate)
    finally:
      finished.set()
      self.desktop.nudge()
      watch.join()
    return not muted.is_set()

  def show_keys(self, action: str, key: str = "", yours: bool = False) -> None:
    *modifiers, last = self.chords[action]
    caps = [modifier.capitalize() for modifier in modifiers] + [key or ARROWS.get(last, last.capitalize())]
    self.overlay.update(keys=caps, your_turn=yours)

  def clear_keys(self) -> None:
    self.overlay.update(keys=[], your_turn=False)

  def show(self, phrase: str, action: str, do: Callable[[], None], opens: bool = False) -> None:
    """Omi says which keys do it, and does it. An app takes a while to open, so she starts it as she speaks."""
    if action not in self.chords:  # they took it off their keyboard
      return
    self.show_keys(action)
    since = self.desktop.now()
    self.say(phrase, action, launch=do if opens else None)
    if opens:
      self.desktop.wait(lambda: self.desktop.happened(since, "openwindow"), LAUNCH_SECS)
    else:
      do()
    time.sleep(0.5 if opens else 1.2)

  def ask(self, phrase: str, action: str, do: Callable[[], None], event: str, about: Callable[[str], bool] = lambda data: True, key: str = "") -> None:
    """The person does it. Without them, Omi asks once more and then does it herself."""
    if action not in self.chords:
      return
    since = self.desktop.now()
    done = lambda: self.desktop.happened(since, event, about)
    self.show_keys(action, key, yours=True)
    self.say(phrase, action, done=done)
    for again in (True, False):
      if self.desktop.wait(done, PATIENCE_SECS):
        break
      if again:
        self.say("tour.again", action, done=done)
    theirs = done()
    self.clear_keys()
    if not theirs:
      self.say("tour.forYou", done=done)
      if not done():  # they may yet have beaten her to it
        do()
        self.desktop.wait(done, LAUNCH_SECS)
    else:
      praises = voice_phrase(self.language, "tour.praise").split("|")
      self._speak(praises[self._praised % len(praises)])
      self._praised += 1
    time.sleep(0.5)

  def menu(self) -> None:
    since = self.desktop.now()
    its = lambda data: data == "omarchy-menu"
    self.ask("tour.menu", "Omarchy menu", lambda: menu("summon"), "openlayer", its)
    if self.desktop.happened(since, "openlayer", its):
      closed = lambda: self.desktop.happened(since, "closelayer", its)
      self.say("tour.menuUse", done=closed)
      if not self.desktop.wait(closed, PATIENCE_SECS):
        menu("close")
      time.sleep(0.5)

  def launch(self, command: str) -> None:
    # A different app can open first, and Hyprland reuses closed windows' addresses.
    dispatch(f'hl.dsp.exec_cmd({json.dumps(command)}, {{ tag = "+{self._tag}" }})')

  def own_windows(self) -> list[dict]:
    return [w for w in hyprland("clients") if f"{self._tag}*" in w["tags"]]

  def with_own_window(self, action: str) -> None:
    windows = self.own_windows()
    if windows:
      address = min(windows, key=lambda w: w["focusHistoryID"])["address"]
      dispatch(f"""o.in_window("{address}", function()
        for _, tag in ipairs(hl.get_active_window().tags) do
          if tag == "{self._tag}*" then hl.dispatch({action}) end
        end
      end)""")

  def run(self) -> None:
    if hyprland("activeworkspace").get("id", 0) < 1:  # a named one, which the ten don't count
      dispatch("o.workspaces.focus(1)")
    here = hyprland("activeworkspace")["id"]
    first = here - slot_of(here)  # each monitor has ten of its own
    taken = {workspace.get("id") for workspace in hyprland("workspaces") if workspace["windows"]}
    free = [slot for slot in range(1, 11) if first + slot not in taken]
    if len(free) < 2:  # what they have open stays as it is
      self.say("tour.noRoom")
      return
    home = slot_of(here) if slot_of(here) in free else free[0]
    away = next((slot for slot in free if slot > home), free[0])
    if home != slot_of(here):
      dispatch(f"o.workspaces.focus({home})")

    self.say("tour.welcome")
    if "Omi" in self.chords:
      self.show_keys("Omi")
      self.say("tour.stop", "Omi")
      self.clear_keys()
    self.say("tour.super")
    self.say("tour.watch")
    self.show("tour.terminal", "Terminal", lambda: self.launch("omarchy-launch-terminal"), opens=True)
    terminal = next((w["initialClass"] for w in self.own_windows()), None)
    self.show("tour.browser", "Browser", lambda: self.launch("omarchy-launch-browser"), opens=True)
    if "Browser" in self.chords:
      self.say("tour.makeRoom")
    self.show("tour.files", "File manager", lambda: self.launch("omarchy-launch-files"), opens=True)
    self.show("tour.swap", "Swap window to the left", lambda: self.with_own_window('hl.dsp.window.swap({ direction = "l" })'))
    fullscreen = lambda: self.with_own_window('hl.dsp.window.fullscreen({ mode = "fullscreen" })')
    self.show("tour.fullscreen", "Full screen", fullscreen)
    self.show("tour.fullscreenBack", "Full screen", fullscreen)
    self.clear_keys()

    self.say("tour.yourTurn")
    workspace = hyprland("activeworkspace")["id"]
    closable = {window["address"] for window in hyprland("clients") if window["workspace"].get("id") == workspace}
    self.ask("tour.close", "Close window", lambda: self.with_own_window("hl.dsp.window.close()"), "closewindow",
             lambda data: f"0x{data}" in closable)
    self.ask("tour.open", "Terminal", lambda: self.launch("omarchy-launch-terminal"), "openwindow",
             lambda data: data.split(",")[2] == terminal if terminal else is_terminal(data))
    if self.chords.get("Focus on left window") == ["SUPER", "LEFT"]:  # the lesson is about the arrow keys
      self.ask("tour.focus", "Focus on left window", lambda: dispatch("hl.dsp.window.cycle_next()"), "activewindowv2", key="← ↑ ↓ →")
    move, back = f"Move window to workspace {away}", f"Switch to workspace {home}"
    if move in self.chords and back in self.chords:
      # By number, as an arrow key may have taken them to another monitor.
      self.ask("tour.move", move, lambda: self.with_own_window(f"o.workspaces.move_window({away})"), "movewindowv2",
               lambda data: in_slot(data.split(",")[1], away))
      self.ask("tour.back", back, lambda: dispatch(f"o.workspaces.focus({home})"), "workspacev2",
               lambda data: in_slot(data.split(",")[0], home))
    self.menu()
    if "Keybindings" in self.chords:
      self.show_keys("Keybindings")
      self.say("tour.keybindings", "Keybindings")
    if "Omi" in self.chords:
      self.show_keys("Omi")
      self.say("tour.goodbye", "Omi")


def is_terminal(data: str) -> bool:
  address = "0x" + data.partition(",")[0]
  return any(w["address"] == address and "terminal*" in w["tags"] for w in hyprland("clients"))


def menu(verb: str) -> None:
  subprocess.run(["omarchy-menu", verb], timeout=5)


def slot_of(workspace: int) -> int:
  return (workspace - 1) % 10 + 1


def in_slot(workspace: str, slot: int) -> bool:
  """Whether an event is about this workspace. A hidden one has a name for a number."""
  return workspace.isdecimal() and slot_of(int(workspace)) == slot


def _speaks_alone(voice: str, language: str) -> bool:
  plugin = find_voice_plugin(voice)
  return (plugin is not None and voice_plugin_speaks(plugin, language)) or speech.speaks(voice, language)


def _speaking_client(language: str, cleanup: ExitStack) -> VoiceAPIClient | None:
  """What speaks this language, if it is installed. Without it, the tour is in writing."""
  try:
    found = discover_voice_model(language)
    if found is None:
      return None
    endpoint = cleanup.enter_context(ModelHold(ensure_voice_model_running(language, found)))
    client = VoiceAPIClient(endpoint)
    cleanup.callback(client.close)
    client.connect()
    return client if language_matches(client.tts_languages, language) else None
  except (OSError, RuntimeError):
    return None


def _pactl(*args: str) -> str:
  env = {**os.environ, "LC_ALL": "C"}
  return subprocess.run(["pactl", *args], env=env, capture_output=True, text=True, timeout=5).stdout


def sound_on() -> bool:
  """Makes sure that Omi is heard: off mute, and not turned all the way down. Without speakers, it can't."""
  sink = subprocess.run(["omarchy-audio-output-sink"], capture_output=True, text=True, timeout=5).stdout.strip()
  if sink in ("", "auto_null"):
    return False
  for each in {sink, "@DEFAULT_SINK@"}:  # a speaker tuning has a mute of its own
    _pactl("set-sink-mute", each, "0")
  if max(map(int, re.findall(r"(\d+)%", _pactl("get-sink-volume", sink))), default=100) < QUIET_PERCENT:
    _pactl("set-sink-volume", sink, f"{HEARD_PERCENT}%")
  return True


def _listed_keys() -> str:
  env = {**os.environ, "OMARCHY_LANGUAGE_FILE": "/dev/null"}  # the actions by their English names
  return subprocess.run(["omarchy-menu-keybindings", "--print"], env=env, capture_output=True, text=True, timeout=30).stdout


def _stop(*_) -> None:
  for number in ENDINGS:  # one is enough, and the cleanup needs its peace
    signal.signal(number, signal.SIG_IGN)
  raise Stopped


def run_tour() -> int:
  if is_session_locked():
    return 0
  rdir = runtime_dir()
  lock = acquire_session_lock(rdir)
  if lock is None:
    return 0
  voice, language = load_voice_preference(), voice_language()
  if voice_phrase(language, "tour.welcome") == voice_phrase("en", "tour.welcome"):  # not translated yet
    language = "en"
  with ExitStack() as cleanup:
    cleanup.callback(release_session_lock, rdir, lock)
    client = None if _speaks_alone(voice, language) else _speaking_client(language, cleanup)
    overlay = ShellOverlayBridge(rdir, language=language)
    tour = Tour(Desktop(), overlay, AudioPlayer(), key_chords(_listed_keys()), voice, language, client)
    tour.speaks = tour.speaks and sound_on()
    try:
      for number in ENDINGS:
        signal.signal(number, _stop)
      tour.run()
    except Stopped:
      pass
    finally:
      overlay.update(active=False, phase="idle", keys=[], your_turn=False)
      time.sleep(0.3)  # for the shell to hear of it
  return 0


if __name__ == "__main__":
  sys.exit(run_tour())
