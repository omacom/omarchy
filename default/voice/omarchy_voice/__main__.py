"""CLI entrypoint for `python3 -m omarchy_voice`."""

from __future__ import annotations

import argparse
import json
import sys

from .engine import (
  VOICE_PRESETS,
  collect_doctor_report,
  load_voice_preference,
  run_live_session,
  run_say,
  save_voice_preference,
)
from .tour import run_tour_session


def main(argv: list[str] | None = None) -> int:
  parser = argparse.ArgumentParser(prog="omarchy-voice")
  sub = parser.add_subparsers(dest="cmd", required=True)

  p_run = sub.add_parser("run", help="Run voice session")
  p_run.add_argument("--once", action="store_true", help="Listen for one turn, reply, and exit")
  p_run.add_argument("--voice", default="", help="Speaker voice preset (woman, man, child) or Kokoro ID")

  p_tour = sub.add_parser("tour", help="Run the interactive voice-led Omarchy tour")
  p_tour.add_argument("--voice", default="", help="Speaker voice preset (woman, man, child) or Kokoro ID")

  p_voice = sub.add_parser("voice", help="Show or set the preferred voice (woman, man, child)")
  p_voice.add_argument("name", nargs="?", default="", help="Voice preset (woman, man, child) or Kokoro ID")
  p_voice.add_argument("--preview", action="store_true", help="Speak a short sample in the chosen voice")

  p_say = sub.add_parser("say", help="Speak text aloud via the active local voice model")
  p_say.add_argument("--voice", default="", help="Speaker voice preset (woman, man, child) or Kokoro ID")
  p_say.add_argument("text", nargs="+", help="Text to speak")

  p_doc = sub.add_parser("doctor", help="Check audio, omarchy-models voice server, and brain readiness")
  p_doc.add_argument("--json", action="store_true", dest="as_json")

  args = parser.parse_args(argv)

  if args.cmd == "doctor":
    report = collect_doctor_report()
    if args.as_json:
      print(json.dumps(report, indent=2))
    else:
      vm = report["voice_model"]
      a = report["audio"]
      b = report["brain"]
      print(f"Omarchy Voice Doctor ({'READY' if report['ready'] else 'NOT SET UP'})")
      if vm:
        where = f"remote:{vm['host']}" if vm["remote"] else "local"
        print(f"  Voice model: {vm['recipe']} ({vm['unit']}, {where}, {vm['endpoint']})")
      else:
        print("  Voice model: none (run: omarchy models use best voice)")
      print(
        f"  Audio:       pw-record={'ok' if a['pw_record'] else 'missing'} "
        f"pw-play={'ok' if a['pw_play'] else 'missing'} "
        f"webrtc-aec={'ok' if a['webrtc_aec'] else 'missing'}"
      )
      print(f"  Brain:       local={b['local_model_active'] or 'none'} agent={b['default_agent'] or 'none'}")
    return 0 if report["ready"] else 1

  if args.cmd == "voice":
    if not args.name:
      current = load_voice_preference()
      print(f"Current voice: {current} (presets: {', '.join(VOICE_PRESETS)})")
      return 0
    chosen = save_voice_preference(args.name)
    print(f"Voice set to: {chosen}")
    if args.preview:
      try:
        run_say(f"Hi, I'm Omarchy using the {chosen} voice.", voice=chosen)
      except Exception:
        pass
    return 0

  if args.cmd == "say":
    return run_say(" ".join(args.text), voice=args.voice)

  if args.cmd == "run":
    return run_live_session(once=args.once, voice=args.voice)

  if args.cmd == "tour":
    return run_tour_session(voice=args.voice)

  return 2


if __name__ == "__main__":
  sys.exit(main())
