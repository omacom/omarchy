"""Voice locale, translated phrases and spoken reply instructions."""

from functools import lru_cache
import json
import os
from pathlib import Path
import re
import unicodedata


I18N = Path(__file__).resolve().parents[2] / "i18n"
_CODE = re.compile(r"([a-z]{2,3})(?:[-_]([a-z]{2}))?", re.IGNORECASE | re.ASCII)
_VOICE_ONLY_NAMES = {"es": "Spanish (Spain)"}
_WAVE_LANGUAGES = {
  "de", "es", "es-MX", "fr", "pt", "pt-BR", "it", "nl", "sv", "no", "pl", "ja", "zh-CN", "zh-TW", "ko",
}


def language_code(value: object) -> str:
  match = _CODE.fullmatch(value.strip()) if isinstance(value, str) else None
  if not match:
    return ""
  base, region = match.groups()
  return f"{base.lower()}-{region.upper()}" if region else base.lower()


def language_matches(languages: tuple[str, ...], language: str) -> bool:
  base, _, region = language.partition("-")
  if region:
    return language in languages or base in languages
  return language in languages or any(code.startswith(f"{base}-") for code in languages)


def normalize_spoken_command(text: str) -> str:
  command = " ".join(text.casefold().split())
  while command and unicodedata.category(command[-1]).startswith("P"):
    command = command[:-1].rstrip()
  return command


def is_local_stop_phrase(language: str, text: str) -> bool:
  return normalize_spoken_command(text) in voice_phrase(language, "voice.stopPhrases").split("|")


@lru_cache
def _catalog(path: Path) -> dict:
  try:
    values = json.loads(path.read_text(encoding="utf-8"))
    return values if isinstance(values, dict) else {}
  except (OSError, ValueError):
    return {}


def desktop_language(config_dir: Path) -> str:
  path = Path(os.environ.get("OMARCHY_LANGUAGE_FILE") or config_dir / "language")
  try:
    code = language_code(path.read_text(encoding="utf-8").split("\n", 1)[0])
  except (OSError, ValueError):
    return "en"
  return code if known_language(code) else "en"


def known_language(code: str) -> bool:
  registry = _catalog(I18N / "locales.json")
  base = code.split("-")[0]
  return code in registry or base in registry or base in _VOICE_ONLY_NAMES


def keeps_localized_session(code: str) -> bool:
  return code in _WAVE_LANGUAGES or code.split("-")[0] in _WAVE_LANGUAGES


def voice_phrase(language: str, key: str, *values: str) -> str:
  code = language_code(language) or "en"
  for locale in dict.fromkeys((code, code.split("-")[0], "en")):
    value = _catalog(I18N / locale / "cli.json").get(key)
    if isinstance(value, str):
      return re.sub(r"%([1-9])", lambda match: str(values[int(match[1]) - 1])
                    if int(match[1]) <= len(values) else match[0], value)
  return key


def reply_language_instruction(language: str) -> str:
  code = language_code(language)
  if not code:
    return ""
  locale = _catalog(I18N / "locales.json").get(code) or _catalog(I18N / "locales.json").get(code.split("-")[0], {})
  name = locale.get("englishName", _VOICE_ONLY_NAMES.get(code.split("-")[0], code))
  return (
    f" The speaker's language is {name}. Reply in {name} using natural spoken wording, "
    "including local ways of saying numbers, dates and times. Keep tool arguments and verbatim dictation intact."
  )
