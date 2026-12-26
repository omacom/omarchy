"""Which agent is at work, so what it asks of the person carries its own icon and name."""

import importlib.util
import os
from functools import cache
from pathlib import Path

ROBOT = "\U000f06a9"
# Its mark in Omarchy's icon font (default/fonts/omarchy/README.md), or where that has none, in the Nerd Font.
GLYPHS = {"claude": "\ue90e", "codex": "\ue905", "agy": "\ue91c", "grok": "\ue904", "opencode": "\ue902", "cursor": "\ue90d", "copilot": "\uf4b8",
          "hermes": "\ue90a", "kimi": "\ue91d", "qwen": "\ue910", "devin": "\ue918", "muse": "\ue91f", "deepseek": "\ue911", "minimax": "\ue912"}


@cache
def agent() -> tuple:
  """Its glyph and name, found as the password prompt finds them, or a robot and "Agent". This names it and proves
  nothing: any program can call itself claude."""
  found = None
  try:
    path = Path(__file__).resolve().parents[3] / "shell/plugins/polkit/requester.py"
    spec = importlib.util.spec_from_file_location("omarchy_requester", path)
    requester = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(requester)
    found = requester.agent_of(Path("/proc"), os.getpid())
  except (OSError, ImportError, AttributeError):
    pass
  mark, name = found or (None, "Agent")
  return GLYPHS.get(mark, ROBOT), name
