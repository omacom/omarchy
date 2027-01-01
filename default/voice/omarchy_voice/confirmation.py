"""Questions an agent asks before it goes on, answered aloud."""

import re
import unicodedata
from collections.abc import Callable
from dataclasses import dataclass, field
from threading import Event

from .language import normalize_spoken_command, voice_phrase


_CREDENTIAL_NAME = r"\b(?:[\w-]*[-_])?(?:password|passwd|token|api[-_]?key|secret)(?:[-_][\w-]+)?\b"
_DOUBLE_QUOTED_VALUE = r'(?:\\.|[^"\\])*'
_CREDENTIAL_WORD_PART = rf"""(?:'[^']*'|"{_DOUBLE_QUOTED_VALUE}"|\\.|[^\s'";&|()<>\\])"""
_SECRET = re.compile(
  rf"""
  (?P<label>
    (?:(?P<quote>(?P<double>")|')(?:\\[\s'";&|()<>]|[^\s'";&|()<>])*?)?
    (?:\b(?:authorization|x-api-key):[ \t]*(?:(?:bearer|basic)[ \t]+)?
        |\bbearer[ \t]+
        |{_CREDENTIAL_NAME}(?:=|[ \t]*:[ \t]*)
        |--{_CREDENTIAL_NAME}[ \t]+)
  )
  (?(quote)(?P<quoted>(?(double){_DOUBLE_QUOTED_VALUE}|[^']*))(?P=quote)(?P<suffix>{_CREDENTIAL_WORD_PART}*)
    |(?P<value>{_CREDENTIAL_WORD_PART}+))
  """,
  re.IGNORECASE | re.VERBOSE | re.DOTALL,
)


def _redact_secrets(text: str) -> str:
  def redact(match: re.Match) -> str:
    unquoted = match["suffix"] or match["value"] or ""
    if not match["quoted"] and re.fullmatch(r"""(?:''|"")*""", unquoted):
      return match[0]
    return match["label"] + "[redacted]" + (match["quote"] or "")

  return _SECRET.sub(redact, text)


def display_command(command: str) -> str:
  display = []
  for char in _redact_secrets(command):
    if char == "\\":
      display.append("\\\\")
    elif (
      char.isprintable() and not unicodedata.category(char).startswith("M")
      and unicodedata.bidirectional(char) not in {"R", "AL", "AN"}
      and char not in "\u115f\u1160\u2800\u3164\uffa0"
    ):
      display.append(char)
    else:
      display.append(ascii(char)[1:-1])
  return "".join(display)


def accepts_answer(transcript: str, language: str = "") -> bool:
  # Check before command normalization strips punctuation from a question, which ends in ; in Greek.
  if any(char == ";" or "QUESTION" in unicodedata.name(char, "") for char in transcript):
    return False
  answers = "|".join(voice_phrase(code, "voice.confirmAnswers") for code in ("en", language))
  answer = normalize_spoken_command(transcript)
  return bool(answer) and answer in answers.casefold().split("|")


@dataclass
class Confirmation:
  question: str
  command: str = ""
  directory: str = ""
  cancelled: Callable[[], bool] = lambda: False
  approved: bool = False
  done: Event = field(default_factory=Event)
