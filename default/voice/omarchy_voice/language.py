"""Voice locale, translated phrases and spoken reply instructions."""

from functools import lru_cache
import json
import os
from pathlib import Path
import re
import unicodedata


I18N = Path(__file__).resolve().parents[2] / "i18n"
UNSPACED_LANGUAGES = frozenset({"ja", "th", "zh"})
_CODE = re.compile(r"([a-z]{2,3})(?:[-_]([a-z]{2}))?", re.IGNORECASE | re.ASCII)
_NAME = re.compile("omarchy", re.IGNORECASE)
# "Omarchy" the way each language writes oh-mah-chee, as the sample on omachee.org says it.
_NAME_AS_SAID = {
  "ar": "أوماتشي", "bg": "Омачи", "bn": "ওমাচি", "ca": "Omatxi", "cs": "Omači", "da": "Omatji", "de": "Omatschi",
  "el": "Ομάτσι", "en": "Omaachee", "es": "Omachi", "et": "Omatši", "fa": "اوماچی", "fi": "Omatši", "fr": "Omatchi",
  "ga": "Omaitsí", "he": "אומאצ'י", "hi": "ओमाची", "hr": "Omači", "hu": "Omacsi", "id": "Omaci", "is": "Omatsí", "it": "Omaci",
  "ja": "オマーチー", "ko": "오마치", "lt": "Omači", "lv": "Omači", "ms": "Omaci", "nl": "Omatsjie", "no": "Omatchi", "pl": "Omaczi",
  "pt": "Omátchi", "ro": "Omaci", "ru": "Омачи", "si": "ඕමාචි", "sk": "Omači", "sl": "Omači", "sr": "Омачи", "sv": "Omatchi",
  "ta": "ஓமாச்சி", "th": "โอมาชี", "tr": "Omaçi", "uk": "Омачі", "ur": "اوماچی", "vi": "Ômachi", "zh": "欧玛奇",
}
_VOICE_ONLY_NAMES = {"es": "Spanish (Spain)"}
_LOCALE_ALIASES = {"tl": "fil", "iw": "he", "in": "id"}


def language_code(value: object) -> str:
  match = _CODE.fullmatch(value.strip()) if isinstance(value, str) else None
  if not match:
    return ""
  base, region = match.groups()
  base = _LOCALE_ALIASES.get(base.lower(), base.lower())
  return f"{base}-{region.upper()}" if region else base


def name_as_said(text: str, language: str = "") -> str:
  """What a voice is given to read, so that it says the name right."""
  return _NAME.sub(_NAME_AS_SAID.get(language_code(language).split("-")[0] or "en", "Omachi"), text)


def language_matches(languages: tuple[str, ...], language: str) -> bool:
  base, _, region = language.partition("-")
  if region:
    return language in languages or base in languages
  return language in languages or any(code.startswith(f"{base}-") for code in languages)


def is_question(text: str, language: str | None = None) -> bool:
  # Greek uses a semicolon for questions. For approval, treat it as a question in any language.
  if ";" in text and (language is None or language_matches(("el",), language_code(language))):
    return True
  return any("QUESTION" in unicodedata.name(char, "") for char in text)


def normalize_spoken_command(text: str) -> str:
  """The same for every way a transcript can write it, as with ¡para! or the apostrophe in toʻxta."""
  command = re.sub("[ʻ‘’ʼ]", "'", unicodedata.normalize("NFC", " ".join(text.casefold().split()))).lstrip("¡")
  while command and unicodedata.category(command[-1]).startswith("P"):
    command = command[:-1].rstrip()
  return command


def is_phrase(text: str, phrases: str) -> bool:
  return normalize_spoken_command(text) in map(normalize_spoken_command, phrases.split("|"))


def is_spoken_command(language: str, text: str, phrases: str) -> bool:
  """Match a complete command, optionally preceded by a greeting or Omi's name."""
  if is_question(text, language):
    return False
  if is_phrase(text, phrases):
    return True

  prefixes = voice_phrase(language, "voice.commandPrefixes") + "|" + voice_phrase("en", "voice.commandPrefixes")
  names = set(map(normalize_spoken_command, prefixes.split("|"))) - {""}
  if not names:
    return False
  choices = "|".join(map(re.escape, sorted(names, key=len, reverse=True)))
  separator = r"\W*" if language.split("-")[0] in UNSPACED_LANGUAGES else r"\W+"
  words = re.sub(rf"^(?:(?:{choices}){separator})+", "", normalize_spoken_command(text))
  return is_phrase(words, phrases)


def is_local_stop_phrase(language: str, text: str) -> bool:
  return is_spoken_command(language, text, voice_phrase(language, "voice.stopPhrases"))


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
