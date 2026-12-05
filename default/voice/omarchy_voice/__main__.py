"""CLI entrypoint for `python3 -m omarchy_voice`."""

from __future__ import annotations

import argparse
import json
import sys

from .config import ensure_default_config, load_config
from .engine import collect_doctor_report, run_live_session, run_say
from .hardware import detect_hardware, resolve_profile


def main(argv: list[str] | None = None) -> int:
  parser = argparse.ArgumentParser(prog="omarchy-voice")
  sub = parser.add_subparsers(dest="cmd", required=True)

  p_run = sub.add_parser("run", help="Run voice session")
  p_run.add_argument("--once", action="store_true", help="Listen for one turn, reply, and exit")
  p_run.add_argument("--no-aec", action="store_true", help="Disable PipeWire WebRTC echo cancellation")
  p_run.add_argument("--profile", choices=["auto", "lite", "power"], default=None)
  p_run.add_argument("--brain", choices=["auto", "local", "openai", "agent"], default=None)
  p_run.add_argument("--voice", type=int, default=None, help="Override Kokoro speaker ID")

  p_say = sub.add_parser("say", help="Speak text aloud via local/configured TTS")
  p_say.add_argument("--profile", choices=["auto", "lite", "power"], default=None)
  p_say.add_argument("--voice", type=int, default=None, help="Override Kokoro speaker ID")
  p_say.add_argument("text", nargs="+", help="Text to speak")

  p_doc = sub.add_parser("doctor", help="Check hardware, container, audio, models, and brain readiness")
  p_doc.add_argument("--profile", choices=["auto", "lite", "power"], default=None)
  p_doc.add_argument("--json", action="store_true", dest="as_json")

  p_hw = sub.add_parser("detect-hw", help="Print detected GPU backend and recommended profile as JSON")
  p_hw.add_argument("--profile", choices=["auto", "lite", "power"], default="auto")

  sub.add_parser("init-config", help="Write default ~/.config/omarchy/voice.toml if missing")

  args = parser.parse_args(argv)
  cfg = load_config()

  if args.cmd == "init-config":
    path = ensure_default_config()
    print(str(path))
    return 0

  if args.cmd == "detect-hw":
    hw = detect_hardware()
    print(
      json.dumps(
        {
          "gpu_backend": hw.gpu_backend,
          "ram_gib": hw.ram_gib,
          "recommended_profile": hw.recommended_profile,
          "resolved_profile": resolve_profile(args.profile, hw),
          "reason": hw.reason,
        }
      )
    )
    return 0

  if args.cmd == "doctor":
    report = collect_doctor_report(cfg, profile_override=args.profile)
    if args.as_json:
      print(json.dumps(report, indent=2))
    else:
      hw = report["hardware"]
      prof = report["profile"]
      c = report["container"]
      a = report["audio"]
      m = report["models"]
      b = report["brain"]
      print(f"Omarchy Voice Doctor ({'READY' if report['ready'] else 'NOT SET UP'})")
      print(f"  Config:        {report['config_path']} ({'present' if report['config_exists'] else 'default'})")
      print(f"  Hardware:      gpu={hw['gpu_backend']} ram={hw['ram_gib']}GiB recommended={hw['recommended_profile']} ({hw['reason']})")
      print(f"  Profile:       active={prof['active']} (configured={prof['configured']}, stt={prof['stt_backend']}, tts={prof['tts_backend']})")
      print(
        f"  Container:     podman={'ok' if c['podman'] else 'missing'} "
        f"active={'ok' if c['image_ready'] else 'missing'} ({c['image']}) "
        f"[lite={'ok' if c['lite_image_ready'] else 'missing'}, power={'ok' if c['power_image_ready'] else 'missing'}]"
      )
      print(
        f"  Audio:         pw-record={'ok' if a['pw_record'] else 'missing'} "
        f"pw-play={'ok' if a['pw_play'] else 'missing'} "
        f"webrtc-aec={'ok' if a['webrtc_aec'] else 'missing'}"
      )
      print(
        f"  Models (lite): silero-vad={'ok' if m['silero_vad'] else 'missing'} "
        f"smart-turn-v3={'ok' if m['smart_turn_v3'] else 'missing'} "
        f"parakeet-tdt-v3={'ok' if m['parakeet_tdt_v3'] else 'missing'} "
        f"kokoro-82m={'ok' if m['kokoro_82m'] else 'missing'}"
      )
      print(
        f"  Models (power): qwen3-asr-0.6b={'ok' if m['qwen3_asr_0_6b'] else 'missing'} "
        f"qwen3-tts-0.6b={'ok' if m['qwen3_tts_0_6b'] else 'missing'}"
      )
      print(
        f"  Brain:         mode={b['configured']} "
        f"local={b['local_model_active'] or 'none'} "
        f"agent={b['default_agent'] or 'none'}"
      )
    return 0 if report["ready"] else 1

  if args.cmd == "say":
    return run_say(cfg, " ".join(args.text), speaker_override=args.voice, profile_override=args.profile)

  if args.cmd == "run":
    return run_live_session(
      cfg,
      once=args.once,
      no_aec=args.no_aec,
      profile_override=args.profile,
      brain_override=args.brain,
      speaker_override=args.voice,
    )

  return 2


if __name__ == "__main__":
  sys.exit(main())
