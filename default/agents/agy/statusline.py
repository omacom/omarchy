#!/usr/bin/python3

import json
import sys
import unicodedata


def clean(value):
  if not isinstance(value, str):
    return ""
  return " ".join("".join(c for c in value if not unicodedata.category(c).startswith("C")).split())


def cells(text):
  return sum(2 if unicodedata.east_asian_width(c) in "WF" else 1
             for c in text if not unicodedata.combining(c))


def status_line(data):
  width = data.get("terminal_width")
  if not isinstance(width, int) or not 2 <= width <= 10000:
    return ""

  # Leave the last column clear so a resize never wraps the prompt.
  width -= 1
  model = data.get("model") or {}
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
    used = 0
    for i, char in enumerate(title):
      used += cells(char)
      if used > space - 3:
        title = title[:i].rstrip() + "…"
        break

  return left + " " * (space - cells(title)) + "\033[2m" + title + "\033[0m"


if __name__ == "__main__":
  try:
    print(status_line(json.load(sys.stdin)))
  except (ValueError, AttributeError):
    print()
