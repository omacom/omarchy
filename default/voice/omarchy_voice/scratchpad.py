"""Omi's annotations live in the shell, alongside the voice effect."""

import json
import re
import subprocess
from typing import Callable

Runner = Callable[[list[str]], subprocess.CompletedProcess[str]]

KINDS = ["text", "code", "rectangle", "ellipse", "highlight", "arrow"]
ACTIONS = ["create", "update", "move", "style", "delete", "clear", "list"]
GUIDE = (
  "Draw only on request, over the desktop without changing the app. For example, to put code on screen, "
  'call with {"action":"create","type":"code","id":"fix","text":"print(42)"}. '
  "Reuse the id for edits. Use list to find existing IDs. Coordinates are fractions of the screen, "
  "from (0,0) top left to (1,1) bottom right. Give text or code in text, boxes a width and height, "
  "arrows a tip x2,y2. Combine elements for diagrams. Move translates the whole arrow."
)

TOOL = {
  "type": "function",
  "function": {
    "name": "scratchpad",
    "description": GUIDE,
    "parameters": {
      "type": "object",
      "properties": {
        "action": {"type": "string", "enum": ACTIONS},
        "id": {"type": "string", "description": "Short name returned by create. Required for edits and delete."},
        "type": {"type": "string", "enum": KINDS},
        "screen": {"type": "string", "description": "Omit unless asked for another monitor. Only use a name from list."},
        **{key: {"type": "number", "minimum": 0, "maximum": 1} for key in ("x", "y", "x2", "y2", "width", "height")},
        "text": {"type": "string"},
        "size": {"type": "integer", "minimum": 12, "maximum": 96},
        "color": {"type": "string", "description": "accent, foreground, red, green, blue, cyan, magenta, yellow or #RRGGBB"},
      },
      "required": ["action"],
      "additionalProperties": False,
    },
  },
}

AGENT_GUIDE = (
  "For on-screen notes and diagrams, run omarchy-shell voice scratchpad with one shell-quoted JSON argument. "
  f"Actions: {', '.join(ACTIONS)}. Types: {', '.join(KINDS)}. "
  "Optional screen from list, x, y, color (theme name or #RRGGBB) and font size (size, 12-96). "
  + GUIDE
)


def call(args: dict, run: Runner) -> dict:
  result = run(["omarchy-shell", "voice", "scratchpad", json.dumps(args)])
  if result.returncode == 0:
    try:
      reply = json.loads(result.stdout)
      if isinstance(reply, dict):
        return reply
    except ValueError:
      pass
  return {"error": "Scratchpad unavailable"}


def _point_at_cursor(run: Runner) -> str | None:
  # Hyprland and the shell both report logical coordinates, including each monitor's offset.
  cursor = run(["hyprctl", "-j", "cursorpos"])
  if cursor.returncode:
    return None
  try:
    point = json.loads(cursor.stdout)
    px, py = float(point["x"]), float(point["y"])
  except (ValueError, KeyError, TypeError):
    return None
  scene = call({"action": "list"}, run)
  for screen in scene.get("screens", []):
    dx, dy = px - screen["x"], py - screen["y"]
    if 0 <= dx < screen["width"] and 0 <= dy < screen["height"]:
      x, y = dx / screen["width"], dy / screen["height"]
      arrow = {
        "action": "create", "type": "arrow", "screen": screen["name"],
        "x": x + (0.12 if x < 0.5 else -0.12), "y": y + (0.12 if y < 0.5 else -0.12), "x2": x, "y2": y,
      }
      return "Here." if call(arrow, run).get("ok") else "I couldn't draw the arrow."
  return None


def reflex(words: str, run: Runner, match_only: bool, history: list[dict[str, str]] | None) -> str | None:
  if re.fullmatch(r"clear (?:the |your )?(?:screen|scratchpad|overlay|drawings)", words):
    if match_only:
      return ""
    return "Cleared." if call({"action": "clear"}, run).get("ok") else "I couldn't clear the scratchpad."

  if re.fullmatch(r"draw an arrow (?:pointing )?(?:at|to) (?:this button|the cursor|my cursor|this)", words):
    return "" if match_only else _point_at_cursor(run)

  # Spoken replies skip fenced code. Show exactly what the agent wrote if there is just one block.
  if history and history[-1].get("role") == "assistant" and re.fullmatch(
    r"(?:put|show) (?:that|the) (?:corrected )?code on (?:the )?screen", words
  ):
    blocks = re.findall(r"^```[^\n]*\n(.*?)\n```[ \t]*$", history[-1].get("content", ""), re.M | re.S)
    if len(blocks) != 1:
      return None
    if match_only:
      return ""
    items = call({"action": "list"}, run).get("items", [])
    notes = [item for item in items if item["type"] == "code"]
    if len(notes) > 1:
      return None
    request = {"action": "update", "id": notes[0]["id"]} if notes else {"action": "create", "type": "code"}
    return "Here it is." if call({**request, "text": blocks[0]}, run).get("ok") else "I couldn't show the code."

  change = re.fullmatch(r"make (?:that|the) (text|code)(?: (red|green|blue|yellow|cyan|magenta))?(?:(?: and)? (bigger|larger|smaller))?", words)
  remove = re.fullmatch(r"(?:remove|erase|delete) (?:that|the) (arrow|highlight|rectangle|ellipse)", words)
  if not (remove or (change and (change[2] or change[3]))):
    return None
  if match_only:
    return ""

  # Don't send a missed edit to the desktop command model. It can hear "bigger" as brightness.
  kind = (change or remove)[1]
  matches = [item for item in call({"action": "list"}, run).get("items", [])
             if item["type"] == kind or (kind == "text" and item["type"] == "code")]
  if not matches:
    return "I don't see that on the scratchpad."
  if len(matches) > 1:
    return "Which one on the scratchpad?"
  item = matches[0]
  args = {"action": "delete" if remove else "style", "id": item["id"]}
  if change and change[2]:
    args["color"] = change[2]
  if change and change[3]:
    args["size"] = max(12, min(96, round(item["size"] * (0.8 if change[3] == "smaller" else 1.25))))
  return "Done." if call(args, run).get("ok") else "I couldn't change the scratchpad."
