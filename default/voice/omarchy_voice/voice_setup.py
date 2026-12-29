"""Local AI recommendation details and desktop notifications for Voice setup."""

from contextlib import suppress
import fcntl
import json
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
WALLET_PACKAGES = ("link-cli-bin", "shop-cli")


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
    voice_phrase(language, "voice.installOffer", name), describe_download(language, recommendation), options=("--transient",),
    actions=(
      "--action", voice_phrase(language, "voice.installAction"), "omarchy-voice", "language", "--install",
      "--action", voice_phrase(language, "voice.notNowAction"), "omarchy-voice", "language", "--decline",
      "--with", language, token,
    ),
  ).returncode == 0


def replace_setup_notification(summary, body="", *, repeat=False, finished=False, options=(), actions=()):
  """Every step of a setup updates one notification, however often Super + D is pressed meanwhile.

  `repeat` is such a press: it may come as the setup ends, and must not cover the result."""
  try:
    record = Path(os.environ.get("XDG_RUNTIME_DIR") or "/nonexistent", "omarchy-voice-setup-notification").open("a+")
  except OSError:
    # Setup matters more than keeping to one notification.
    if not repeat:
      notify(summary, body, options=options, actions=actions)
    return
  with record:
    fcntl.flock(record, fcntl.LOCK_EX)
    record.seek(0)
    last, _, state = record.read().partition(" ")
    if repeat and state.startswith("finished"):
      return
    if repeat and state.startswith("running "):
      body = state.removeprefix("running ")
    replace = ("-r", last) if last.isascii() and last.isdecimal() else ()
    sent = notify(summary, body, options=("-p", *options, *replace), actions=actions).stdout.strip()
    if sent.isascii() and sent.isdecimal():
      last = sent
    with suppress(OSError):
      record.truncate(0)
      if finished:
        state = f"finished {summary}"
      else:
        state = "offered" if actions else f"running {body}"
      record.write(f"{last} {state}")
      record.flush()


def dismiss_ready():
  """The setup's last word is no news once Omi is started."""
  record = Path(os.environ.get("XDG_RUNTIME_DIR") or "/nonexistent", "omarchy-voice-setup-notification")
  with suppress(OSError, subprocess.TimeoutExpired):
    summary = record.read_text().partition(" finished ")[2]  # as it was shown, whatever the language is now
    if summary:
      record.unlink()
      subprocess.run(["omarchy-shell", "-q", "notifications", "dismissExact", "omarchy-action", summary], capture_output=True, timeout=3)


def offer_first_setup(language):
  replace_setup_notification(
    voice_phrase(language, "voice.setupOffer"), voice_phrase(language, "voice.setupOfferBody"),
    options=("--sticky", "--transient"),  # not put back after a restart, as the next press asks again
    actions=(
      "--action", voice_phrase(language, "voice.yesAction"), "omarchy-voice", "language", "--first-setup", language,
      "--action", voice_phrase(language, "voice.noAction"), "true",
    ),
  )


def install_wallets(language):
  """What Omi pays with. It works without them, so a password not given just leaves them out."""
  if subprocess.run(["omarchy-pkg-missing", *WALLET_PACKAGES]).returncode:
    return
  installed = subprocess.run(
    ["omarchy-sudo-prompt", "pacman", "-S", "--noconfirm", "--needed", "--", *WALLET_PACKAGES],
    stdin=subprocess.DEVNULL, env={**os.environ, "OMARCHY_SUDO_REASON": voice_phrase(language, "voice.walletsReason")},
  )
  if installed.returncode not in (0, 126):
    notify(voice_phrase(language, "voice.walletsFailed"), voice_phrase(language, "voice.walletsFailedBody"))


def notify_installing(language, *, repeat=False):
  try:
    recommendation = None if repeat else recommended_voice(language)
  except Exception:
    # The size is a nicety; setup reports any real problem itself.
    recommendation = None
  replace_setup_notification(
    voice_phrase(language, "voice.settingUp"),
    describe_download(language, recommendation) if recommendation else "",
    repeat=repeat, options=("--transient",),
  )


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


def setup_with_notifications(language, finish=lambda: ""):
  """`finish` sets up what else has to be there before it is called ready, and says what is missing if it could not."""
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
  output = re.sub(r"\x1b\[[0-?]*[ -/]*[@-~]", "", "\n".join((result.stdout, result.stderr))).strip().splitlines()
  if result.returncode != 0:
    reason = next((line for line in reversed(output) if line.startswith("Error:")), output[-1] if output else "")
    replace_setup_notification(voice_phrase(language, "voice.setupFailed"), reason, finished=True, options=("-u", "critical"))
  elif blocked := finish() or blocked_start(language, output):
    replace_setup_notification(voice_phrase(language, "voice.modelMissing"), blocked, finished=True, options=("--sticky",))
  else:
    # Setup can succeed while the departing model is still in use.
    replace_setup_notification(
      voice_phrase(language, "voice.ready"), result.stderr.strip() or voice_phrase(language, "voice.readyBody", name),
      finished=True, options=("--sticky",), actions=("--exec", "omarchy-voice", "start"),
    )
  return result.returncode
