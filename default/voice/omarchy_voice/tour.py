"""Interactive voice-led first-run tour of Omarchy using live Hyprland IPC events."""

from __future__ import annotations

from dataclasses import dataclass
import json
import os
from pathlib import Path
import queue
import re
import socket
import subprocess
import threading
import time
from typing import Callable

from .audio import (
  AudioCapture,
  AudioDucker,
  AudioPlayer,
  PipeWireAEC,
  has_webrtc_aec,
  is_headphone_output,
  normalize_utterance_pcm,
  pcm_rms,
  soft_preamp_pcm,
)
from .brain import discover_local_model, sanitize_spoken_text
from .client import ModelHold, VoiceAPIClient, ensure_voice_model_running
from .engine import (
  BARGE_IN_FRAMES,
  DEFAULT_SPEED,
  FRAME_SAMPLES,
  MAX_UTTERANCE_SECS,
  MIC_PREAMP_GAIN,
  SAMPLE_RATE,
  SPEAKER_BARGE_IN_FRAMES,
  SPEAKER_BARGE_IN_RMS,
  SPEAKER_BARGE_IN_VAD,
  ShellOverlayBridge,
  VAD_THRESHOLD,
  acquire_session_lock,
  is_session_locked,
  load_voice_preference,
  normalize_voice_name,
  release_session_lock,
  runtime_dir,
)

TERMINAL_CLASSES = frozenset({
  "alacritty",
  "foot",
  "footclient",
  "ghostty",
  "com.mitchellh.ghostty",
  "kitty",
  "wezterm",
  "org.wezfurlong.wezterm",
  "xdg-terminal-exec",
})

BROWSER_CLASSES = frozenset({
  "chromium",
  "google-chrome",
  "brave-browser",
  "firefox",
  "zen",
  "vivaldi-stable",
  "helium",
})

TOUR_COACH_SYSTEM_PROMPT = (
  "You are Omarchy's warm, concise voice tour guide helping a first-time user learn Omarchy Linux and Hyprland tiling. "
  "Answer their spoken question in 1 to 2 friendly spoken sentences with no markdown, bullets, or symbols, "
  "then gently remind them of the current step's shortcut. "
  "Key Omarchy hotkey planes: Super+key for windows/workspaces/menus (Super+Return terminal, Super+W close, Super+F fullscreen, "
  "Super+T float, Super+Arrows focus, Super+1..9 workspaces, Super+Shift+1..9 move window, Super+Space Omarchy menu, Super+K all hotkeys); "
  "Super+Shift+key for apps (Super+Shift+B browser); Super+Ctrl+key for panels (Super+Ctrl+M voice)."
)


@dataclass(frozen=True)
class TourStep:
  id: str
  title: str
  shortcut: str
  intro: str
  hint: str
  success: str


TOUR_STEPS: tuple[TourStep, ...] = (
  TourStep(
    id="open_terminal",
    title="Open a terminal",
    shortcut="Super + Return",
    intro=(
      "Welcome to Omarchy! I'll guide you through the essentials hands-on, and you can talk to me anytime. "
      "Step one: let's open a terminal. Hold the Super key, that's the Windows or Command key, and tap Return."
    ),
    hint="Hold the Super key next to Alt, and press Return or Enter to launch a terminal.",
    success="Nice! Notice how your terminal fills the whole workspace cleanly with zero clutter.",
  ),
  TourStep(
    id="tile_second_window",
    title="Tile a second window",
    shortcut="Super + Return",
    intro=(
      "Now let's see auto-tiling in action. Open a second window with Super plus Return for another terminal, "
      "or Super plus Shift plus B for your browser."
    ),
    hint="Press Super plus Return to open a second terminal right beside the first one.",
    success="Look at that — Hyprland split the screen cleanly down the middle automatically. No dragging windows around.",
  ),
  TourStep(
    id="focus_window",
    title="Move focus between tiles",
    shortcut="Super + Arrow",
    intro=(
      "Let's jump between those tiled windows without touching the mouse. "
      "Hold Super and tap the Left or Right arrow key to switch focus."
    ),
    hint="Hold Super and tap the Left or Right arrow key to move the highlighted border to the other tile.",
    success="Smooth! Notice how the border highlight follows your focus instantly.",
  ),
  TourStep(
    id="fullscreen",
    title="Toggle fullscreen",
    shortcut="Super + F",
    intro="When you want total focus on one window, hold Super and tap F to expand it fullscreen.",
    hint="Hold Super and press F to make the focused window fill the screen.",
    success="Awesome! Press Super plus F anytime to pop right back to your tiles.",
  ),
  TourStep(
    id="close_window",
    title="Close a window",
    shortcut="Super + W",
    intro="Closing any window in Omarchy takes one shortcut. Hold Super and tap W to close the active window.",
    hint="Hold Super and tap W to close the currently focused window.",
    success="Clean and instant — no hunting for tiny X buttons.",
  ),
  TourStep(
    id="move_to_workspace_2",
    title="Move window to workspace 2",
    shortcut="Super + Shift + 2",
    intro=(
      "Instead of piling windows on top of each other, Omarchy uses clean numbered workspaces. "
      "Hold Super plus Shift and tap 2 to carry your window over to workspace 2."
    ),
    hint="Hold both Super and Shift, then press the number 2 key to move your window to workspace 2.",
    success="Great! Your window moved straight to workspace 2 and you came right along with it.",
  ),
  TourStep(
    id="switch_workspace_1",
    title="Jump back to workspace 1",
    shortcut="Super + 1",
    intro="Now let's zip back to workspace 1. Hold Super and tap 1.",
    hint="Hold Super without Shift, and press 1 to jump back to workspace 1.",
    success="Instant! You can jump between workspaces 1 through 9 anytime with Super plus a number.",
  ),
  TourStep(
    id="omarchy_menu",
    title="Open the Omarchy menu",
    shortcut="Super + Space",
    intro=(
      "Last step: everything in Omarchy — apps, themes, settings, and power controls — lives in one place. "
      "Hold Super and tap the Spacebar to open the Omarchy menu."
    ),
    hint="Hold Super and tap the Spacebar to summon the Omarchy menu.",
    success=(
      "You nailed the whole Omarchy tour! Remember: tap Super plus K anytime to see every shortcut, "
      "and press Super plus Control plus M whenever you want to talk to me. Enjoy Omarchy!"
    ),
  ),
)


@dataclass(frozen=True)
class TourReaction:
  speak: str
  advance: bool = False
  done: bool = False
  mistake: bool = False


def _is_terminal_class(cls: str) -> bool:
  low = (cls or "").strip().lower()
  return low in TERMINAL_CLASSES or "terminal" in low or "alacritty" in low or "ghostty" in low or "kitty" in low


def _is_browser_class(cls: str) -> bool:
  low = (cls or "").strip().lower()
  return low in BROWSER_CLASSES or "chrome" in low or "chromium" in low or "firefox" in low or "brave" in low


def _friendly_app(cls: str, title: str = "") -> str:
  if _is_browser_class(cls):
    return "your browser"
  if _is_terminal_class(cls):
    return "a terminal"
  clean = (cls or title or "that app").split(".")[-1].replace("-", " ").replace("_", " ").strip()
  return clean or "another window"


class TourStateMachine:
  """Deterministic event-driven evaluator for the 8-step Omarchy voice tour."""

  def __init__(self, steps: tuple[TourStep, ...] = TOUR_STEPS) -> None:
    self.steps = steps
    self.index = 0
    self.finished = False
    self._last_mistake_at = 0.0
    self._step_started_at = time.monotonic()
    self._focus_anchor_addr = ""
    self._ws_windows: dict[str, set[str]] = {}
    self._active_ws = "1"
    self._active_addr = ""
    self._ignore_focus_until = 0.0

  @property
  def current_step(self) -> TourStep:
    return self.steps[min(self.index, len(self.steps) - 1)]

  def step_badge(self) -> str:
    step = self.current_step
    return f"Step {min(self.index + 1, len(self.steps))}/{len(self.steps)} · {step.title} ({step.shortcut})"

  def seed_snapshot(self, active_ws: str, active_addr: str, clients: list[dict]) -> None:
    self._active_ws = str(active_ws or "1")
    self._active_addr = str(active_addr or "").removeprefix("0x")
    self._focus_anchor_addr = self._active_addr
    self._ws_windows.clear()
    for c in clients:
      addr = str(c.get("address") or "").removeprefix("0x")
      ws = str(((c.get("workspace") or {}).get("id")) or "")
      if addr and ws:
        self._ws_windows.setdefault(ws, set()).add(addr)

  def _advance(self, celebration: str) -> TourReaction:
    self.index += 1
    self._step_started_at = time.monotonic()
    self._focus_anchor_addr = self._active_addr
    if self.index >= len(self.steps):
      self.finished = True
      return TourReaction(speak=celebration, advance=True, done=True)
    nxt = self.steps[self.index]
    return TourReaction(speak=f"{celebration} {nxt.intro}", advance=True, done=False)

  def _mistake(self, msg: str, now: float | None = None) -> TourReaction | None:
    ts = time.monotonic() if now is None else now
    if ts - self._last_mistake_at < 2.2:
      return None
    self._last_mistake_at = ts
    return TourReaction(speak=msg, mistake=True)

  def handle_hypr_event(self, event: str, data: str, now: float | None = None) -> TourReaction | None:
    if self.finished:
      return None
    ts = time.monotonic() if now is None else now
    step = self.current_step

    # Always keep lightweight Hyprland state tracking updated first.
    if event == "openwindow":
      parts = data.split(",", 3)
      addr = parts[0].strip().removeprefix("0x") if len(parts) > 0 else ""
      ws = parts[1].strip() if len(parts) > 1 else self._active_ws
      cls = parts[2].strip() if len(parts) > 2 else ""
      title = parts[3].strip() if len(parts) > 3 else ""
      if addr:
        self._ws_windows.setdefault(ws, set()).add(addr)
        self._active_addr = addr
        self._ignore_focus_until = ts + 0.6

      if step.id == "open_terminal":
        if _is_terminal_class(cls):
          return self._advance(step.success)
        return self._mistake(
          f"Ooh, close — that opened {_friendly_app(cls, title)}. Try holding Super and tapping Return for a terminal instead.",
          now=ts,
        )
      if step.id == "tile_second_window":
        # Any second window on the active workspace demonstrates tiling cleanly!
        count = len(self._ws_windows.get(ws, set()))
        if count >= 2:
          return self._advance(step.success)
        return self._mistake(
          "Good start — that's one window. Press Super plus Return once more so you can see two windows tile side by side.",
          now=ts,
        )
      if step.id == "focus_window":
        return self._mistake(
          "That opened a new window instead of shifting focus. Hold Super and tap the Left or Right arrow key.",
          now=ts,
        )
      if step.id == "close_window":
        return self._mistake(
          "That opened another window! To close a window instead, hold Super and tap W.",
          now=ts,
        )
      if step.id == "omarchy_menu":
        return self._mistake(
          f"That launched {_friendly_app(cls, title)}. Hold Super and tap the Spacebar to open the Omarchy menu.",
          now=ts,
        )
      return None

    if event == "closewindow":
      addr = data.strip().removeprefix("0x")
      for s in self._ws_windows.values():
        s.discard(addr)
      self._ignore_focus_until = ts + 0.6

      if step.id == "close_window":
        return self._advance(step.success)
      if step.id in ("focus_window", "fullscreen"):
        return self._mistake(
          f"Whoops, that closed the window! No worries — tap Super plus Return if you need a window back, then try {step.shortcut}.",
          now=ts,
        )
      if step.id == "move_to_workspace_2":
        return self._mistake(
          "Whoops, that closed the window instead of moving it! Press Super plus Return for a terminal, then Super plus Shift plus 2.",
          now=ts,
        )
      return None

    if event == "activewindowv2":
      addr = data.strip().removeprefix("0x")
      prev = self._active_addr
      self._active_addr = addr
      if step.id == "focus_window" and addr and ts >= self._ignore_focus_until:
        if prev and addr != prev:
          return self._advance(step.success)
        if self._focus_anchor_addr and addr != self._focus_anchor_addr:
          return self._advance(step.success)
      return None

    if event == "fullscreen":
      val = data.strip()
      if step.id == "fullscreen" and val == "1":
        return self._advance(step.success)
      if step.id == "close_window" and val == "1":
        return self._mistake(
          "That expanded fullscreen! Tap Super plus F to exit fullscreen, or Super plus W to close the window.",
          now=ts,
        )
      return None

    if event == "changefloatingmode":
      parts = data.split(",")
      floating = parts[1].strip() if len(parts) > 1 else "1"
      if floating == "1" and step.id in ("focus_window", "fullscreen", "close_window"):
        return self._mistake(
          f"That popped the window into floating mode — super handy later! Tap Super plus T to tile it back, then try {step.shortcut}.",
          now=ts,
        )
      return None

    if event in ("movewindow", "movewindowv2"):
      parts = data.split(",")
      addr = parts[0].strip().removeprefix("0x") if len(parts) > 0 else ""
      target_ws = parts[1].strip() if len(parts) > 1 else ""
      if addr and target_ws:
        for s in self._ws_windows.values():
          s.discard(addr)
        self._ws_windows.setdefault(target_ws, set()).add(addr)
      if step.id == "move_to_workspace_2":
        if target_ws == "2":
          self._active_ws = "2"
          return self._advance(step.success)
        return self._mistake(
          f"Almost! You moved that window to workspace {target_ws}. Hold Super plus Shift and tap 2 to move it to workspace 2.",
          now=ts,
        )
      return None

    if event in ("workspace", "workspacev2"):
      ws = data.split(",", 1)[0].strip()
      self._active_ws = ws
      self._ignore_focus_until = ts + 0.5
      if step.id == "switch_workspace_1":
        if ws == "1":
          return self._advance(step.success)
        return self._mistake(
          f"Almost! You jumped to workspace {ws}. Hold Super and tap 1 to head back to workspace 1.",
          now=ts,
        )
      if step.id == "move_to_workspace_2":
        if ws == "2" and not self._ws_windows.get("2"):
          return self._mistake(
            "Close — you jumped to workspace 2 without bringing a window! Press Super plus 1 to go back, then hold Super plus Shift plus 2 to carry your window over.",
            now=ts,
          )
        if ws != "2":
          return self._mistake(
            f"Looks like you switched to workspace {ws}. Try Super plus Shift plus 2 to move a window to workspace 2.",
            now=ts,
          )
      if step.id in ("open_terminal", "focus_window", "fullscreen"):
        return self._mistake(
          f"Looks like you switched to workspace {ws}. Stay on your workspace and try {step.shortcut}.",
          now=ts,
        )
      return None

    if event == "openlayer":
      ns = data.strip()
      if ns == "omarchy-voice":
        return None
      if step.id == "omarchy_menu" and ns == "omarchy-menu":
        return self._advance(step.success)
      if step.id == "open_terminal" and ns == "omarchy-menu":
        return self._mistake(
          "Nice, you found the Omarchy menu! Tap Escape to close it, then hold Super and tap Return for a terminal.",
          now=ts,
        )
      return None

    return None

  def handle_voice_command(self, spoken: str) -> TourReaction | None:
    """Handle instant built-in tour voice controls; return None if it's an open question for the coach."""
    cleaned = re.sub(r"[.!?,]+$", "", spoken.strip().lower()).strip()
    if not cleaned:
      return None
    if re.search(r"\b(stop|quit|exit|end|cancel)\b.*\b(tour|guide|tutorial)\b", cleaned) or cleaned in (
      "stop", "quit", "exit", "end tour", "stop tour", "never mind",
    ):
      self.finished = True
      return TourReaction(
        speak="Ending the tour. Press Super plus Control plus M anytime to talk, or run omarchy voice tour whenever you'd like to continue.",
        done=True,
      )
    if re.search(r"\b(skip|next step|move on)\b", cleaned) or cleaned == "next":
      return self._advance("No problem, skipping ahead.")
    if re.search(r"\b(repeat|again|what was that|what do i do)\b", cleaned):
      return TourReaction(speak=self.current_step.intro)
    if re.search(r"\b(hint|help|stuck)\b", cleaned):
      return TourReaction(speak=self.current_step.hint)
    return None


def _ask_tour_coach(question: str, step: TourStep) -> str:
  """Answer a user's spoken question mid-tour via local LLM if active, or concise built-in guidance."""
  local = discover_local_model()
  if local is not None:
    endpoint, model_id, api_key = local
    url = endpoint if endpoint.endswith("/chat/completions") else f"{endpoint}/chat/completions"
    payload = {
      "model": model_id,
      "messages": [
        {"role": "system", "content": TOUR_COACH_SYSTEM_PROMPT},
        {
          "role": "user",
          "content": (
            f"Current tour step: {step.title} ({step.shortcut}). "
            f"User asks: {question}"
          ),
        },
      ],
      "temperature": 0.4,
      "max_tokens": 90,
      "chat_template_kwargs": {"enable_thinking": False},
    }
    headers = {"Content-Type": "application/json"}
    if api_key:
      headers["Authorization"] = f"Bearer {api_key}"
    try:
      import urllib.request
      req = urllib.request.Request(url, data=json.dumps(payload).encode("utf-8"), headers=headers, method="POST")
      opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))
      with opener.open(req, timeout=10) as resp:
        data = json.loads(resp.read().decode("utf-8"))
      text = str(((data.get("choices") or [{}])[0].get("message") or {}).get("content") or "")
      cleaned = sanitize_spoken_text(text)
      if cleaned:
        return cleaned
    except Exception:
      pass

  low = question.lower()
  if "super" in low or "windows" in low or "command" in low:
    return f"The Super key is the Windows key on PC laptops, or the Command key on a Mac keyboard. Right now, try {step.shortcut}."
  if "tiling" in low or "tile" in low:
    return f"Tiling automatically arranges your windows side by side with no overlapping clutter. For this step, try {step.shortcut}."
  if "mouse" in low or "trackpad" in low:
    return f"You can still use your mouse or trackpad anytime, including three-finger swipes between workspaces. Right now, try {step.shortcut}."
  return f"Good question! {step.hint}"


def _hypr_socket2_path() -> Path | None:
  xdg = os.environ.get("XDG_RUNTIME_DIR", "").strip()
  sig = os.environ.get("HYPRLAND_INSTANCE_SIGNATURE", "").strip()
  if not xdg or not sig:
    return None
  p = Path(xdg) / "hypr" / sig / ".socket2.sock"
  return p if p.exists() else None


def _query_hypr_snapshot() -> tuple[str, str, list[dict]]:
  ws_id = "1"
  active_addr = ""
  clients: list[dict] = []
  try:
    p = subprocess.run(["hyprctl", "activeworkspace", "-j"], capture_output=True, text=True, timeout=3, check=False)
    if p.returncode == 0:
      ws_id = str(json.loads(p.stdout).get("id") or "1")
  except Exception:
    pass
  try:
    p = subprocess.run(["hyprctl", "activewindow", "-j"], capture_output=True, text=True, timeout=3, check=False)
    if p.returncode == 0:
      active_addr = str(json.loads(p.stdout).get("address") or "")
  except Exception:
    pass
  try:
    p = subprocess.run(["hyprctl", "clients", "-j"], capture_output=True, text=True, timeout=3, check=False)
    if p.returncode == 0:
      parsed = json.loads(p.stdout)
      if isinstance(parsed, list):
        clients = parsed
  except Exception:
    pass
  return ws_id, active_addr, clients


class HyprlandEventWatcher:
  """Zero-polling UNIX socket reader for Hyprland's real-time .socket2.sock event stream."""

  def __init__(self, sock_path: Path, on_event: Callable[[str, str], None]) -> None:
    self._path = sock_path
    self._on_event = on_event
    self._stop = threading.Event()
    self._sock: socket.socket | None = None
    self._thread: threading.Thread | None = None

  def start(self) -> None:
    self._thread = threading.Thread(target=self._run, daemon=True)
    self._thread.start()

  def stop(self) -> None:
    self._stop.set()
    s = self._sock
    if s is not None:
      try:
        s.shutdown(socket.SHUT_RDWR)
      except OSError:
        pass
      try:
        s.close()
      except OSError:
        pass

  def _run(self) -> None:
    buf = ""
    try:
      s = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
      self._sock = s
      s.connect(str(self._path))
      while not self._stop.is_set():
        chunk = s.recv(4096)
        if not chunk:
          break
        buf += chunk.decode("utf-8", errors="replace")
        while "\n" in buf:
          line, buf = buf.split("\n", 1)
          if ">>" in line:
            ev, data = line.split(">>", 1)
            self._on_event(ev.strip(), data.strip())
    except OSError:
      pass


def run_tour_session(voice: str = "") -> int:
  """Run the interactive voice-led Omarchy first-run tour."""
  if is_session_locked():
    return 0
  chosen_voice = normalize_voice_name(voice) if voice else load_voice_preference()
  sock_path = _hypr_socket2_path()
  if sock_path is None:
    print("omarchy-voice tour: Hyprland session not found (HYPRLAND_INSTANCE_SIGNATURE unset)", flush=True)
    return 1

  state_dir = runtime_dir()
  lock_fp = acquire_session_lock(state_dir)
  if lock_fp is None:
    return 0

  overlay = ShellOverlayBridge(state_dir, enable_ipc=True)
  client: VoiceAPIClient | None = None
  stop_event = threading.Event()
  speak_queue: queue.Queue[tuple[str, bool] | None] = queue.Queue()
  speaking_flag = threading.Event()
  stt_busy = threading.Event()
  spk_thread: threading.Thread | None = None
  watcher: HyprlandEventWatcher | None = None
  headphones = is_headphone_output()
  aec_enabled = has_webrtc_aec() and not headphones
  player = AudioPlayer()
  aec = PipeWireAEC(state_dir=state_dir) if aec_enabled else None
  ducker = AudioDucker(state_dir=state_dir, duck_pct=25 if headphones else 12, enabled=True)

  try:
    endpoint = ensure_voice_model_running()
    client = VoiceAPIClient(endpoint)
    client.connect()

    tour = TourStateMachine()
    ws_id, active_addr, clients = _query_hypr_snapshot()
    tour.seed_snapshot(ws_id, active_addr, clients)

    def enqueue_speech(text: str, end_after: bool = False, interrupt: bool = True) -> None:
      if interrupt:
        player.interrupt()
        assert client is not None
        client.cancel_speech()
        while True:
          try:
            speak_queue.get_nowait()
          except queue.Empty:
            break
      speak_queue.put((text, end_after))

    def speech_worker() -> None:
      assert client is not None
      while not stop_event.is_set():
        try:
          item = speak_queue.get(timeout=0.15)
        except queue.Empty:
          continue
        if item is None:
          return
        text, end_after = item
        if stop_event.is_set():
          return
        player.clear_interrupt()
        try:
          pcm, sr = client.synthesize(text, voice=chosen_voice, speed=DEFAULT_SPEED)
          if pcm and not stop_event.is_set():
            speaking_flag.set()
            overlay.update(
              active=True,
              phase="speaking",
              mode="tour",
              user_text=tour.step_badge(),
              assistant_text=text,
              brain="tour",
              aec=bool(aec and aec.active),
              bg_tasks=0,
            )
            player.play_pcm_s16(pcm, sr)
        except Exception:
          pass
        finally:
          speaking_flag.clear()
          if end_after:
            stop_event.set()
          elif not stop_event.is_set():
            overlay.update(
              active=True,
              phase="listening",
              mode="tour",
              user_text=tour.step_badge(),
              assistant_text=text,
              brain="tour",
              aec=bool(aec and aec.active),
              bg_tasks=0,
            )

    event_lock = threading.Lock()

    def on_hypr_event(ev: str, data: str) -> None:
      with event_lock:
        reaction = tour.handle_hypr_event(ev, data)
      if reaction is not None:
        enqueue_speech(reaction.speak, end_after=reaction.done, interrupt=True)

    def on_spoken_turn(pcm_bytes: bytes) -> None:
      assert client is not None
      try:
        if is_session_locked():
          stop_event.set()
          return
        user_text = client.transcribe(normalize_utterance_pcm(pcm_bytes), sample_rate=SAMPLE_RATE).strip()
        if not user_text or stop_event.is_set():
          return
        overlay.update(active=True, phase="thinking", mode="tour", user_text=user_text, assistant_text="")
        with event_lock:
          cmd_reaction = tour.handle_voice_command(user_text)
          step_now = tour.current_step
        if cmd_reaction is not None:
          enqueue_speech(cmd_reaction.speak, end_after=cmd_reaction.done, interrupt=True)
          return
        reply = _ask_tour_coach(user_text, step_now)
        enqueue_speech(reply, end_after=False, interrupt=True)
      except Exception:
        pass
      finally:
        stt_busy.clear()

    watcher = HyprlandEventWatcher(sock_path, on_hypr_event)

    import signal
    def handle_sig(*_):
      stop_event.set()
      player.interrupt()

    signal.signal(signal.SIGTERM, handle_sig)
    signal.signal(signal.SIGINT, handle_sig)

    with ModelHold(endpoint), ducker:
      source_target: str | None = None
      if aec is not None:
        aec.__enter__()
        if aec.active:
          source_target = aec.capture_target

      spk_thread = threading.Thread(target=speech_worker, daemon=True)
      spk_thread.start()
      watcher.start()

      overlay.update(
        active=True,
        phase="listening",
        mode="tour",
        user_text=tour.step_badge(),
        assistant_text="",
        brain="tour",
        aec=bool(aec and aec.active),
        bg_tasks=0,
      )
      enqueue_speech(tour.current_step.intro, end_after=False, interrupt=False)

      capture = AudioCapture(sample_rate=SAMPLE_RATE, frame_samples=FRAME_SAMPLES, target=source_target)
      allow_barge = headphones or bool(aec and aec.active)
      barge_needed = BARGE_IN_FRAMES if headphones else SPEAKER_BARGE_IN_FRAMES
      barge_vad = VAD_THRESHOLD if headphones else SPEAKER_BARGE_IN_VAD
      barge_rms = 0.0 if headphones else SPEAKER_BARGE_IN_RMS
      max_utt_bytes = int(MAX_UTTERANCE_SECS * SAMPLE_RATE * 2)

      in_speech = False
      speech_buf = bytearray()
      pre_roll: list[bytes] = []
      silence_frames = 0
      barge_frames = 0
      hint_sent_for_step = -1

      def _dispatch_utterance(utterance: bytes) -> None:
        if len(utterance) >= FRAME_SAMPLES * 2 * 6 and not stt_busy.is_set():
          stt_busy.set()
          threading.Thread(target=on_spoken_turn, args=(utterance,), daemon=True).start()

      with capture:
        for frame in capture.frames():
          if stop_event.is_set():
            break
          # Let the final completion message finish playing before teardown.
          if tour.finished:
            continue
          if not frame:
            continue

          # One gentle patience hint if user sits quiet on a step for 18s.
          if (
            not speaking_flag.is_set()
            and not in_speech
            and hint_sent_for_step != tour.index
            and (time.monotonic() - tour._step_started_at) >= 18.0
          ):
            hint_sent_for_step = tour.index
            enqueue_speech(tour.current_step.hint, end_after=False, interrupt=False)

          raw_rms = pcm_rms(frame)
          vad_frame = soft_preamp_pcm(frame, MIC_PREAMP_GAIN)

          if speaking_flag.is_set():
            pre_roll.append(frame)
            if len(pre_roll) > 12:
              pre_roll.pop(0)
            if not allow_barge:
              continue
            rms_ok = barge_rms <= 0.0 or raw_rms >= barge_rms
            if rms_ok and client.is_speech(vad_frame, threshold=barge_vad):
              barge_frames += 1
              if barge_frames >= barge_needed:
                player.interrupt()
                client.cancel_speech()
                in_speech = True
                speech_buf = bytearray().join(pre_roll)
                pre_roll.clear()
                silence_frames = 0
                barge_frames = 0
            else:
              barge_frames = 0
            continue

          is_speech = client.is_speech(vad_frame, threshold=VAD_THRESHOLD)
          if not in_speech:
            pre_roll.append(frame)
            if len(pre_roll) > 12:
              pre_roll.pop(0)
            if is_speech:
              in_speech = True
              speech_buf = bytearray().join(pre_roll)
              pre_roll.clear()
              silence_frames = 0
          else:
            speech_buf.extend(frame)
            if len(speech_buf) >= max_utt_bytes:
              utterance = bytes(speech_buf)
              in_speech = False
              speech_buf.clear()
              silence_frames = 0
              client.reset_vad()
              _dispatch_utterance(utterance)
            elif is_speech:
              silence_frames = 0
            else:
              silence_frames += 1
              if silence_frames >= 14:  # ~450ms silence
                utterance = bytes(speech_buf)
                in_speech = False
                speech_buf.clear()
                silence_frames = 0
                client.reset_vad()
                _dispatch_utterance(utterance)
  finally:
    stop_event.set()
    if watcher is not None:
      watcher.stop()
    player.interrupt()
    speak_queue.put(None)
    if spk_thread is not None and spk_thread.is_alive():
      spk_thread.join(timeout=1.5)
    if aec is not None:
      try:
        aec.__exit__(None, None, None)
      except Exception:
        pass
    if client is not None:
      client.close()
    overlay.update(active=False, phase="idle", mode="live", user_text="", assistant_text="", bg_tasks=0)
    release_session_lock(state_dir, lock_fp)

  return 0
