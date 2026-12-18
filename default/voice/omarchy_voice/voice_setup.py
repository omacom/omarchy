"""Local AI recommendation details and desktop notifications for Voice setup."""

from contextlib import suppress
import os
from pathlib import Path
import re
import runpy
import shutil
import subprocess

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
  try:
    catalog = engine["load_catalog"]()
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


def replace_setup_notification(summary, body="", *, options=(), actions=()):
  """Every step of a setup updates one notification, however often Super + D is pressed meanwhile."""
  runtime = os.environ.get("XDG_RUNTIME_DIR")
  id_file = Path(runtime) / "omarchy-voice-setup-notification" if runtime else None
  try:
    last = id_file.read_text() if id_file else ""
  except OSError:
    last = ""
  replace = ("-r", last) if last.isascii() and last.isdecimal() else ()
  notification_id = notify(summary, body, options=("-p", *options, *replace), actions=actions).stdout.strip()
  if id_file and notification_id.isascii() and notification_id.isdecimal():
    with suppress(OSError):
      id_file.write_text(notification_id)


def notify_installing(language):
  try:
    recommendation = recommended_voice(language)
  except Exception:
    # The size is a nicety; setup reports any real problem itself.
    recommendation = None
  replace_setup_notification(
    voice_phrase(language, "voice.settingUp"),
    describe_download(language, recommendation) if recommendation else "",
    options=("--transient", "-t", "30000"),
  )


def setup_with_notifications(language):
  name = voice_locale(language).get("name", language)
  notify_installing(language)
  try:
    result = subprocess.run(
      ["omarchy-voice", "setup", "best", "voice", "--language", language],
      stdin=subprocess.DEVNULL, capture_output=True, text=True,
      env={**os.environ, "OMARCHY_GRAPHICAL_AUTH": "1"},
    )
  except OSError as exc:
    result = subprocess.CompletedProcess([], 1, "", str(exc))
  if result.returncode == 0:
    # Setup can succeed while the departing model is still in use.
    replace_setup_notification(
      voice_phrase(language, "voice.ready"), result.stderr.strip() or voice_phrase(language, "voice.readyBody", name),
      options=("--sticky",), actions=("--exec", "omarchy-voice", "start"),
    )
  else:
    output = "\n".join((result.stdout, result.stderr))
    lines = re.sub(r"\x1b\[[0-?]*[ -/]*[@-~]", "", output).strip().splitlines()
    reason = next((line for line in reversed(lines) if line.startswith("Error:")), lines[-1] if lines else "")
    replace_setup_notification(voice_phrase(language, "voice.setupFailed"), reason, options=("-u", "critical"))
  return result.returncode
