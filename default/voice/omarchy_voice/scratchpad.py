"""Omi's annotations live in the shell, alongside the voice effect."""

import json
import re
import subprocess
from typing import Callable

from . import commands

Runner = Callable[..., subprocess.CompletedProcess[str]]

KINDS = ["text", "code", "rectangle", "ellipse", "highlight", "arrow"]
ACTIONS = ["create", "update", "move", "style", "delete", "clear", "list", "copy"]
GUIDE = (
  "Draw only on request, over the desktop without changing the app. For example, to put code on screen, "
  'call with {"action":"create","type":"code","id":"fix","text":"print(42)"}. '
  "Reuse the id for edits. To replace one line, update with line (starting at 1) and just its new text. "
  "List shows visible workspaces and IDs. Clear removes only the focused workspace's marks. "
  "Only on an explicit copy request, use copy with either a note id or literal text to put it on the clipboard without pasting. "
  "Omit color for syntax highlighting on code unless asked for a specific color. "
  "Omit x and y to place new notes in free space. Coordinates are fractions of the screen, "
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
        "line": {"type": "integer", "minimum": 1, "description": "On update, replace only this line with text."},
        "size": {"type": "integer", "minimum": 12, "maximum": 96},
        "color": {"type": "string", "description": "accent, foreground, red, green, blue, cyan, magenta, yellow or #RRGGBB"},
      },
      "required": ["action"],
      "additionalProperties": False,
    },
  },
}

AGENT_GUIDE = (
  "For on-screen notes and diagrams, run omarchy-shell --stdin voice scratchpad with one JSON object on standard input. "
  f"Actions: {', '.join(ACTIONS)}. Types: {', '.join(KINDS)}. "
  "Optional screen from list, x, y, color (theme name or #RRGGBB) and font size (size, 12-96). "
  "Omi supplies clipboard input separately on request. Never retrieve clipboard contents yourself. "
  + GUIDE
)


def call(args: dict, run: Runner) -> dict:
  if "text" in args:
    result = run(["omarchy-shell", "--stdin", "voice", "scratchpad"], stdin=json.dumps(args))
  else:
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


def _last_answer(history: list[dict[str, str]] | None) -> str:
  return history[-1].get("content", "") if history and history[-1].get("role") == "assistant" else ""


def code_blocks(answer: str) -> list[str]:
  return re.findall(r"^```[^\n]*\n(.*?)\n```[ \t]*$", answer, re.M | re.S)


_EDIT = r"(?:translate|rewrite|fix|refactor|format|edit|shorten|proofread)"
_TRANSFORM = rf"(?:{_EDIT}|turn|summarize|explain|convert|analyze|review)"
_GENERATE = r"(?:write|make|create|generate|draft|build)"


def clipboard_request(request: str) -> tuple[str, bool] | None:
  """Only a direct request to work with the current selection may send it to the agent."""
  request = request.strip()
  words = request.lower().replace("’", "'")
  if "clipboard" not in words or re.search(r"\b(?:don't|not|never|(?:without|stop) (?:reading|using|accessing))\b", words):
    return None

  # A mention such as "what happens when you read my clipboard?" grants no access.
  prefix = commands.POLITE_PREFIX_RE.match(words)
  command = words[prefix.end():] if prefix else words
  if re.fullmatch(r"what(?:'s| is) (?:in|on) (?:my|the) clipboard[.?!]?", command):
    return request, False
  source = re.match(
    r"(?:(?:read|use|translate|rewrite|summarize|explain) "
    rf"|(?:read|use|{_TRANSFORM}) "
    r"(?:(?:the [\w-]+|text|code|data) (?:from|in|on)|what(?:'s| is) (?:in|on)) "
    rf"|{_GENERATE} (?:an? |the )?[\w-]+(?: [\w-]+)? (?:for (?:the )?[\w-]+ )?from )"
    r"(?:my|the) clipboard\b", command
  )
  if not source:
    return None
  # "Clipboard settings" names the interface. A later question about settings can follow a real source.
  tail = command[source.end():]
  if re.match(r"(?:'s)?\s+(?:history|manager|settings|permissions?|access|privacy|shortcuts?|icons?|menus?|buttons?)\b", tail):
    return None
  # "Can you read my clipboard?" asks about access. A follow-up task makes it a request.
  if prefix and re.search(r"\b(?:can|could|would) you\b", prefix[0]) and command.startswith(("read ", "use ")):
    if not re.match(rf"[,\s]+(?:and(?: then)?|then|to) (?:{_TRANSFORM}|{_GENERATE})\b", tail):
      return None

  # Only the result can be copied back. Keep "copy the original" and other destinations in the task.
  result = r"result|output|answer|summary|translation|rewrite|tests?"
  product = re.search(rf"\b{_GENERATE} (?:an? |the )?([\w-]+(?: [\w-]+)?)(?= (?:for|from|and|then)\b|,)", command)
  # An edit can name the same thing twice, as in "fix the code ... and copy the code".
  if not product:
    product = re.search(rf"\b{_EDIT} (?:the )?([\w-]+)(?= (?:from|in|on|and|then)\b|,)", command)
  if product and product[1] != "original":
    result += "|" + re.escape(product[1])
  target = rf"(?:it|that|the (?:{result}))"
  copy = re.search(
    r"(?:,\s*|\s+(?:and(?: then)?|then)\s+)"
    rf"(?:copy {target}|put it back"
    rf"|(?:copy|put|place|save|send|write) {target} (?:back )?(?:to|in|into|on|onto) (?:my|the) clipboard)"
    r"(?:,? please)?[.,?!]?$", request, re.I
  )
  if copy:
    return request[:copy.start()].rstrip(" ,"), True
  return request, False


def clipboard_text(run: Runner) -> str:
  # Match the shell's clipboard watcher. A password manager's private selection must stay private.
  try:
    offered = run(["wl-paste", "--list-types"])
    types = offered.stdout.splitlines()
    mime = next((t for t in types if t.split(";")[0] == "text/plain"), None)
    if offered.returncode or not mime or "x-kde-passwordManagerHint" in types:
      return ""
    result = run(["wl-paste", "--no-newline", "--type", mime])
  except UnicodeError:
    return ""
  if result.returncode or not result.stdout.strip() or len(result.stdout) > 32768:
    return ""
  return result.stdout


def _matches(kind: str, run: Runner) -> list[dict]:
  scene = call({"action": "list"}, run)
  return [item for item in scene.get("items", []) if item["screen"] == scene.get("focused")
          and (item["type"] == kind or (kind == "text" and item["type"] == "code"))]


def copy_reflex(words: str, run: Runner, match_only: bool, history: list[dict[str, str]] | None) -> str | None:
  target = re.fullmatch(
    r"(?:copy|put|place|save|send) (?:your (?:last )?(answer|reply|response)|(?:that|the|this) (code|text|note)|that|it)"
    r"(?: (?:to|on|in|onto) (?:my |the )?clipboard)?", words, re.I
  )
  if not target:
    return None
  if match_only:
    return ""
  kind = (target[2] or "text").lower()
  notes = [] if target[1] else _matches("code" if kind == "code" else "text", run)
  if len(notes) > 1:
    return "Which note on the scratchpad?"
  if notes:
    request = {"action": "copy", "id": notes[0]["id"]}
  else:
    answer = _last_answer(history)
    if kind == "code":
      blocks = code_blocks(answer)
      answer = blocks[0] if len(blocks) == 1 else ""
    if not answer or kind == "note":
      return "What would you like me to copy?"
    request = {"action": "copy", "text": answer}
  return "Copied." if call(request, run).get("ok") else "I couldn't copy that."


def reflex(words: str, run: Runner, match_only: bool, history: list[dict[str, str]] | None) -> str | None:
  if re.fullmatch(r"clear (?:the |your )?(?:screen|scratchpad|overlay|drawings)", words):
    if match_only:
      return ""
    return "Cleared." if call({"action": "clear"}, run).get("ok") else "I couldn't clear the scratchpad."

  if re.fullmatch(r"draw an arrow (?:pointing )?(?:at|to) (?:this button|the cursor|my cursor|this)", words):
    return "" if match_only else _point_at_cursor(run)

  # Spoken replies skip fenced code. Show exactly what the agent wrote if there is just one block.
  if re.fullmatch(r"(?:put|show) (?:that|the) (?:corrected )?code on (?:the )?screen", words):
    blocks = code_blocks(_last_answer(history))
    if len(blocks) != 1:
      return None
    if match_only:
      return ""
    request = {"action": "create", "type": "code", "text": blocks[0]}
    return "Here it is." if call(request, run).get("ok") else "I couldn't show the code."

  change = re.fullmatch(r"make (?:that|the) (text|code)(?: (red|green|blue|yellow|cyan|magenta))?(?:(?: and)? (bigger|larger|smaller))?", words)
  remove = re.fullmatch(r"(?:remove|erase|delete) (?:that|the) (arrow|highlight|rectangle|ellipse)", words)
  if not (remove or (change and (change[2] or change[3]))):
    return None
  if match_only:
    return ""

  # Don't send a missed edit to the desktop command model. It can hear "bigger" as brightness.
  kind = (change or remove)[1]
  matches = _matches(kind, run)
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
