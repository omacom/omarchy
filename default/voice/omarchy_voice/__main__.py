"""CLI entrypoint for `python3 -m omarchy_voice`."""

from __future__ import annotations

import argparse
import json
import sys

from .engine import (
  VOICE_PRESETS,
  collect_doctor_report,
  load_record_preference,
  load_stt_preference,
  load_voice_preference,
  run_live_session,
  run_say,
  save_record_preference,
  save_stt_preference,
  save_voice_preference,
  voice_samples_dir,
)
from .stt import STT_ENGINES, SuperwhisperSTT
from .tour import run_tour_session


def main(argv: list[str] | None = None) -> int:
  parser = argparse.ArgumentParser(prog="omarchy-voice")
  sub = parser.add_subparsers(dest="cmd", required=True)

  p_run = sub.add_parser("run", help="Run voice session")
  p_run.add_argument("--once", action="store_true", help="Listen for one turn, reply, and exit")
  p_run.add_argument("--voice", default="", help="Speaker voice preset (woman, man) or Kokoro ID")
  p_run.add_argument("--stt", default="", help="STT engine (local, superwhisper, auto)")
  p_run.add_argument("--record", action="store_true", help="Save captured turn WAVs in runtime dir for debugging")

  p_tour = sub.add_parser("tour", help="Run the interactive voice-led Omarchy tour")
  p_tour.add_argument("--voice", default="", help="Speaker voice preset (woman, man) or Kokoro ID")

  p_voice = sub.add_parser("voice", help="Show or set the preferred voice (woman, man)")
  p_voice.add_argument("name", nargs="?", default="", help="Voice preset (woman, man) or Kokoro ID")
  p_voice.add_argument("--preview", action="store_true", help="Speak a short sample in the chosen voice")

  p_stt = sub.add_parser("stt", help="Show or set the preferred STT engine (local, superwhisper, auto)")
  p_stt.add_argument("name", nargs="?", default="", help="STT engine: local, superwhisper, or auto")

  p_rec = sub.add_parser("record", help="Enable or disable saving debug audio samples for tuning")
  p_rec.add_argument("mode", nargs="?", default="", help="on, off, or omit to show status")

  p_say = sub.add_parser("say", help="Speak text aloud via the active local voice model")
  p_say.add_argument("--voice", default="", help="Speaker voice preset (woman, man) or Kokoro ID")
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

  if args.cmd == "stt":
    if not args.name:
      current = load_stt_preference()
      sw = "available" if SuperwhisperSTT.is_available() else "not running"
      print(f"Current STT engine: {current} (options: {', '.join(STT_ENGINES)}; superwhisper={sw})")
      return 0
    if args.name.strip().lower() not in STT_ENGINES:
      print(f"Unknown STT engine {args.name!r}. Choose one of: {', '.join(STT_ENGINES)}", file=sys.stderr)
      return 2
    chosen = save_stt_preference(args.name)
    print(f"STT engine set to: {chosen}")
    return 0

  if args.cmd == "record":
    if not args.mode:
      enabled = load_record_preference()
      print(f"Debug recording: {'on' if enabled else 'off'} (dir: {voice_samples_dir()})")
      return 0
    low = args.mode.strip().lower()
    if low in ("on", "true", "1", "yes"):
      save_record_preference(True)
      print(f"Debug recording enabled -> {voice_samples_dir()}")
      return 0
    if low in ("off", "false", "0", "no"):
      save_record_preference(False)
      print("Debug recording disabled")
      return 0
    print("Usage: omarchy voice record [on|off]", file=sys.stderr)
    return 2

  if args.cmd == "say":
    return run_say(" ".join(args.text), voice=args.voice)

  if args.cmd == "run":
    return run_live_session(once=args.once, voice=args.voice, stt=args.stt, record=args.record)

  if args.cmd == "tour":
    return run_tour_session(voice=args.voice)

  return 2


if __name__ == "__main__":
  sys.exit(main())
