"""Spoken commands of the user's own, from ~/.config/omarchy/voice/commands/*.toml, run without asking an agent.

    [words.room]                 # what {room} can be said as, and what the command gets
    "living room" = "living-room"

    [[command]]
    say = ["(set|dim) (the )?{room} lights? to {number}"]   # regular expressions for the whole request
    run = ["my-lights", "{room}", "{number}"]
    reply = "{room} lights at {number} percent."             # with the words as they were said

Patterns match lowercase requests, in any language, after Omi strips the punctuation around them and English opening words like "please" and "no".
Use each slot only once per pattern. {number} is built in. Unmatched requests go to the agent as usual.
"""
from __future__ import annotations

import os
from pathlib import Path
import re
import sys
import tomllib

POLITE_PREFIX = (
  r"(?:so|but|and|uh|um|well|actually|wait|hey|hi|ok|okay"
  r"|omi|omarchy|omarchi|omarky|omarkey|amarchy|amarky|amarkey|a\s+markey|a\s+marky|o\s+markey"
  r"|please|can you|could you|would you|just)(?:[\s,]+|$)"
)
POLITE_PREFIX_RE = re.compile(rf"^(?:{POLITE_PREFIX})+", re.IGNORECASE)

_SLOT_RE = re.compile(r"\{([a-z_]+)\}")
_NUMBER = r"(?P<number>\d{1,3})(?:\s*%| percent| degrees)?"


def _commands_dir() -> Path:
  return Path(os.environ.get("XDG_CONFIG_HOME") or Path.home() / ".config") / "omarchy/voice/commands"


def _match(config: dict, text: str) -> tuple[list[str], str] | None:
  words = config.get("words", {})

  def slot(m: re.Match) -> str:
    name = m.group(1)
    return _NUMBER if name == "number" else f"(?P<{name}>{'|'.join(map(re.escape, words[name]))})"

  for command in config.get("command", []):
    if not isinstance(command["say"], list):
      raise ValueError("say must be a list of patterns")
    for say in command["say"]:
      if m := re.fullmatch(_SLOT_RE.sub(slot, say), text):
        if not command["run"] or not isinstance(command["run"], list):
          raise ValueError("run must be a list with the command and its arguments")
        said = m.groupdict()
        meant = {name: words[name][word] if name in words else word for name, word in said.items() if word}
        return [_SLOT_RE.sub(lambda s: meant[s.group(1)], arg) for arg in command["run"]], \
          _SLOT_RE.sub(lambda s: said[s.group(1)], command["reply"])
  return None


def find(text: str) -> tuple[list[str], str] | None:
  """The command to run for a lowercase request, and what to say once it worked."""
  for path in sorted(_commands_dir().glob("*.toml")):
    try:
      if found := _match(tomllib.loads(path.read_text(encoding="utf-8")), text):
        return found
    except (OSError, ValueError, KeyError, TypeError, re.error) as error:
      print(f"omarchy-voice: skipping {path}: {error!r}", file=sys.stderr)
  return None
