"""CLI entrypoint for `python3 -m omarchy_voice`."""

from __future__ import annotations

import argparse
import json
import sys

from .config import ensure_default_config, load_config
from .engine import collect_doctor_report, run_live_session, run_say


def main(argv: list[str] | None = None) -> int:
  parser = argparse.ArgumentParser(prog="omarchy-voice")
  sub = parser.add_subparsers(dest="cmd", required=True)

  p_run = sub.add_parser("run", help="Run voice session")
  p_run.add_argument("--once", action="store_true", help="Listen for one turn, reply, and exit")
  p_run.add_argument("--no-aec", action="store_true", help="Disable PipeWire WebRTC echo cancellation")
  p_run.add_argument("--brain", choices=["auto", "local", "openai", "agent"], default=None)
  p_run.add_argument("--voice", type=int, default=None, help="Override Kokoro speaker ID")

  p_say = sub.add_parser("say", help="Speak text aloud via local/configured TTS")
  p_say.add_argument("--voice", type=int, default=None, help="Override Kokoro speaker ID")
  p_say.add_argument("text", nargs="+", help="Text to speak")

  p_doc = sub.add_parser("doctor", help="Check audio, runtime, models, and brain readiness")
  p_doc.add_argument("--json", action="store_true", dest="as_json")

  sub.add_parser("init-config", help="Write default ~/.config/omarchy/voice.toml if missing")

  args = parser.parse_args(argv)
  cfg = load_config()

  if args.cmd == "init-config":
    path = ensure_default_config()
    print(str(path))
    return 0

  if args.cmd == "doctor":
    report = collect_doctor_report(cfg)
    if args.as_json:
      print(json.dumps(report, indent=2))
    else:
      print(f"Omarchy Voice Doctor ({'READY' if report['ready'] else 'NOT SET UP'})")
      print(f"  Config:        {report['config_path']} ({'present' if report['config_exists'] else 'default'})")
      c = report["container"]
      print(
        f"  Container:     podman={'ok' if c['podman'] else 'missing'} "
        f"image={'ok' if c['image_ready'] else 'missing'} ({c['image']})"
      )
      a = report["audio"]
      print(
        f"  Audio:         pw-record={'ok' if a['pw_record'] else 'missing'} "
        f"pw-play={'ok' if a['pw_play'] else 'missing'} "
        f"webrtc-aec={'ok' if a['webrtc_aec'] else 'missing'}"
      )
      m = report["models"]
      print(
        f"  Models:        silero-vad={'ok' if m['silero_vad'] else 'missing'} "
        f"smart-turn-v3={'ok' if m['smart_turn_v3'] else 'missing'} "
        f"parakeet-tdt-v3={'ok' if m['parakeet_tdt_v3'] else 'missing'} "
        f"kokoro-82m={'ok' if m['kokoro_82m'] else 'missing'}"
      )
      b = report["brain"]
      print(
        f"  Brain:         mode={b['configured']} "
        f"local={b['local_model_active'] or 'none'} "
        f"agent={b['default_agent'] or 'none'}"
      )
    return 0 if report["ready"] else 1

  if args.cmd == "say":
    return run_say(cfg, " ".join(args.text), speaker_override=args.voice)

  if args.cmd == "run":
    return run_live_session(
      cfg,
      once=args.once,
      no_aec=args.no_aec,
      brain_override=args.brain,
      speaker_override=args.voice,
    )

  return 2


if __name__ == "__main__":
  sys.exit(main())
