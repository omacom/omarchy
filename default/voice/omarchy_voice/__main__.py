"""CLI entrypoint for `python3 -m omarchy_voice`."""

from __future__ import annotations

import argparse
import json
import subprocess
import sys

from .brain_settings import BrainPreference, brain_choices, choose_brain, store_api_key
from .engine import (
  collect_doctor_report,
  desktop_voice_language_changed,
  explain_not_ready,
  finish_voice_setup,
  first_setup_running,
  list_available_effects,
  list_available_voices,
  load_brain_preference,
  load_confirm_destructive_actions,
  load_effect_preference,
  load_voice_preference,
  load_wake_word,
  respond_to_voice_offer,
  run_live_session,
  run_on_wake_word,
  run_say,
  save_brain_preference,
  save_confirm_destructive_actions,
  save_effect_preference,
  save_voice_language,
  save_voice_preference,
  save_wake_word,
  session_language,
  set_up_first_voice,
  voice_language,
)
from .language import language_code, known_language, voice_phrase
from .voice_setup import dismiss_ready, setup_with_notifications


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
  p_effect.add_argument("name", nargs="?", default="", help="Effect name (halo, ribbons, or custom ~/.config/omarchy/voice/effects/<name>.qml)")
  p_effect.add_argument("--list", action="store_true", dest="list_all", help="List available built-in and user effects")

  p_language = sub.add_parser("language", help="Show or set the speech language")
  p_language.add_argument("code", nargs="?", help="Language code or auto to follow Omarchy")
  p_language.add_argument("token", nargs="?", help=argparse.SUPPRESS)
  language_mode = p_language.add_mutually_exclusive_group()
  language_mode.add_argument("--desktop-change", action="store_true", help=argparse.SUPPRESS)
  language_mode.add_argument("--clean-up", action="store_true", help=argparse.SUPPRESS)
  language_mode.add_argument("--install", action="store_true", help=argparse.SUPPRESS)
  language_mode.add_argument("--first-setup", action="store_true", help=argparse.SUPPRESS)
  language_mode.add_argument("--decline", action="store_true", help=argparse.SUPPRESS)

  p_confirm = sub.add_parser("confirm-destructive-actions", help="Show or change voice command confirmation")
  p_confirm.add_argument("mode", nargs="?", choices=["on", "off"])

  p_wake = sub.add_parser("wake", help="Show or change whether \"Hey Omi\" starts Omi")
  p_wake.add_argument("mode", nargs="?", choices=["on", "off", "listen"])

  p_brain = sub.add_parser("brain", help="Show or set the preferred brain for replies")
  p_brain.add_argument("choice", nargs="*", help="local, agent <cli> [model], api <provider> <model>, or key <provider>")
  brain_mode = p_brain.add_mutually_exclusive_group()
  brain_mode.add_argument("--list", action="store_true", help="List the subscription and API routes set up on this machine")
  brain_mode.add_argument("--menu", action="store_true", help=argparse.SUPPRESS)

  p_say = sub.add_parser("say", help="Speak text aloud via the active local voice model")
  p_say.add_argument("--voice", default="", help="Speaker voice preset (woman, man) or Kokoro ID")
  p_say.add_argument("--language", default="", help="Speak in this language instead of the current Voice language")
  p_say.add_argument("text", nargs="+", help="Text to speak")

  p_doc = sub.add_parser("doctor", help="Check audio, omarchy-models voice server, and brain readiness")
  p_doc.add_argument("--json", action="store_true", dest="as_json")
  p_doc.add_argument("--for-start", action="store_true", help=argparse.SUPPRESS)

  args = parser.parse_args(argv)

  if args.cmd == "language":
    try:
      if args.desktop_change:
        if not args.code or not known_language(args.code):
          p_language.error("--desktop-change requires an Omarchy language code")
        desktop_voice_language_changed(args.code)
      elif args.clean_up:
        finish_voice_setup()
      elif args.first_setup:
        if not args.code or not known_language(args.code):
          p_language.error("--first-setup needs an Omarchy language code")
        return set_up_first_voice(args.code)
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
    report = collect_doctor_report()
    if args.for_start:
      if first_setup_running():
        return 1
      if report["speech_ready"]:  # without a brain it still does the simple things, and says what the rest takes
        dismiss_ready()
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
      print(f"  Brain:       preferred={b['preferred']} local={b['local_model_active'] or 'none'} agent={b['default_agent'] or 'none'}")
      if b["local_picks"]:
        print(f"  Local picks: {', '.join(b['local_picks'])}")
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

  if args.cmd == "say":
    language = language_code(args.language)
    if args.language and not known_language(language):
      p_say.error("--language needs an Omarchy language code, such as da or en")
    try:
      return run_say(" ".join(args.text), voice=args.voice, language=language)
    except RuntimeError as exc:
      print(f"omarchy-voice: {exc}", file=sys.stderr)
      return 1

  if args.cmd == "confirm-destructive-actions":
    if args.mode:
      save_confirm_destructive_actions(args.mode == "on")
    print("on" if load_confirm_destructive_actions() else "off")
    return 0

  if args.cmd == "wake":
    if args.mode == "listen":
      return run_on_wake_word()
    if args.mode:
      save_wake_word(args.mode == "on")
    print("on" if load_wake_word() else "off")
    return 0

  if args.cmd == "run":
    return run_live_session(once=args.once, voice=args.voice)

  if args.cmd == "brain":
    current = load_brain_preference()
    try:
      if args.list:
        for label, choice in brain_choices().items():
          print(f"{choice}\t{label}")
        return 0
      if args.menu:
        chosen = choose_brain(current)
        if chosen is None:
          return 0
      elif len(args.choice) == 2 and args.choice[0] == "key":
        store_api_key(args.choice[1])
        return 0
      elif args.choice:
        chosen = BrainPreference.parse(args.choice)
      else:
        print(current)
        return 0
      save_brain_preference(chosen)
      print(f"Voice brain set to {chosen}.")
    except (OSError, ValueError) as exc:
      print(f"omarchy-voice: {exc}", file=sys.stderr)
      return 2
    return 0

  return 2


if __name__ == "__main__":
  sys.exit(main())
