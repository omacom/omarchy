"""Two-tier voice brain: instant safe local OS reflex + streaming LLM/agent backends."""

from __future__ import annotations

from datetime import datetime
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
from typing import Callable, Iterator, Protocol
import urllib.request

from .config import BrainConfig

VOICE_SYSTEM_PROMPT = (
  "You are Omarchy, a fast, direct voice assistant built into the user's Linux desktop. "
  "Your reply will be spoken aloud immediately. "
  "Respond in 1 to 3 concise, natural spoken sentences. "
  "Never use markdown, bullet lists, code fences, or raw file paths unless specifically asked."
)


class VoiceBrain(Protocol):
  name: str

  def stream_reply(
    self,
    user_text: str,
    history: list[dict[str, str]],
    cancel_check: Callable[[], bool] | None = None,
  ) -> Iterator[str]: ...


def _state_home() -> Path:
  val = os.environ.get("XDG_STATE_HOME", "").strip()
  if val and os.path.isabs(val):
    return Path(val)
  return Path.home() / ".local" / "state"


def _config_home() -> Path:
  val = os.environ.get("XDG_CONFIG_HOME", "").strip()
  if val and os.path.isabs(val):
    return Path(val)
  return Path.home() / ".config"


def _run_quiet(cmd: list[str], timeout: float = 5.0) -> subprocess.CompletedProcess[str]:
  return subprocess.run(cmd, capture_output=True, text=True, timeout=timeout, check=False)


def _match_theme(spoken: str, themes: list[str]) -> str | None:
  norm_spoken = re.sub(r"[^a-z0-9]+", "", spoken.lower())
  if not norm_spoken:
    return None
  for theme in themes:
    if re.sub(r"[^a-z0-9]+", "", theme.lower()) == norm_spoken:
      return theme
  for theme in themes:
    if norm_spoken in re.sub(r"[^a-z0-9]+", "", theme.lower()):
      return theme
  return None


def try_local_reflex(
  user_text: str,
  allow_agent_dispatch: bool = False,
  runner: Callable[[list[str]], subprocess.CompletedProcess[str]] | None = None,
  spawn: Callable[[list[str]], None] | None = None,
) -> str | None:
  """Handle unambiguous, safe, reversible local desktop actions in <50ms.

  Strictly allowlisted: never executes arbitrary shell commands from speech.
  Returns a concise spoken confirmation if handled, or None to fall through to the LLM.
  """
  run = runner or _run_quiet
  launch = spawn or (
    lambda cmd: subprocess.Popen(
      cmd,
      stdin=subprocess.DEVNULL,
      stdout=subprocess.DEVNULL,
      stderr=subprocess.DEVNULL,
      start_new_session=True,
    )
  )

  raw = user_text.strip()
  lower = re.sub(r"[.!?,]+$", "", raw.lower()).strip()
  if not lower:
    return None

  # Time readout
  if lower in ("what time is it", "whats the time", "what's the time", "time"):
    now = datetime.now()
    spoken_time = now.strftime("%-I:%M %p")
    return f"It's {spoken_time}."

  # Date readout
  if lower in ("what day is it", "what's the date", "whats the date", "what is today's date"):
    now = datetime.now()
    return now.strftime("Today is %A, %B %-d.")

  # Battery readout
  if re.fullmatch(r"(how'?s my battery|battery|battery level|check battery|how much battery.*)", lower):
    proc = run(["omarchy-battery-remaining"])
    out = proc.stdout.strip()
    if proc.returncode == 0 and out:
      return f"Battery is at {out}."
    return "I couldn't read a battery on this machine."

  # Audio mute / unmute
  if lower in ("mute", "mute audio", "mute sound", "silence"):
    run(["wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "1"])
    return "Muted."
  if lower in ("unmute", "unmute audio", "unmute sound"):
    run(["wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "0"])
    return "Unmuted."

  # Volume set / step
  m = re.fullmatch(r"(?:set )?volume(?: to)? (\d{1,3})(?: percent|%)?", lower)
  if m:
    pct = max(0, min(100, int(m.group(1))))
    run(["wpctl", "set-volume", "@DEFAULT_AUDIO_SINK@", f"{pct}%"])
    return f"Volume set to {pct} percent."
  if lower in ("volume up", "turn it up", "louder"):
    run(["wpctl", "set-volume", "-l", "1.0", "@DEFAULT_AUDIO_SINK@", "10%+"])
    return "Turned volume up."
  if lower in ("volume down", "turn it down", "quieter"):
    run(["wpctl", "set-volume", "@DEFAULT_AUDIO_SINK@", "10%-"])
    return "Turned volume down."

  # Workspace jump (strictly 1..10)
  m = re.fullmatch(r"(?:go to |switch to |open )?workspace (\d{1,2})", lower)
  if m:
    ws = int(m.group(1))
    if 1 <= ws <= 10:
      run(["hyprctl", "dispatch", "workspace", str(ws)])
      return f"Switched to workspace {ws}."

  # Theme switch (only against existing installed themes from omarchy-theme-list)
  m = re.fullmatch(r"(?:switch|change|set)(?: the)? theme to ([a-z0-9 _-]+)", lower)
  if m:
    wanted = m.group(1).strip()
    proc = run(["omarchy-theme-list"])
    themes = [line.strip() for line in proc.stdout.splitlines() if line.strip()]
    match = _match_theme(wanted, themes)
    if match:
      launch(["omarchy-theme-set", match])
      return f"Switching theme to {match}."
    return f"I couldn't find a theme named {wanted}."

  # Explicit agent dispatch (opt-in only: prevents room audio from launching
  # unattended coding agents without explicit user configuration).
  if allow_agent_dispatch:
    m = re.match(
      r"^(?:ask|tell|have) (?:my |the )?(agent|claude|codex|opencode|pi|agy|antigravity) to (.+)$",
      raw,
      flags=re.IGNORECASE,
    )
    if m:
      target = m.group(1).lower()
      task = m.group(2).strip()
      if task:
        if target == "agent":
          launch(["omarchy-agent-prompt", task])
          return "On it. I've handed that to your default agent."
        agent_id = "agy" if target == "antigravity" else target
        launch(["omarchy-agent", "--agent", agent_id, "--prompt", task])
        return f"On it. I've sent that to {target}."

  return None


def discover_local_model() -> tuple[str, str, str] | None:
  """Return (endpoint_v1_url, model_recipe, api_key) for an active omarchy-models text model."""
  status_file = _state_home() / "omarchy" / "agent-local" / "status.json"
  if not status_file.is_file():
    return None
  try:
    data = json.loads(status_file.read_text(encoding="utf-8"))
  except Exception:
    return None

  models = data.get("models")
  if not isinstance(models, dict):
    return None

  # Prefer last-started active model, else any active model with an endpoint.
  ordered_keys: list[str] = []
  last = data.get("last")
  if isinstance(last, str) and last in models:
    ordered_keys.append(last)
  ordered_keys.extend(k for k in models if k not in ordered_keys)

  key_file = _config_home() / "omarchy" / "agent-local" / "key"
  api_key = ""
  if key_file.is_file():
    try:
      api_key = key_file.read_text(encoding="utf-8").strip()
    except OSError:
      pass

  for recipe in ordered_keys:
    entry = models.get(recipe)
    if not isinstance(entry, dict):
      continue
    if entry.get("unit") != "active":
      continue
    endpoint = str(entry.get("endpoint") or "").strip()
    if endpoint.startswith(("http://127.0.0.1:", "http://localhost:", "http://100.", "https://")):
      return endpoint.rstrip("/"), recipe, api_key
  return None


def iter_sse_deltas(lines: Iterator[bytes]) -> Iterator[str]:
  """Parse OpenAI-compatible Server-Sent Events lines into text delta chunks."""
  for raw_line in lines:
    line = raw_line.decode("utf-8", errors="replace").strip()
    if not line.startswith("data:"):
      continue
    payload = line[5:].strip()
    if not payload or payload == "[DONE]":
      break
    try:
      obj = json.loads(payload)
    except json.JSONDecodeError:
      continue
    choices = obj.get("choices")
    if not isinstance(choices, list) or not choices:
      continue
    delta = choices[0].get("delta")
    if isinstance(delta, dict):
      content = delta.get("content")
      if isinstance(content, str) and content:
        yield content


class OpenAICompatBrain:
  """Streaming SSE chat-completions client (works for omarchy-models, vLLM, Ollama, OpenRouter, OpenAI)."""

  def __init__(self, base_url: str, model: str, api_key: str = "", label: str = "") -> None:
    self.base_url = base_url.rstrip("/")
    self.model = model
    self.api_key = api_key
    self.name = label or f"openai:{model}"

  def stream_reply(
    self,
    user_text: str,
    history: list[dict[str, str]],
    cancel_check: Callable[[], bool] | None = None,
  ) -> Iterator[str]:
    url = self.base_url
    if not url.endswith("/chat/completions"):
      url = f"{url}/chat/completions"

    messages = [{"role": "system", "content": VOICE_SYSTEM_PROMPT}]
    messages.extend(history)
    messages.append({"role": "user", "content": user_text})

    body = json.dumps(
      {
        "model": self.model,
        "messages": messages,
        "stream": True,
        "temperature": 0.4,
      }
    ).encode("utf-8")
    headers = {
      "Content-Type": "application/json",
      "Accept": "text/event-stream",
    }
    if self.api_key:
      headers["Authorization"] = f"Bearer {self.api_key}"

    req = urllib.request.Request(url, data=body, headers=headers, method="POST")
    # Never route local loopback model traffic through external HTTP proxies.
    if url.startswith(("http://127.0.0.1:", "http://localhost:")):
      opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))
    else:
      opener = urllib.request.build_opener()

    with opener.open(req, timeout=60) as resp:
      for delta in iter_sse_deltas(resp):
        if cancel_check and cancel_check():
          break
        yield delta


class DefaultAgentBrain:
  """Fallback brain invoking the user's configured Omarchy default agent non-interactively."""

  def __init__(self, agent_id: str) -> None:
    self.agent_id = agent_id
    self.name = f"agent:{agent_id}"

  def stream_reply(
    self,
    user_text: str,
    history: list[dict[str, str]],
    cancel_check: Callable[[], bool] | None = None,
  ) -> Iterator[str]:
    context_lines = [VOICE_SYSTEM_PROMPT, ""]
    for turn in history[-6:]:
      role = "User" if turn.get("role") == "user" else "Assistant"
      context_lines.append(f"{role}: {turn.get('content', '')}")
    context_lines.append(f"User: {user_text}")
    prompt = "\n".join(context_lines)

    if self.agent_id == "claude" and shutil.which("claude"):
      cmd = ["claude", "-p", prompt, "--output-format", "text"]
    elif self.agent_id == "codex" and shutil.which("codex"):
      cmd = ["codex", "exec", "-s", "read-only", "--ephemeral", prompt]
    elif self.agent_id == "opencode" and shutil.which("opencode"):
      cmd = ["opencode", "run", prompt]
    elif shutil.which(self.agent_id):
      cmd = [self.agent_id, "-p", prompt]
    else:
      yield f"Your default agent {self.agent_id} isn't available for voice replies yet."
      return

    proc = subprocess.Popen(
      cmd,
      stdin=subprocess.DEVNULL,
      stdout=subprocess.PIPE,
      stderr=subprocess.DEVNULL,
      text=True,
      bufsize=1,
    )
    assert proc.stdout is not None
    try:
      for line in proc.stdout:
        if cancel_check and cancel_check():
          proc.terminate()
          break
        yield line
    finally:
      if proc.poll() is None:
        proc.terminate()
        try:
          proc.wait(timeout=1.0)
        except subprocess.TimeoutExpired:
          proc.kill()
          proc.wait(timeout=0.5)


def resolve_brain(cfg: BrainConfig) -> VoiceBrain:
  """Select the best available streaming brain backend."""
  if cfg.backend in ("auto", "local"):
    local = discover_local_model()
    if local is not None:
      endpoint, recipe, api_key = local
      return OpenAICompatBrain(endpoint, recipe, api_key, label=f"local:{recipe}")
    if cfg.backend == "local":
      raise RuntimeError(
        "brain.backend is 'local' but no local model is running (start one with: omarchy models use best text)"
      )

  if cfg.backend in ("auto", "openai") and cfg.base_url and cfg.model:
    api_key = os.environ.get(cfg.api_key_env, "").strip() if cfg.api_key_env else ""
    return OpenAICompatBrain(cfg.base_url, cfg.model, api_key)

  if cfg.backend == "openai":
    raise RuntimeError("brain.backend is 'openai' but brain.base_url or brain.model is empty in voice.toml")

  # Fall back to Omarchy's configured default agent.
  agent_id = ""
  if shutil.which("omarchy-default-agent"):
    proc = _run_quiet(["omarchy-default-agent"])
    if proc.returncode == 0:
      agent_id = proc.stdout.strip()
  if not agent_id:
    for candidate in ("claude", "codex", "opencode", "pi"):
      if shutil.which(candidate):
        agent_id = candidate
        break
  if not agent_id:
    raise RuntimeError(
      "No voice brain configured: start a local model (`omarchy models use best text`), "
      "configure [brain] in ~/.config/omarchy/voice.toml, or pick a default agent."
    )
  return DefaultAgentBrain(agent_id)
