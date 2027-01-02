"""Spoken commands that run without asking an agent: requests in the words of a language's catalog, and the user's own.

The user's own are in ~/.config/omarchy/voice/commands/*.toml:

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
from typing import Iterable
import unicodedata

from .language import voice_phrase

# What people can ask for in other languages than English, which has patterns and a model of its own: the words it takes, the words
# that can come with them, in any order, and the desktop tool. Sound stands for what the language's catalog has as voice.wordSound.
_REQUESTS = (
  ("Mute", "Sound Music Computer On", "adjust_audio", {"action": "mute"}),
  ("Sound Off", "", "adjust_audio", {"action": "mute"}),
  ("Unmute", "Sound Music Computer Previous", "adjust_audio", {"action": "unmute"}),
  ("Mute Off", "Sound", "adjust_audio", {"action": "unmute"}),
  ("Sound On", "Previous", "adjust_audio", {"action": "unmute"}),
  ("Sound Previous", "", "adjust_audio", {"action": "unmute"}),
  ("Louder", "Sound Music Up", "adjust_audio", {"action": "up"}),
  ("Up Sound", "Music", "adjust_audio", {"action": "up"}),
  ("Up Music", "Sound", "adjust_audio", {"action": "up"}),
  ("Quieter", "Sound Music Down", "adjust_audio", {"action": "down"}),
  ("Down Sound", "Music", "adjust_audio", {"action": "down"}),
  ("Down Music", "Sound", "adjust_audio", {"action": "down"}),
  ("Sound number", "Move Change", "adjust_audio", {"action": "set", "value": int}),
  ("Brighter", "Brightness Screen Up", "adjust_display", {"action": "up"}),
  ("Brightness Up", "Screen", "adjust_display", {"action": "up"}),
  ("Darker", "Brightness Screen Down", "adjust_display", {"action": "down"}),
  ("Brightness Down", "Screen", "adjust_display", {"action": "down"}),
  ("Brightness number", "Screen Move Change", "adjust_display", {"action": "set", "value": int}),
  ("Pause", "Music On", "media_control", {"action": "pause"}),  # German "halt die Musik an"
  ("Music Off", "", "media_control", {"action": "pause"}),
  ("Play", "Resume Music On", "media_control", {"action": "play"}),
  ("Resume Music", "Previous On", "media_control", {"action": "play"}),
  ("Music On", "", "media_control", {"action": "play"}),
  ("Music Next", "Play On Change", "media_control", {"action": "next"}),
  ("Music Change", "", "media_control", {"action": "next"}),
  ("Music Previous", "Play On Change", "media_control", {"action": "previous"}),
  ("Workspace number", "Open Change", "switch_workspace", {"target": int}),
  ("Workspace Next", "Open Change", "switch_workspace", {"target": "next"}),
  ("Workspace Previous", "Open Change", "switch_workspace", {"target": "previous"}),
  ("Window Workspace number", "Move Change", "window_action", {"action": "move_workspace", "workspace": int}),
  ("Window Move number", "", "window_action", {"action": "move_workspace", "workspace": int}),
  ("Window Close", "", "window_action", {"action": "close"}),  # the active window
  ("FullScreen", "Window Screen Music Up On Change", "window_action", {"action": "fullscreen"}),
  ("Screenshot", "Screen Off", "desktop_action", {"action": "screenshot"}),  # Portuguese "tira" is take and take away
  ("Lock", "Screen Computer Workspace On", "desktop_action", {"action": "lock"}),
  ("Background Next", "Change Screen Workspace Computer", "set_theme", {"theme": "next_background"}),
  ("Background Change", "Screen Workspace Computer", "set_theme", {"theme": "next_background"}),
  ("Browser", "Open On Window", "open_app", {"name": "browser"}),
  ("Browser Open", "Up On Change Window", "open_app", {"name": "browser"}),
  ("Terminal", "Open On Change Window", "open_app", {"name": "terminal"}),
  ("Terminal Open", "Up On Change Window", "open_app", {"name": "terminal"}),
  ("Files", "Open On Window", "open_app", {"name": "files"}),
  ("Files Open", "Up On Change Window", "open_app", {"name": "files"}),
)

_SLOT_RE = re.compile(r"\{([a-z_]+)\}")
_NUMBER = r"(?P<number>\d{1,3})(?:\s*%| percent| degrees)?"


def known(text: str, language: str) -> tuple[str, dict] | None:
  """The desktop tool and its arguments for a request when the language's catalog has every word of it, but for the name of an app."""
  spaced = language.split("-")[0] not in {"ja", "ko", "th", "zh"}  # Korean has spaces, but hangs its particles on the words
  edge = r"(?!(?<=\S)\S)" if spaced else "(?!(?<=[a-z])[a-z])"  # there is no "it" in "Krita"

  def plain(text: str) -> str:
    text = unicodedata.normalize("NFKC", text).casefold()
    text = " ".join("".join(char if unicodedata.category(char)[0] in "LMN" else " " for char in text).split())
    return text if spaced else re.sub(r"(?<![a-z\d]) | (?![a-z\d])", "", text)  # "VS Code" and "5.0" stay apart

  def one_of(words: Iterable[str]) -> str:
    longest_first = "|".join(map(re.escape, sorted(words, key=len, reverse=True)))
    return f"{edge}(?:{longest_first}){edge}"

  meanings: dict[str, set[str]] = {}
  lists = {"not": voice_phrase(language, "voice.wordNot"), "skip": voice_phrase(language, "voice.skipWords")}
  for meaning in {word for takes, allows, _, _ in _REQUESTS for word in (*takes.split(), *allows.split())} - {"number"}:
    lists[meaning] = voice_phrase(language, f"voice.word{meaning}")
  for meaning, entries in lists.items():
    for word in filter(None, map(plain, entries.split("|"))):
      meanings.setdefault(word, set()).add(meaning)
  for means in meanings.values():
    if "Close" in means:
      means.add("Off")  # Chinese "关" is both
    if "Off" in means:
      means.discard("Mute")  # French "coupe" is both, but "coupe le son" doesn't turn mute off
    if means & {"Window", "Screen", "Workspace"}:
      means.discard("skip")  # "make the window bigger" isn't about the sound
  numbers = {word: number for number, word in enumerate(map(plain, voice_phrase(language, "voice.numbers").split("|")), 1) if word}

  said = plain(text)
  a_word = re.compile(rf"{one_of({*meanings, *numbers})}|\d+")
  words = a_word.findall(said)
  heard = [meanings.get(word, {"number"}) for word in words]  # "un" is rather "a" than "one"
  if any("not" in means for means in heard):
    return None
  for means in heard[:-1]:
    if "skip" in means:
      means.discard("Close")  # German "zu" is "shut" as the last word, and "to" before that
  if not a_word.sub("", said).strip():
    values = [numbers.get(word) or int(word) for word in words if word not in meanings]
    fits: dict[int, list[tuple[str, dict]]] = {}
    for takes, allows, tool, args in _REQUESTS:
      used = [means & {*takes.split(), *allows.split()} for means in heard]
      if {*takes.split()} <= set().union(*used) and all(use or "skip" in means for use, means in zip(used, heard)) and len(values) == takes.count("number"):
        fits.setdefault(used.count(set()), []).append((tool, {name: values[0] if value is int else value for name, value in args.items()}))
    if fits:
      best = fits[min(fits)]  # the one that skips the fewest words, unless there are two
      return best[0] if all(fit == best[0] for fit in best) else None
  if any("Open" in means for means in heard):
    name = re.sub(one_of(word for word, means in meanings.items() if means & {"Open", "skip"}), " ", said)
    return ("open_app", {"name": " ".join(name.split())}) if name.strip() else None
  return None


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
