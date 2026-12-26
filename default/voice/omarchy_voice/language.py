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
_LOCALE_ALIASES = {"tl": "fil", "iw": "he", "in": "id"}
_LANGUAGE_NAME_ALIASES = {
  "tagalog": "fil",
  "castilian": "es",
  "flemish": "nl",
  "mandarin": "zh",
  "cantonese": "yue",
  "nynorsk": "no",
  "bokmal": "no",
  "bokmål": "no",
}


def language_code(value: object) -> str:
  match = _CODE.fullmatch(value.strip()) if isinstance(value, str) else None
  if not match:
    return ""
  base, region = match.groups()
  base = _LOCALE_ALIASES.get(base.lower(), base.lower())
  return f"{base}-{region.upper()}" if region else base


@lru_cache
def _english_language_names() -> dict[str, str]:
  names = dict(_LANGUAGE_NAME_ALIASES)
  registry = _catalog(I18N / "locales.json")
  for code, entry in registry.items():
    if not isinstance(entry, dict):
      continue
    base = language_code(code).split("-")[0]
    english = str(entry.get("englishName") or "").strip()
    if base and english:
      names.setdefault(english.casefold(), base)
      names.setdefault(english.split(" (", 1)[0].casefold(), base)
  for code, english in _VOICE_ONLY_NAMES.items():
    base = language_code(code).split("-")[0]
    if base and english:
      names.setdefault(english.casefold(), base)
      names.setdefault(english.split(" (", 1)[0].casefold(), base)
  return names


def stt_language_code(value: object) -> str:
  code = language_code(value)
  if code:
    return code
  if not isinstance(value, str):
    return ""
  name = value.strip().casefold()
  if not name or name in ("unknown", "auto"):
    return ""
  return _english_language_names().get(name, "")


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


def locale_settings(language: str) -> dict:
  registry = _catalog(I18N / "locales.json")
  code = language_code(language)
  return registry.get(code, registry.get(code.split("-")[0], {}))


def voice_phrase(language: str, key: str, *values: str) -> str:
  code = language_code(language) or "en"
  base = code.split("-")[0]
  for locale in dict.fromkeys((code, base, "es-MX" if base == "es" else "en", "en")):
    value = _catalog(I18N / locale / "cli.json").get(key)
    if isinstance(value, str):
      return re.sub(r"%([1-9])", lambda match: str(values[int(match[1]) - 1])
                    if int(match[1]) <= len(values) else match[0], value)
  return key


def voice_locale(language: str) -> dict:
  registry = _catalog(I18N / "locales.json")
  base = language.split("-")[0]
  if base == "es" and language not in registry:
    return {"name": "Español (España)", "decimal": ","}
  return registry.get(language) or registry.get(base, {})


def reply_language_instruction(language: str, text_reply: bool = False) -> str:
  code = language_code(language)
  if not code:
    return ""
  locale = locale_settings(code)
  name = locale.get("englishName", _VOICE_ONLY_NAMES.get(code.split("-")[0], code))
  if text_reply:
    return f" The speaker's language is {name}. Reply in {name}. Keep tool arguments and verbatim dictation intact."
  return (
    f" The speaker's language is {name}. Reply in {name} using natural spoken wording, "
    "including local ways of saying numbers, dates and times. Keep tool arguments and verbatim dictation intact."
  )
