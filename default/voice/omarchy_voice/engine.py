"""Zero-config full-duplex Omarchy Voice engine: AEC + omarchy-local-ai + Brain + barge-in."""

from __future__ import annotations

from collections import deque
from contextlib import contextmanager
import fcntl
from functools import partial
import io
from itertools import chain
import json
import os
from pathlib import Path
import queue
import re
import secrets
import shutil
import signal
import subprocess
import sys
import threading
import time
import unicodedata
from typing import Callable, Iterable, Iterator
import wave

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
from .brain import (
  DefaultAgentBrain,
  LocalModelBrain,
  PreferredVoiceBrain,
  RoutedVoiceBrain,
  SpokenProseChunker,
  _resolve_default_agent_id,
  answering_agent,
  _voice_recipes,
  active_local_models,
  has_dictate_intent,
  resolve_brain,
  try_local_reflex,
  voice_model_status,
)
from .brain_settings import BrainPreference, api_key
from .client import (
  ModelHold,
  VoiceAPIClient,
  VoiceEndpoint,
  VoiceServerBusy,
  discover_voice_model,
  ensure_voice_model_running,
  installed_voice_languages,
)
from .destructive import Confirmation, accepts_answer, display_command, question
from .language import (
  desktop_language, is_local_stop_phrase, known_language, language_code, language_matches,
  locale_settings, normalize_spoken_command, voice_phrase,
)
from . import conversation, speech
from .preview import PreviewSpeechClient, VoiceTurnPreview
from .voice_setup import (
  VoiceUnavailable, best_voice, install_wallets, notify, notify_installing, offer_first_setup, recommended_voice,
  replace_setup_notification, send_offer, setup_with_notifications,
)

SAMPLE_RATE = 16000
FRAME_MS = 32
FRAME_SAMPLES = SAMPLE_RATE * FRAME_MS // 1000
VAD_THRESHOLD = 0.50
MIN_SPEECH_FRAMES = 3
MIN_SILENCE_SECS = 0.55
PREVIEW_SILENCE_FRAMES = 7
MAX_SILENCE_SECS = 1.35
BARGE_IN_FRAMES = 4
SPEAKER_BARGE_IN_FRAMES = 5
SPEAKER_BARGE_IN_VAD = 0.78
SPEAKER_BARGE_IN_RMS = 0.015
MIC_PREAMP_GAIN = 4.0
POST_SPEECH_GUARD_SECS = 0.60
CONFIRMATION_TIMEOUT = 10.0
CONFIRMATION_UTTERANCE_LIMIT = 4.0
ONCE_TURN_TIMEOUT = 120.0
SELF_ECHO_WINDOW_SECS = 3.5
ACK_LOOP_WINDOW_SECS = 15.0
STITCH_WINDOW_SECS = 4.5
SMART_TURN_THRESHOLD = 0.72
VOICE_PRESETS = ("woman", "man")
VOICE_ALIASES = {
  "woman": "woman", "female": "woman", "lady": "woman", "her": "woman", "she": "woman",
  "man": "man", "male": "man", "guy": "man", "him": "man", "he": "man",
}
DEFAULT_VOICE = "woman"
DEFAULT_SPEED = 1.08
DEFAULT_EFFECT = "halo"
BUILTIN_EFFECTS = ("halo", "ribbons")
_PLUGIN_NAME_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9_-]{0,31}$")
MAX_UTTERANCE_SECS = 15.0
IDLE_TIMEOUT_SECS = 45
MAX_HISTORY_TURNS = 8
AGENT_FILLER_DELAY_SECS = 0.25
LOCAL_FILLER_DELAY_SECS = 1.15

_VOICE_SWITCH_RE = re.compile(
  r"^(?:(?:hey|hi|ok|okay|omarchy|please|can you|could you)\s+)*"
  r"(?:switch|change|set|use|pick|choose)(?:\s+(?:your|the|my))?\s+"
  r"(?:voice\s+(?:to\s+)?(?:the\s+|a\s+)?|"
  r"(?:the\s+|a\s+)?)"
  r"(woman|female|lady|man|male|guy)(?:\s+voice)?[.!?]*$",
  re.IGNORECASE,
)

_NORM_WORDS_RE = re.compile(r"[a-z0-9']+")

_ASSISTANT_ONLY_ECHO_ACKS = frozenset({
  "glad to help",
  "happy to help",
  "standing by",
  "here if you need me",
  "ready when you are",
  "you're welcome",
  "youre welcome",
  "anytime",
  "no problem",
  "of course",
  "my pleasure",
  "all set",
})

_NOISE_INTERJECTIONS = frozenset({
  "mm",
  "mmm",
  "uh",
  "um",
  "hmm",
  "hm",
  "ah",
  "eh",
  "oh",
  "mhm",
  "mm hmm",
  "uh huh",
})

_PASSIVE_ACK_PHRASES = _ASSISTANT_ONLY_ECHO_ACKS | _NOISE_INTERJECTIONS | frozenset({
  "got it",
  "ok",
  "okay",
  "alright",
  "all right",
  "right",
  "sure",
  "yeah",
  "yep",
  "yup",
  "cool",
  "nice",
  "great",
  "good",
  "thanks",
  "thank you",
  "cheers",
  "sounds good",
})


_SESSION_STOP_PHRASES = frozenset({
  "stop",
  "stop listening",
  "stop voice",
  "stop session",
  "stop dialogue",
  "end session",
  "end dialogue",
  "end voice",
  "close voice",
  "exit voice",
  "quit voice",
  "turn off voice",
  "goodbye",
  "bye",
  "bye bye",
  "that's all",
  "thats all",
})

_STOP_PREFIX_WORDS = frozenset({"ok", "okay", "hey", "omarchy", "please"})


def _wants_new_conversation(language: str, text: str) -> bool:
  words = re.sub(r"^(?:(?:ok|okay|hey|omi|please)\b\W*)+", "", normalize_spoken_command(text))
  return words in voice_phrase(language, "voice.newConversationPhrases").split("|")


def _is_session_stop_phrase(text: str) -> bool:
  """Return True when the utterance is a standalone command to end the voice session."""
  words = _norm_phrase(text).split()
  while words and words[0] in _STOP_PREFIX_WORDS:
    words.pop(0)
  return bool(words) and " ".join(words) in _SESSION_STOP_PHRASES


def _norm_phrase(text: str, language: str = "en") -> str:
  if language.split("-")[0] == "en":
    return " ".join(_NORM_WORDS_RE.findall((text or "").lower()))
  normalized = unicodedata.normalize("NFC", text or "").casefold()
  words = "".join(
    char if unicodedata.category(char)[0] in "LMN" or char == "'" else " "
    for char in normalized
  )
  return " ".join(words.split())


_CORRECTION_STARTERS = frozenset({"no", "nope", "wait", "actually", "not", "stop", "cancel"})


def _is_self_echo(user_text: str, last_spoken: str, elapsed_secs: float, language: str = "en") -> bool:
  """Detect when STT picked up an acoustic echo of what the assistant just said."""
  if not last_spoken or elapsed_secs < 0 or elapsed_secs > SELF_ECHO_WINDOW_SECS:
    return False
  u = _norm_phrase(user_text, language)
  a = _norm_phrase(last_spoken, language)
  if not u or not a:
    return False
  u_list = u.split()
  # Never swallow explicit user corrections (e.g. "No, workspace three." after "Switched to workspace three.").
  if u_list and u_list[0] in _CORRECTION_STARTERS:
    return False
  if u == a:
    return True
  if language.split("-")[0] in {"ja", "th", "zh"}:
    fragment = u.replace(" ", "")
    if not fragment.isascii() and len(fragment) >= 8 and fragment in a.replace(" ", ""):
      return True
  # Avoid dropping short repeated commands like "volume up" inside "Turned volume up."
  if len(u_list) >= 3 and u in a:
    return True
  # Word overlap can erase a localized negation. Localized echoes need a matching phrase.
  if language.split("-")[0] != "en":
    return False
  u_words = set(u_list)
  a_words = set(a.split())
  overlap = len(u_words & a_words)
  if len(u_words) >= 3 and (overlap / len(u_words)) >= 0.80:
    return True
  return False


_DANGLING_END_WORDS = frozenset({
  "um", "uh", "er", "and", "or", "but", "that", "which", "who", "whose",
  "where", "when", "with", "about", "of", "to", "for", "from", "in", "on",
  "at", "by", "as", "the", "a", "an", "my", "your", "his", "her", "their",
  "is", "are", "was", "were", "has", "have", "had", "does", "did", "will",
  "would", "could", "should", "can",
})

_NON_CONTINUATION_STARTERS = frozenset({
  "open", "close", "go", "switch", "move", "set", "turn", "mute", "unmute",
  "pause", "resume", "play", "next", "previous", "stop", "cancel", "lock",
  "take", "dictate", "type", "what", "who", "where", "when", "why", "how",
  "can", "could", "please", "hey", "hi", "hello", "thanks", "thank", "yes",
  "no", "ok", "okay", "never", "nevermind", "forget", "sorry", "shut",
  "1", "2", "3", "4", "5", "6", "7", "8", "9", "10",
  "one", "two", "three", "four", "five", "six", "seven", "eight", "nine", "ten",
})

_CLAUSE_STARTERS = frozenset({"that", "which", "who", "what", "how", "why", "where", "when"})


def _looks_like_incomplete_clause(text: str) -> bool:
  """Detect when end-of-turn fired during a mid-sentence thinking pause."""
  raw = (text or "").strip()
  if not raw or raw.endswith(("?", "!")):
    return False
  words = _NORM_WORDS_RE.findall(raw.lower())
  if not words:
    return False
  if words[-1] in _DANGLING_END_WORDS:
    return True
  # STT omits terminal punctuation when prosody cuts off mid-clause (e.g. "...companies that Elon Musk").
  if not raw.endswith(".") and len(words) >= 5 and any(w in _CLAUSE_STARTERS for w in words):
    return True
  return False


def _is_stitchable_continuation(text: str) -> bool:
  """Return True if a short follow-up looks like the tail half of an interrupted sentence."""
  words = _NORM_WORDS_RE.findall((text or "").lower())
  if not (1 <= len(words) <= 8):
    return False
  if words[0] in _NON_CONTINUATION_STARTERS:
    return False
  return True


def _is_ack_loop(user_text: str, last_spoken: str, elapsed_secs: float) -> bool:
  """Prevent infinite 'Glad to help' / 'Got it' / 'Standing by' acknowledgement loops and noise grunts."""
  u = _norm_phrase(user_text)
  if not u:
    return True
  if u in _ASSISTANT_ONLY_ECHO_ACKS or u in _NOISE_INTERJECTIONS:
    return True
  if u not in _PASSIVE_ACK_PHRASES:
    return False
  a = _norm_phrase(last_spoken)
  if a and elapsed_secs <= ACK_LOOP_WINDOW_SECS and (a in _PASSIVE_ACK_PHRASES or any(p in a for p in _ASSISTANT_ONLY_ECHO_ACKS)):
    return True
  if elapsed_secs <= 5.0 and u in ("got it", "ok", "okay", "yeah", "yep", "yup", "right", "alright", "all right"):
    return True
  return False


def voice_config_path() -> Path:
  xdg = os.environ.get("XDG_CONFIG_HOME", "").strip()
  base = Path(xdg) if (xdg and os.path.isabs(xdg)) else (Path.home() / ".config")
  return base / "omarchy" / "voice.json"


def normalize_voice_name(raw: str) -> str:
  cleaned = (raw or "").strip()
  if not cleaned:
    return DEFAULT_VOICE
  if find_voice_plugin(cleaned) is not None:
    return cleaned
  return VOICE_ALIASES.get(cleaned.lower(), cleaned)


def _load_voice_config() -> dict:
  path = voice_config_path()
  try:
    if path.is_file():
      data = json.loads(path.read_text(encoding="utf-8"))
      if isinstance(data, dict):
        return data
  except Exception:
    pass
  return {}


@contextmanager
def _voice_preferences():
  path = voice_config_path()
  path.parent.mkdir(parents=True, exist_ok=True)
  with path.with_suffix(".lock").open("a") as lock:
    fcntl.flock(lock, fcntl.LOCK_EX)
    data = _load_voice_config()
    previous = data.copy()
    yield data
    if data != previous:
      _atomic_write_json(path, data)


def _save_voice_pref(key: str, value) -> None:
  with _voice_preferences() as data:
    data[key] = value


def voice_language() -> str:
  return language_code(_load_voice_config().get("language")) or desktop_language(voice_config_path().parent)


def _session_voice() -> tuple[str, VoiceEndpoint | None]:
  configured = language_code(_load_voice_config().get("language"))
  if configured:
    return configured, discover_voice_model(configured)
  language = desktop_language(voice_config_path().parent)
  if language.split("-")[0] == "en":
    return language, discover_voice_model(language)
  preferred_local = discover_voice_model(language, allow_remote=False)
  if preferred_local is not None:
    return language, preferred_local
  # A desktop locale change must not move microphone processing off this machine.
  english_local = discover_voice_model("en", allow_remote=False)
  if english_local is not None:
    return "en", english_local
  preferred = discover_voice_model(language)
  if preferred is None and (english := discover_voice_model("en")) is not None:
    return "en", english
  return language, preferred


def session_language() -> str:
  return _session_voice()[0]


def offer_voice_install(language: str = "", *, check_best: bool = False) -> None:
  try:
    current = voice_language()
    language = language or current
    installed = list(installed_voice_languages())
    if not installed or (not check_best and any(language_matches(codes, language) for codes in installed)):
      return
    if language in _load_voice_config().get("voice_offers", {}):
      return
    recommendation = recommended_voice(language)
    if recommendation is None:
      return

    with _voice_preferences() as data:
      offers = data.get("voice_offers", {})
      if voice_language() != current or language in offers:
        return
      token = secrets.token_hex(16)
      if send_offer(language, recommendation, token):
        data["voice_offers"] = {**offers, language: token}
  except Exception as exc:
    # Catalog and notification failures must not interrupt Voice.
    _vlog("install_offer_failed", error=type(exc).__name__)


def _first_voice_language() -> str:
  """Pick a language Omi can use, or say why this machine can't run it."""
  language = voice_language()
  candidates = [language]
  # An explicit language never falls back, so an English model wouldn't start Voice there.
  if not language_code(_load_voice_config().get("language")) and language.split("-")[0] != "en":
    candidates.append("en")
  reason = ""
  for candidate in candidates:
    try:
      best_voice(candidate)
    except VoiceUnavailable as exc:
      reason = reason or str(exc)
      continue
    except Exception as exc:
      # Let setup itself run into, and report, whatever is wrong with the catalog.
      _vlog("voice_lookup_failed", error=type(exc).__name__)
    return candidate
  notify(voice_phrase(language, "voice.machineUnsupported"), reason, options=("-u", "critical"))
  return ""


@contextmanager
def _first_setup():
  """Whether no other first setup is running; none can start meanwhile."""
  rdir = runtime_dir()
  rdir.mkdir(parents=True, exist_ok=True)
  with (rdir / "setup.lock").open("a") as lock:
    try:
      fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
      yield False
    else:
      yield True


def first_setup_running() -> bool:
  """Whether the first setup is still at it, which a start then says: the voice may be there before what answers."""
  with _first_setup() as idle:
    if not idle:
      language = voice_language()
      recipe = next(iter(_voice_recipes(voice_model_status())), None)
      if recipe and _session_voice()[1] is not None:
        _notify_brain_download(language, recipe, repeat=True)
      else:
        notify_installing(language, repeat=True)
  return not idle


def _notify_brain_download(language: str, recipe: str, *, repeat: bool = False) -> None:
  replace_setup_notification(
    voice_phrase(language, "voice.settingUp"), voice_phrase(language, "voice.brainDownloading", recipe),
    repeat=repeat, options=("--transient",),
  )


def set_up_first_voice(accepted: str = "") -> int:
  """Ask first. A sticky offer can outlive a language change or a setup done elsewhere."""
  with _first_setup() as mine:
    if not mine:
      if not accepted:
        notify_installing(voice_language(), repeat=True)
      return 0
    if accepted and _session_voice()[1] is not None:
      return 0
    language = _first_voice_language()
    if not language:
      return 1
    if language != accepted:
      offer_first_setup(language)
      return 0
    install_wallets(language)
    return setup_with_notifications(language, finish=lambda: _set_up_brain(language))


def _set_up_brain(language: str) -> str:
  """Download the model that answers, if it's to be one on this machine. Without it an agent answers, and where there is none
  this says what is missing."""
  status = voice_model_status()
  recipe = next(iter(_voice_recipes(status)), None)
  model = (status.get("models") or {}).get(recipe)
  if recipe and (not model or model.get("unit") == "installing") and load_brain_preference().route == "local":
    _notify_brain_download(language, recipe)
    done = subprocess.run(["omarchy-local-ai", "use", "--for-voice", recipe], stdin=subprocess.DEVNULL, capture_output=True, text=True)
    if done.returncode and not _resolve_default_agent_id():
      status = voice_model_status()
      models = status.get("models") or {}
      if any(active_local_models(status)) or any(
        (models.get(rid) or {}).get("unit") in ("inactive", "activating") for rid in _voice_recipes(status) if rid != recipe
      ):
        return ""
      return (done.stderr.strip().splitlines() or [voice_phrase(language, "voice.brainUnavailable")])[-1]
  return ""


def explain_not_ready(report: dict) -> None:
  """Voice starts from a hotkey, so say on the desktop what keeps it from starting."""
  if report["voice_model"] is None:
    if any(installed_voice_languages()):
      offer_voice_install()
    else:
      set_up_first_voice()
  elif not report["brain_ready"]:
    language = voice_language()
    notify(voice_phrase(language, "voice.modelMissing"), voice_phrase(language, "voice.brainUnavailable"))


def respond_to_voice_offer(language: str, token: str, *, install: bool) -> int:
  installing = f"installing:{token}"
  with _voice_preferences() as data:
    offers = data.get("voice_offers", {})
    if not token or offers.get(language) != token:
      return 0
    data["voice_offers"] = {**offers, language: installing if install else ""}
  if not install:
    return 0
  try:
    return setup_with_notifications(language)
  finally:
    with _voice_preferences() as data:
      offers = data.get("voice_offers", {})
      if offers.get(language) == installing:
        data["voice_offers"] = {code: offer for code, offer in offers.items() if code != language}


def finish_voice_setup() -> None:
  with _voice_preferences() as data:
    offers = data.get("voice_offers", {})
    if offers:
      installed = list(installed_voice_languages())
      data["voice_offers"] = {
        code: offer for code, offer in offers.items()
        if not any(language_matches(codes, code) for codes in installed)
      }
  clean_up_voices()


def save_voice_language(value: str) -> str:
  language = "auto" if value == "auto" else language_code(value)
  if language != "auto" and not known_language(language):
    raise ValueError("Choose an Omarchy language code, such as da or en, or auto.")
  with _voice_preferences() as data:
    desktop = desktop_language(voice_config_path().parent)
    previous = language_code(data.get("language")) or desktop
    spoken_language = desktop if language == "auto" else language
    data["language"] = language
    _remember_voice_switch(data, previous, spoken_language)
  if previous != spoken_language:
    offer_voice_install(check_best=True)
  clean_up_voices()
  return language


def _has_departing_voices(previous: str, language: str) -> bool:
  return previous != language and any(
      language_matches(codes, previous) and not language_matches(codes, language)
      for codes in installed_voice_languages()
  )


def _remember_voice_switch(data: dict, previous: str, language: str) -> None:
  if previous != language:
    data.pop("voice_offers", None)
  if _has_departing_voices(previous, language):
    data["voice_cleanup"] = list(dict.fromkeys([*data.get("voice_cleanup", []), previous]))


def desktop_voice_language_changed(previous: str) -> None:
  with _voice_preferences() as data:
    if language_code(data.get("language")):
      return
    _remember_voice_switch(data, previous, desktop_language(voice_config_path().parent))
  offer_voice_install(check_best=True)
  clean_up_voices()


def clean_up_voices() -> None:
  with _voice_preferences() as data:
    pending = data.get("voice_cleanup", [])
    if not pending:
      return
    language = language_code(data.get("language")) or desktop_language(voice_config_path().parent)
    if not any(language_matches(codes, language) for codes in installed_voice_languages()):
      return
    for previous in pending:
      if _has_departing_voices(previous, language):
        subprocess.run(
          ["omarchy-models", "remove", "--switch-voice-language", previous, language],
          stdin=subprocess.DEVNULL, check=True,
        )
    remaining = [previous for previous in pending if _has_departing_voices(previous, language)]
    if remaining:
      data["voice_cleanup"] = remaining
    else:
      data.pop("voice_cleanup", None)


def load_brain_preference() -> BrainPreference:
  return BrainPreference.load(_load_voice_config().get("brain"))


def save_brain_preference(preference: BrainPreference) -> None:
  _save_voice_pref("brain", str(preference))


def load_voice_preference() -> str:
  raw = _load_voice_config().get("voice")
  return normalize_voice_name(str(raw)) if raw else DEFAULT_VOICE


def save_voice_preference(voice: str) -> str:
  chosen = normalize_voice_name(voice)
  _save_voice_pref("voice", chosen)
  return chosen


def load_confirm_destructive_actions() -> bool:
  return _load_voice_config().get("confirm_destructive_actions") is not False


def save_confirm_destructive_actions(enabled: bool) -> None:
  _save_voice_pref("confirm_destructive_actions", enabled)


def voice_effects_dir() -> Path:
  return voice_config_path().parent / "voice" / "effects"


def voice_plugins_dir() -> Path:
  return voice_config_path().parent / "voice" / "voices"


def find_voice_plugin(voice: str) -> Path | None:
  """Return an executable user TTS plugin in ~/.config/omarchy/voice/voices/<name>, if present."""
  cleaned = (voice or "").strip()
  if not _PLUGIN_NAME_RE.match(cleaned):
    return None
  candidate = voice_plugins_dir() / cleaned
  if candidate.is_file() and os.access(candidate, os.X_OK):
    return candidate
  return None


def voice_plugin_speaks(plugin: Path, language: str) -> bool:
  try:
    declared = plugin.with_name(plugin.name + ".languages").read_text(encoding="utf-8")
  except FileNotFoundError:
    return language_matches(("en",), language or "en")
  except (OSError, UnicodeError):
    return False
  languages = tuple(filter(None, map(language_code, declared.split())))
  return language_matches(languages, language or "en")


def list_voice_plugins() -> list[str]:
  plugins: list[str] = []
  pdir = voice_plugins_dir()
  if pdir.is_dir():
    for entry in sorted(pdir.iterdir()):
      if entry.is_file() and os.access(entry, os.X_OK) and _PLUGIN_NAME_RE.match(entry.name):
        plugins.append(entry.name)
  return plugins


def list_available_voices() -> list[str]:
  voices = list(VOICE_PRESETS)
  seen = {v.lower() for v in voices}
  for plugin in list_voice_plugins():
    if plugin.lower() not in seen:
      voices.append(plugin)
      seen.add(plugin.lower())
  _, endpoint = _session_voice()
  if endpoint is not None and endpoint.unit == "active":
    client = VoiceAPIClient(endpoint)
    try:
      props = client.connect()
      for name in props.get("voices") or []:
        if isinstance(name, str) and name.strip() and name.strip().lower() not in seen:
          voices.append(name.strip())
          seen.add(name.strip().lower())
    except Exception:
      pass
    finally:
      client.close()
  return voices


def _decode_plugin_audio(raw: bytes, default_sr: int = 24000) -> tuple[bytes, int]:
  if not raw:
    return b"", default_sr
  if len(raw) >= 12 and raw[:4] == b"RIFF" and raw[8:12] == b"WAVE":
    with wave.open(io.BytesIO(raw), "rb") as wf:
      sr = wf.getframerate()
      width = wf.getsampwidth()
      ch = wf.getnchannels()
      if width != 2 or ch < 1 or sr <= 0:
        raise RuntimeError(f"voice plugin returned unsupported WAV ({width * 8}-bit, {ch}ch, {sr}Hz)")
      frames = wf.readframes(wf.getnframes())
    if ch == 1:
      return frames, sr
    # Downmix interleaved s16le channels to mono without external deps.
    import array
    samples = array.array("h")
    samples.frombytes(frames[: len(frames) - (len(frames) % (2 * ch))])
    mono = array.array("h", (sum(samples[i : i + ch]) // ch for i in range(0, len(samples), ch)))
    return mono.tobytes(), sr
  usable = len(raw) - (len(raw) % 2)
  return raw[:usable], default_sr


def synthesize_speech(
  client,
  text: str,
  voice: str,
  speed: float = DEFAULT_SPEED,
  cancel_check: Callable[[], bool] | None = None,
  language: str = "",
) -> tuple[bytes | Iterator[bytes], int]:
  """Synthesize via a user voice plugin if installed for `voice`, else with Omi's own voice, else via the local voice server."""
  cleaned = text.strip()
  if not cleaned:
    return b"", 24000
  plugin = find_voice_plugin(voice)
  if plugin is not None and not voice_plugin_speaks(plugin, language):
    voice, plugin = DEFAULT_VOICE, None
  if plugin is None:
    if speech.speaks(voice, language):
      return speech.stream(cleaned, voice, cancel_check), speech.SAMPLE_RATE
    if client is None:
      return b"", 24000
    kwargs = {"language": language} if language else {}
    pcm, rate = client.synthesize(cleaned, voice=voice, speed=speed, **kwargs)
    if not isinstance(rate, int) or rate <= 0 or len(pcm) % 2:
      return pcm, rate
    # Kokoro can prepend hundreds of milliseconds of silence. Keep 40 ms of
    # pre-roll and remove only whole, zero-valued samples.
    leading_samples = (len(pcm) - len(pcm.lstrip(b"\x00"))) // 2
    skip_samples = max(0, leading_samples - rate * 40 // 1000)
    return pcm[skip_samples * 2:], rate

  env = os.environ.copy()
  env["OMARCHY_VOICE_NAME"] = voice
  env["OMARCHY_VOICE_SPEED"] = f"{speed:.2f}"
  if language:
    env["OMARCHY_VOICE_LANGUAGE"] = language
  proc = subprocess.Popen(
    [str(plugin)],
    stdin=subprocess.PIPE,
    stdout=subprocess.PIPE,
    stderr=subprocess.DEVNULL,
    env=env,
    start_new_session=True,
  )
  def _kill_group(sig: int = signal.SIGTERM) -> None:
    try:
      os.killpg(proc.pid, sig)
    except OSError:
      try:
        proc.kill() if sig == signal.SIGKILL else proc.terminate()
      except OSError:
        pass
  done_ev = threading.Event()
  if cancel_check is not None:
    def _watchdog() -> None:
      while not done_ev.is_set() and proc.poll() is None:
        if cancel_check():
          _kill_group(signal.SIGTERM)
          done_ev.wait(timeout=0.25)
          if proc.poll() is None:
            _kill_group(signal.SIGKILL)
          return
        done_ev.wait(timeout=0.05)
    threading.Thread(target=_watchdog, daemon=True).start()
  def _terminate_and_reap() -> None:
    _kill_group(signal.SIGTERM)
    try:
      proc.wait(timeout=0.25)
    except subprocess.TimeoutExpired:
      _kill_group(signal.SIGKILL)
    try:
      proc.communicate(timeout=1.0)
    except Exception:
      pass

  try:
    out, _ = proc.communicate(input=cleaned.encode("utf-8"), timeout=30.0)
  except subprocess.TimeoutExpired:
    _terminate_and_reap()
    raise RuntimeError(f"voice plugin {plugin.name} timed out")
  except BaseException:
    _terminate_and_reap()
    raise
  finally:
    done_ev.set()
  if cancel_check and cancel_check():
    return b"", 24000
  if proc.returncode != 0:
    raise RuntimeError(f"voice plugin {plugin.name} failed (exit {proc.returncode})")
  return _decode_plugin_audio(out)


def normalize_effect_name(raw: str) -> str:
  cleaned = (raw or "").strip()
  if not _PLUGIN_NAME_RE.match(cleaned):
    return DEFAULT_EFFECT
  if cleaned.lower() in BUILTIN_EFFECTS:
    return cleaned.lower()
  return cleaned


def list_available_effects() -> list[str]:
  effects = list(BUILTIN_EFFECTS)
  seen_lower = {e.lower() for e in effects}
  user_dir = voice_effects_dir()
  if user_dir.is_dir():
    for entry in sorted(user_dir.glob("*.qml")):
      stem = entry.stem
      if _PLUGIN_NAME_RE.match(stem) and stem.lower() not in seen_lower:
        effects.append(stem)
        seen_lower.add(stem.lower())
  return effects


def load_effect_preference() -> str:
  raw = _load_voice_config().get("effect")
  return normalize_effect_name(str(raw)) if raw else DEFAULT_EFFECT


def save_effect_preference(effect: str) -> str:
  cleaned = (effect or "").strip()
  if not _PLUGIN_NAME_RE.match(cleaned):
    raise ValueError(f"invalid effect name: {effect!r}")
  if cleaned.lower() in BUILTIN_EFFECTS:
    cleaned = cleaned.lower()
  available = list_available_effects()
  if cleaned not in available:
    raise ValueError(f"unknown effect {cleaned!r} (available: {', '.join(available)})")
  _save_voice_pref("effect", cleaned)
  return cleaned


def runtime_dir() -> Path:
  override = os.environ.get("OMARCHY_VOICE_RUNTIME_DIR", "").strip()
  if override and os.path.isabs(override):
    return Path(override)
  xdg = os.environ.get("XDG_RUNTIME_DIR", "").strip()
  if xdg and os.path.isabs(xdg):
    return Path(xdg) / "omarchy-voice"
  return Path(f"/tmp/omarchy-voice-{os.getuid()}")


def is_session_locked() -> bool:
  """Return True when the Omarchy lock screen or hyprlock is active."""
  if shutil.which("omarchy-shell"):
    try:
      proc = subprocess.run(
        ["omarchy-shell", "lock", "isLocked"],
        stdin=subprocess.DEVNULL,
        capture_output=True,
        text=True,
        timeout=1.0,
        check=False,
      )
      if proc.returncode == 0 and proc.stdout.strip().lower() == "true":
        return True
    except Exception:
      pass
  if shutil.which("pgrep"):
    try:
      proc = subprocess.run(
        ["pgrep", "-u", str(os.getuid()), "-x", "hyprlock"],
        stdin=subprocess.DEVNULL,
        stdout=subprocess.DEVNULL,
        stderr=subprocess.DEVNULL,
        timeout=1.0,
        check=False,
      )
      if proc.returncode == 0:
        return True
    except Exception:
      pass
  return False


def acquire_session_lock(rdir: Path):
  """Acquire exclusive non-blocking session.lock and publish voice.pid, or return None if busy."""
  rdir.mkdir(parents=True, exist_ok=True)
  os.chmod(rdir, 0o700)
  lock_fp = open(rdir / "session.lock", "a+", encoding="utf-8")
  try:
    fcntl.flock(lock_fp.fileno(), fcntl.LOCK_EX | fcntl.LOCK_NB)
  except BlockingIOError:
    lock_fp.close()
    return None
  pid_file = rdir / "voice.pid"
  pid_file.write_text(f"{os.getpid()}\n", encoding="utf-8")
  os.chmod(pid_file, 0o600)
  return lock_fp


def release_session_lock(rdir: Path, lock_fp) -> None:
  """Remove our PID file if we still own it and release session.lock."""
  pid_file = rdir / "voice.pid"
  try:
    if pid_file.is_file() and pid_file.read_text(encoding="utf-8").strip() == str(os.getpid()):
      pid_file.unlink()
  except OSError:
    pass
  try:
    lock_fp.close()
  except OSError:
    pass


def _vlog(event: str, **fields) -> None:
  ts = time.strftime("%H:%M:%S")
  ms = int((time.time() % 1.0) * 1000)
  kv = " ".join(f"{k}={v!r}" for k, v in fields.items())
  try:
    print(f"[{ts}.{ms:03d}] {event} {kv}", file=sys.stderr, flush=True)
  except OSError:
    pass


def _atomic_write_json(path: Path, payload: dict) -> None:
  path.parent.mkdir(parents=True, exist_ok=True)
  tmp = path.with_name(f".{path.name}.tmp.{os.getpid()}.{threading.get_ident()}")
  tmp.write_text(json.dumps(payload, indent=2) + "\n", encoding="utf-8")
  os.chmod(tmp, 0o600)
  os.replace(tmp, path)


class ShellOverlayBridge:
  """Writes 0600 state.json and nudges Quickshell asynchronously so capture frames never stall."""

  def __init__(self, state_dir: Path, enable_ipc: bool = True, language: str = "en") -> None:
    self.state_file = state_dir / "state.json"
    self.enable_ipc = enable_ipc and shutil.which("omarchy-shell") is not None
    self._lock = threading.Lock()
    self._ipc_pending: str | None = None
    self._ipc_event = threading.Event()
    self._ipc_started = False
    self._state: dict = {
      "active": False,
      "phase": "idle",
      "mode": "live",
      "user_text": "",
      "assistant_text": "",
      "right_to_left": locale_settings(language).get("direction") == "rtl",
      "brain": "",
      "aec": False,
      "bg_tasks": 0,
      "task_step": "",
      "pid": os.getpid(),
      "updated_at": time.time(),
    }

  def _ensure_ipc_worker(self) -> None:
    if self._ipc_started:
      return
    self._ipc_started = True

    def _worker() -> None:
      while True:
        self._ipc_event.wait()
        self._ipc_event.clear()
        with self._lock:
          verb = self._ipc_pending
          self._ipc_pending = None
        if verb:
          try:
            subprocess.run(
              ["omarchy-shell", "-q", "voice", verb],
              stdout=subprocess.DEVNULL,
              stderr=subprocess.DEVNULL,
              timeout=2.0,
              check=False,
            )
          except Exception:
            pass

    threading.Thread(target=_worker, daemon=True).start()

  def update(self, **fields) -> None:
    with self._lock:
      self._state.update(fields)
      self._state["pid"] = os.getpid()
      self._state["updated_at"] = time.time()
      snapshot = dict(self._state)
      # Serialize state file write with state update so older snapshots can never overwrite newer ones.
      _atomic_write_json(self.state_file, snapshot)
      if self.enable_ipc:
        self._ipc_pending = "refresh" if snapshot.get("active") else "close"
        self._ensure_ipc_worker()
        self._ipc_event.set()


class VoiceEngine:
  """Coordinates capture, VAD/turn detection, streaming LLM->TTS, and instant barge-in."""

  def __init__(
    self,
    client,
    brain,
    player: AudioPlayer,
    overlay: ShellOverlayBridge,
    voice: str = DEFAULT_VOICE,
    once: bool = False,
    aec_active: bool = False,
    allow_barge_in: bool = True,
    allow_local_reflex: bool = True,
    reflex_fn: Callable[[str], str | None] | None = None,
    min_silence_secs: float = MIN_SILENCE_SECS,
    max_silence_secs: float = MAX_SILENCE_SECS,
    barge_in_frames: int = BARGE_IN_FRAMES,
    barge_in_vad_threshold: float = VAD_THRESHOLD,
    barge_in_rms_threshold: float = 0.0,
    post_speech_guard_secs: float = POST_SPEECH_GUARD_SECS,
    idle_timeout_secs: int = IDLE_TIMEOUT_SECS,
    filler_delay_secs: float | None = None,
    enable_filler: bool = True,
    mic_preamp_gain: float = 1.0,
    language: str = "en",
    requested_language: str | None = None,
  ) -> None:
    self.client = client
    self.brain = brain
    self.player = player
    self.overlay = overlay
    self.voice = voice
    self.once = once
    self.aec_active = aec_active
    self.allow_barge_in = allow_barge_in
    self.reflex_fn = reflex_fn if reflex_fn is not None else (try_local_reflex if allow_local_reflex else None)
    self.min_silence_secs = min_silence_secs
    self.max_silence_secs = max_silence_secs
    self.barge_in_frames = barge_in_frames
    self.barge_in_vad_threshold = barge_in_vad_threshold
    self.barge_in_rms_threshold = barge_in_rms_threshold
    self.post_speech_guard_secs = post_speech_guard_secs
    self.idle_timeout_secs = idle_timeout_secs
    self.filler_delay_secs = filler_delay_secs
    self.enable_filler = enable_filler
    self.mic_preamp_gain = max(1.0, float(mic_preamp_gain))
    self.language = language
    self.requested_language = requested_language or language
    self.recognition_notice = (
      voice_phrase(self.requested_language, "voice.englishRecognitionOnly")
      if language_matches(("en",), language) and not language_matches(("en",), self.requested_language)
      else ""
    )
    self._filler_idx = 0

    self.history: list[dict[str, str]] = []
    self._before_screen = 0  # how many of these have nothing from the screen in them
    self._saying: tuple[str, list[str]] | None = None  # what was asked, and the answer so far
    self._screen_at = 0.0  # when something from the screen came into the conversation
    self._stop_event = threading.Event()
    self._turn_lock = threading.Lock()
    self._active_turn_id = 0
    self._active_turn_cancel: threading.Event | None = None
    self._turn_active = threading.Event()
    self._speaking_event = threading.Event()
    self._thinking_event = threading.Event()
    self._confirmation_active = threading.Event()
    self._confirmation_frames: queue.Queue[bytes] | None = None
    self._speech_cooldown_until = 0.0
    self._last_spoken_text = ""
    self._last_spoken_at = 0.0
    self._turn_thread: threading.Thread | None = None
    self._preview_worker: VoiceTurnPreview | None = None
    self._bg_lock = threading.Lock()
    self._bg_seq = 0
    self._bg_cancels: dict[int, threading.Event] = {}
    self._bg_completed: queue.Queue[tuple[str, str | Confirmation, str]] = queue.Queue()
    self._last_bg_pending: tuple[int, float, str, threading.Event] | None = None
    self._last_incomplete_stream: tuple[float, str] | None = None
    self.worker = getattr(brain, "worker", None)
    if self.worker is not None:
      self.worker.on_news = self._task_news

  def _task_news(self, kind: str, text: str) -> None:
    """What comes of the task Omi has going on the computer."""
    self.overlay.update(bg_tasks=self._bg_task_count(), task_step=text if kind == "step" else "")
    if kind == "approve":
      text = voice_phrase(self.language, "voice.taskApprove")
    if kind in ("approve", "end"):
      self._bg_completed.put(("", text, self.language))  # the worker itself remembers what came of it

  def take_up(self, said: dict) -> None:
    """Go on with the conversation there was when Omi was last here."""
    if not said:
      return
    self.history, self._before_screen, self._screen_at = said["history"], said["before_screen"], said["screen_at"]
    if self._screen_at:
      self.brain.take_up(said["tasks"], said["where"])

  def _remember(self, user_text: str, reply: str) -> None:
    self._saying = None
    history = [*self.history, {"role": "user", "content": user_text}, {"role": "assistant", "content": reply}]
    self.history = history[-MAX_HISTORY_TURNS * 2:]
    if not getattr(self.brain, "saw_screen", False):
      self._before_screen = len(self.history)
    else:
      self._before_screen = max(0, self._before_screen - (len(history) - len(self.history)))
      self._screen_at = self._screen_at or time.time()

  def said(self) -> dict:
    if self._saying is not None and (reply := "".join(self._saying[1])).strip():  # closed while it spoke, but can be asked about it later
      self._remember(self._saying[0], reply)
    return {
      "history": self.history, "before_screen": self._before_screen, "screen_at": self._screen_at,
      "tasks": self.worker.tasks() if self.worker is not None else [], "where": self.worker.where if self.worker is not None else "",
    }

  def request_stop(self) -> None:
    """Signal-safe stop trigger: sets only the stop event without acquiring locks."""
    self._stop_event.set()

  def stop(self) -> None:
    self._stop_event.set()
    self.cancel_bg_tasks()
    self._cancel_active_turn()

  def _bg_task_count(self) -> int:
    with self._bg_lock:
      return len(self._bg_cancels) + (self.worker is not None and self.worker.busy)

  def cancel_bg_tasks(self) -> int:
    with self._bg_lock:
      cancels = list(self._bg_cancels.values())
      self._bg_cancels.clear()
      self._last_bg_pending = None
    for ev in cancels:
      ev.set()
    if self.worker is not None and self.worker.busy:
      cancels.append(None)
      self.worker.stop()
    drained = 0
    while True:
      try:
        self._bg_completed.get_nowait()
        drained += 1
      except queue.Empty:
        break
    total = len(cancels) + drained
    if total > 0:
      self.overlay.update(bg_tasks=0)
    return total

  def _maybe_stitch_with_pending_bg(self, user_text: str) -> str | None:
    if not _is_stitchable_continuation(user_text):
      return None
    cancel_ev: threading.Event | None = None
    prev_text = ""
    with self._bg_lock:
      pending = self._last_bg_pending
      if pending is None:
        return None
      tid, started_at, prev_text, ev = pending
      if tid not in self._bg_cancels or ev.is_set() or (time.monotonic() - started_at) > STITCH_WINDOW_SECS:
        return None
      if not _looks_like_incomplete_clause(prev_text):
        return None
      self._bg_cancels.pop(tid, None)
      self._last_bg_pending = None
      cancel_ev = ev
      rem = len(self._bg_cancels)
    if cancel_ev is not None:
      cancel_ev.set()
      self.overlay.update(bg_tasks=rem)
      return f"{prev_text.rstrip('.')} {user_text.strip()}".strip()
    return None

  def _maybe_stitch_with_incomplete_stream(self, user_text: str) -> str | None:
    if not _is_stitchable_continuation(user_text):
      return None
    with self._turn_lock:
      pending = self._last_incomplete_stream
      if pending is None:
        return None
      started_at, prev_text = pending
      if (time.monotonic() - started_at) > STITCH_WINDOW_SECS:
        self._last_incomplete_stream = None
        return None
      self._last_incomplete_stream = None
    return f"{prev_text.rstrip('.')} {user_text.strip()}".strip()

  def _launch_bg_task(self, user_text: str, runner: Callable[[Callable[[], bool]], Iterable[str | Confirmation]],
                      language: str) -> None:
    task_cancel = threading.Event()
    with self._bg_lock:
      self._bg_seq += 1
      tid = self._bg_seq
      self._bg_cancels[tid] = task_cancel
      self._last_bg_pending = (tid, time.monotonic(), user_text, task_cancel)
    self.overlay.update(bg_tasks=self._bg_task_count())

    def _worker() -> None:
      chunks: list[str] = []
      try:
        for tok in runner(lambda: task_cancel.is_set() or self._stop_event.is_set()):
          if task_cancel.is_set() or self._stop_event.is_set():
            return
          if isinstance(tok, Confirmation):
            self._bg_completed.put((user_text, tok, language))
            while not tok.cancelled() and not tok.done.wait(0.05):
              pass
          elif tok:
            chunks.append(tok)
        reply = "".join(chunks).strip()
        if reply and not task_cancel.is_set() and not self._stop_event.is_set():
          self._bg_completed.put((user_text, reply, language))
      except Exception as exc:
        if not task_cancel.is_set() and not self._stop_event.is_set():
          message = (f"Sorry, that background task failed: {exc}" if language.split("-")[0] == "en"
                     else voice_phrase(language, "voice.error", str(exc)))
          self._bg_completed.put((user_text, message, language))
      finally:
        with self._bg_lock:
          self._bg_cancels.pop(tid, None)
        if not self._stop_event.is_set():
          self.overlay.update(bg_tasks=self._bg_task_count())

    threading.Thread(target=_worker, daemon=True).start()

  def _spawn_turn(self, target: Callable, extra_args: tuple, wait_timeout: float) -> None:
    self._cancel_active_turn()
    self._wait_active_turn(timeout=wait_timeout)
    turn_cancel = threading.Event()
    with self._turn_lock:
      self._active_turn_id += 1
      turn_id = self._active_turn_id
      self._active_turn_cancel = turn_cancel
      self._turn_active.set()
      self.player.clear_interrupt()
      t = threading.Thread(target=target, args=(*extra_args, turn_id, turn_cancel), daemon=True)
      self._turn_thread = t
    t.start()

  def _finish_turn(self, turn_id: int, turn_cancel: threading.Event) -> None:
    with self._turn_lock:
      is_latest = self._active_turn_id == turn_id
      if is_latest:
        self._turn_active.clear()
    if is_latest:
      was_speaking = self._speaking_event.is_set()
      self._thinking_event.clear()
      self._speaking_event.clear()
      if was_speaking:
        self._speech_cooldown_until = time.monotonic() + self.post_speech_guard_secs
      if not self._stop_event.is_set() and not self.once and not turn_cancel.is_set():
        self.overlay.update(active=True, phase="listening")

  def _start_announce_turn(self, user_text: str, reply_text: str | Confirmation, language: str) -> None:
    self._spawn_turn(self._run_announce_turn, (user_text, reply_text, language), wait_timeout=0.5)

  def _run_announce_turn(
    self,
    user_text: str,
    reply_text: str | Confirmation,
    language: str,
    turn_id: int,
    turn_cancel: threading.Event,
  ) -> None:
    self._thinking_event.set()
    try:
      if not self._is_current_turn(turn_id, turn_cancel):
        return
      if isinstance(reply_text, Confirmation) and reply_text.cancelled():
        return
      right_to_left = locale_settings(language).get("direction") == "rtl"
      self.overlay.update(active=True, phase="speaking", user_text=user_text, assistant_text="",
                          right_to_left=right_to_left)
      self._speak_stream(user_text, iter([reply_text]), turn_id, turn_cancel,
                         filler_delay=None, record_history=isinstance(reply_text, str) and bool(user_text), language=language)
    except Exception as exc:
      if self._is_current_turn(turn_id, turn_cancel):
        self.overlay.update(active=True, phase="error", assistant_text=voice_phrase(language, "voice.error", str(exc)),
                            right_to_left=locale_settings(language).get("direction") == "rtl")
    finally:
      if isinstance(reply_text, Confirmation):
        reply_text.done.set()
      self._finish_turn(turn_id, turn_cancel)

  def _cancel_active_turn(self) -> None:
    with self._turn_lock:
      if self._active_turn_cancel is not None:
        self._active_turn_cancel.set()
    self.player.interrupt()
    if hasattr(self.client, "cancel_speech"):
      self.client.cancel_speech()

  def _wait_active_turn(self, timeout: float = 0.8) -> None:
    with self._turn_lock:
      t = self._turn_thread
    if t is not None and t.is_alive():
      t.join(timeout=timeout)

  def _feed_confirmation(self, frame: bytes) -> None:
    frames = self._confirmation_frames
    if frames is not None:
      try:
        frames.put_nowait(frame)
      except queue.Full:
        self._cancel_active_turn()

  def _wait_once_turn(self, frames: Iterator[bytes]) -> None:
    finished = threading.Event()

    def capture_answers() -> None:
      for frame in frames:
        if finished.is_set() or self._stop_event.is_set():
          break
        self._feed_confirmation(frame)

    # Keep delivering confirmation audio while the session thread bounds the turn.
    deadline = time.monotonic() + ONCE_TURN_TIMEOUT
    threading.Thread(target=capture_answers, daemon=True).start()
    try:
      turn = self._turn_thread
      while turn is not None and turn.is_alive() and not self._stop_event.is_set():
        remaining = deadline - time.monotonic()
        if remaining <= 0:
          break
        turn.join(timeout=min(0.1, remaining))
    finally:
      finished.set()

  def _start_turn(self, pcm_bytes: bytes, prepared: VoiceTurnPreview | None = None) -> None:
    target = self._run_turn if prepared is None else partial(self._run_turn, prepared=prepared)
    self._spawn_turn(target, (pcm_bytes,), wait_timeout=0.8)

  def _start_preview(self, pcm: bytes) -> VoiceTurnPreview | None:
    endpoint = getattr(self.client, "endpoint", None)
    if self.recognition_notice or self.language.split("-")[0] != "en" or endpoint is None or endpoint.remote or not self.client.has_turn:
      return None
    if self._preview_worker is not None and self._preview_worker.busy:
      return None
    brain = self.brain.preview_brain() if isinstance(self.brain, PreferredVoiceBrain) else self.brain
    if not isinstance(brain, LocalModelBrain) or not brain.allow_preview:
      return None
    voice = self.voice
    history = [message.copy() for message in self.history]

    def prepare_pcm() -> bytes | None:
      if self._stop_event.is_set() or is_session_locked() or find_voice_plugin(voice) is not None:
        return None
      return normalize_utterance_pcm(pcm) if self.mic_preamp_gain > 1.0 else pcm

    def accept_text(text: str) -> bool:
      if _is_session_stop_phrase(text) or _wants_new_conversation("en", text) or _VOICE_SWITCH_RE.match(text):
        return False
      if self.reflex_fn is try_local_reflex and try_local_reflex(text, history=history, match_only=True) is not None:
        return False
      if self.once:
        return True
      since_spoken = time.monotonic() - self._last_spoken_at if self._last_spoken_at > 0 else 9999.0
      return not (_is_self_echo(text, self._last_spoken_text, since_spoken)
                  or _is_ack_loop(text, self._last_spoken_text, since_spoken))

    self._preview_worker = VoiceTurnPreview(
      brain, endpoint, prepare_pcm, SAMPLE_RATE, history,
      voice, DEFAULT_SPEED, accept_text, language=self.language if self.language != "en" else "",
    )
    return self._preview_worker

  def _is_current_turn(self, turn_id: int, turn_cancel: threading.Event) -> bool:
    if turn_cancel.is_set() or self._stop_event.is_set():
      return False
    with self._turn_lock:
      return self._active_turn_id == turn_id

  def _run_turn(
    self, pcm_bytes: bytes, turn_id: int, turn_cancel: threading.Event,
    prepared: VoiceTurnPreview | None = None,
  ) -> None:
    self._thinking_event.set()
    language = self.language
    try:
      if not self._is_current_turn(turn_id, turn_cancel):
        return
      if is_session_locked():
        self._stop_event.set()
        return
      self.overlay.update(active=True, phase="thinking", assistant_text="")
      raw_utt_rms = round(pcm_rms(pcm_bytes), 4)
      stt_pcm = normalize_utterance_pcm(pcm_bytes) if self.mic_preamp_gain > 1.0 else pcm_bytes
      t_stt = time.monotonic()
      preview = prepared or self._preview_worker
      while True:
        try:
          if isinstance(self.client, VoiceAPIClient):
            user_text, detected = self.client.transcribe_with_language(stt_pcm, SAMPLE_RATE, self.language)
            if (detected and detected.split("-")[0] != self.language.split("-")[0]
                and language_matches(self.client.tts_languages, detected)):
              language = detected
          else:
            user_text = self.client.transcribe(stt_pcm, sample_rate=SAMPLE_RATE).strip()
          break
        except VoiceServerBusy:
          if preview is None or time.monotonic() - t_stt >= 30.0:
            raise
          # A disconnected preview can still occupy a slot until inference returns.
          preview.cancel()
          if turn_cancel.wait(0.05) or not self._is_current_turn(turn_id, turn_cancel):
            return
      stt_ms = round((time.monotonic() - t_stt) * 1000.0, 1)
      dur_s = round(len(pcm_bytes) / (SAMPLE_RATE * 2), 2)
      _vlog(
        "stt",
        dur_s=dur_s,
        raw_rms=raw_utt_rms,
        stt_rms=round(pcm_rms(stt_pcm), 4),
        ms=stt_ms,
        text=user_text,
      )
      if not user_text or not self._is_current_turn(turn_id, turn_cancel):
        return
      english = language.split("-")[0] == "en"
      if not english and prepared is not None:
        prepared.cancel()
        prepared = None

      since_spoken = time.monotonic() - self._last_spoken_at if self._last_spoken_at > 0 else 9999.0
      if not self.once:
        if _is_self_echo(user_text, self._last_spoken_text, since_spoken, language):
          _vlog("dropped", reason="self_echo", since_s=round(since_spoken, 2), text=user_text)
          return
        if english and _is_ack_loop(user_text, self._last_spoken_text, since_spoken):
          _vlog("dropped", reason="ack_loop", since_s=round(since_spoken, 2), text=user_text)
          return

      self.overlay.update(
        active=True, phase="thinking", user_text=user_text, assistant_text="",
        right_to_left=locale_settings(language).get("direction") == "rtl",
      )

      if self.recognition_notice and has_dictate_intent(user_text, self.requested_language):
        self.overlay.update(
          active=True, phase="listening", text_reply=True, assistant_text=self.recognition_notice,
          right_to_left=locale_settings(self.requested_language).get("direction") == "rtl",
        )
        if self.once:
          turn_cancel.wait(4.0)
        return

      stop = (_is_session_stop_phrase(user_text) if english else
              is_local_stop_phrase(language, user_text))
      if self.recognition_notice:
        stop = stop or is_local_stop_phrase(self.requested_language, user_text)
      if stop:
        _vlog("session_stop", text=user_text)
        self._stop_event.set()
        return

      if _wants_new_conversation(language, user_text):
        self.cancel_bg_tasks()  # what still came of them would be of the old one
        self.history, self._before_screen, self._screen_at, self._saying = [], 0, 0.0, None
        if hasattr(self.brain, "start_over"):
          self.brain.start_over()
        self._speak_stream(
          user_text, iter([voice_phrase(language, "voice.newConversation")]), turn_id, turn_cancel,
          filler_delay=None, record_history=False, language=language,
        )
        return

      vm = _VOICE_SWITCH_RE.match(user_text.strip()) if english else None
      if vm:
        chosen = save_voice_preference(vm.group(1))
        self.voice = chosen
        self._speak_stream(
          user_text,
          iter([voice_phrase(language, "voice.voiceChanged", chosen)]),
          turn_id,
          turn_cancel,
          filler_delay=None,
          language=language,
        )
        return

      reflex_reply = self.reflex_fn(user_text, history=list(self.history)) if english and self.reflex_fn else None
      if not self._is_current_turn(turn_id, turn_cancel):
        return
      if reflex_reply is not None:
        if prepared is not None:
          prepared.cancel()
        with self._turn_lock:
          self._last_incomplete_stream = None
        _vlog("reply", source="reflex", text=reflex_reply)
        self.overlay.update(brain="reflex")
        self._speak_stream(user_text, iter([reflex_reply]), turn_id, turn_cancel, filler_delay=None, language=language)
        return

      # Stitch a mid-sentence tail onto a pending incomplete background OR interrupted foreground stream turn
      # ONLY after confirming the fragment isn't an instant voice switch or local reflex command!
      if not self.once and english:
        stitched = self._maybe_stitch_with_pending_bg(user_text) or self._maybe_stitch_with_incomplete_stream(user_text)
        if stitched is not None:
          _vlog("stitched", part=user_text, combined=stitched)
          user_text = stitched
          self.overlay.update(active=True, phase="thinking", user_text=user_text, assistant_text="")

      brain = self.brain
      if english and isinstance(brain, PreferredVoiceBrain):
        brain = brain.for_turn(user_text)
      if prepared is not None and not isinstance(brain, (PreferredVoiceBrain, LocalModelBrain)):
        # Routing or launching a subscription agent can run tools immediately.
        prepared.cancel()
        prepared = None
      history = list(self.history)
      if not self._is_current_turn(turn_id, turn_cancel):
        return
      if not isinstance(brain, PreferredVoiceBrain):
        self.overlay.update(brain=brain.name)

      # In live mode with a routed brain:
      # - 'local' executes and speaks immediately
      # - 'stream' streams fast local 35B answers directly clause-by-clause into TTS (~400ms TTFT!)
      # - 'background' runs heavy coding-agent jobs concurrently while desktop commands stay live
      if english and not self.once and hasattr(brain, "plan_turn"):
        current_fn = lambda: self._is_current_turn(turn_id, turn_cancel)
        mode, text, bg_runner = brain.plan_turn(
          user_text, history, on_cancel_tasks=self.cancel_bg_tasks, is_current=current_fn
        )
        if not self._is_current_turn(turn_id, turn_cancel):
          return
        _vlog("reply", source=f"router:{mode}", text=text)
        if mode == "stream" and bg_runner is not None:
          if _looks_like_incomplete_clause(user_text):
            with self._turn_lock:
              self._last_incomplete_stream = (time.monotonic(), user_text)
          else:
            with self._turn_lock:
              self._last_incomplete_stream = None
          def _fg_stream(on_filler: Callable[[str], None]) -> Iterable[str]:
            if text:
              on_filler(text)
            return bg_runner(lambda: not self._is_current_turn(turn_id, turn_cancel))
          fg_delay = None if text else (LOCAL_FILLER_DELAY_SECS if self.enable_filler else None)
          self._speak_stream(user_text, _fg_stream, turn_id, turn_cancel, filler_delay=fg_delay, language=language)
          if self._is_current_turn(turn_id, turn_cancel):
            with self._turn_lock:
              self._last_incomplete_stream = None
          return
        if mode == "background" and bg_runner is not None:
          self._launch_bg_task(user_text, bg_runner, language)
          self._speak_stream(
            user_text, iter([text]), turn_id, turn_cancel, filler_delay=None, record_history=False, language=language
          )
          return
        if text:
          self._speak_stream(user_text, iter([text]), turn_id, turn_cancel, filler_delay=None, language=language)
        return

      filler_delay: float | None = None
      if self.enable_filler:
        if self.filler_delay_secs is not None:
          filler_delay = self.filler_delay_secs
        elif getattr(brain, "name", "").startswith("router:"):
          # RoutedVoiceBrain supplies its own tailored filler via on_filler when escalating.
          filler_delay = None
        elif getattr(brain, "name", "").startswith("agent:"):
          filler_delay = AGENT_FILLER_DELAY_SECS
        else:
          filler_delay = LOCAL_FILLER_DELAY_SECS

      self._speak_brain_turn(brain, user_text, history, turn_id, turn_cancel,
                             filler_delay=filler_delay, prepared=prepared, language=language)
    except Exception as exc:
      if self._is_current_turn(turn_id, turn_cancel):
        self.overlay.update(active=True, phase="error", assistant_text=voice_phrase(language, "voice.error", str(exc)),
                            right_to_left=locale_settings(language).get("direction") == "rtl")
    finally:
      if prepared is not None:
        prepared.cancel()
      self._finish_turn(turn_id, turn_cancel)

  def _next_filler(self, language: str) -> str:
    fillers = (
      voice_phrase(language, "voice.fillerWait"),
      voice_phrase(language, "voice.fillerWorking"),
      voice_phrase(language, "voice.fillerCheck"),
    )
    phrase = fillers[self._filler_idx % len(fillers)]
    self._filler_idx += 1
    return phrase

  def _confirm(
    self, request: Confirmation, spoken_question: str, pcm: bytes, sample_rate: int, cancelled: Callable[[], bool],
    language: str,
  ) -> None:
    token = secrets.token_hex(12)
    escape_file = self.overlay.state_file.with_name("cancel-confirmation")

    def rejected() -> bool:
      if cancelled() or request.cancelled():
        return True
      try:
        return escape_file.read_text() == token
      except OSError:
        return False

    if rejected():
      return
    try:
      self.overlay.update(
        phase="speaking" if pcm else "listening", assistant_text=spoken_question, confirmation=token,
        command=display_command(request.command), directory=display_command(request.directory),
        right_to_left=locale_settings(language).get("direction") == "rtl",
      )
      self._last_spoken_text = spoken_question
      self._confirmation_active.set()
      if rejected() or (pcm and not self.player.play_pcm_s16(pcm, sample_rate)):
        return
      # Capture discards every frame during playback and its acoustic tail.
      if (pcm and self._stop_event.wait(self.post_speech_guard_secs)) or rejected():
        return
      self.client.reset_vad()
      frames: queue.Queue[bytes] = queue.Queue(maxsize=128)
      self._confirmation_frames = frames
      self.overlay.update(phase="listening")
      answer = self._confirmation_answer(frames, rejected, language)
      self._confirmation_frames = None
      request.approved = (
        bool(answer) and accepts_answer(answer, language) and not is_session_locked() and not rejected()
      )
    except (OSError, VoiceServerBusy) as exc:
      _vlog("confirmation_audio_error", error=str(exc))
    finally:
      self._confirmation_frames = None
      self._last_spoken_at = time.monotonic()
      self.overlay.update(phase="thinking", confirmation="", command="", directory="")
      self._confirmation_active.clear()

  def _confirmation_answer(self, frames: queue.Queue[bytes], rejected: Callable[[], bool], language: str) -> str:
    deadline = time.monotonic() + CONFIRMATION_TIMEOUT
    utterance = bytearray()
    onset: deque[bytes] = deque(maxlen=8)
    silent = 0
    while not rejected() and time.monotonic() < deadline:
      try:
        frame = frames.get(timeout=0.05)
      except queue.Empty:
        continue
      vad_frame = soft_preamp_pcm(frame, self.mic_preamp_gain) if self.mic_preamp_gain > 1.0 else frame
      if self.client.is_speech(vad_frame, threshold=VAD_THRESHOLD):
        if not utterance:
          deadline = time.monotonic() + CONFIRMATION_UTTERANCE_LIMIT
          utterance.extend(b"".join(onset))
        silent = 0
      elif not utterance:
        onset.append(frame)
        continue
      else:
        silent += 1
      utterance.extend(frame)
      if silent * FRAME_MS >= self.min_silence_secs * 1000 and not rejected():
        self._confirmation_frames = None
        pcm = bytes(utterance)
        if self.mic_preamp_gain > 1.0:
          pcm = normalize_utterance_pcm(pcm)
        if isinstance(self.client, VoiceAPIClient):
          return self.client.transcribe_with_language(pcm, SAMPLE_RATE, language)[0]
        return self.client.transcribe(pcm, sample_rate=SAMPLE_RATE)
    return ""

  def _speak_brain_turn(
    self,
    brain,
    user_text: str,
    history: list[dict[str, str]],
    turn_id: int,
    turn_cancel: threading.Event,
    filler_delay: float | None = None,
    prepared: VoiceTurnPreview | None = None,
    language: str = "en",
  ) -> None:
    filler_cb_holder: list[Callable[[str], None]] = []

    def dispatch_filler(phrase: str) -> None:
      if filler_cb_holder:
        filler_cb_holder[0](phrase)

    def _stream_factory(on_filler: Callable[[str], None]) -> Iterable[str]:
      filler_cb_holder.append(on_filler)
      cancel_fn = lambda: not self._is_current_turn(turn_id, turn_cancel)
      kwargs = {"prepared": prepared} if prepared is not None else {}
      if language != "en" or self.language != "en":
        kwargs["language"] = language
      if isinstance(brain, (DefaultAgentBrain, LocalModelBrain, PreferredVoiceBrain, RoutedVoiceBrain)) and not self._can_speak(language):
        kwargs["text_reply"] = True

      def with_task(reply: Iterable[str]) -> Iterable[str]:
        yield from reply
        # A session of one turn ends with it, so the turn lasts as long as the task it began.
        # A question it comes back with ends it too, as there is no more turn to answer in.
        while self.once and not cancel_fn():
          going = self._bg_task_count() > 0 and not (self.worker and self.worker.state == "waiting")
          try:
            yield " " + self._bg_completed.get(timeout=0.1)[1]
          except queue.Empty:
            if not going:
              return

      if isinstance(brain, PreferredVoiceBrain):
        def on_answer(name: str) -> None:
          if not cancel_fn():
            self.overlay.update(brain=name)
        return with_task(brain.stream_reply(user_text, history, cancel_check=cancel_fn,
                                            on_filler=dispatch_filler, on_answer=on_answer, **kwargs))
      return with_task(brain.stream_reply(user_text, history, cancel_check=cancel_fn, on_filler=dispatch_filler, **kwargs))

    self._speak_stream(user_text, _stream_factory, turn_id, turn_cancel,
                       filler_delay=filler_delay, prepared=prepared, language=language)

  def _can_speak(self, language: str) -> bool:
    plugin = find_voice_plugin(self.voice)
    return (plugin is not None and voice_plugin_speaks(plugin, language)) or speech.speaks(self.voice, language) or language_matches(
      getattr(self.client, "tts_languages", ("en",)), language,
    )

  def _speak_stream(
    self,
    user_text: str,
    token_stream: Iterable[str | Confirmation] | Callable[[Callable[[str], None]], Iterable[str | Confirmation]],
    turn_id: int,
    turn_cancel: threading.Event,
    filler_delay: float | None = None,
    record_history: bool = True,
    prepared: VoiceTurnPreview | None = None,
    language: str | None = None,
  ) -> None:
    language = language or self.language
    speaks = self._can_speak(language)
    self.overlay.update(text_reply=not speaks, right_to_left=locale_settings(language).get("direction") == "rtl")
    clause_queue: queue.Queue[tuple[str, bool | Confirmation] | None] = queue.Queue(maxsize=8)
    confirmation_done = threading.Event()
    spoken_parts: list[str] = []
    reply_parts: list[str] = []
    saying = (user_text, reply_parts)
    if record_history:
      self._saying = saying
    worker_done = threading.Event()
    playback_aborted = threading.Event()
    first_clause_arrived = threading.Event()
    filler_lock = threading.Lock()
    real_clause_started = False
    filler_sent = False
    tts_error: list[Exception] = []

    def cancelled() -> bool:
      return worker_done.is_set() or not self._is_current_turn(turn_id, turn_cancel)

    speech_client = self.client if prepared is None else PreviewSpeechClient(self.client, prepared, cancelled)

    def emit_filler(phrase: str) -> None:
      nonlocal filler_sent
      cleaned = phrase.strip()
      if not speaks or not cleaned or cancelled():
        return
      with filler_lock:
        if real_clause_started or filler_sent or cancelled():
          return
        filler_sent = True
      self._put_clause(clause_queue, (cleaned, True), cancelled)

    # Two-stage pipelined TTS: synth_worker synthesizes clause N+1 while play_worker plays clause N!
    # End-of-stream is signaled via `synth_done` Event (never a drop-prone put_nowait sentinel).
    pcm_queue: queue.Queue[tuple[bytes, int, str, bool | Confirmation]] = queue.Queue(maxsize=3)
    synth_done = threading.Event()

    def synth_worker() -> None:
      try:
        while not cancelled():
          try:
            item = clause_queue.get(timeout=0.05)
          except queue.Empty:
            continue
          if item is None or cancelled():
            break
          clause, is_filler = item
          pcm, sr = b"", 0
          if speaks:
            pcm, sr = synthesize_speech(
              self.client if is_filler else speech_client,
              clause, voice=self.voice, speed=DEFAULT_SPEED, cancel_check=cancelled,
              language=language if language != "en" or self.language != "en" else "",
            )
            if not pcm:
              if isinstance(is_filler, Confirmation):
                confirmation_done.set()
              continue
          if cancelled():
            continue
          while not cancelled():
            try:
              pcm_queue.put((pcm, sr, clause, is_filler), timeout=0.05)
              break
            except queue.Full:
              continue
      except Exception as exc:
        playback_aborted.set()
        if self._is_current_turn(turn_id, turn_cancel):
          tts_error.append(exc)
        worker_done.set()
      finally:
        synth_done.set()

    def play_worker() -> None:
      try:
        while not cancelled():
          try:
            item = pcm_queue.get(timeout=0.05)
          except queue.Empty:
            if synth_done.is_set() and pcm_queue.empty():
              return
            if self._speaking_event.is_set() and time.monotonic() - self._last_spoken_at > 0.5 and not cancelled():
              # Said so far, and still at work, or waiting for the person.
              self._speaking_event.clear()
              self._thinking_event.set()
              self.overlay.update(active=True, phase="thinking", assistant_text=self._last_spoken_text)
            continue
          pcm, sr, clause, is_filler = item
          if isinstance(is_filler, Confirmation):
            self._confirm(is_filler, clause, pcm, sr, cancelled, language)
            confirmation_done.set()
            continue
          self._thinking_event.clear()
          self._speaking_event.set()
          display_text = clause if is_filler and not spoken_parts else " ".join(spoken_parts)
          self._last_spoken_text = display_text
          self._last_spoken_at = time.monotonic()
          self.overlay.update(active=True, phase="speaking", assistant_text=clause)  # what is heard now, as there is no room for all
          played = self.player.play_pcm_s16(pcm, sr)
          self._last_spoken_at = time.monotonic()
          if not played:
            playback_aborted.set()
            return
          if is_filler and not first_clause_arrived.is_set() and not cancelled():
            self._speaking_event.clear()
            self._thinking_event.set()
            self.overlay.update(active=True, phase="thinking", assistant_text=clause)
      except Exception as exc:
        playback_aborted.set()
        if self._is_current_turn(turn_id, turn_cancel):
          tts_error.append(exc)
      finally:
        worker_done.set()

    synth_thread = threading.Thread(target=synth_worker, daemon=True)
    play_thread = threading.Thread(target=play_worker, daemon=True)
    synth_thread.start()
    play_thread.start()

    filler_thread: threading.Thread | None = None
    if speaks and filler_delay is not None and filler_delay >= 0:
      def _maybe_speak_filler() -> None:
        if first_clause_arrived.wait(timeout=filler_delay):
          return
        emit_filler(self._next_filler(language))

      filler_thread = threading.Thread(target=_maybe_speak_filler, daemon=True)
      filler_thread.start()

    resolved_stream = token_stream(emit_filler) if callable(token_stream) else token_stream
    chunker = SpokenProseChunker()
    try:
      for token in chain(resolved_stream, (None,)):
        if cancelled():
          break
        is_confirmation = isinstance(token, Confirmation)
        if isinstance(token, str):
          reply_parts.append(token)
        if speaks:
          for clause in chunker.flush() if is_confirmation or token is None else chunker.feed(token):
            with filler_lock:
              real_clause_started = True
            first_clause_arrived.set()
            spoken_parts.append(clause)
            if not self._put_clause(clause_queue, (clause, False), cancelled):
              break
        if is_confirmation:
          with filler_lock:
            real_clause_started = True
          first_clause_arrived.set()
          confirmation_done.clear()
          self._put_clause(clause_queue, (question(token.command, token.directory, language), token), cancelled)
          while not cancelled() and not confirmation_done.wait(0.05):
            pass
    finally:
      first_clause_arrived.set()
      if filler_thread is not None:
        filler_thread.join(timeout=0.5)
      self._put_clause(clause_queue, None, cancelled)
      synth_thread.join(timeout=30.0)
      synth_done.set()
      play_thread.join(timeout=30.0)

    if tts_error and self._is_current_turn(turn_id, turn_cancel):
      raise tts_error[0]

    full_reply = "".join(reply_parts)
    if not self._is_current_turn(turn_id, turn_cancel) or playback_aborted.is_set():
      if not self._stop_event.is_set() and self._saying is saying:
        self._saying = None
      return
    if not speaks:
      self.overlay.update(active=True, phase="thinking", assistant_text=full_reply)
    if full_reply.strip():
      if record_history:
        self._remember(user_text, full_reply)
      if self.once and not speaks:
        turn_cancel.wait(min(45.0, max(4.0, len(full_reply) / 9)))

  def _put_clause(
    self,
    q: queue.Queue[tuple[str, bool] | None],
    item: tuple[str, bool] | None,
    cancelled: Callable[[], bool],
  ) -> bool:
    while not cancelled():
      try:
        q.put(item, timeout=0.05)
        return True
      except queue.Full:
        continue
    if item is None:
      try:
        q.put_nowait(None)
      except queue.Full:
        pass
    return False

  def run_frames(self, frame_iter: Iterable[bytes]) -> None:
    """Process 32ms mono s16le PCM frames in full-duplex mode with instant barge-in."""
    frame_secs = FRAME_MS / 1000.0
    min_silence_frames = max(1, int(round(self.min_silence_secs / frame_secs)))
    max_silence_frames = max(min_silence_frames, int(round(self.max_silence_secs / frame_secs)))
    extended_silence_frames = max(max_silence_frames, int(round(max_silence_frames * 1.55)))
    barge_in_needed = max(1, self.barge_in_frames)

    in_speech = False
    speech_frames = 0
    speech_buf = bytearray()
    pre_roll: list[bytes] = []
    silence_frames = 0
    smart_turn_incomplete = False
    prepared: VoiceTurnPreview | None = None
    barge_in_frames = 0
    was_gated = False
    was_active_turn = False
    last_activity = time.monotonic()
    frames = iter(frame_iter)

    self.overlay.update(
      active=True,
      phase="listening",
      mode="once" if self.once else "live",
      user_text="",
      assistant_text=self.recognition_notice,
      text_reply=bool(self.recognition_notice),
      brain=self.brain.name,
      aec=self.aec_active,
    )

    try:
      for frame in frames:
        if self._stop_event.is_set():
          break

        now = time.monotonic()
        if self._confirmation_active.is_set():
          self._feed_confirmation(frame)
          pre_roll.clear()
          barge_in_frames = 0
          last_activity = now
          continue

        # On laptop speakers (especially behind DSP speaker tuning), mute capture while
        # speaking plus a short acoustic tail so the assistant never hears its own voice.
        if not self.allow_barge_in and (
          self._speaking_event.is_set() or self._thinking_event.is_set() or now < self._speech_cooldown_until
        ):
          if not was_gated:
            was_gated = True
            in_speech = False
            speech_buf.clear()
            pre_roll.clear()
            silence_frames = 0
            if prepared is not None:
              prepared.cancel()
              prepared = None
            self.client.reset_vad()
          last_activity = now
          continue
        if was_gated:
          was_gated = False
          self.client.reset_vad()

        speaking_now = self._speaking_event.is_set()
        thinking_now = self._thinking_event.is_set() and not speaking_now
        in_tail_guard = (not speaking_now) and (now < self._speech_cooldown_until) and (self.barge_in_rms_threshold > 0.0)
        strict_guard = speaking_now or in_tail_guard
        vad_thresh = self.barge_in_vad_threshold if strict_guard else VAD_THRESHOLD
        raw_rms = pcm_rms(frame)
        # Use gentle soft preamp ONLY for VAD sensitivity on quiet DMICs; keep raw undistorted
        # PCM in pre_roll/speech_buf and linearly normalize once for STT so loud voices never clip!
        vad_frame = soft_preamp_pcm(frame, self.mic_preamp_gain) if self.mic_preamp_gain > 1.0 else frame
        is_speech = self.client.is_speech(vad_frame, threshold=vad_thresh)
        if self._stop_event.is_set():
          break
        if strict_guard and is_speech and self.barge_in_rms_threshold > 0.0:
          if raw_rms < self.barge_in_rms_threshold:
            is_speech = False

        # While speaking or thinking, keep a continuous rolling pre-roll so soft onsets
        # aren't clipped, and let sustained user speech interrupt or correct the pending turn.
        if speaking_now or thinking_now:
          was_active_turn = True
          pre_roll.append(frame)
          if len(pre_roll) > barge_in_needed + 8:
            pre_roll.pop(0)
          if is_speech:
            barge_in_frames += 1
            if barge_in_frames >= barge_in_needed:
              _vlog(
                "barge_in",
                phase="speaking" if speaking_now else "thinking",
                raw_rms=round(raw_rms, 4),
                frames=barge_in_frames,
              )
              self._cancel_active_turn()
              # Immediately transition to listening so subsequent frames accumulate cleanly
              # even while the cancelled turn thread finishes unwinding.
              self._speaking_event.clear()
              self._thinking_event.clear()
              self.overlay.update(active=True, phase="listening", assistant_text="")
              was_active_turn = False
              in_speech = True
              speech_frames = barge_in_needed
              speech_buf = bytearray(b"".join(pre_roll))
              pre_roll.clear()
              silence_frames = 0
              barge_in_frames = 0
              last_activity = now
          else:
            barge_in_frames = 0
          continue

        if was_active_turn:
          was_active_turn = False
          self.client.reset_vad()

        if is_speech:
          if prepared is not None:
            prepared.cancel()
            prepared = None
          last_activity = time.monotonic()
          if not in_speech:
            in_speech = True
            speech_frames = 0
            speech_buf = bytearray(b"".join(pre_roll))
            pre_roll.clear()
            self.overlay.update(active=True, phase="listening")
          speech_frames += 1
          speech_buf.extend(frame)
          silence_frames = 0
          smart_turn_incomplete = False
          if len(speech_buf) >= int(MAX_UTTERANCE_SECS * SAMPLE_RATE * 2):
            utterance = bytes(speech_buf)
            speech_buf.clear()
            in_speech = False
            speech_frames = 0
            silence_frames = 0
            smart_turn_incomplete = False
            self.client.reset_vad()
            self._start_turn(utterance)
            if self.once:
              self._wait_once_turn(frames)
              break
        elif in_speech:
          speech_buf.extend(frame)
          silence_frames += 1
          # Start private work while the normal endpoint is still gathering silence.
          if silence_frames == PREVIEW_SILENCE_FRAMES < min_silence_frames and speech_frames >= MIN_SPEECH_FRAMES:
            preview_pcm = bytes(speech_buf) + bytes(FRAME_SAMPLES * 2 * (min_silence_frames - silence_frames))
            prepared = self._start_preview(preview_pcm)
          turn_complete = False
          if silence_frames >= min_silence_frames and getattr(self.client, "has_turn", False):
            # Poll Smart Turn every 4 silence frames (~128ms) so HTTP inference never stalls capture.
            if (silence_frames - min_silence_frames) % 4 == 0:
              tc = self.client.turn_complete(bytes(speech_buf), threshold=SMART_TURN_THRESHOLD)
              if self._stop_event.is_set():
                break
              if tc is True:
                turn_complete = True
              else:
                smart_turn_incomplete = tc is False
          silence_limit = extended_silence_frames if smart_turn_incomplete else max_silence_frames
          if not turn_complete:
            if silence_frames >= silence_limit:
              turn_complete = True
            elif not getattr(self.client, "has_turn", False) and silence_frames >= max(min_silence_frames + 4, int(0.45 / frame_secs)):
              turn_complete = True

          if turn_complete:
            utterance = bytes(speech_buf)
            had_enough_speech = speech_frames >= MIN_SPEECH_FRAMES
            speech_buf.clear()
            in_speech = False
            speech_frames = 0
            silence_frames = 0
            smart_turn_incomplete = False
            self.client.reset_vad()
            last_activity = time.monotonic()
            if had_enough_speech:
              self._start_turn(utterance, prepared)
              prepared = None
              if self.once:
                self._wait_once_turn(frames)
                break
        else:
          pre_roll.append(frame)
          if len(pre_roll) > 12:
            pre_roll.pop(0)
          if self._bg_task_count() > 0:
            last_activity = now
          # Speak background replies and confirmation questions only when the session is idle.
          if (
            not self._bg_completed.empty()
            and not self._turn_active.is_set()
            and not self._speaking_event.is_set()
            and not self._thinking_event.is_set()
            and now >= self._speech_cooldown_until
          ):
            try:
              bg_user, bg_reply, bg_language = self._bg_completed.get_nowait()
            except queue.Empty:
              bg_user = bg_reply = ""
            if bg_reply:
              last_activity = now
              self._start_announce_turn(bg_user, bg_reply, bg_language)
              continue
          if self.idle_timeout_secs > 0 and (time.monotonic() - last_activity) >= self.idle_timeout_secs:
            break
    finally:
      if prepared is not None:
        prepared.cancel()
      self.cancel_bg_tasks()
      self._cancel_active_turn()
      if self._stop_event.is_set() and hasattr(self.client, "abort_all"):
        self.client.abort_all()
      self._wait_active_turn(timeout=0.3 if self._stop_event.is_set() else 0.8)
      self.overlay.update(active=False, phase="idle")


def run_live_session(once: bool = False, voice: str = "") -> int:
  if is_session_locked():
    return 0
  chosen_voice = normalize_voice_name(voice) if voice else load_voice_preference()
  rdir = runtime_dir()

  lock_fp = acquire_session_lock(rdir)
  if lock_fp is None:
    return 0

  try:
    offer_voice_install()
    requested_language = voice_language()
    language, selected = _session_voice()
    endpoint = ensure_voice_model_running(language, selected)
    english_fallback = language == "en" and not language_matches(("en",), requested_language)
    allow_desktop_actions = not endpoint.remote and not english_fallback
    if speech.speaks(chosen_voice, language):
      speech.warm(chosen_voice)
    with ModelHold(endpoint):
      client = VoiceAPIClient(endpoint)
      brain = None
      try:
        client.connect()
        if is_session_locked():
          return 0
        preference = load_brain_preference()
        brain = resolve_brain(
          allow_desktop_actions=allow_desktop_actions,
          preference=preference,
          confirm_destructive_actions=load_confirm_destructive_actions(),
          language=language,
        )
        overlay = ShellOverlayBridge(rdir, language=requested_language if english_fallback else language)
        headphones = is_headphone_output()
        aec = PipeWireAEC(enabled=True, state_dir=rdir)
        ducker = AudioDucker(state_dir=rdir, duck_pct=25 if headphones else 12, enabled=True)
        stop_requested = False
        active_engine: VoiceEngine | None = None
        active_capture: AudioCapture | None = None

        def _handle_sig(_signum, _frame) -> None:
          nonlocal stop_requested
          # Lock-free & non-blocking: abort active HTTP calls and terminate pw-record
          # so ducker/AEC context managers always finish cleanup well before SIGKILL.
          stop_requested = True
          client.abort_all()
          if active_engine is not None:
            active_engine.request_stop()
          if active_capture is not None:
            active_capture.request_stop()

        signal.signal(signal.SIGTERM, _handle_sig)
        signal.signal(signal.SIGINT, _handle_sig)

        with ducker, aec:
          if stop_requested:
            return 0
          capture = AudioCapture(sample_rate=SAMPLE_RATE, frame_samples=FRAME_SAMPLES, target=aec.capture_target)
          active_capture = capture
          player = AudioPlayer()
          speaker_aec_barge_in = (not headphones) and aec.active and aec.monitor_mode
          _vlog("session_start", voice=chosen_voice, aec=aec.active)
          engine = VoiceEngine(
            client=client,
            brain=brain,
            player=player,
            overlay=overlay,
            voice=chosen_voice,
            once=once,
            aec_active=aec.active,
            # Full-duplex barge-in on headphones AND on speakers when post-DSP monitor-mode
            # WebRTC AEC is active; fall back to mic gating only when AEC is unavailable.
            allow_barge_in=headphones or speaker_aec_barge_in,
            barge_in_frames=SPEAKER_BARGE_IN_FRAMES if speaker_aec_barge_in else BARGE_IN_FRAMES,
            barge_in_vad_threshold=SPEAKER_BARGE_IN_VAD if speaker_aec_barge_in else VAD_THRESHOLD,
            barge_in_rms_threshold=SPEAKER_BARGE_IN_RMS if speaker_aec_barge_in else 0.0,
            mic_preamp_gain=MIC_PREAMP_GAIN,
            language=language,
            requested_language=requested_language,
            allow_local_reflex=allow_desktop_actions,
          )
          active_engine = engine
          if stop_requested:
            engine.request_stop()
            return 0

          heard_by = [preference.route, preference.provider, preference.model, *brain.answerers]
          # Speech from another machine would hear what was on the screen too.
          engine.take_up(conversation.kept(rdir, heard_by, screen=brain.answers_here and allow_desktop_actions))
          try:
            engine.run_frames(capture.frames())
          finally:
            capture.stop()
            conversation.keep(rdir, heard_by, engine.said())
      finally:
        if isinstance(brain, PreferredVoiceBrain):
          brain.close()
        client.close()
  finally:
    release_session_lock(rdir, lock_fp)
  return 0


def run_say(text: str, voice: str = "", language: str = "") -> int:
  chosen_voice = normalize_voice_name(voice) if voice else load_voice_preference()
  chunker = SpokenProseChunker()
  clauses = chunker.feed(text) + chunker.flush()
  if not clauses:
    return 0

  player = AudioPlayer()
  plugin = find_voice_plugin(chosen_voice)
  explicit_language = bool(language)
  language = language or voice_language()
  if voice_plugin_speaks(plugin, language) if plugin is not None else speech.speaks(chosen_voice, language):
    for clause in clauses:
      pcm, sr = synthesize_speech(None, clause, voice=chosen_voice, speed=DEFAULT_SPEED, language=language)
      if pcm and not player.play_pcm_s16(pcm, sr):
        break
    return 0

  session_locale, selected = _session_voice()
  if session_locale != language:
    # An automatic language mismatch must not redirect local speech to a paired machine.
    selected = discover_voice_model(language, allow_remote=explicit_language)
  if selected is None:
    offer_voice_install(language)
  endpoint = ensure_voice_model_running(language, selected)
  with ModelHold(endpoint):
    client = VoiceAPIClient(endpoint)
    try:
      client.connect()
      if not language_matches(client.tts_languages, language):
        offer_voice_install(language, check_best=True)
        raise RuntimeError(voice_phrase(language, "voice.speechUnavailable", language))
      for clause in clauses:
        pcm, sr = synthesize_speech(client, clause, voice=chosen_voice, speed=DEFAULT_SPEED, language=language)
        if pcm and not player.play_pcm_s16(pcm, sr):
          break
    finally:
      client.close()
  return 0


def collect_doctor_report() -> dict:
  language, voice_model = _session_voice()
  status = voice_model_status()
  local_text = next(active_local_models(status), None)
  models = status.get("models") or {}
  local_picks = [rid for rid in _voice_recipes(status) if (models.get(rid) or {}).get("unit") != "removing"]
  preference = load_brain_preference()
  default_agent = answering_agent(status) if preference.route == "local" else ""
  cloud_ready = (
    (preference.route == "agent" and shutil.which(preference.provider))
    or (preference.route == "api" and api_key(preference.provider))
  )

  capture_ok = shutil.which("pw-record") is not None
  play_ok = shutil.which("pw-play") is not None
  speech_ready = bool(capture_ok and play_ok and voice_model is not None)
  brain_ready = bool(local_text or local_picks or cloud_ready or default_agent)

  # An installed model can still have to wait for memory or a reboot before it starts.
  fit_reason = ""
  if voice_model is not None and not voice_model.remote and voice_model.unit != "active":
    entry = (status.get("models") or {}).get(voice_model.recipe) or {}
    if entry.get("fits") is False:
      fit_reason = str(entry.get("fit_reason") or "It doesn't fit in memory right now")

  return {
    "language": language,
    "runtime_dir": str(runtime_dir()),
    "voice_model": (
      {
        "recipe": voice_model.recipe,
        "endpoint": voice_model.endpoint,
        "unit": voice_model.unit,
        "fit_reason": fit_reason,
        "remote": voice_model.remote,
        "host": voice_model.host,
      }
      if voice_model is not None
      else None
    ),
    "audio": {
      "pw_record": shutil.which("pw-record") is not None,
      "pw_play": shutil.which("pw-play") is not None,
      "pactl": shutil.which("pactl") is not None,
      "webrtc_aec": has_webrtc_aec(),
    },
    "brain": {
      "preferred": str(preference),
      "local_picks": local_picks,
      "local_model_active": local_text[1] if local_text else None,
      "default_agent": default_agent or None,
    },
    "speech_ready": speech_ready,
    "brain_ready": brain_ready,
    "ready": bool(speech_ready and brain_ready),
  }
