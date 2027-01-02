"""CLI entrypoint for `python3 -m omarchy_voice`."""

from __future__ import annotations

import argparse
import json
import subprocess
import sys

from .brain import agent_arguments, default_agent
from .conversation import kept
from .engine import (
  clear_voice_history,
  collect_doctor_report,
  load_mute_preference,
  load_subtitles_preference,
  read_voice_history,
  save_mute_preference,
  save_subtitles_preference,
  send_control_command,
  desktop_voice_language_changed,
  explain_not_ready,
  finish_voice_setup,
  list_available_effects,
  list_available_voices,
  load_effect_preference,
  load_voice_preference,
  respond_to_voice_offer,
  run_live_session,
  run_say,
  runtime_dir,
  save_effect_preference,
  save_voice_language,
  save_voice_preference,
  session_language,
  voice_language,
)
from .language import language_code, known_language, voice_phrase
from . import speakers
from .voice_setup import notify, setup_with_notifications


def run_speakers(args: argparse.Namespace) -> int:
  """Exits with 1 when it can't be done."""
  store, action, problem = speakers.SpeakerStore(), args.action, ""
  if action is None:
    known = store.load()
    for speaker in known["speakers"]:
      del speaker["templates"]
    if args.as_json:
      print(json.dumps(known, indent=2, ensure_ascii=False))
      return 0
    print(f"Voice Match: {'on' if known['enabled'] else 'off'} ({known['sensitivity']})")
    for speaker in known["speakers"]:
      print(f"{speaker['id']}  {speaker['name']}{'' if speaker['enabled'] else ' (off)'}")
    return 0
  if action == "add":
    if not (name := speakers.clean_name(" ".join(args.name))):
      problem = "A speaker needs a name."
    elif not speakers.available():
      problem = "Voice Match isn't installed. Run: omarchy voice speakers install"
    elif not send_control_command(f"enroll {'now' if args.now else 'start'} {name}"):
      problem = "Start Omi first, and add one speaker at a time."
  elif action in ("cancel", "anyone"):
    if not send_control_command({"cancel": "enroll cancel", "anyone": "hear anyone"}[action]):
      problem = "Omi isn't running."
  elif action != "reload":
    if action in ("on", "off") and not store.turn(action == "on"):
      problem = "Add a speaker first."
    elif action in ("enable", "disable") and not store.set_speaker_enabled(args.id, action == "enable"):
      problem = f"No speaker has the ID {args.id}."
    elif action == "remove" and not store.remove(args.id):
      problem = f"No speaker has the ID {args.id}."
    elif action == "sensitivity":
      store.set_sensitivity(args.level)
    elif action == "clear":
      store.clear()
  if problem:
    print(f"omarchy-voice: {problem}", file=sys.stderr)
    return 1
  if action not in ("add", "cancel", "anyone"):
    send_control_command("speakers reload")
  return 0


def main(argv: list[str] | None = None) -> int:
  parser = argparse.ArgumentParser(prog="omarchy-voice")
  sub = parser.add_subparsers(dest="cmd", required=True)

  p_run = sub.add_parser("run", help="Run voice session")
  p_run.add_argument("--once", action="store_true", help="Listen for one turn, reply, and exit")
  p_run.add_argument("--voice", default="", help="Speaker voice preset (woman, man) or Kokoro ID")

  p_voice = sub.add_parser("voice", help="Show or set the preferred voice (woman, man, server voice, or custom plugin)")
  p_voice.add_argument("name", nargs="?", default="", help="Voice preset (woman, man), server voice ID, or ~/.config/omarchy/voice/voices/<name>. To use a plugin outside English, list its language codes in <name>.languages beside it.")
  p_voice.add_argument("--list", action="store_true", dest="list_all", help="List available built-in, custom plugin, and active server voices")
  p_voice.add_argument("--preview", action="store_true", help="Speak a short sample in the chosen voice")

  p_effect = sub.add_parser("effect", help="Show or set the Voice HUD visual effect")
  p_effect.add_argument("name", nargs="?", default="", help="Effect name (auto for the theme's own, halo, ribbons, bars, blocks, orb, clippy, omi, or custom ~/.config/omarchy/voice/effects/<name>.qml)")
  p_effect.add_argument("--list", action="store_true", dest="list_all", help="List available built-in and user effects")

  p_language = sub.add_parser("language", help="Show or set the speech language")
  p_language.add_argument("code", nargs="?", help="Language code or auto to follow Omarchy")
  p_language.add_argument("token", nargs="?", help=argparse.SUPPRESS)
  language_mode = p_language.add_mutually_exclusive_group()
  language_mode.add_argument("--desktop-change", action="store_true", help=argparse.SUPPRESS)
  language_mode.add_argument("--clean-up", action="store_true", help=argparse.SUPPRESS)
  language_mode.add_argument("--install", action="store_true", help=argparse.SUPPRESS)
  language_mode.add_argument("--decline", action="store_true", help=argparse.SUPPRESS)

  p_sub = sub.add_parser("subtitles", help="Show or set live Omi subtitles")
  p_sub.add_argument("state", nargs="?", choices=("on", "off"), help="Turn live subtitles on or off")
  p_sub.add_argument("--current", action="store_true", help="Print on or off")

  p_mute = sub.add_parser("mute", help="Show or set Omi spoken voice mute")
  p_mute.add_argument("state", nargs="?", choices=("on", "off"), help="Mute or unmute Omi's spoken voice")
  p_mute.add_argument("--current", action="store_true", help="Print on or off")

  p_hist = sub.add_parser("history", help="Show or clear Omi's conversation history")
  p_hist.add_argument("action", nargs="?", choices=("clear",), help="Clear the current conversation history")
  p_hist.add_argument("--json", action="store_true", dest="as_json", help="Output conversation history as JSON")

  p_speakers = sub.add_parser("speakers", help="Show or change whose voices Omi listens to")
  p_speakers.add_argument("--json", action="store_true", dest="as_json", help="Output the speakers as JSON")
  do = p_speakers.add_subparsers(dest="action")
  do.add_parser("on", help="Listen only to the speakers")
  do.add_parser("off", help="Listen to everyone")
  do.add_parser("sensitivity", help="How alike a voice has to be").add_argument("level", choices=tuple(speakers.LIKENESS))
  p_add = do.add_parser("add", help="Learn a voice with the Omi that is running")
  p_add.add_argument("--now", action="store_true", help="Don't wait for Omi to finish her answer")
  p_add.add_argument("name", nargs="+")
  do.add_parser("cancel", help="Stop learning a voice")
  for action, summary in (("enable", "Listen to a speaker"), ("disable", "Don't listen to a speaker"), ("remove", "Forget a speaker")):
    do.add_parser(action, help=summary).add_argument("id")
  do.add_parser("clear", help="Forget everyone")
  do.add_parser("anyone", help="Listen to the next voice, whoever's it is")
  do.add_parser("reload", help="Have the Omi that is running read them again")

  p_say = sub.add_parser("say", help="Speak text aloud via the active local voice model")
  p_say.add_argument("--voice", default="", help="Speaker voice preset (woman, man) or Kokoro ID")
  p_say.add_argument("--language", default="", help="Speak in this language instead of the current Voice language")
  p_say.add_argument("text", nargs="+", help="Text to speak")

  p_doc = sub.add_parser("doctor", help="Check audio, omarchy-models voice server, and brain readiness")
  p_doc.add_argument("--json", action="store_true", dest="as_json")
  p_doc.add_argument("--for-start", action="store_true", help=argparse.SUPPRESS)
  p_doc.add_argument("--voice", default="", help=argparse.SUPPRESS)

  sub.add_parser("agent-arguments", help=argparse.SUPPRESS)

  args = parser.parse_args(argv)

  if args.cmd == "agent-arguments":
    agent = default_agent()
    print("\0".join(agent_arguments(agent, kept(runtime_dir(), agent, screen=False))), end="\0")
    return 0

  if args.cmd == "language":
    try:
      if args.desktop_change:
        if not args.code or not known_language(args.code):
          p_language.error("--desktop-change requires an Omarchy language code")
        desktop_voice_language_changed(args.code)
      elif args.clean_up:
        finish_voice_setup()
      elif args.install and not args.token:
        language = language_code(args.code) if args.code else voice_language()
        if not known_language(language):
          p_language.error("--install needs an Omarchy language code")
        return setup_with_notifications(language)
      elif args.install or args.decline:
        if not args.code or not known_language(args.code) or not args.token:
          p_language.error("Voice offer actions require a language code and token")
        return respond_to_voice_offer(args.code, args.token, install=args.install)
      else:
        print(save_voice_language(args.code) if args.code else voice_language())
    except (OSError, ValueError) as exc:
      print(f"omarchy-voice: {exc}", file=sys.stderr)
      return 2
    except subprocess.CalledProcessError as exc:
      if args.code and not args.desktop_change:
        print(voice_language())
        print(voice_phrase(voice_language(), "voice.cleanupDeferred"), file=sys.stderr)
      return exc.returncode
    return 0

  if args.cmd == "doctor":
    report = collect_doctor_report(args.voice)
    if args.for_start:
      if report["speech_ready"]:  # without a brain, Omi still starts, and says what is missing
        return 0
      explain_not_ready(report)
    if args.as_json:
      print(json.dumps(report, indent=2))
    else:
      vm = report["voice_model"]
      a = report["audio"]
      b = report["brain"]
      print(f"Omi Doctor ({'READY' if report['ready'] else 'NOT SET UP'})")
      if vm:
        where = f"remote:{vm['host']}" if vm["remote"] else "local"
        print(f"  Voice model: {vm['recipe']} ({vm['unit']}, {where}, {vm['endpoint']})")
      else:
        print("  Voice model: none")
      print(
        f"  Audio:       pw-record={'ok' if a['pw_record'] else 'missing'} "
        f"pw-play={'ok' if a['pw_play'] else 'missing'} "
        f"webrtc-aec={'ok' if a['webrtc_aec'] else 'missing'}"
      )
      print(f"  Brain:       agent={b['default_agent']} local={b['local_model_active'] or 'none'}")
    return 0 if report["ready"] else 1

  if args.cmd == "voice":
    if args.list_all:
      for v in list_available_voices():
        print(v)
      return 0
    if not args.name:
      current = load_voice_preference()
      print(f"Current voice: {current} (available: {', '.join(list_available_voices())})")
      return 0
    chosen = save_voice_preference(args.name)
    print(f"Voice set to: {chosen}")
    if args.preview:
      try:
        locale = session_language()
        run_say(voice_phrase(locale, "voice.voiceSample", chosen), voice=chosen, language=locale)
      except Exception:
        pass
    return 0

  if args.cmd == "effect":
    if args.list_all:
      for eff in list_available_effects():
        print(eff)
      return 0
    if not args.name:
      current = load_effect_preference()
      print(f"Current effect: {current} (available: {', '.join(list_available_effects())})")
      return 0
    try:
      chosen = save_effect_preference(args.name)
    except ValueError as exc:
      print(f"omarchy-voice: {exc}", file=sys.stderr)
      return 2
    print(f"Effect set to: {chosen}")
    return 0

  if args.cmd == "subtitles":
    if args.current and args.state:
      p_sub.error("--current cannot be combined with on/off")
    if args.state and not args.current:
      enabled = save_subtitles_preference(args.state == "on")
      print("on" if enabled else "off")
    else:
      print("on" if load_subtitles_preference() else "off")
    return 0

  if args.cmd == "mute":
    if args.current and args.state:
      p_mute.error("--current cannot be combined with on/off")
    if args.state and not args.current:
      enabled = save_mute_preference(args.state == "on")
      send_control_command("mute on" if enabled else "mute off")
      print("on" if enabled else "off")
    else:
      print("on" if load_mute_preference() else "off")
    return 0

  if args.cmd == "history":
    if args.action == "clear":
      clear_voice_history()
      return 0
    entries = read_voice_history()
    if args.as_json:
      print(json.dumps({"history": entries}, indent=2, ensure_ascii=False))
    else:
      for entry in entries:
        who = "You" if entry.get("role") == "user" else "Omi"
        print(f"{who}: {entry.get('content', '')}")
    return 0

  if args.cmd == "speakers":
    return run_speakers(args)

  if args.cmd == "say":
    language = language_code(args.language)
    if args.language and not known_language(language):
      p_say.error("--language needs an Omarchy language code, such as da or en")
    try:
      return run_say(" ".join(args.text), voice=args.voice, language=language)
    except RuntimeError as exc:
      print(f"omarchy-voice: {exc}", file=sys.stderr)
      return 1

  if args.cmd == "run":
    try:
      return run_live_session(once=args.once, voice=args.voice)
    except Exception as exc:
      # Omi starts from a hotkey, where nobody sees the log.
      notify(voice_phrase(voice_language(), "voice.setupFailed"), str(exc))
      raise

  return 2


if __name__ == "__main__":
  sys.exit(main())
