"""What was said, for when Omi is called again. It is kept in the runtime directory, which is memory and is gone after logging out."""
from __future__ import annotations

import json
import os
from pathlib import Path
import time

KEPT_SECS = 12 * 3600
# What came from the screen keeps the web and other brains out of the conversation, so it is let go of soon.
SCREEN_KEPT_SECS = 10 * 60


def _file(runtime_dir: Path) -> Path:
  return runtime_dir / "conversation.json"


def keep(runtime_dir: Path, brain: list, said: dict) -> None:
  """Keep what was said, for the brain that heard it and no other. The first `before_screen` messages have nothing from the screen in them."""
  path = _file(runtime_dir)
  if not said["history"]:
    path.unlink(missing_ok=True)
    return
  new = path.with_suffix(".new")
  with open(os.open(new, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600), "w", encoding="utf-8") as file:
    json.dump({**said, "brain": brain, "at": time.time()}, file)
  new.replace(path)


def kept(runtime_dir: Path, brain: list, screen: bool) -> dict:
  """What was said before, with what came from the screen only where that may be used."""
  try:
    said = json.loads(_file(runtime_dir).read_text(encoding="utf-8"))
    if said["brain"] != brain or time.time() - said["at"] > KEPT_SECS:
      return {}
    if said["screen_at"] and not (screen and time.time() - said["screen_at"] < SCREEN_KEPT_SECS):
      return {**said, "history": said["history"][:said["before_screen"]], "screen_at": 0}
    return said
  except (OSError, ValueError, KeyError, TypeError):
    return {}
