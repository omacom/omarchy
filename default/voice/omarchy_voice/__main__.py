"""CLI entrypoint for `python3 -m omarchy_voice`."""

from __future__ import annotations

import argparse
import json
import sys

from .engine import DEFAULT_VOICE, collect_doctor_report, run_live_session, run_say


def main(argv: list[str] | None = None) -> int:
  parser = argparse.ArgumentParser(prog="omarchy-voice")
  sub = parser.add_subparsers(dest="cmd", required=True)

  p_run = sub.add_parser("run", help="Run voice session")
  p_run.add_argument("--once", action="store_true", help="Listen for one turn, reply, and exit")
  p_run.add_argument("--voice", default=DEFAULT_VOICE, help="Speaker voice name or ID")

  p_say = sub.add_parser("say", help="Speak text aloud via the active local voice model")
  p_say.add_argument("--voice", default=DEFAULT_VOICE, help="Speaker voice name or ID")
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

  if args.cmd == "say":
    return run_say(" ".join(args.text), voice=args.voice)

  if args.cmd == "run":
    return run_live_session(once=args.once, voice=args.voice)

  return 2


if __name__ == "__main__":
  sys.exit(main())
