"""When each word of a sentence is heard, for the subtitles to follow.

The voice models don't say when a word starts, so this shares the length of the
sentence out by how long each word takes to say, with a rest after punctuation.
"""
from __future__ import annotations

from array import array
import re
import time
from typing import Callable, Iterable, Iterator

PLAYBACK_DELAY_MS = 55  # from writing audio to hearing it
SYLLABLES_PER_SEC = 5.8  # as Omi's own voices speak
LONGEST_WORD = 32
QUIET = 220
_VOWELS = re.compile(r"[aeiouyà-öø-ÿ]+", re.IGNORECASE)
_LATIN = re.compile(r"[a-zà-öø-ÿ]", re.IGNORECASE)

_RIGHT_TO_LEFT = "\u0590-\u08ff\ufb1d-\ufdff\ufe70-\ufefc"
_LEFT_TO_RIGHT = rf"[^\W\d_{_RIGHT_TO_LEFT}]"  # a letter of any other script
# Several words in a row that read against the rest of the sentence. One at a time, they would come out backwards.
_AGAINST = re.compile(
  rf"(?=.*[{_RIGHT_TO_LEFT}]).*{_LEFT_TO_RIGHT}\S*\s+\S*(?:{_LEFT_TO_RIGHT}|[0-9])|[^{_RIGHT_TO_LEFT}]*{_LEFT_TO_RIGHT}.*[{_RIGHT_TO_LEFT}]\S*\s+\S*[{_RIGHT_TO_LEFT}]",
  re.DOTALL,
)


def _weights(word: str, last: bool) -> tuple[float, float]:
  """How long the word takes, and the rest after it."""
  letters = re.sub(r"\W", "", word)
  if letters.isdigit():
    syllables = min(8, len(letters) * 2)
  elif _LATIN.search(letters):
    syllables = len(_VOWELS.findall(letters))
  else:
    syllables = len(letters) // 2
  rest = 0.0
  ending = word.rstrip("\"'\u201d\u2019)]}")
  if ending.endswith((",", ";", ":", "،", "؛")):
    rest = 1.6
  elif ending.endswith((".", "!", "?", "…", "—", "–", "؟")):
    rest = 0.4 if last else 2.4
  return 0.45 + 0.55 * max(1, syllables) + 0.04 * len(letters), rest


def _sentence(text: str) -> list[tuple[float, float]]:
  words = text.split()
  # Without spaces between the words there is nothing to follow.
  if any(len(word) > LONGEST_WORD for word in words) or re.search(r"[\u0e00-\u0eff\u1000-\u109f\u1780-\u17ff\u3040-\u30ff\u3400-\u9fff]", text):
    return []
  if _AGAINST.match(text):
    return []
  return [_weights(word, i == len(words) - 1) for i, word in enumerate(words)]


def heard_at_ms() -> int:
  """When audio written now is heard, on the HUD's clock."""
  return round(time.time() * 1000) + PLAYBACK_DELAY_MS


def estimated_ms(text: str) -> int:
  return round(sum(said + rest for said, rest in _sentence(text)) / SYLLABLES_PER_SEC * 1000)


def audible(pcm: bytes) -> tuple[int, int] | None:
  """The first and last samples of s16 mono audio that can be heard, if any can."""
  samples = array("h", pcm[:len(pcm) // 2 * 2])
  first, last = 0, len(samples) - 1
  while last >= 0 and abs(samples[last]) <= QUIET:
    last -= 1
  if last < 0:
    return None
  while abs(samples[first]) <= QUIET:
    first += 1
  return first, last


def word_starts_ms(text: str, duration_ms: int) -> list[int]:
  """Where each word of the text starts, or nothing where the words can't be told apart."""
  sentence = _sentence(text)
  total = sum(said + rest for said, rest in sentence)
  starts, at = [], 0.0
  for said, rest in sentence:
    starts.append(round(at / total * duration_ms))
    at += said + rest
  return starts


def watched(
  parts: Iterable[bytes], sample_rate: int, started: Callable[[int], None], ended: Callable[[int], None],
) -> Iterator[bytes]:
  """Pass audio on as it comes, and tell when its words are first heard, and for how long once it is whole."""
  passed = 0
  first = last = None
  playing_at = 0
  for part in parts:
    if part and not passed:
      playing_at = heard_at_ms()
    span = audible(part)
    if span:
      last = passed + span[1]
      if first is None:
        first = passed + span[0]
        started(playing_at + first * 1000 // sample_rate)
    passed += len(part) // 2
    yield part
  if first is not None:
    ended((last - first) * 1000 // sample_rate)
