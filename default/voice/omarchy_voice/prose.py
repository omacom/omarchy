"""Streaming spoken-prose sanitizer and clause chunker.

Turns streaming LLM markdown tokens into clean, natural spoken clauses
so TTS can start synthesizing from the very first sentence without
reading code blocks, URLs, or markdown syntax aloud.
"""

from __future__ import annotations

import re

_LINK_RE = re.compile(r"\[([^\]]+)\]\([^)]+\)")
_URL_RE = re.compile(r"https?://\S+")
_INLINE_CODE_RE = re.compile(r"`([^`]*)`")
_HEADING_RE = re.compile(r"(?m)^\s{0,3}#{1,6}\s+")
_BULLET_RE = re.compile(r"(?m)^\s*[-*•]\s+")
_NUMBERED_RE = re.compile(r"(?m)^\s*\d+\.\s+")
_EMPHASIS_RE = re.compile(r"[*_~]+")
_WHITESPACE_RE = re.compile(r"\s+")
_SENTENCE_SPLIT_RE = re.compile(r"(?<=[.!?])\s+(?=[A-Z0-9\"'“‘(\[])|(?<=[.!?])\s+$|\n+")
_CLAUSE_SPLIT_RE = re.compile(r"(?<=[,;:])\s+")


def sanitize_spoken_text(text: str) -> str:
  """Clean a complete snippet of assistant output into plain spoken prose."""
  if not text:
    return ""
  # Strip fenced code blocks completely so TTS never reads raw source code.
  cleaned = re.sub(r"```[\s\S]*?```", " ", text)
  cleaned = _LINK_RE.sub(r"\1", cleaned)
  cleaned = _URL_RE.sub(" ", cleaned)
  cleaned = _INLINE_CODE_RE.sub(r"\1", cleaned)
  cleaned = _HEADING_RE.sub("", cleaned)
  cleaned = _BULLET_RE.sub("", cleaned)
  cleaned = _NUMBERED_RE.sub("", cleaned)
  cleaned = _EMPHASIS_RE.sub("", cleaned)
  cleaned = cleaned.replace("|", " ")
  cleaned = _WHITESPACE_RE.sub(" ", cleaned).strip()
  return cleaned


class SpokenProseChunker:
  """Incrementally converts streamed LLM text into low-latency TTS clauses."""

  def __init__(self, min_clause_chars: int = 36, max_clause_chars: int = 200) -> None:
    self.min_clause_chars = min_clause_chars
    self.max_clause_chars = max_clause_chars
    self._buf = ""
    self._in_code_fence = False
    self._fence_ticks = 0

  def feed(self, token: str) -> list[str]:
    """Feed a streamed token chunk and return zero or more speakable clauses."""
    if not token:
      return []

    # Track fenced code blocks (``` ... ```) across arbitrary token splits.
    i = 0
    n = len(token)
    while i < n:
      ch = token[i]
      if ch == "`":
        self._fence_ticks += 1
        if self._fence_ticks == 3:
          self._in_code_fence = not self._in_code_fence
          self._fence_ticks = 0
          if not self._in_code_fence:
            self._buf += " "
        i += 1
        continue

      if self._fence_ticks > 0:
        if not self._in_code_fence:
          self._buf += "`" * self._fence_ticks
        self._fence_ticks = 0

      if not self._in_code_fence:
        self._buf += ch
      i += 1

    return self._drain(final=False)

  def flush(self) -> list[str]:
    """Flush any remaining buffered text at end of stream."""
    if self._fence_ticks > 0 and not self._in_code_fence:
      self._buf += "`" * self._fence_ticks
    self._fence_ticks = 0
    return self._drain(final=True)

  def _drain(self, final: bool) -> list[str]:
    clauses: list[str] = []
    if not self._buf:
      return clauses

    # Hold back if an inline markdown link `[text](url` is still open.
    if not final and self._has_open_markdown_link(self._buf):
      return clauses

    # First emit complete sentences or newline-delimited lines.
    while True:
      m = _SENTENCE_SPLIT_RE.search(self._buf)
      if not m:
        break
      head = self._buf[: m.start()]
      self._buf = self._buf[m.end() :]
      cleaned = sanitize_spoken_text(head)
      if cleaned:
        clauses.append(cleaned)

    # Next, if buffer is long enough, split on a natural clause boundary (, ; :)
    # so TTS starts speaking early without waiting for a full long sentence.
    if not final and len(self._buf) >= self.min_clause_chars:
      m = _CLAUSE_SPLIT_RE.search(self._buf)
      if m and m.start() >= self.min_clause_chars:
        head = self._buf[: m.start()]
        self._buf = self._buf[m.end() :]
        cleaned = sanitize_spoken_text(head)
        if cleaned:
          clauses.append(cleaned)

    # Hard cap to avoid unbounded latency on run-on streams without punctuation.
    while not final and len(self._buf) >= self.max_clause_chars:
      cut = self._buf.rfind(" ", self.min_clause_chars, self.max_clause_chars)
      if cut <= 0:
        cut = self.max_clause_chars
      head = self._buf[:cut]
      self._buf = self._buf[cut:].lstrip()
      cleaned = sanitize_spoken_text(head)
      if cleaned:
        clauses.append(cleaned)

    if final:
      tail = sanitize_spoken_text(self._buf)
      self._buf = ""
      if tail:
        clauses.append(tail)

    return clauses

  @staticmethod
  def _has_open_markdown_link(text: str) -> bool:
    last_open = text.rfind("[")
    if last_open == -1:
      return False
    tail = text[last_open:]
    if "](" in tail and ")" not in tail[tail.index("](") + 2 :]:
      return True
    return False
