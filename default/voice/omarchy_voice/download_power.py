"""Setup-only downloader executed inside the power Podman image to fetch Qwen3 weights into /models.

Runs ONLY during `omarchy voice setup --profile power` (with network enabled and /models:rw).
At runtime the power container always runs with `--network=none` and `/models:ro`.
"""

from __future__ import annotations

import argparse
from pathlib import Path
import sys

QWEN3_ASR_REPO = "Qwen/Qwen3-ASR-0.6B"
QWEN3_TTS_CUSTOM_REPO = "Qwen/Qwen3-TTS-12Hz-0.6B-CustomVoice"
QWEN3_TTS_BASE_REPO = "Qwen/Qwen3-TTS-12Hz-0.6B-Base"


def main(argv: list[str] | None = None) -> int:
  parser = argparse.ArgumentParser(prog="omarchy-voice-download-power")
  parser.add_argument("--models", required=True)
  parser.add_argument("--with-clone-base", action="store_true")
  parser.add_argument("--force", action="store_true")
  args = parser.parse_args(argv)

  from huggingface_hub import snapshot_download

  root = Path(args.models)
  targets = [
    ("Qwen3-ASR 0.6B", QWEN3_ASR_REPO, root / "qwen3-asr-0.6b"),
    ("Qwen3-TTS 12Hz 0.6B CustomVoice", QWEN3_TTS_CUSTOM_REPO, root / "qwen3-tts-0.6b"),
  ]
  if args.with_clone_base:
    targets.append(("Qwen3-TTS 12Hz 0.6B Base (Voice Clone)", QWEN3_TTS_BASE_REPO, root / "qwen3-tts-0.6b-base"))

  for label, repo_id, dest in targets:
    if (dest / "config.json").is_file() and not args.force:
      print(f"  [ok] {label} already installed", flush=True)
      continue
    print(f"  [download] {label} ({repo_id})", flush=True)
    dest.mkdir(parents=True, exist_ok=True)
    snapshot_download(
      repo_id=repo_id,
      local_dir=str(dest),
      ignore_patterns=["*.md", ".gitattributes"],
    )
  return 0


if __name__ == "__main__":
  sys.exit(main())
