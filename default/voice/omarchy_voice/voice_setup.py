"""Local AI recommendation details and desktop notifications for Voice setup."""

from contextlib import suppress
import json
import os
from pathlib import Path
import re
import runpy
import shutil
import subprocess
import time

from .client import local_ai_state_dir
from .language import voice_locale, voice_phrase


class VoiceUnavailable(Exception):
  """This machine can't run a local voice model for the language."""


def best_voice(language):
  """The download size in GB (None if unknown) and whether it speaks, or None when it's already installed."""
  entry = shutil.which("omarchy-local-ai")
  if entry is None:
    raise VoiceUnavailable("omarchy-local-ai is not installed")
  # Use the packaged resolver and pins that `omarchy-models use best voice` uses.
  engine = runpy.run_path(str(Path(entry).resolve().with_name("agent_local.py")))
  # A broken catalog says nothing about the machine, so its error isn't VoiceUnavailable.
  catalog = engine["load_catalog"]()
  try:
    recipe_id, *_ = engine["resolve_best"](catalog, engine["machine_profile"](), field="voice", language=language)
    if engine["recipe_installed"](recipe_id):
      return None
  except engine["LocalError"] as exc:
    # A notification shows two lines, so lead with the memory a recipe needs, not its name.
    reason = re.sub(r"^No recommended recipe fits this machine: [^:]+: ", "", str(exc))
    raise VoiceUnavailable(reason[:1].upper() + reason[1:]) from exc
  recipe = catalog.recipes[recipe_id]
  speaks = catalog.runtimes[recipe["runtime"]].get("api") != "voice-recognition"
  download_gib = recipe.get("download_gib")
  if download_gib is None:
    try:
      files, _ = engine["build_artifacts"](
        recipe, lock=engine["load_weight_lock"](catalog.root), allow_hf=False,
      )
      download_gib = sum({engine["blob_path"](file): file["size"] for file in files}.values()) / 2**30
    except engine["LocalError"]:
      return None, speaks
  return download_gib * 2**30 / 10**9, speaks


def recommended_voice(language):
  try:
    best = best_voice(language)
  except VoiceUnavailable:
    return None
  return best if best and best[0] is not None else None


# The Omarchy logo in the omarchy icon font.
OMARCHY_LOGO = "\ue900"


def notify(summary, body="", *, options=(), actions=()):
  command = ["omarchy-notification-send", "-g", OMARCHY_LOGO, "--body-text", body, *options, summary, *actions]
  try:
    return subprocess.run(command, stdin=subprocess.DEVNULL, capture_output=True, text=True, timeout=3)
  except (OSError, subprocess.TimeoutExpired):
    return subprocess.CompletedProcess(command, 1, "", "")


def describe_download(language, recommendation):
  gb, speaks = recommendation
  locale = voice_locale(language)
  name = locale.get("name", language)
  size = f"{gb:.1f}".replace(".", locale.get("decimal", "."))
  if speaks:
    return voice_phrase(language, "voice.installOfferSpeech", name, size)
  return voice_phrase(language, "voice.installOfferText", name, size)


def send_offer(language, recommendation, token):
  name = voice_locale(language).get("name", language)
  return notify(
    voice_phrase(language, "voice.installOffer", name), describe_download(language, recommendation), options=("--transient", "-t", "20000"),
    actions=(
      "--action", voice_phrase(language, "voice.installAction"), "omarchy-voice", "language", "--install",
      "--action", voice_phrase(language, "voice.notNowAction"), "omarchy-voice", "language", "--decline",
      "--with", language, token,
    ),
  ).returncode == 0


DOWNLOAD_GLYPH = "\U000f01da"


def download_percent(status=None):
  """How far the voice model download has got, from omarchy-local-ai's status, or None before it starts.

  A failed setup keeps its row, so only one still under way counts."""
  if status is None:
    try:
      status = json.loads((local_ai_state_dir() / "status.json").read_text())
    except (OSError, ValueError):
      return None
  models = status.get("models") if isinstance(status, dict) else None
  percent = None
  for entry in (models or {}).values():
    if not isinstance(entry, dict) or entry.get("kind") != "voice" or entry.get("unit") != "installing":
      continue
    install = entry.get("install") or {}
    done, total = install.get("done_bytes"), install.get("total_bytes")
    if install.get("phase") == "downloading" and isinstance(done, int) and isinstance(total, int) and total > 0:
      return min(100, done * 100 // total)
    if install.get("phase") != "failed":
      percent = 0
  return percent


def show_progress(percent):
  """The download runs on the OSD, like a video download: one bar that updates in place."""
  with suppress(OSError, subprocess.TimeoutExpired):
    subprocess.run(
      ["omarchy-osd", "-i", DOWNLOAD_GLYPH, "-p", str(percent), "-d", "8000"],
      stdin=subprocess.DEVNULL, capture_output=True, timeout=3,
    )


def close_progress():
  with suppress(OSError, subprocess.TimeoutExpired):
    subprocess.run(["omarchy-shell", "-q", "osd", "close"], stdin=subprocess.DEVNULL, capture_output=True, timeout=3)


def show_current_progress():
  """Super + D during a setup brings its progress back."""
  show_progress(download_percent() or 0)


def run_with_progress(command, env):
  """Run setup, redrawing the bar as the download moves, and every few seconds before the OSD hides it."""
  process = subprocess.Popen(
    command, stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.PIPE, text=True, env=env,
  )
  status_path = local_ai_state_dir() / "status.json"
  shown, shown_at, seen, percent = 0, time.monotonic(), None, None
  show_progress(0)
  try:
    while True:
      try:
        stdout, stderr = process.communicate(timeout=0.25)
        break
      except subprocess.TimeoutExpired:
        # omarchy-local-ai rewrites its status twice a second while downloading, so read it only when it changed.
        with suppress(OSError):
          stamp = status_path.stat().st_mtime_ns
          if stamp != seen:
            seen, percent = stamp, download_percent()
        if (percent or 0) > shown or time.monotonic() - shown_at >= 4:
          shown, shown_at = max(shown, percent or 0), time.monotonic()
          show_progress(shown)
  finally:
    close_progress()
  return subprocess.CompletedProcess(command, process.returncode, stdout, stderr)


def blocked_start(language, output):
  """What still keeps a set up Voice from starting: a model that waits for memory or a reboot, or no brain."""
  try:
    doctor = subprocess.run(
      ["omarchy-voice", "doctor", "--json"], stdin=subprocess.DEVNULL, capture_output=True, text=True, timeout=30,
    )
    report = json.loads(doctor.stdout)
  except (OSError, subprocess.TimeoutExpired, ValueError):
    return "Error: omarchy voice doctor failed"
  if report["voice_model"] and report["voice_model"]["fit_reason"]:
    return report["voice_model"]["fit_reason"]
  if report["ready"]:
    return ""
  if report["speech_ready"] and not report["brain_ready"]:
    return voice_phrase(language, "voice.brainUnavailable")
  return output[-1] if output else voice_phrase(language, "voice.speechUnavailable", voice_locale(language).get("name", language))


def setup_with_notifications(language):
  name = voice_locale(language).get("name", language)
  try:
    result = run_with_progress(
      ["omarchy-voice", "setup", "best", "voice", "--language", language], {**os.environ, "OMARCHY_GRAPHICAL_AUTH": "1"},
    )
  except OSError as exc:
    result = subprocess.CompletedProcess([], 1, "", str(exc))
  output = re.sub(r"\x1b\[[0-?]*[ -/]*[@-~]", "", "\n".join((result.stdout, result.stderr))).strip().splitlines()
  if result.returncode != 0:
    reason = next((line for line in reversed(output) if line.startswith("Error:")), output[-1] if output else "")
    notify(voice_phrase(language, "voice.setupFailed"), reason, options=("-u", "critical"))
  elif blocked := blocked_start(language, output):
    notify(voice_phrase(language, "voice.modelMissing"), blocked, options=("--sticky",))
  else:
    # Setup can succeed while the departing model is still in use. Start talking opens the dialogue, and so does a click on the card.
    notify(
      voice_phrase(language, "voice.ready"), result.stderr.strip() or voice_phrase(language, "voice.readyBody", name),
      options=("--sticky",),
      actions=("--action", voice_phrase(language, "voice.startAction"), "omarchy-voice", "start"),
    )
  return result.returncode
