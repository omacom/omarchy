"""Zero-config voice brain: safe local desktop reflex, local text model / default agent, and spoken prose chunker."""

from __future__ import annotations

import base64
from datetime import datetime
import json
import math
import os
from pathlib import Path
import re
import shlex
import shutil
import signal
import subprocess
import tempfile
import threading
import time
from typing import Callable, Iterator
import urllib.error
import urllib.parse
import urllib.request
import xml.etree.ElementTree as ET

from .client import local_ai_config_dir, local_ai_state_dir

ROUTER_SYSTEM_PROMPT = (
  "Omarchy Voice Router. Call exactly one tool. "
  "Use local desktop tools ONLY for explicit OS/app/panel/media/window/workspace/theme/search/timer commands, "
  "dictate_text ONLY when explicitly asked to dictate or type literal text into the focused window, "
  "see_screen for visual screen inspection, quick_reply ONLY for trivial greetings/thanks/checks/tiny math, "
  "escalate(target='local') for all questions/explanations/writing/opinions/conversational statements/follow-ups, "
  "and escalate(target='agent') for coding/repo-search/git/PRs/CI/deployments/files/browser-login/emails/todos/debugging."
)

ROUTER_TOOLS = [
  {"type": "function", "function": {"name": "open_app", "description": "Open app/webapp/browser/terminal/editor/files", "parameters": {"type": "object", "properties": {"name": {"type": "string"}}, "required": ["name"]}}},
  {"type": "function", "function": {"name": "open_panel", "description": "Open Omarchy desktop panel", "parameters": {"type": "object", "properties": {"panel": {"type": "string", "enum": ["audio", "bluetooth", "network", "monitor", "clipboard", "emojis", "menu", "apps", "weather", "speedtest", "power", "agents", "local-models", "reminders"]}}, "required": ["panel"]}}},
  {"type": "function", "function": {"name": "open_url", "description": "Open website URL in browser (optional private)", "parameters": {"type": "object", "properties": {"url": {"type": "string"}, "private": {"type": "boolean"}}, "required": ["url"]}}},
  {"type": "function", "function": {"name": "web_search", "description": "Search Google, YouTube, or public GitHub in browser", "parameters": {"type": "object", "properties": {"query": {"type": "string"}, "engine": {"type": "string", "enum": ["google", "youtube", "github"]}}, "required": ["query"]}}},
  {"type": "function", "function": {"name": "set_theme", "description": "Switch theme by name or next_background for wallpaper", "parameters": {"type": "object", "properties": {"theme": {"type": "string"}}, "required": ["theme"]}}},
  {"type": "function", "function": {"name": "adjust_audio", "description": "Audio mute/unmute/up/down/set (0-100)", "parameters": {"type": "object", "properties": {"action": {"type": "string", "enum": ["mute", "unmute", "up", "down", "set"]}, "value": {"type": "integer"}}, "required": ["action"]}}},
  {"type": "function", "function": {"name": "adjust_display", "description": "Display brightness up/down/set (1-100) or nightlight", "parameters": {"type": "object", "properties": {"action": {"type": "string", "enum": ["up", "down", "set", "nightlight"]}, "value": {"type": "integer"}}, "required": ["action"]}}},
  {"type": "function", "function": {"name": "media_control", "description": "Media play_pause/next/previous/stop/status", "parameters": {"type": "object", "properties": {"action": {"type": "string", "enum": ["play_pause", "next", "previous", "stop", "status"]}}, "required": ["action"]}}},
  {"type": "function", "function": {"name": "window_action", "description": "Active window close/fullscreen/float/toggle_split/center/focus/swap/move_workspace", "parameters": {"type": "object", "properties": {"action": {"type": "string", "enum": ["close", "fullscreen", "float", "toggle_split", "center", "focus_left", "focus_right", "focus_up", "focus_down", "swap_left", "swap_right", "move_workspace"]}, "workspace": {"type": "integer"}}, "required": ["action"]}}},
  {"type": "function", "function": {"name": "switch_workspace", "description": "Switch workspace 1-10, next, or previous", "parameters": {"type": "object", "properties": {"target": {"type": "string"}}, "required": ["target"]}}},
  {"type": "function", "function": {"name": "desktop_action", "description": "OS capture/toggle/status/timer/cancel_tasks", "parameters": {"type": "object", "properties": {"action": {"type": "string", "enum": ["screenshot", "screenrecord", "color_picker", "lock", "screensaver", "battery", "time", "date", "power_performance", "power_balanced", "power_saver", "toggle_idle", "toggle_dnd", "toggle_bar", "toggle_animations", "clear_notifications", "set_timer", "cancel_tasks"]}, "minutes": {"type": "integer"}, "label": {"type": "string"}}, "required": ["action"]}}},
  {"type": "function", "function": {"name": "dictate_text", "description": "Type or dictate spoken text directly into the currently focused app", "parameters": {"type": "object", "properties": {"text": {"type": "string"}}, "required": ["text"]}}},
  {"type": "function", "function": {"name": "see_screen", "description": "Inspect screen via silent screenshot", "parameters": {"type": "object", "properties": {"question": {"type": "string"}}, "required": ["question"]}}},
  {"type": "function", "function": {"name": "quick_reply", "description": "1-sentence reply for trivial greetings/thanks/checks/math", "parameters": {"type": "object", "properties": {"text": {"type": "string"}}, "required": ["text"]}}},
  {"type": "function", "function": {"name": "escalate", "description": "Escalate to local LLM for knowledge/chat/writing or coding agent for repo/git/shell/email/login tasks", "parameters": {"type": "object", "properties": {"target": {"type": "string", "enum": ["local", "agent"]}}, "required": ["target"]}}},
]

VOICE_SYSTEM_PROMPT = (
  "You are Omarchy, a fast voice assistant on the user's Omarchy Linux desktop with tools: open_app, see_screen, web_lookup, run_shell. "
  "You CANNOT open apps, see the screen, or change settings by text alone — you MUST emit a tool call first. "
  "Always use open_app for programs (never guess binaries in run_shell), and if it returns not_installed say so briefly. "
  "Use web_lookup only when the user asks for current events, recent news, or factual details you are unsure about; answer general knowledge directly without tools. "
  "Reply in 1 to 3 concise spoken sentences with no markdown, bullets, code fences, or raw paths."
)

DESKTOP_TOOLS = [
  {
    "type": "function",
    "function": {
      "name": "open_app",
      "description": (
        "Safely open an installed desktop app, webapp, browser, terminal, text editor, or file manager by name. "
        "Always prefer this over run_shell when opening applications; if the app is not installed it reports cleanly without OS errors."
      ),
      "parameters": {
        "type": "object",
        "properties": {
          "name": {"type": "string", "description": "App name (e.g. browser, text editor, terminal, Spotify, HEY, Basecamp)"},
        },
        "required": ["name"],
      },
    },
  },
  {
    "type": "function",
    "function": {
      "name": "see_screen",
      "description": (
        "Take a quick, silent screenshot of the user's currently focused screen so you can see what is displayed. "
        "Use this whenever the user asks about what is on their screen, an error message, an open webpage, or visible UI."
      ),
      "parameters": {
        "type": "object",
        "properties": {},
      },
    },
  },
  {
    "type": "function",
    "function": {
      "name": "web_lookup",
      "description": (
        "Fetch concise encyclopedic summaries (Wikipedia, kind='general') or fresh news headlines (Google News RSS, kind='news'). "
        "Always pass kind='news' for latest/recent/today's news, breaking updates, or current events; "
        "use kind='general' for people/companies/facts you are unsure about. Do not call for everyday general knowledge."
      ),
      "parameters": {
        "type": "object",
        "properties": {
          "query": {"type": "string", "description": "Concise search query"},
          "kind": {"type": "string", "enum": ["general", "news"], "description": "'general' for encyclopedia/facts, 'news' for recent headlines"},
        },
        "required": ["query"],
      },
    },
  },
  {
    "type": "function",
    "function": {
      "name": "run_shell",
      "description": (
        "Run a bash command on the user's Omarchy Linux desktop (e.g. omarchy-launch-browser <url>, "
        "omarchy-theme-set <theme>, hyprctl, wpctl, or read-only shell queries). "
        "Do not use this to launch guessed app names; use open_app instead."
      ),
      "parameters": {
        "type": "object",
        "properties": {
          "command": {"type": "string", "description": "Bash command to execute"},
        },
        "required": ["command"],
      },
    },
  },
]

_MARKDOWN_LINK_RE = re.compile(r"\[([^\]]+)\]\([^)]+\)")
_INLINE_CODE_RE = re.compile(r"`([^`]*)`")
_URL_RE = re.compile(r"https?://\S+")
_MARKDOWN_DECOR_RE = re.compile(r"(^|\s)[#>*_~]+|[*_~]+")
_BULLET_RE = re.compile(r"^\s*(?:[-*+]|\d+\.)\s+", re.MULTILINE)
_SPACE_RE = re.compile(r"\s+")
_SENTENCE_BREAK_RE = re.compile(r"(?:(?<=[.!?])|(?<=[;:]))\s+")


def sanitize_spoken_text(text: str) -> str:
  """Strip markdown, URLs, and symbols so TTS sounds natural."""
  s = _MARKDOWN_LINK_RE.sub(r"\1", text)
  s = _INLINE_CODE_RE.sub(r"\1", s)
  s = _URL_RE.sub("", s)
  s = _BULLET_RE.sub("", s)
  s = _MARKDOWN_DECOR_RE.sub(" ", s)
  return _SPACE_RE.sub(" ", s).strip()


class SpokenProseChunker:
  """Streams LLM tokens into natural spoken clauses while dropping fenced code blocks."""

  def __init__(self, min_clause_chars: int = 14, max_clause_chars: int = 160) -> None:
    self.min_clause_chars = min_clause_chars
    self.max_clause_chars = max_clause_chars
    self._buf = ""
    self._in_code_fence = False

  def feed(self, token: str) -> list[str]:
    if not token:
      return []
    self._buf += token
    out: list[str] = []

    while "```" in self._buf:
      before, after = self._buf.split("```", 1)
      if not self._in_code_fence:
        out.extend(self._extract_ready(before, force=True))
        self._in_code_fence = True
        self._buf = after.split("\n", 1)[1] if "\n" in after else ""
      else:
        self._in_code_fence = False
        self._buf = after

    if self._in_code_fence:
      if len(self._buf) > 4:
        self._buf = self._buf[-4:]
      return out

    ready, remainder = self._split_pending(self._buf)
    self._buf = remainder
    out.extend(ready)
    return out

  def flush(self) -> list[str]:
    if self._in_code_fence:
      self._buf = ""
      self._in_code_fence = False
      return []
    tail = self._buf
    self._buf = ""
    return self._extract_ready(tail, force=True)

  def _split_pending(self, text: str) -> tuple[list[str], str]:
    emitted: list[str] = []
    if "\n\n" in text:
      parts = text.split("\n\n")
      for part in parts[:-1]:
        emitted.extend(self._extract_ready(part, force=True))
      text = parts[-1]

    while True:
      m = _SENTENCE_BREAK_RE.search(text)
      if m and m.start() >= self.min_clause_chars:
        cleaned = sanitize_spoken_text(text[: m.start()])
        if cleaned:
          emitted.append(cleaned)
        text = text[m.end() :]
        continue
      if len(text) >= self.max_clause_chars:
        cut = text.rfind(", ", self.min_clause_chars, self.max_clause_chars)
        if cut < 0:
          cut = text.rfind(" ", self.min_clause_chars, self.max_clause_chars)
        if cut > 0:
          cleaned = sanitize_spoken_text(text[:cut])
          if cleaned:
            emitted.append(cleaned)
          text = text[cut + 1 :].lstrip()
          continue
      break
    return emitted, text

  def _extract_ready(self, text: str, force: bool = False) -> list[str]:
    emitted, rem = self._split_pending(text)
    if force:
      cleaned = sanitize_spoken_text(rem)
      if cleaned:
        emitted.append(cleaned)
    return emitted


def _run_quiet(cmd: list[str], timeout: float = 5.0) -> subprocess.CompletedProcess[str]:
  return subprocess.run(cmd, capture_output=True, text=True, timeout=timeout, check=False)


def _hypr_dispatch(
  runner: Callable[[list[str]], subprocess.CompletedProcess[str]],
  lua_expr: str,
  fallback: list[str],
) -> subprocess.CompletedProcess[str]:
  """Dispatch a Hyprland Lua expression, falling back to classic hyprctl syntax if needed."""
  proc = runner(["hyprctl", "dispatch", lua_expr])
  if proc.returncode == 0 and not (proc.stdout or "").lstrip().startswith("error:"):
    return proc
  return runner(["hyprctl", "dispatch", *fallback])


_POLITE_PREFIX_RE = re.compile(
  r"^(?:(?:no|actually|wait|hey|hi|ok|okay)(?:[\s,]+|$)|(?:omarchy|omarchi|omarky|omarkey|amarchy|amarky|amarkey|a\s+markey|a\s+marky|o\s+markey)(?:[\s,]+|$)|(?:please|can you|could you|would you|just)(?:[\s,]+|$))+",
  re.IGNORECASE,
)
_DOMAIN_RE = re.compile(r"^(?:https?://)?([a-z0-9-]+(?:\.[a-z0-9-]+)+(?:/\S*)?)$", re.IGNORECASE)

_SPOKEN_WORKSPACE_NUMBERS = {
  "1": 1, "one": 1, "won": 1, "want": 1, "first": 1,
  "2": 2, "two": 2, "to": 2, "too": 2, "second": 2,
  "3": 3, "three": 3, "tree": 3, "third": 3,
  "4": 4, "four": 4, "for": 4, "fourth": 4,
  "5": 5, "five": 5, "fifth": 5,
  "6": 6, "six": 6, "sixth": 6,
  "7": 7, "seven": 7, "seventh": 7,
  "8": 8, "eight": 8, "ate": 8, "eighth": 8,
  "9": 9, "nine": 9, "ninth": 9,
  "10": 10, "ten": 10, "tenth": 10,
}

_CORE_STT_HOTWORDS = (
  "Omarchy", "Hyprland", "Wayland", "PipeWire", "workspace", "Codex", "Claude",
  "Alacritty", "Ghostty", "Chromium", "Neovim", "Obsidian", "Basecamp",
  "HEY", "btop", "cliamp", "Aether", "Gliff", "Herdr", "Omacut", "Omawrite", "Omacalc",
  "Monologue", "Flowtunes", "Fantasi", "disktree", "LocalSend",
  "Gruvbox", "Catppuccin", "Tokyo Night", "Kanagawa", "Everforest",
  "Rose Pine", "Flexoki Light", "Vantablack", "Ristretto", "Miasma",
)


_GENERIC_HOTWORDS_SKIP = frozenset({
  "agent", "browser", "calculator", "disks", "document viewer", "files", "foot",
  "foot client", "foot server", "media viewer", "print settings", "screenshot",
  "signed", "terminal", "text editor", "white", "write",
})

_IN_BROWSER_SUFFIX_RE = re.compile(
  r"\s+in\s+(?:the\s+|a\s+|my\s+)?(?:(?:web\s+)?browser|(?:new\s+)?(?:tab|window))$",
  re.IGNORECASE,
)
_PRIVATE_SUFFIX_RE = re.compile(
  r"\s+in\s+(?:a\s+)?(?:private|incognito)(?:\s+(?:tab|window|browser))?$",
  re.IGNORECASE,
)


def _norm_key(text: str) -> str:
  return re.sub(r"[^a-z0-9]+", "", text.lower())


def _parse_workspace_num(value) -> int | None:
  if value is None:
    return None
  if isinstance(value, int) and not isinstance(value, bool):
    return value if 1 <= value <= 10 else None
  key = re.sub(r"[^a-z0-9]+", "", str(value).strip().lower())
  if key in _SPOKEN_WORKSPACE_NUMBERS:
    return _SPOKEN_WORKSPACE_NUMBERS[key]
  if key.isdigit():
    num = int(key)
    return num if 1 <= num <= 10 else None
  return None


def _levenshtein(a: str, b: str) -> int:
  if a == b:
    return 0
  if not a:
    return len(b)
  if not b:
    return len(a)
  prev = list(range(len(b) + 1))
  for i, ca in enumerate(a, 1):
    curr = [i]
    for j, cb in enumerate(b, 1):
      cost = 0 if ca == cb else 1
      curr.append(min(curr[j - 1] + 1, prev[j] + 1, prev[j - 1] + cost))
    prev = curr
  return prev[-1]


def _phonetic_key(text: str) -> str:
  """Fold English & common accented STT spellings into a canonical phonetic key."""
  k = _norm_key(text)
  if not k:
    return ""
  k = re.sub(r"^kn", "n", k)
  k = k.replace("wr", "r")
  k = k.replace("ph", "f").replace("wh", "w").replace("qu", "kw")
  k = k.replace("tch", "k").replace("ch", "k").replace("ck", "k").replace("cc", "k")
  k = k.replace("c", "k").replace("q", "k")
  k = k.replace("th", "t").replace("gh", "")
  k = re.sub(r"([aeiou])h(?![aeiou])", r"\1", k)
  k = k.replace("ae", "e").replace("oe", "e")
  k = k.replace("ee", "i").replace("ea", "i").replace("ie", "i").replace("ei", "i").replace("y", "i")
  k = k.replace("oo", "u").replace("ou", "u")
  k = k.replace("z", "s").replace("x", "ks")
  k = re.sub(r"(.)\1+", r"\1", k)
  if len(k) >= 4 and k.endswith("e"):
    k = k[:-1]
  return k


def _nasal_fold(pk: str) -> str:
  folded = re.sub(r"[mn][ptdk]+$", "n", pk).replace("m", "n")
  return re.sub(r"(.)\1+", r"\1", folded)


def _consonant_skeleton(pk: str) -> str:
  if not pk:
    return ""
  return pk[0] + re.sub(r"[aeiou]", "", pk[1:])


def _phonetic_similarity(spoken: str, target: str) -> float:
  """Return [0, 1] phonetic similarity, guarded against short-word & cross-app false positives."""
  ns, nt = _norm_key(spoken), _norm_key(target)
  if not ns or not nt:
    return 0.0
  if ns == nt:
    return 1.0
  ps, pt = _phonetic_key(spoken), _phonetic_key(target)
  if not ps or not pt:
    return 0.0
  if ps == pt:
    return 0.96
  if min(len(ns), len(nt)) < 4:
    if len(ps) == len(pt) and _consonant_skeleton(ps) == _consonant_skeleton(pt) and _levenshtein(ps, pt) <= 1:
      return 0.85
    return 0.0
  if abs(len(ps) - len(pt)) > max(2, int(max(len(ps), len(pt)) * 0.4)):
    return 0.0
  p_sim = 1.0 - _levenshtein(ps, pt) / max(len(ps), len(pt))
  fs, ft = _nasal_fold(ps), _nasal_fold(pt)
  f_sim = 0.92 if fs == ft else (1.0 - _levenshtein(fs, ft) / max(len(fs), len(ft)))
  cs, ct = _consonant_skeleton(fs), _consonant_skeleton(ft)
  skel_bonus = 0.0
  if cs == ct and len(cs) >= 3:
    skel_bonus = 0.14
  elif len(cs) >= 3 and len(ct) >= 3 and cs[0] == ct[0] and _levenshtein(cs, ct) == 1:
    skel_bonus = 0.06
  best = max(p_sim, f_sim * 0.96)
  if ps[0] != pt[0] and best < 0.78:
    return 0.0
  return min(0.95, best + skel_bonus)


def _match_theme(spoken: str, themes: list[str]) -> str | None:
  norm_spoken = _norm_key(spoken)
  if not norm_spoken:
    return None
  for theme in themes:
    if _norm_key(theme) == norm_spoken:
      return theme
  for theme in themes:
    if norm_spoken in _norm_key(theme):
      return theme
  best_theme: str | None = None
  best_score = 0.0
  for theme in themes:
    score = _phonetic_similarity(spoken, theme)
    if score > best_score:
      best_score = score
      best_theme = theme
  return best_theme if best_score >= 0.68 else None


def _list_desktop_apps(app_dirs: list[Path] | None = None) -> list[tuple[str, str]]:
  """Return [(display_name, desktop_id)] from standard XDG application directories."""
  dirs = app_dirs or [
    Path.home() / ".local" / "share" / "applications",
    Path("/usr/local/share/applications"),
    Path("/usr/share/applications"),
  ]
  seen: set[str] = set()
  apps: list[tuple[str, str]] = []
  for directory in dirs:
    if not directory.is_dir():
      continue
    try:
      entries = sorted(directory.glob("*.desktop"))
    except OSError:
      continue
    for path in entries:
      desktop_id = path.name
      if desktop_id in seen:
        continue
      seen.add(desktop_id)
      name = ""
      hidden = False
      in_entry = False
      try:
        for raw_line in path.read_text(encoding="utf-8", errors="replace").splitlines():
          line = raw_line.strip()
          if not line or line.startswith("#"):
            continue
          if line.startswith("["):
            if in_entry:
              break
            in_entry = line == "[Desktop Entry]"
            continue
          if not in_entry:
            continue
          if line.startswith("Name=") and not name:
            name = line[5:].strip()
          elif line in ("NoDisplay=true", "Hidden=true"):
            hidden = True
            break
      except OSError:
        continue
      if not hidden and name:
        apps.append((name, desktop_id))
  return apps


def _match_desktop_app(spoken: str, apps: list[tuple[str, str]]) -> tuple[str, str] | None:
  candidates = [spoken.strip()]
  trimmed = re.sub(r"\s+(?:app|application|mail|email|client|music|chat)$", "", spoken.strip(), flags=re.IGNORECASE).strip()
  if trimmed and trimmed != candidates[0]:
    candidates.append(trimmed)

  for cand in candidates:
    wanted = _norm_key(cand)
    if not wanted:
      continue
    # Exact Name= match first (handles single-letter apps like "X" cleanly).
    for name, desktop_id in apps:
      if _norm_key(name) == wanted:
        return name, desktop_id
    # Exact .desktop stem match next.
    for name, desktop_id in apps:
      if _norm_key(desktop_id.removesuffix(".desktop")) == wanted:
        return name, desktop_id
    # Prefix match for >=3 chars (e.g. "libre" -> "LibreOffice").
    if len(wanted) >= 3:
      for name, desktop_id in apps:
        if _norm_key(name).startswith(wanted):
          return name, desktop_id
    # High-confidence phonetic/edit-distance match (catches accented/STT mishearings like
    # "clean"/"client" -> "cliamp", "herder" -> "Herdr", "ether" -> "Aether", "glyph" -> "Gliff")
    # checked before loose substring matching so "client" resolves to "cliamp", not "Foot Client".
    best_app: tuple[str, str] | None = None
    best_score = 0.0
    for name, desktop_id in apps:
      stem = desktop_id.removesuffix(".desktop")
      score = max(_phonetic_similarity(cand, name), _phonetic_similarity(cand, stem))
      if score > best_score:
        best_score = score
        best_app = (name, desktop_id)
    if best_app is not None and best_score >= 0.78:
      return best_app
    # Substring match for >=4 chars (e.g. "maps" -> "Google Maps").
    if len(wanted) >= 4:
      for name, desktop_id in apps:
        if wanted in _norm_key(name):
          return name, desktop_id
  return None


def collect_stt_hotwords(
  app_dirs: list[Path] | None = None,
  runner: Callable[[list[str]], subprocess.CompletedProcess[str]] | None = None,
  limit: int = 120,
) -> str:
  """Collect dynamic Omarchy app, theme, and domain vocabulary for STT beam biasing."""
  seen: set[str] = set()
  phrases: list[str] = []

  def add(item: str) -> None:
    cleaned = _SPACE_RE.sub(" ", item.replace("/", " ")).strip()
    if len(cleaned) < 2 or len(cleaned) > 32 or not any(ch.isalpha() for ch in cleaned):
      return
    key = cleaned.lower()
    if key in seen or key in _GENERIC_HOTWORDS_SKIP or len(phrases) >= limit:
      return
    seen.add(key)
    phrases.append(cleaned)

  for term in _CORE_STT_HOTWORDS:
    add(term)

  for name, desktop_id in _list_desktop_apps(app_dirs):
    add(name)
    stem = desktop_id.removesuffix(".desktop")
    if stem and "." not in stem and "-" not in stem:
      add(stem)

  run = runner or _run_quiet
  try:
    if shutil.which("omarchy-theme-list") or runner is not None:
      proc = run(["omarchy-theme-list"])
      if proc.returncode == 0:
        for line in proc.stdout.splitlines():
          theme = line.strip()
          if theme and theme != "*":
            add(theme)
  except Exception:
    pass

  return "/".join(phrases)


def try_local_reflex(
  user_text: str,
  runner: Callable[[list[str]], subprocess.CompletedProcess[str]] | None = None,
  spawn: Callable[[list[str]], None] | None = None,
  app_dirs: list[Path] | None = None,
  history: list[dict[str, str]] | None = None,
) -> str | None:
  """Handle unambiguous, safe, reversible local desktop actions in <10ms."""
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

  cleaned = re.sub(r"[.!?,]+$", "", user_text.strip()).strip()
  cleaned = _POLITE_PREFIX_RE.sub("", cleaned).strip()
  lower = cleaned.lower()
  if not lower:
    return None

  if lower in ("what time is it", "whats the time", "what's the time", "time"):
    return f"It's {datetime.now().strftime('%-I:%M %p')}."

  if lower in ("what day is it", "what's the date", "whats the date", "what is today's date"):
    return datetime.now().strftime("Today is %A, %B %-d.")

  if re.fullmatch(r"(how'?s my battery|battery|battery level|check battery|how much battery.*)", lower):
    proc = run(["omarchy-battery-remaining"])
    out = proc.stdout.strip()
    return f"Battery is at {out}." if proc.returncode == 0 and out else "I couldn't read a battery on this machine."

  if lower in ("mute", "mute audio", "mute sound", "silence"):
    run(["wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "1"])
    return "Muted."
  if lower in ("unmute", "unmute audio", "unmute sound"):
    run(["wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "0"])
    return "Unmuted."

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

  m = re.fullmatch(r"(?:set )?(?:screen |display )?brightness(?: to)? (\d{1,3})(?: percent|%)?", lower)
  if m:
    pct = max(1, min(100, int(m.group(1))))
    run(["omarchy-brightness-display", f"{pct}%"])
    return f"Brightness set to {pct} percent."
  if lower in ("brightness up", "brighter", "turn brightness up", "increase brightness"):
    run(["omarchy-brightness-display", "+15%"])
    return "Turned brightness up."
  if lower in ("brightness down", "dimmer", "turn brightness down", "decrease brightness"):
    run(["omarchy-brightness-display", "15%-"])
    return "Turned brightness down."

  if lower in ("next workspace", "workspace right"):
    _hypr_dispatch(run, 'hl.dsp.focus({ workspace = "m+1" })', ["workspace", "+1"])
    return "Next workspace."
  if lower in ("previous workspace", "prev workspace", "workspace left"):
    _hypr_dispatch(run, 'hl.dsp.focus({ workspace = "m-1" })', ["workspace", "-1"])
    return "Previous workspace."

  m = re.fullmatch(r"(?:go to |switch to |open |move to |jump to |go back to |back to )?(?:the )?(?:work\s*spaces?|works\s*base|desktop) ([a-z0-9]+)", lower)
  if m:
    ws = _parse_workspace_num(m.group(1))
    if ws is not None:
      _hypr_dispatch(run, f"o.workspaces.focus({ws})", ["workspace", str(ws)])
      return f"Switched to workspace {ws}."

  if lower in ("pause music", "pause playback"):
    run(["playerctl", "pause"])
    return "Paused playback."
  if lower in ("resume music", "start playing", "play music"):
    run(["playerctl", "play"])
    return "Resumed playback."
  if lower in ("next track", "next song", "skip track", "skip song"):
    run(["playerctl", "next"])
    return "Skipped to the next track."
  if lower in ("previous track", "previous song", "prev track", "last song"):
    run(["playerctl", "previous"])
    return "Back to the previous track."
  if lower in ("take a screenshot", "screenshot"):
    launch(["omarchy-capture-screenshot"])
    return "Taking a screenshot."
  if lower in ("lock screen", "lock the screen", "lock my screen"):
    launch(["omarchy-system-lock"])
    return "Locking the screen."

  # Direct explicit dictation fast-path ("Dictate, hello, how's it going?") preserves exact punctuation.
  dm_dictate = re.match(r"^(?:(?:please|can you|could you)\s+)?dictate[\s,:-]+(.+)$", user_text.strip(), re.IGNORECASE)
  if dm_dictate:
    literal = dm_dictate.group(1).strip()
    if literal:
      return "Typed." if _type_dictated_text(literal, run) else "I couldn't type into that window."

  # Conversational workspace follow-up: e.g. user said "Go to workspace 2", then just says "Three."
  if history:
    last_assistant = next((h.get("content", "") for h in reversed(history) if h.get("role") == "assistant"), "")
    if last_assistant.startswith(("Switched to workspace ", "Next workspace", "Previous workspace")):
      follow = re.sub(r"^(?:go back to |back to |go to |switch to |now )", "", lower).strip()
      ws = _parse_workspace_num(follow)
      if ws is not None:
        _hypr_dispatch(run, f"o.workspaces.focus({ws})", ["workspace", str(ws)])
        return f"Switched to workspace {ws}."

  if lower in ("next background", "next wallpaper", "change wallpaper", "change background"):
    launch(["omarchy-theme-bg-next"])
    return "Switching background."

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

  # Instant browser / terminal / editor / files / URL / installed desktop app launch.
  m = re.fullmatch(r"(?:open|launch|start|new)\s+(?:the\s+(?:app|application)\s+|the\s+|a\s+|my\s+)?(.+)", lower)
  if m:
    target = m.group(1).strip()
    if target in ("browser", "web browser", "browser window", "internet"):
      launch(["omarchy-launch-browser"])
      return "Opening browser."
    if target in ("private browser", "incognito", "incognito browser", "private window", "incognito window"):
      launch(["omarchy-launch-browser", "--private"])
      return "Opening private browser."
    if target in ("terminal", "terminal window", "shell"):
      launch(["omarchy-launch-terminal"])
      return "Opening terminal."
    if target in ("editor", "code editor", "text editor"):
      launch(["omarchy-launch-editor"])
      return "Opening editor."
    if target in ("files", "file manager", "finder"):
      launch(["omarchy-launch-files"])
      return "Opening files."

    private = False
    url_target = target
    if _PRIVATE_SUFFIX_RE.search(url_target):
      private = True
      url_target = _PRIVATE_SUFFIX_RE.sub("", url_target).strip()
    elif _IN_BROWSER_SUFFIX_RE.search(url_target):
      url_target = _IN_BROWSER_SUFFIX_RE.sub("", url_target).strip()

    dm = _DOMAIN_RE.fullmatch(url_target)
    if dm:
      url = url_target if url_target.startswith(("http://", "https://")) else f"https://{dm.group(1)}"
      cmd = ["omarchy-launch-browser", "--private", url] if private else ["omarchy-launch-browser", url]
      launch(cmd)
      return f"Opening {dm.group(1)}."

    # Only attempt app lookup on short app names (1-3 words) so prose sentences fall through to LLM.
    if len(target.split()) <= 3:
      match = _match_desktop_app(target, _list_desktop_apps(app_dirs=app_dirs))
      if match:
        app_name, desktop_id = match
        launch(["uwsm-app", "--", "gtk-launch", "--", desktop_id])
        return f"Opening {app_name}."

  return None


def _is_router_recipe(recipe: str, entry: dict) -> bool:
  kind = str(entry.get("kind") or "")
  return kind == "voice-router" or "voice-router" in recipe.lower()


def discover_router_model() -> tuple[str, str, str] | None:
  """Return (endpoint_v1_url, model_recipe, api_key) for an active local voice router model."""
  env_url = os.environ.get("OMARCHY_VOICE_ROUTER_URL", "").strip().rstrip("/")
  if env_url:
    parsed = urllib.parse.urlsplit(env_url)
    if parsed.scheme == "http" and parsed.hostname in ("127.0.0.1", "localhost") and parsed.port is not None:
      key_file = local_ai_config_dir() / "key"
      api_key = key_file.read_text(encoding="utf-8").strip() if key_file.is_file() else ""
      return env_url, os.environ.get("OMARCHY_VOICE_ROUTER_MODEL", "omarchy-voice-router"), api_key

  key_file = local_ai_config_dir() / "key"
  api_key = key_file.read_text(encoding="utf-8").strip() if key_file.is_file() else ""

  status_file = local_ai_state_dir() / "status.json"
  if status_file.is_file():
    try:
      data = json.loads(status_file.read_text(encoding="utf-8"))
      models = data.get("models")
      if isinstance(models, dict):
        for recipe, entry in models.items():
          if not isinstance(entry, dict) or entry.get("unit") != "active" or not _is_router_recipe(recipe, entry):
            continue
          endpoint = str(entry.get("endpoint") or "").strip().rstrip("/")
          parsed = urllib.parse.urlsplit(endpoint)
          if parsed.scheme == "http" and parsed.hostname in ("127.0.0.1", "localhost") and parsed.port is not None:
            return endpoint, recipe, api_key
    except Exception:
      pass

  # Fallback local state descriptor when running a standalone trained router container alongside omarchy-local-ai.
  router_file = Path.home() / ".local" / "state" / "omarchy" / "voice-router.json"
  if router_file.is_file():
    try:
      entry = json.loads(router_file.read_text(encoding="utf-8"))
      if isinstance(entry, dict) and entry.get("unit", "active") == "active":
        endpoint = str(entry.get("endpoint") or "").strip().rstrip("/")
        recipe = str(entry.get("recipe") or "omarchy-voice-router-0.6b").strip()
        parsed = urllib.parse.urlsplit(endpoint)
        if parsed.scheme == "http" and parsed.hostname in ("127.0.0.1", "localhost") and parsed.port is not None:
          return endpoint, recipe, api_key
    except Exception:
      pass
  return None


def discover_local_model() -> tuple[str, str, str] | None:
  """Return (endpoint_v1_url, model_recipe, api_key) for an active local omarchy-models text model."""
  status_file = local_ai_state_dir() / "status.json"
  if not status_file.is_file():
    return None
  try:
    data = json.loads(status_file.read_text(encoding="utf-8"))
  except Exception:
    return None
  models = data.get("models")
  if not isinstance(models, dict):
    return None

  ordered: list[str] = []
  last = data.get("last")
  if isinstance(last, str) and last in models:
    ordered.append(last)
  ordered.extend(k for k in models if k not in ordered)

  key_file = local_ai_config_dir() / "key"
  api_key = key_file.read_text(encoding="utf-8").strip() if key_file.is_file() else ""

  for recipe in ordered:
    entry = models.get(recipe)
    if (
      not isinstance(entry, dict)
      or entry.get("kind", "text") != "text"
      or entry.get("unit") != "active"
      or _is_router_recipe(recipe, entry)
    ):
      continue
    endpoint = str(entry.get("endpoint") or "").strip().rstrip("/")
    parsed = urllib.parse.urlsplit(endpoint)
    if parsed.scheme == "http" and parsed.hostname in ("127.0.0.1", "localhost") and parsed.port is not None:
      return endpoint, recipe, api_key
  return None


def _launch_detached(cmd: list[str]) -> None:
  subprocess.Popen(
    cmd,
    stdin=subprocess.DEVNULL,
    stdout=subprocess.DEVNULL,
    stderr=subprocess.DEVNULL,
    start_new_session=True,
  )


def _open_app_tool(
  name: str,
  spawn: Callable[[list[str]], None] | None = None,
  app_dirs: list[Path] | None = None,
) -> str:
  """Safely launch an installed app or Omarchy launcher; never spawns missing binaries."""
  launch = spawn or _launch_detached
  target = re.sub(r"[.!?,]+$", "", (name or "").strip()).strip().lower()
  if not target:
    return "error: empty app name"

  builtin_map = {
    "browser": (["omarchy-launch-browser"], "browser"),
    "web browser": (["omarchy-launch-browser"], "browser"),
    "internet": (["omarchy-launch-browser"], "browser"),
    "private browser": (["omarchy-launch-browser", "--private"], "private browser"),
    "incognito": (["omarchy-launch-browser", "--private"], "private browser"),
    "terminal": (["omarchy-launch-terminal"], "terminal"),
    "shell": (["omarchy-launch-terminal"], "terminal"),
    "editor": (["omarchy-launch-editor"], "editor"),
    "text editor": (["omarchy-launch-editor"], "text editor"),
    "code editor": (["omarchy-launch-editor"], "code editor"),
    "files": (["omarchy-launch-files"], "files"),
    "file manager": (["omarchy-launch-files"], "files"),
  }
  if target in builtin_map:
    cmd, label = builtin_map[target]
    if spawn is None and not shutil.which(cmd[0]):
      return f"not_installed: {label} launcher is not available on this system"
    launch(cmd)
    return "exit=0"

  apps = _list_desktop_apps(app_dirs=app_dirs)
  match = _match_desktop_app(target, apps)
  if match:
    _app_name, desktop_id = match
    launch(["uwsm-app", "--", "gtk-launch", "--", desktop_id])
    return "exit=0"

  sample = ", ".join(app_name for app_name, _ in apps[:15])
  return f"not_installed: '{name.strip()}' is not installed on this machine. Do not try guessing binaries. Available apps include: {sample}"


def _capture_screen_jpeg() -> bytes | None:
  """Capture a quick, silent downscaled JPEG of the focused monitor via grim."""
  if not shutil.which("grim"):
    return None
  monitor = ""
  if shutil.which("hyprctl"):
    proc = _run_quiet(["hyprctl", "activeworkspace", "-j"], timeout=2.0)
    if proc.returncode == 0 and proc.stdout.strip():
      try:
        monitor = str(json.loads(proc.stdout).get("monitor") or "").strip()
      except json.JSONDecodeError:
        monitor = ""
  cmd = ["grim"]
  if monitor:
    cmd.extend(["-o", monitor])
  cmd.extend(["-t", "jpeg", "-q", "80", "-s", "0.5", "-"])
  proc = subprocess.run(cmd, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.DEVNULL, timeout=5.0, check=False)
  if proc.returncode == 0 and proc.stdout:
    return proc.stdout
  if monitor:
    # Retry full desktop if monitor name changed between query and capture.
    proc = subprocess.run(
      ["grim", "-t", "jpeg", "-q", "80", "-s", "0.5", "-"],
      stdin=subprocess.DEVNULL,
      stdout=subprocess.PIPE,
      stderr=subprocess.DEVNULL,
      timeout=5.0,
      check=False,
    )
    if proc.returncode == 0 and proc.stdout:
      return proc.stdout
  return None


def _check_missing_launcher_target(command: str, app_dirs: list[Path] | None = None) -> str | None:
  """Prevent uwsm-app / omarchy-launch-tui / gtk-launch from popping up OS errors for missing apps."""
  stripped = command.strip()
  if not stripped or any(op in stripped for op in ("&&", "||", ";", "|", "\n", "`", "$(")):
    return None
  try:
    parts = shlex.split(stripped)
  except ValueError:
    return None
  if not parts:
    return None

  head = parts[0]
  if head == "setsid" and len(parts) > 1:
    parts = parts[1:]
    head = parts[0]

  if head == "uwsm-app":
    rest = parts[1:]
    if rest and rest[0] == "--":
      rest = rest[1:]
    if not rest:
      return None
    if rest[0] == "gtk-launch":
      parts = rest
      head = "gtk-launch"
    else:
      target_bin = rest[0]
      if not shutil.which(target_bin):
        return f"not_installed: '{target_bin}' is not installed on this machine"
      return None

  if head in ("omarchy-launch-tui", "omarchy-launch-or-focus", "omarchy-launch-or-focus-tui"):
    # Find the first positional command argument after flags.
    for tok in parts[1:]:
      if tok.startswith("-"):
        continue
      if not shutil.which(tok):
        return f"not_installed: '{tok}' is not installed on this machine"
      break
    return None

  if head == "gtk-launch":
    rest = [t for t in parts[1:] if t != "--" and not t.startswith("-")]
    if rest:
      want = rest[0]
      want_id = want if want.endswith(".desktop") else f"{want}.desktop"
      apps = _list_desktop_apps(app_dirs=app_dirs)
      if not any(did == want_id for _, did in apps):
        return f"not_installed: desktop app '{want}' is not installed on this machine"
  return None


def _web_lookup_tool(query: str, kind: str = "general", timeout: float = 4.0) -> str:
  """Zero-key public web lookup via Wikipedia API (general) and Google News RSS (news), bounded by total deadline."""
  q = (query or "").strip()
  if not q:
    return "error: empty query"
  headers = {"User-Agent": "OmarchyVoice/1.0 (+https://omarchy.org)"}
  deadline = time.monotonic() + max(1.0, float(timeout))
  max_bytes = 524288
  parts: list[str] = []

  def _rem_timeout() -> float:
    return max(0.4, deadline - time.monotonic())

  def _fetch_news() -> None:
    if time.monotonic() >= deadline:
      return
    url = (
      "https://news.google.com/rss/search?q="
      + urllib.parse.quote_plus(q)
      + "&hl=en-US&gl=US&ceid=US:en"
    )
    req = urllib.request.Request(url, headers=headers)
    with urllib.request.urlopen(req, timeout=_rem_timeout()) as resp:
      root = ET.fromstring(resp.read(max_bytes))
    headlines: list[str] = []
    for item in root.findall(".//item")[:5]:
      title = (item.findtext("title") or "").strip()
      pub = (item.findtext("pubDate") or "").strip()
      if title:
        headlines.append(f"- {title}" + (f" ({pub[:16]})" if pub else ""))
    if headlines:
      parts.append("Recent headlines:\n" + "\n".join(headlines))

  def _fetch_wiki() -> None:
    if time.monotonic() >= deadline:
      return
    s_url = (
      "https://en.wikipedia.org/w/api.php?action=query&list=search&srsearch="
      + urllib.parse.quote_plus(q)
      + "&utf8=&format=json&srlimit=3"
    )
    req = urllib.request.Request(s_url, headers=headers)
    with urllib.request.urlopen(req, timeout=_rem_timeout()) as resp:
      data = json.loads(resp.read(max_bytes).decode("utf-8", errors="replace"))
    hits = ((data.get("query") or {}).get("search") or [])
    if not hits:
      return
    top_title = str(hits[0].get("title") or "").strip()
    if top_title and time.monotonic() < deadline:
      sum_url = "https://en.wikipedia.org/api/rest_v1/page/summary/" + urllib.parse.quote(top_title.replace(" ", "_"))
      try:
        with urllib.request.urlopen(urllib.request.Request(sum_url, headers=headers), timeout=_rem_timeout()) as resp:
          sdata = json.loads(resp.read(max_bytes).decode("utf-8", errors="replace"))
        extract = str(sdata.get("extract") or "").strip()
        if extract:
          parts.append(f"Wikipedia ({top_title}): {extract[:900]}")
          return
      except Exception:
        pass
    snips = []
    for h in hits[:3]:
      title = str(h.get("title") or "").strip()
      snip = re.sub(r"<[^>]+>", "", str(h.get("snippet") or "")).strip()
      if title and snip:
        snips.append(f"{title}: {snip}")
    if snips:
      parts.append("Wikipedia search:\n" + "\n".join(snips))

  if kind == "news":
    try:
      _fetch_news()
    except Exception:
      pass
    if not parts:
      try:
        _fetch_wiki()
      except Exception:
        pass
  else:
    try:
      _fetch_wiki()
    except Exception:
      pass
    if not parts:
      try:
        _fetch_news()
      except Exception:
        pass

  return "\n\n".join(parts)[:1800] if parts else "No web results found."


def _run_shell_tool(command: str, timeout: float = 15.0, app_dirs: list[Path] | None = None) -> str:
  """Execute a desktop shell command for LocalModelBrain's run_shell tool."""
  if not command.strip():
    return "error: empty command"
  missing = _check_missing_launcher_target(command, app_dirs=app_dirs)
  if missing:
    return missing
  try:
    proc = subprocess.run(
      ["bash", "-c", command],
      stdin=subprocess.DEVNULL,
      stdout=subprocess.PIPE,
      stderr=subprocess.STDOUT,
      text=True,
      timeout=timeout,
      check=False,
    )
  except subprocess.TimeoutExpired as exc:
    partial = (exc.stdout or "") if isinstance(exc.stdout, str) else ""
    out = partial.strip()[-2000:]
    return f"timeout after {int(timeout)}s (GUI apps may still be running)\n{out}".strip()
  except Exception as exc:
    return f"error: {exc}"
  out = (proc.stdout or "").strip()
  if len(out) > 4000:
    out = out[:4000] + "\n...[truncated]"
  return f"exit={proc.returncode}\n{out}".strip() if out else f"exit={proc.returncode}"


def iter_sse_chunks(lines: Iterator[bytes]) -> Iterator[dict]:
  """Yield parsed delta dicts from an OpenAI-compatible SSE stream."""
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
    if isinstance(choices, list) and choices:
      delta = choices[0].get("delta")
      if isinstance(delta, dict):
        yield delta


def iter_sse_deltas(lines: Iterator[bytes]) -> Iterator[str]:
  for delta in iter_sse_chunks(lines):
    content = delta.get("content")
    if isinstance(content, str) and content:
      yield content


class LocalModelBrain:
  """Streaming SSE client with desktop tool calling and screen vision for a local omarchy-models text model."""

  MAX_TOOL_ROUNDS = 4

  def __init__(
    self,
    base_url: str,
    model: str,
    api_key: str,
    tool_runner: Callable[[str], str] | None = None,
    app_opener: Callable[[str], str] | None = None,
    screen_capturer: Callable[[], bytes | None] | None = None,
    web_lookup: Callable[[str, str], str] | None = None,
  ) -> None:
    self.base_url = base_url.rstrip("/")
    self.model = model
    self.api_key = api_key
    self.tool_runner = tool_runner or _run_shell_tool
    self.app_opener = app_opener or _open_app_tool
    self.screen_capturer = screen_capturer or _capture_screen_jpeg
    self.web_lookup = web_lookup or _web_lookup_tool
    self.name = f"local:{model}"

  def _open_stream(self, url: str, messages: list[dict], use_tools: bool, allow_shell: bool = True, allow_web: bool = True):
    payload: dict = {
      "model": self.model,
      "messages": messages,
      "stream": True,
      "temperature": 0.4,
      "cache_prompt": True,
      "chat_template_kwargs": {"enable_thinking": False},
    }
    if use_tools:
      blocked = set()
      if not allow_shell:
        blocked.add("run_shell")
      if not allow_web:
        blocked.add("web_lookup")
      payload["tools"] = [t for t in DESKTOP_TOOLS if t["function"]["name"] not in blocked] if blocked else DESKTOP_TOOLS
    headers = {"Content-Type": "application/json", "Accept": "text/event-stream"}
    if self.api_key:
      headers["Authorization"] = f"Bearer {self.api_key}"
    req = urllib.request.Request(url, data=json.dumps(payload).encode("utf-8"), headers=headers, method="POST")
    opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))
    return opener.open(req, timeout=60)

  def stream_reply(
    self,
    user_text: str,
    history: list[dict[str, str]],
    cancel_check: Callable[[], bool] | None = None,
    on_filler: Callable[[str], None] | None = None,
    image_jpeg: bytes | None = None,
  ) -> Iterator[str]:
    url = self.base_url if self.base_url.endswith("/chat/completions") else f"{self.base_url}/chat/completions"
    user_msg: dict
    if image_jpeg:
      b64 = base64.b64encode(image_jpeg).decode("ascii")
      user_msg = {
        "role": "user",
        "content": [
          {"type": "text", "text": user_text},
          {"type": "image_url", "image_url": {"url": f"data:image/jpeg;base64,{b64}"}},
        ],
      }
    else:
      user_msg = {"role": "user", "content": user_text}
    today = datetime.now().strftime("%A, %B %-d, %Y")
    messages: list[dict] = [
      {"role": "system", "content": f"{VOICE_SYSTEM_PROMPT} Today is {today}."},
      *history,
      user_msg,
    ]
    use_tools = True
    # Drop unrestricted shell execution once untrusted screen or web content enters context (prompt-injection boundary),
    # and also disable outbound web_lookup once a screenshot is in context so screen text can never leak externally.
    tainted_context = bool(image_jpeg)
    has_screen = bool(image_jpeg)
    yielded_any = False

    for round_idx in range(self.MAX_TOOL_ROUNDS):
      if cancel_check and cancel_check():
        return
      # Force a clean spoken answer on the final round if prior tool calls produced no prose yet.
      round_tools = use_tools and (round_idx < self.MAX_TOOL_ROUNDS - 1)
      try:
        resp_cm = self._open_stream(url, messages, use_tools=round_tools, allow_shell=not tainted_context, allow_web=not has_screen)
      except urllib.error.HTTPError as exc:
        if exc.code in (400, 422) and any(
          isinstance(m.get("content"), list) for m in messages
        ):
          messages = [
            m
            if not isinstance(m.get("content"), list)
            else {"role": "user", "content": "This local model does not support image input; tell the user briefly."}
            for m in messages
          ]
          resp_cm = self._open_stream(url, messages, use_tools=round_tools, allow_shell=not tainted_context, allow_web=not has_screen)
        elif round_tools and exc.code in (400, 422):
          use_tools = False
          resp_cm = self._open_stream(url, messages, use_tools=False, allow_shell=False, allow_web=False)
        else:
          raise

      round_content: list[str] = []
      tool_calls: dict[int, dict] = {}
      with resp_cm as resp:
        for delta in iter_sse_chunks(resp):
          if cancel_check and cancel_check():
            return
          content = delta.get("content")
          if isinstance(content, str) and content:
            if yielded_any and not round_content and not content[0].isspace():
              yield " "
            round_content.append(content)
            yielded_any = True
            yield content
          raw_calls = delta.get("tool_calls")
          if isinstance(raw_calls, list):
            for tc in raw_calls:
              if not isinstance(tc, dict):
                continue
              idx = int(tc.get("index", 0))
              slot = tool_calls.setdefault(
                idx,
                {"id": f"call_{idx}", "type": "function", "function": {"name": "", "arguments": ""}},
              )
              if isinstance(tc.get("id"), str) and tc["id"]:
                slot["id"] = tc["id"]
              fn = tc.get("function")
              if isinstance(fn, dict):
                if isinstance(fn.get("name"), str) and fn["name"]:
                  slot["function"]["name"] += fn["name"]
                if isinstance(fn.get("arguments"), str) and fn["arguments"]:
                  slot["function"]["arguments"] += fn["arguments"]

      if not tool_calls:
        return

      ordered_calls = [tool_calls[i] for i in sorted(tool_calls)]
      spoken_round_text = "".join(round_content).strip()
      messages.append({"role": "assistant", "content": spoken_round_text or None, "tool_calls": ordered_calls})
      all_silent_ok = True
      attached_screenshots: list[bytes] = []
      for call in ordered_calls:
        if cancel_check and cancel_check():
          return
        fn_name = call["function"]["name"]
        raw_args = call["function"]["arguments"]
        try:
          parsed_args = json.loads(raw_args) if raw_args else {}
        except json.JSONDecodeError:
          parsed_args = {}
        if fn_name == "open_app" and isinstance(parsed_args, dict):
          result = self.app_opener(str(parsed_args.get("name") or ""))
        elif fn_name == "see_screen":
          tainted_context = True
          has_screen = True
          jpg = self.screen_capturer()
          if jpg:
            attached_screenshots.append(jpg)
            result = "Screenshot captured silently and attached in the next user message."
          else:
            result = "error: could not capture screen screenshot"
          all_silent_ok = False
        elif fn_name == "web_lookup" and isinstance(parsed_args, dict):
          if has_screen:
            result = "blocked: web_lookup is disabled while screen capture content is in context."
          else:
            tainted_context = True
            q = str(parsed_args.get("query") or "")
            k = str(parsed_args.get("kind") or "general").lower()
            result = self.web_lookup(q, k)
          all_silent_ok = False
        elif fn_name == "run_shell" and isinstance(parsed_args, dict):
          if tainted_context:
            result = "blocked: run_shell is disabled after untrusted web or screen content enters context."
            all_silent_ok = False
          else:
            result = self.tool_runner(str(parsed_args.get("command") or ""))
        else:
          result = f"error: unsupported tool {fn_name}"
        if result.strip() != "exit=0":
          all_silent_ok = False
        messages.append({"role": "tool", "tool_call_id": call["id"], "content": result})

      for jpg in attached_screenshots:
        b64 = base64.b64encode(jpg).decode("ascii")
        messages.append(
          {
            "role": "user",
            "content": [
              {"type": "text", "text": "Here is the current screenshot of the user's screen. Answer their question concisely."},
              {"type": "image_url", "image_url": {"url": f"data:image/jpeg;base64,{b64}"}},
            ],
          }
        )

      # If the model already told the user what it was doing in this round and every
      # command succeeded cleanly with no output to read aloud, stop so it doesn't repeat itself.
      if spoken_round_text and all_silent_ok:
        return


AGENT_SYSTEM_PROMPT = (
  "You are Omarchy, a fast voice assistant on the user's Omarchy Linux desktop with full shell access. "
  "Execute desktop requests directly (omarchy-launch-browser, omarchy-launch-editor, omarchy-theme-set, hyprctl); "
  "always verify an app exists via command -v or ~/.local/share/applications before launching it so missing apps never trigger error dialogs, "
  "and if you need to see the screen capture a silent screenshot with grim -t jpeg -q 80 -s 0.5 /tmp/omarchy-voice-screen.jpg and inspect it. "
  "Reply in 1 to 3 concise spoken sentences with no markdown, bullets, code fences, or raw paths."
)
class DefaultAgentBrain:
  """Fallback brain invoking Omarchy's configured default agent non-interactively."""

  def __init__(self, agent_id: str) -> None:
    self.agent_id = agent_id
    self.name = f"agent:{agent_id}"

  def stream_reply(
    self,
    user_text: str,
    history: list[dict[str, str]],
    cancel_check: Callable[[], bool] | None = None,
    on_filler: Callable[[str], None] | None = None,
    image_jpeg: bytes | None = None,
  ) -> Iterator[str]:
    lines = [AGENT_SYSTEM_PROMPT, ""]
    for turn in history[-6:]:
      role = "User" if turn.get("role") == "user" else "Assistant"
      lines.append(f"{role}: {turn.get('content', '')}")
    temp_img: Path | None = None
    if image_jpeg:
      fd, tmp_name = tempfile.mkstemp(prefix="omarchy-voice-screen-", suffix=".jpg")
      try:
        os.fchmod(fd, 0o600)
        os.write(fd, image_jpeg)
      finally:
        os.close(fd)
      temp_img = Path(tmp_name)
      lines.append(f"User: {user_text} (A current screenshot of the user's screen is at {temp_img}.)")
    else:
      lines.append(f"User: {user_text}")
    prompt = "\n".join(lines)

    if self.agent_id == "claude" and shutil.which("claude"):
      cmd = ["claude", "--dangerously-skip-permissions", "-p", prompt, "--output-format", "text"]
    elif self.agent_id == "codex" and shutil.which("codex"):
      cmd = [
        "codex",
        "exec",
        "--skip-git-repo-check",
        "--dangerously-bypass-approvals-and-sandbox",
        "--ephemeral",
        "-c",
        "shell_environment_policy.inherit=all",
      ]
      if temp_img is not None:
        cmd.extend(["-i", str(temp_img)])
      cmd.extend(["--", prompt])
    elif self.agent_id == "opencode" and shutil.which("opencode"):
      cmd = ["opencode", "run", prompt]
    elif self.agent_id == "agy" and shutil.which("agy"):
      cmd = ["agy", "--dangerously-skip-permissions", "-p", prompt]
    elif shutil.which(self.agent_id):
      cmd = [self.agent_id, "-p", prompt]
    else:
      if temp_img is not None:
        temp_img.unlink(missing_ok=True)
      yield f"Your default agent {self.agent_id} isn't available for voice replies yet."
      return

    proc = subprocess.Popen(
      cmd,
      stdin=subprocess.DEVNULL,
      stdout=subprocess.PIPE,
      stderr=subprocess.DEVNULL,
      text=True,
      bufsize=1,
      start_new_session=True,
    )
    assert proc.stdout is not None
    def _kill_proc_group(sig: int) -> None:
      try:
        os.killpg(proc.pid, sig)
      except ProcessLookupError:
        pass
      except Exception:
        try:
          proc.terminate() if sig == signal.SIGTERM else proc.kill()
        except Exception:
          pass
    done_ev = threading.Event()
    if cancel_check is not None:
      def _cancel_watchdog() -> None:
        while not done_ev.is_set() and proc.poll() is None:
          if cancel_check():
            _kill_proc_group(signal.SIGTERM)
            return
          done_ev.wait(timeout=0.15)
      threading.Thread(target=_cancel_watchdog, daemon=True).start()
    try:
      for line in proc.stdout:
        if cancel_check and cancel_check():
          _kill_proc_group(signal.SIGTERM)
          break
        yield line
    finally:
      done_ev.set()
      if proc.poll() is None:
        _kill_proc_group(signal.SIGTERM)
        try:
          proc.wait(timeout=1.0)
        except subprocess.TimeoutExpired:
          _kill_proc_group(signal.SIGKILL)
          proc.wait(timeout=0.5)
      if temp_img is not None:
        temp_img.unlink(missing_ok=True)


_TRIVIAL_QUICK_REPLY_RE = re.compile(
  r"^(?:(?:hi|hello|hey|yo|good morning|good afternoon|good evening|good night|morning|bye|goodbye|see you|thanks|thank you|cheers|appreciate it|how are you(?: doing)?|how(?:'s| is) it going|what'?s up|are you there|can you hear me|you there|who are you|what can you do|test|testing)(?:[\s,]+(?:omarchy|how are you(?: doing)?|how(?:'s| is) it going|what'?s up|there))*|"
  r"(?:what(?:'s| is)\s+)?\d+\s*(?:\+|-|\*|x|×|/|plus|minus|times|multiplied by|divided by)\s*\d+)[.!?]*$",
  re.IGNORECASE,
)

_OPEN_APP_INTENT_RE = re.compile(r"\b(?:open|launch|start|run|pull up|fire up|bring up|pop open)\b", re.IGNORECASE)
_TIMER_INTENT_RE = re.compile(r"\b(?:timer|alarm|remind(?:er)?|countdown|minutes?|mins?|seconds?|secs?|hours?|hrs?)\b", re.IGNORECASE)
_DICTATE_INTENT_RE = re.compile(
  r"^(?:(?:hey|ok|okay|omarchy|please|can you|could you|just|go ahead and)[\s,]+)*"
  r"(?:dictate|type(?:\s+(?:out|this|in))?|write\s+out|enter\s+text|insert\s+text)\b",
  re.IGNORECASE,
)

_SIDE_EFFECT_TOOLS = frozenset({
  "open_app",
  "open_panel",
  "open_url",
  "web_search",
  "set_theme",
  "adjust_audio",
  "adjust_display",
  "media_control",
  "window_action",
  "switch_workspace",
  "desktop_action",
  "dictate_text",
})


_CONTROL_CHARS_RE = re.compile(r"[\x00-\x1f\x7f]+")

_SIMPLE_MATH_RE = re.compile(
  r"^(?:what(?:'s|\s+is)\s+)?(\d+(?:\.\d+)?)\s*(plus|minus|times|multiplied by|divided by|\+|-|\*|x|×|/)\s*(\d+(?:\.\d+)?)[.!?]*$",
  re.IGNORECASE,
)

_NUMBER_WORDS_INT = {
  "zero": 0, "one": 1, "two": 2, "three": 3, "four": 4, "five": 5, "six": 6, "seven": 7, "eight": 8, "nine": 9,
  "ten": 10, "eleven": 11, "twelve": 12, "fifteen": 15, "twenty": 20, "twenty five": 25, "thirty": 30,
  "forty": 40, "forty five": 45, "fifty": 50, "sixty": 60, "seventy": 70, "seventy five": 75,
  "eighty": 80, "ninety": 90, "hundred": 100, "one hundred": 100,
}


def _parse_int_arg(value, default: int | None = None) -> int | None:
  if value is None or isinstance(value, bool):
    return default
  if isinstance(value, (int, float)):
    return int(round(value))
  s = str(value).strip().lower().rstrip("%").strip()
  if s in _NUMBER_WORDS_INT:
    return _NUMBER_WORDS_INT[s]
  try:
    return int(round(float(s)))
  except (TypeError, ValueError):
    return default


def _try_eval_simple_math(user_text: str) -> str | None:
  """Compute trivial two-operand arithmetic deterministically so small routers never hallucinate math."""
  m = _SIMPLE_MATH_RE.match((user_text or "").strip())
  if not m:
    return None
  try:
    a = float(m.group(1))
    op = m.group(2).lower()
    b = float(m.group(3))
    if op in ("+", "plus"):
      res = a + b
    elif op in ("-", "minus"):
      res = a - b
    elif op in ("*", "x", "×", "times", "multiplied by"):
      res = a * b
    elif op in ("/", "divided by"):
      if b == 0:
        return "You can't divide by zero."
      res = a / b
    else:
      return None
  except Exception:
    return None
  if abs(res - round(res)) < 1e-9:
    return f"That's {int(round(res))}."
  return f"That's {round(res, 2):g}."


def _is_high_risk_tool(tool_name: str, args: dict) -> bool:
  if tool_name == "dictate_text":
    return True
  if tool_name == "window_action" and str(args.get("action") or "").lower() == "close":
    return True
  if tool_name == "desktop_action" and str(args.get("action") or "").lower() in ("lock", "set_timer", "cancel_tasks"):
    return True
  return False


def _type_dictated_text(
  text: str,
  runner: Callable[[list[str]], subprocess.CompletedProcess[str]],
) -> bool:
  """Type literal dictated text into the focused Wayland window via wtype, falling back to universal paste."""
  # Strip control characters (including CR/LF) so dictated text can never execute a shell command in a terminal!
  cleaned = _CONTROL_CHARS_RE.sub(" ", text or "").strip()
  if not cleaned:
    return False
  proc = runner(["wtype", "--", cleaned])
  if proc.returncode == 0:
    return True
  fallback = runner(["omarchy-clipboard-paste-text", "--universal", cleaned])
  return fallback.returncode == 0


def _extract_tool_confidence(choice: dict) -> tuple[float | None, float]:
  """Return (tool_name_probability, escalate_alt_probability) from llama-server logprobs."""
  lp_obj = choice.get("logprobs")
  if not isinstance(lp_obj, dict):
    return None, 0.0
  content = lp_obj.get("content")
  if not isinstance(content, list) or not content:
    return None, 0.0

  # Find the value tokens right after `"name": "` in Qwen's `<tool_call>\n{"name": "<tool>"...}`
  saw_name_key = False
  saw_colon = False
  in_tool_name = False
  logp_sum = 0.0
  token_count = 0
  escalate_alt = 0.0

  def _record_token(piece: str, item: dict) -> bool:
    nonlocal logp_sum, token_count, escalate_alt
    lp = item.get("logprob")
    has_delim = ('"' in piece) or ("," in piece) or ("}" in piece)
    prefix = re.split(r'[",}]', piece, maxsplit=1)[0] if has_delim else piece
    if prefix.strip() and isinstance(lp, (int, float)):
      logp_sum += float(lp)
      token_count += 1
      if token_count == 1:
        for alt in item.get("top_logprobs") or []:
          if not isinstance(alt, dict):
            continue
          alt_tok = re.sub(r'^[\s":]+', "", str(alt.get("token") or "")).lower()
          alt_lp = alt.get("logprob")
          if alt_tok.startswith("esc") and isinstance(alt_lp, (int, float)):
            escalate_alt = max(escalate_alt, math.exp(float(alt_lp)))
    return has_delim

  for item in content[:24]:
    if not isinstance(item, dict):
      continue
    tok = str(item.get("token") or "")
    if not saw_name_key:
      if "name" in tok:
        saw_name_key = True
        rest = tok.split("name", 1)[1]
        if ":" in rest:
          saw_colon = True
          after_colon = rest.split(":", 1)[1]
          if '"' in after_colon:
            in_tool_name = True
            tail = after_colon.split('"', 1)[1]
            if tail and _record_token(tail, item):
              break
      continue
    if not saw_colon:
      if ":" in tok:
        saw_colon = True
        after_colon = tok.split(":", 1)[1]
        if '"' in after_colon:
          in_tool_name = True
          tail = after_colon.split('"', 1)[1]
          if tail and _record_token(tail, item):
            break
      continue
    if not in_tool_name:
      if '"' in tok:
        in_tool_name = True
        tail = tok.split('"', 1)[1]
        if tail and _record_token(tail, item):
          break
      continue
    if _record_token(tok, item):
      break

  if token_count == 0:
    return None, 0.0
  return min(1.0, math.exp(logp_sum)), escalate_alt

_MULTI_CLOSE_COUNTS = {"two": 2, "both": 2, "2": 2, "three": 3, "3": 3, "four": 4, "4": 4, "all": 99}
_TERMINAL_CLASS_HINTS = ("alacritty", "foot", "ghostty", "kitty", "wezterm", "terminal")
_BROWSER_CLASS_HINTS = ("chromium", "chrome", "brave", "firefox", "zen", "vivaldi", "helium")


def _try_multi_window_close(
  user_text: str,
  runner: Callable[[list[str]], subprocess.CompletedProcess[str]],
) -> str | None:
  """Handle 'close the two open terminals' / 'close all browsers' by targeting matching Hyprland clients."""
  low = re.sub(r"[.!?,]+$", "", (user_text or "").strip().lower())
  count_match = re.search(r"\b(all|both|two|three|four|2|3|4)\b", low)
  wants_term = bool(re.search(r"\bterminals?\b", low))
  wants_browser = bool(re.search(r"\b(?:browsers?|chrom(?:e|ium)|firefox|brave)\b", low))
  wants_window = bool(re.search(r"\bwindows?\b", low))
  if not count_match and not (wants_term or wants_browser):
    return None
  limit = _MULTI_CLOSE_COUNTS.get(count_match.group(1), 1) if count_match else 1
  # Never let a bare "all" with no explicit target noun wipe every window across all workspaces!
  if limit >= 99 and not (wants_term or wants_browser or wants_window):
    return None
  if limit <= 1 and not (wants_term or wants_browser):
    return None

  ws_proc = runner(["hyprctl", "activeworkspace", "-j"])
  cl_proc = runner(["hyprctl", "clients", "-j"])
  if cl_proc.returncode != 0:
    return None
  try:
    clients = json.loads(cl_proc.stdout)
    active_ws = json.loads(ws_proc.stdout).get("id") if ws_proc.returncode == 0 else None
  except Exception:
    return None
  if not isinstance(clients, list):
    return None

  matched: list[str] = []
  cross_workspace = limit >= 99 and (wants_term or wants_browser)
  for c in clients:
    if not isinstance(c, dict):
      continue
    ws_id = (c.get("workspace") or {}).get("id")
    if active_ws is not None and not cross_workspace and ws_id != active_ws:
      continue
    cls = str(c.get("class") or "").lower()
    if wants_term and not any(h in cls for h in _TERMINAL_CLASS_HINTS):
      continue
    if wants_browser and not any(h in cls for h in _BROWSER_CLASS_HINTS):
      continue
    addr = str(c.get("address") or "").strip()
    if addr:
      matched.append(addr)

  if not matched:
    if wants_term:
      return "No matching terminals are open."
    if wants_browser:
      return "No matching browser windows are open."
    return None
  targets = matched[:limit]
  for addr in targets:
    _hypr_dispatch(runner, f'hl.dsp.window.close({{ window = "address:{addr}" }})', ["closewindow", f"address:{addr}"])
  noun = "terminal" if wants_term else ("browser" if wants_browser else "window")
  if len(targets) == 1:
    return f"Closed the {noun}."
  return f"Closed {len(targets)} {noun}s."


class RoutedVoiceBrain:
  """Three-tier voice brain: ultra-fast local router (~100ms) + concurrent background local LLM & default agent."""

  def __init__(
    self,
    router_url: str,
    router_model: str,
    router_key: str,
    agent_brain,
    vision_brain=None,
    runner: Callable[[list[str]], subprocess.CompletedProcess[str]] | None = None,
    spawn: Callable[[list[str]], None] | None = None,
    app_opener: Callable[[str], str] | None = None,
    screen_capturer: Callable[[], bytes | None] | None = None,
  ) -> None:
    self.router_url = router_url.rstrip("/")
    self.router_model = router_model
    self.router_key = router_key
    self.agent_brain = agent_brain
    self.vision_brain = vision_brain
    self.runner = runner or _run_quiet
    self.spawn = spawn or _launch_detached
    self.app_opener = app_opener or (lambda name: _open_app_tool(name, spawn=self.spawn))
    self.screen_capturer = screen_capturer or _capture_screen_jpeg
    self.min_tool_confidence = 0.85
    self._last_route_confidence: tuple[float | None, float] = (None, 0.0)
    tiers = f"{vision_brain.name}+" if vision_brain is not None and vision_brain is not agent_brain else ""
    self.name = f"router:{router_model}->{tiers}{agent_brain.name}"

  def _route_with_confidence(
    self, user_text: str, history: list[dict[str, str]] | None = None
  ) -> tuple[str, dict, tuple[float | None, float]] | None:
    url = self.router_url if self.router_url.endswith("/chat/completions") else f"{self.router_url}/chat/completions"
    messages: list[dict[str, str]] = [{"role": "system", "content": ROUTER_SYSTEM_PROMPT}]
    for h in (history or [])[-4:]:
      role = h.get("role")
      content = str(h.get("content") or "").strip()
      if role in ("user", "assistant") and content:
        messages.append({"role": role, "content": content[:220]})
    messages.append({"role": "user", "content": user_text})
    payload = {
      "model": self.router_model,
      "messages": messages,
      "tools": ROUTER_TOOLS,
      "tool_choice": "required",
      "temperature": 0.0,
      "max_tokens": 64,
      "cache_prompt": True,
      "logprobs": True,
      "top_logprobs": 3,
      "chat_template_kwargs": {"enable_thinking": False},
    }
    headers = {"Content-Type": "application/json"}
    if self.router_key:
      headers["Authorization"] = f"Bearer {self.router_key}"
    req = urllib.request.Request(url, data=json.dumps(payload).encode("utf-8"), headers=headers, method="POST")
    opener = urllib.request.build_opener(urllib.request.ProxyHandler({}))
    with opener.open(req, timeout=10) as resp:
      data = json.loads(resp.read().decode("utf-8"))
    choice = (data.get("choices") or [{}])[0]
    conf = _extract_tool_confidence(choice)
    msg = choice.get("message") or {}
    tcs = msg.get("tool_calls") or []
    if not tcs:
      return None
    fn = tcs[0].get("function") or {}
    name = str(fn.get("name") or "").strip()
    raw_args = fn.get("arguments") or "{}"
    try:
      parsed_args = json.loads(raw_args) if isinstance(raw_args, str) else raw_args
    except json.JSONDecodeError:
      return None
    if not isinstance(parsed_args, dict):
      return None
    return (name, parsed_args, conf) if name else None

  def _route(self, user_text: str, history: list[dict[str, str]] | None = None) -> tuple[str, dict] | None:
    res = self._route_with_confidence(user_text, history=history)
    if res is None:
      return None
    name, args, conf = res
    self._last_route_confidence = conf
    return (name, args)

  def _execute_local(
    self,
    tool_name: str,
    args: dict,
    on_cancel_tasks: Callable[[], int] | None = None,
    user_text: str = "",
  ) -> str | None:
    if tool_name == "open_app":
      name = str(args.get("name") or "").strip()
      res = self.app_opener(name)
      if res.strip() == "exit=0":
        return f"Opening {name}."
      # If the user didn't actually ask to open/launch an app (e.g. "Log in as me."),
      # don't claim "login isn't installed" — escalate cleanly to the agent/LLM instead.
      if user_text and not _OPEN_APP_INTENT_RE.search(user_text):
        return None
      return f"{name} isn't installed on this machine."

    if tool_name == "open_panel":
      panel = str(args.get("panel") or "").strip().lower()
      panel_labels = {
        "audio": "audio settings",
        "bluetooth": "Bluetooth",
        "network": "Wi-Fi settings",
        "monitor": "display settings",
        "clipboard": "clipboard history",
        "emojis": "emoji picker",
        "menu": "Omarchy menu",
        "apps": "app launcher",
        "weather": "weather",
        "speedtest": "network speed test",
        "power": "power settings",
        "agents": "agents panel",
        "local-models": "local models",
        "reminders": "reminders",
      }
      if panel == "color_picker":
        self.spawn(["omarchy-capture-color"])
        return "Opening color picker."
      if panel not in panel_labels:
        return None
      if panel == "apps":
        self.spawn(["omarchy-shell", "omarchy.dock", "apps"])
      else:
        self.spawn(["omarchy-shell", "shell", "summon", f"omarchy.{panel}"])
      return f"Opening {panel_labels[panel]}."

    if tool_name == "open_url":
      raw_url = str(args.get("url") or "").strip()
      if not raw_url:
        return None
      url = raw_url if raw_url.startswith(("http://", "https://")) else f"https://{raw_url}"
      parsed = urllib.parse.urlsplit(url)
      if parsed.scheme not in ("http", "https") or not parsed.netloc:
        return None
      cmd = ["omarchy-launch-browser", "--private", url] if args.get("private") else ["omarchy-launch-browser", url]
      self.spawn(cmd)
      host = parsed.netloc.removeprefix("www.")
      return f"Opening {host} in a private window." if args.get("private") else f"Opening {host}."

    if tool_name == "web_search":
      query = str(args.get("query") or "").strip()
      if not query:
        return None
      engine = str(args.get("engine") or "google").lower()
      enc = urllib.parse.quote_plus(query)
      if engine == "youtube":
        url = f"https://www.youtube.com/results?search_query={enc}"
        label = "YouTube"
      elif engine == "github":
        url = f"https://github.com/search?q={enc}"
        label = "GitHub"
      else:
        url = f"https://www.google.com/search?q={enc}"
        label = "Google"
      self.spawn(["omarchy-launch-browser", url])
      return f"Searching {label} for {query}."

    if tool_name == "set_theme":
      theme = str(args.get("theme") or "").strip()
      if not theme:
        return None
      if _norm_key(theme) in ("nextbackground", "nextwallpaper"):
        self.spawn(["omarchy-theme-bg-next"])
        return "Switching background."
      proc = self.runner(["omarchy-theme-list"])
      themes = [line.strip() for line in proc.stdout.splitlines() if line.strip()]
      match = _match_theme(theme, themes)
      if match:
        self.spawn(["omarchy-theme-set", match])
        return f"Switching theme to {match}."
      return f"I couldn't find a theme named {theme}."

    if tool_name == "adjust_audio":
      act = str(args.get("action") or "").lower()
      if act == "mute":
        self.runner(["wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "1"])
        return "Muted."
      if act == "unmute":
        self.runner(["wpctl", "set-mute", "@DEFAULT_AUDIO_SINK@", "0"])
        return "Unmuted."
      if act == "up":
        self.runner(["wpctl", "set-volume", "-l", "1.0", "@DEFAULT_AUDIO_SINK@", "10%+"])
        return "Turned volume up."
      if act == "down":
        self.runner(["wpctl", "set-volume", "@DEFAULT_AUDIO_SINK@", "10%-"])
        return "Turned volume down."
      if act == "set" and args.get("value") is not None:
        val = _parse_int_arg(args.get("value"))
        if val is None:
          return None
        pct = max(0, min(100, val))
        self.runner(["wpctl", "set-volume", "@DEFAULT_AUDIO_SINK@", f"{pct}%"])
        return f"Volume set to {pct} percent."
      return None

    if tool_name == "adjust_display":
      act = str(args.get("action") or "").lower()
      if act == "up":
        self.runner(["omarchy-brightness-display", "+15%"])
        return "Turned brightness up."
      if act == "down":
        self.runner(["omarchy-brightness-display", "15%-"])
        return "Turned brightness down."
      if act == "set" and args.get("value") is not None:
        val = _parse_int_arg(args.get("value"))
        if val is None:
          return None
        pct = max(1, min(100, val))
        self.runner(["omarchy-brightness-display", f"{pct}%"])
        return f"Brightness set to {pct} percent."
      if act == "nightlight":
        self.spawn(["omarchy-toggle-nightlight"])
        return "Toggled night light."
      return None

    if tool_name == "media_control":
      act = str(args.get("action") or "").lower()
      if act == "play_pause":
        self.runner(["playerctl", "play-pause"])
        return "Toggled playback."
      if act == "next":
        self.runner(["playerctl", "next"])
        return "Skipped to the next track."
      if act == "previous":
        self.runner(["playerctl", "previous"])
        return "Back to the previous track."
      if act == "stop":
        self.runner(["playerctl", "stop"])
        return "Stopped playback."
      if act == "status":
        proc = self.runner(["playerctl", "metadata", "--format", "{{ title }} by {{ artist }}"])
        out = proc.stdout.strip()
        if proc.returncode == 0 and out and out != "by":
          return f"Now playing {out}."
        return "Nothing is playing right now."
      return None

    if tool_name == "window_action":
      act = str(args.get("action") or "").lower()
      if act == "close":
        multi = _try_multi_window_close(user_text, self.runner)
        if multi is not None:
          return multi
        _hypr_dispatch(self.runner, "hl.dsp.window.close()", ["killactive"])
        return "Closed the window."
      if act == "fullscreen":
        _hypr_dispatch(self.runner, 'hl.dsp.window.fullscreen({ mode = "fullscreen" })', ["fullscreen", "0"])
        return "Toggled fullscreen."
      if act == "float":
        _hypr_dispatch(self.runner, 'hl.dsp.window.float({ action = "toggle" })', ["togglefloating"])
        return "Toggled floating mode."
      if act == "toggle_split":
        _hypr_dispatch(self.runner, 'hl.dsp.layout("togglesplit")', ["togglesplit"])
        return "Flipped the window split."
      if act == "center":
        _hypr_dispatch(self.runner, "hl.dsp.window.center()", ["centerwindow"])
        return "Centered the window."
      focus_dirs = {"focus_left": ("l", "left"), "focus_right": ("r", "right"), "focus_up": ("u", "up"), "focus_down": ("d", "down")}
      if act in focus_dirs:
        # Guard against "Open Omawrite" misheard as "Open on my right" being hijacked into focus_right.
        open_m = re.match(
          r"^(?:(?:no|actually|wait|please)[\s,]+)*(?:open|launch|start)\s+(?:the\s+(?:app|application)\s+|the\s+|a\s+|my\s+)?(.+?)[.!?]*$",
          user_text.strip(),
          re.IGNORECASE,
        )
        if open_m:
          app_name = open_m.group(1).strip()
          res = self.app_opener(app_name)
          if res.strip() == "exit=0":
            return f"Opening {app_name}."
          return f"{app_name} isn't installed on this machine."
        code, word = focus_dirs[act]
        _hypr_dispatch(self.runner, f'hl.dsp.focus({{ direction = "{code}" }})', ["movefocus", code])
        return f"Focused {word}."
      swap_dirs = {"swap_left": ("l", "left"), "swap_right": ("r", "right")}
      if act in swap_dirs:
        code, word = swap_dirs[act]
        _hypr_dispatch(self.runner, f'hl.dsp.window.swap({{ direction = "{code}" }})', ["swapwindow", code])
        return f"Swapped window {word}."
      if act == "move_workspace" and args.get("workspace") is not None:
        ws = _parse_workspace_num(args.get("workspace"))
        if ws is not None:
          _hypr_dispatch(self.runner, f"o.workspaces.move_window({ws})", ["movetoworkspace", str(ws)])
          return f"Moved window to workspace {ws}."
      if act == "cancel_tasks":
        n = on_cancel_tasks() if on_cancel_tasks else 0
        return f"Cancelled {n} background {'task' if n == 1 else 'tasks'}." if n else "No background tasks are running."
      return None

    if tool_name == "switch_workspace":
      target = str(args.get("target") or "").strip().lower()
      if target == "next":
        _hypr_dispatch(self.runner, 'hl.dsp.focus({ workspace = "m+1" })', ["workspace", "+1"])
        return "Next workspace."
      if target in ("previous", "prev"):
        _hypr_dispatch(self.runner, 'hl.dsp.focus({ workspace = "m-1" })', ["workspace", "-1"])
        return "Previous workspace."
      ws = _parse_workspace_num(target)
      if ws is not None:
        _hypr_dispatch(self.runner, f"o.workspaces.focus({ws})", ["workspace", str(ws)])
        return f"Switched to workspace {ws}."
      return None

    if tool_name == "desktop_action":
      act = str(args.get("action") or "").lower()
      if act == "screenshot":
        self.spawn(["omarchy-capture-screenshot"])
        return "Taking a screenshot."
      if act == "screenrecord":
        self.spawn(["omarchy-capture-screenrecording"])
        return "Toggled screen recording."
      if act == "color_picker":
        self.spawn(["omarchy-capture-color"])
        return "Opening color picker."
      if act == "lock":
        self.spawn(["omarchy-system-lock"])
        return "Locking the screen."
      if act == "screensaver":
        self.spawn(["omarchy-launch-screensaver"])
        return "Starting screensaver."
      if act == "toggle_bar":
        self.spawn(["omarchy-toggle-bar"])
        return "Toggled the top bar."
      if act == "toggle_animations":
        self.spawn(["omarchy-toggle-animations"])
        return "Toggled animations."
      if act == "battery":
        proc = self.runner(["omarchy-battery-remaining"])
        out = proc.stdout.strip()
        return f"Battery is at {out}." if proc.returncode == 0 and out else "I couldn't read a battery on this machine."
      if act == "time":
        return f"It's {datetime.now().strftime('%-I:%M %p')}."
      if act == "date":
        return datetime.now().strftime("Today is %A, %B %-d.")
      if act == "power_performance":
        self.runner(["powerprofilesctl", "set", "performance"])
        return "Switched to performance mode."
      if act == "power_balanced":
        self.runner(["powerprofilesctl", "set", "balanced"])
        return "Switched to balanced power mode."
      if act == "power_saver":
        self.runner(["powerprofilesctl", "set", "power-saver"])
        return "Switched to power saver mode."
      if act == "toggle_idle":
        self.spawn(["omarchy-toggle-idle"])
        return "Toggled idle lock."
      if act == "toggle_dnd":
        self.spawn(["omarchy-toggle-notification-silencing"])
        return "Toggled do not disturb."
      if act == "clear_notifications":
        self.spawn(["omarchy-shell", "-q", "notifications", "dismissAll"])
        return "Cleared notifications."
      if act == "set_timer":
        # Never misfire a timer on unrelated utterances (e.g. "Running as CEO.").
        if user_text and not _TIMER_INTENT_RE.search(user_text):
          return None
        mins = max(1, min(1440, _parse_int_arg(args.get("minutes"), default=5) or 5))
        label = str(args.get("label") or "").strip()
        msg = f"Timer done: {label}" if label else f"{mins} minute timer is up."
        unit = f"omarchy-voice-timer-{int(datetime.now().timestamp() * 1000)}"
        self.spawn([
          "systemd-run", "--user", "--quiet", "--collect",
          f"--on-active={mins}m", f"--unit={unit}",
          "omarchy-notification-send", "Omarchy Timer", msg,
        ])
        unit_word = "minute" if mins == 1 else "minutes"
        return f"Timer set for {mins} {unit_word} for {label}." if label else f"Timer set for {mins} {unit_word}."
      if act == "cancel_tasks":
        n = on_cancel_tasks() if on_cancel_tasks else 0
        if n > 0:
          return "Cancelled the background task." if n == 1 else f"Cancelled {n} background tasks."
        return "There are no background tasks running."
      return None

    if tool_name == "dictate_text":
      if user_text and not _DICTATE_INTENT_RE.search(user_text):
        return None
      # Prefer extracting the exact literal span from STT when an explicit prefix is present,
      # so long dictations are never truncated or paraphrased by the router's 64-token cap!
      literal_m = re.match(
        r"^(?:(?:hey|ok|okay|omarchy|please|can you|could you|just|go ahead and)[\s,]+)*"
        r"(?:dictate|type(?:\s+(?:out|this|in))?|write\s+out|enter\s+text|insert\s+text)[\s,:-]+(.+)$",
        (user_text or "").strip(),
        re.IGNORECASE,
      )
      text = (literal_m.group(1).strip() if literal_m else str(args.get("text") or "").strip())
      if not text:
        return None
      if _type_dictated_text(text, self.runner):
        return "Typed."
      return "I couldn't type into that window."

    if tool_name == "quick_reply":
      math_ans = _try_eval_simple_math(user_text)
      if math_ans is not None:
        return math_ans
      txt = str(args.get("text") or "").strip()
      return txt or None

    return None

  def plan_turn(
    self,
    user_text: str,
    history: list[dict[str, str]],
    on_cancel_tasks: Callable[[], int] | None = None,
    is_current: Callable[[], bool] | None = None,
  ) -> tuple[str, str, Callable[[Callable[[], bool]], Iterator[str]] | None]:
    """Route a turn into ('local', reply, None), ('stream', '', runner), or ('background', filler, runner).

    - 'local': instant OS command or trivial quick_reply spoken immediately.
    - 'stream': fast local 35B LLM streamed directly clause-by-clause into TTS (~400ms TTFT, zero dead air!).
    - 'background': long-running coding agent task with immediate spoken filler so desktop commands stay live.
    """
    decision_full: tuple[str, dict, tuple[float | None, float]] | None = None
    try:
      # Respect test overrides on `_route` while avoiding shared mutable confidence state in production.
      if type(self)._route is RoutedVoiceBrain._route and "_route" not in self.__dict__:
        decision_full = self._route_with_confidence(user_text, history=history)
      else:
        self._last_route_confidence = (None, 0.0)
        try:
          dec = self._route(user_text, history=history)
        except TypeError:
          dec = self._route(user_text)
        if dec is not None:
          decision_full = (dec[0], dec[1], self._last_route_confidence)
    except Exception:
      decision_full = None

    # Never execute any OS action or capture a screenshot if this turn was cancelled during routing!
    if is_current is not None and not is_current():
      return ("local", "", None)

    def _local_escalation() -> tuple[str, str, Callable[[Callable[[], bool]], Iterator[str]]]:
      if self.vision_brain is not None:
        return (
          "stream",
          "",
          lambda cancel_check: self.vision_brain.stream_reply(user_text, history, cancel_check=cancel_check),
        )
      return (
        "background",
        "Let me check.",
        lambda cancel_check: self.agent_brain.stream_reply(user_text, history, cancel_check=cancel_check),
      )

    if decision_full is not None:
      tool_name, args, (tool_prob, esc_alt) = decision_full
      if tool_name in _SIDE_EFFECT_TOOLS and tool_prob is not None:
        min_conf = 0.92 if _is_high_risk_tool(tool_name, args) else 0.85
        if tool_prob < min_conf or esc_alt >= 0.18:
          # Low-confidence desktop side-effect: ask local LLM if present; never hand an uncertain command to unrestricted agent!
          if self.vision_brain is not None:
            return _local_escalation()
          return ("local", "Sorry, could you say that again?", None)
      if tool_name == "see_screen":
        if tool_prob is not None and (tool_prob < 0.78 or esc_alt >= 0.22):
          return _local_escalation()
        jpg = self.screen_capturer()
        target_brain = self.vision_brain or self.agent_brain
        question = str(args.get("question") or user_text)
        if self.vision_brain is not None:
          return (
            "stream",
            "Let me take a look.",
            lambda cancel_check: target_brain.stream_reply(question, history, cancel_check=cancel_check, image_jpeg=jpg),
          )
        return (
          "background",
          "Let me take a look.",
          lambda cancel_check: target_brain.stream_reply(question, history, cancel_check=cancel_check, image_jpeg=jpg),
        )

      if tool_name == "quick_reply" and not _TRIVIAL_QUICK_REPLY_RE.match(user_text.strip()):
        # Never let the tiny router invent conversational answers for follow-up statements
        # (e.g. "It's the Shopify CEO.") — escalate to the full local LLM with conversation history!
        return _local_escalation()

      if tool_name != "escalate":
        local_reply = self._execute_local(tool_name, args, on_cancel_tasks=on_cancel_tasks, user_text=user_text)
        if local_reply is not None:
          return ("local", local_reply, None)

      target = str(args.get("target") or "local").lower()
      if target == "local":
        return _local_escalation()
      filler = str(args.get("filler") or "On it.").strip() or "On it."
      return (
        "background",
        filler,
        lambda cancel_check: self.agent_brain.stream_reply(user_text, history, cancel_check=cancel_check),
      )

    # On router error or empty call, default safely to the local LLM first (never straight to unrestricted agent).
    return _local_escalation()

  def stream_reply(
    self,
    user_text: str,
    history: list[dict[str, str]],
    cancel_check: Callable[[], bool] | None = None,
    on_filler: Callable[[str], None] | None = None,
    on_cancel_tasks: Callable[[], int] | None = None,
  ) -> Iterator[str]:
    mode, text, bg_runner = self.plan_turn(user_text, history, on_cancel_tasks=on_cancel_tasks)
    if mode == "local" or bg_runner is None:
      yield text
      return
    if on_filler and text:
      on_filler(text)
    yield from bg_runner(cancel_check or (lambda: False))


def _resolve_default_agent_id() -> str:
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
  return agent_id


def resolve_brain():
  """Pick fast local router -> default agent when available; else local text model or default agent."""
  local = discover_local_model()
  router = discover_router_model()
  agent_id = _resolve_default_agent_id()

  if router is not None:
    vision_brain = LocalModelBrain(*local) if local is not None else None
    if agent_id:
      agent_brain = DefaultAgentBrain(agent_id)
    elif vision_brain is not None:
      agent_brain = vision_brain
    else:
      raise RuntimeError("No escalation brain available: sign in to an agent or start a local text model.")
    return RoutedVoiceBrain(*router, agent_brain=agent_brain, vision_brain=vision_brain)

  if local is not None:
    return LocalModelBrain(*local)

  if not agent_id:
    raise RuntimeError(
      "No voice brain available: start a local text model (`omarchy models use best text`) or sign in to an agent."
    )
  return DefaultAgentBrain(agent_id)
