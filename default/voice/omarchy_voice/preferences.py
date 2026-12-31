"""Read voice preferences without starting the audio and agent engines."""

import json
import os
from pathlib import Path

from .language import desktop_language, language_code


def voice_config_path() -> Path:
  xdg = os.environ.get("XDG_CONFIG_HOME", "").strip()
  base = Path(xdg) if (xdg and os.path.isabs(xdg)) else (Path.home() / ".config")
  return base / "omarchy" / "voice.json"


def load_voice_config() -> dict:
  path = voice_config_path()
  try:
    if path.is_file():
      data = json.loads(path.read_text(encoding="utf-8"))
      if isinstance(data, dict):
        return data
  except Exception:
    pass
  return {}


def voice_language() -> str:
  return language_code(load_voice_config().get("language")) or desktop_language(voice_config_path().parent)
