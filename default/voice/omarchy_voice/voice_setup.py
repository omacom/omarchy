"""Local AI recommendation details and desktop notifications for Voice setup."""

from pathlib import Path
import re
import runpy
import shutil
import subprocess

from .language import voice_locale, voice_phrase


def recommended_voice(language):
  entry = shutil.which("omarchy-local-ai")
  if entry is None:
    return None
  # Use the packaged resolver and pins that `omarchy-models use best voice` uses.
  engine = runpy.run_path(str(Path(entry).resolve().with_name("agent_local.py")))
  try:
    catalog = engine["load_catalog"]()
    recipe_id, *_ = engine["resolve_best"](catalog, engine["machine_profile"](), field="voice", language=language)
    if engine["recipe_installed"](recipe_id):
      return None
    recipe = catalog.recipes[recipe_id]
    runtime = catalog.runtimes[recipe["runtime"]]
    download_gib = recipe.get("download_gib")
    if download_gib is None:
      files, _ = engine["build_artifacts"](
        recipe, lock=engine["load_weight_lock"](catalog.root), allow_hf=False,
      )
      download_gib = sum({engine["blob_path"](file): file["size"] for file in files}.values()) / 2**30
    return download_gib * 2**30 / 10**9, runtime.get("api") != "voice-recognition"
  except engine["LocalError"]:
    return None


def notify(summary, body="", *, options=(), actions=()):
  command = ["omarchy-notification-send", "-g", "󰍬", "--body-text", body, *options, summary, *actions]
  try:
    return subprocess.run(command, stdin=subprocess.DEVNULL, capture_output=True, text=True, timeout=3)
  except (OSError, subprocess.TimeoutExpired):
    return subprocess.CompletedProcess(command, 1, "", "")


def send_offer(language, recommendation, token):
  gb, speaks = recommendation
  locale = voice_locale(language)
  name = locale.get("name", language)
  size = f"{gb:.1f}".replace(".", locale.get("decimal", "."))
  body = (
    voice_phrase(language, "voice.installOfferSpeech", name, size) if speaks
    else voice_phrase(language, "voice.installOfferText", name, size)
  )
  return notify(
    voice_phrase(language, "voice.installOffer", name), body, options=("--transient", "-t", "20000"),
    actions=(
      "--action", voice_phrase(language, "voice.installAction"), "omarchy-voice", "language", "--install",
      "--action", voice_phrase(language, "voice.notNowAction"), "omarchy-voice", "language", "--decline",
      "--with", language, token,
    ),
  ).returncode == 0


def setup_with_notifications(language):
  name = voice_locale(language).get("name", language)
  result = notify(voice_phrase(language, "voice.installing", name), options=("--transient", "-t", "30000", "-p"))
  notification_id = result.stdout.strip()
  replace = ("-r", notification_id) if notification_id.isascii() and notification_id.isdecimal() else ()
  try:
    result = subprocess.run(
      ["omarchy-voice", "setup", "best", "voice", "--language", language],
      stdin=subprocess.DEVNULL, capture_output=True, text=True,
    )
  except OSError as exc:
    result = subprocess.CompletedProcess([], 1, "", str(exc))
  if result.returncode == 0:
    # Setup can succeed while the departing model is still in use.
    notify(voice_phrase(language, "voice.installed", name), result.stderr.strip(), options=replace)
  else:
    output = "\n".join((result.stdout, result.stderr))
    lines = re.sub(r"\x1b\[[0-?]*[ -/]*[@-~]", "", output).strip().splitlines()
    reason = next((line for line in reversed(lines) if line.startswith("Error:")), lines[-1] if lines else "")
    notify(voice_phrase(language, "voice.installFailed", name), reason, options=("-u", "normal", *replace))
  return result.returncode
