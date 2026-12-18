#!/usr/bin/python3

import json
import sys
import unicodedata


def clean(value):
  if not isinstance(value, str):
    return ""
  # Preserve joiners within names, but discard control and bidi formatting codes.
  safe = (c for c in value if c in "\u200c\u200d" or not unicodedata.category(c).startswith("C"))
  return " ".join("".join(safe).split())


def regional_indicator(c):
  return "\U0001f1e6" <= c <= "\U0001f1ff"


def display_units(text):
  """Keep combining marks, emoji modifiers, flags and joined emoji together."""
  start = 0
  while start < len(text):
    first = text[start]
    end = start + 1
    width = 2 if unicodedata.east_asian_width(first) in "WF" else 1
    category = unicodedata.category(first)
    if category in ("Mn", "Me", "Cf"):
      width = 0
    if regional_indicator(first):
      if end < len(text) and regional_indicator(text[end]):
        end += 1
      width = 2
    while end < len(text):
      c = text[end]
      if (c == "\u200d" and category == "So" and end + 1 < len(text)
          and unicodedata.category(text[end + 1]) == "So"):
        end += 2
        width = 2
      elif "\U0001f3fb" <= c <= "\U0001f3ff":
        end += 1
        width = 2 if category == "So" else width + 2
      elif c == "\u20e3" or (c == "\ufe0f" and category in ("So", "Sm", "Po")):
        end += 1
        width = 2
      elif unicodedata.category(c) in ("Mn", "Me", "Cf"):
        end += 1
      else:
        break
    yield text[start:end], width
    start = end


def cells(text):
  return sum(width for _, width in display_units(text))


def status_line(data):
  if not isinstance(data, dict):
    return ""
  width = data.get("terminal_width")
  if isinstance(width, bool) or not isinstance(width, int) or not 2 <= width <= 10000:
    return ""

  # Leave the last column clear so a resize never wraps the prompt.
  width -= 1
  model = data.get("model")
  if not isinstance(model, dict):
    model = {}
  name = clean(model.get("display_name"))
  effort = clean(model.get("effort"))
  if name.lower().endswith(f"({effort.lower()})"):
    effort = ""

  left = ""
  for field in (data.get("cycle_mode"), name, effort):
    part = clean(field)
    if part:
      candidate = f"{left} · {part}" if left else part
      if cells(candidate) > width:
        break
      left = candidate

  title = clean(data.get("conversation_title"))
  space = width - cells(left)
  if not title or space < 10:
    return left

  if cells(title) > space - 2:
    remaining = space - 3
    prefix = []
    for unit, size in display_units(title):
      if size > remaining:
        break
      prefix.append(unit)
      remaining -= size
    title = "".join(prefix).rstrip().rstrip("\u200c\u200d") + "…"

  return left + " " * (space - cells(title)) + "\033[2m" + title + "\033[0m"


if __name__ == "__main__":
  try:
    print(status_line(json.load(sys.stdin)))
  except (ValueError, AttributeError):
    print()
