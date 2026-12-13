"""Plain text for agent notifications, shared by hooks and Herdr lookups."""

import json
from pathlib import Path
import time
from uuid import UUID


def preview_text(detail):
  body = " ".join((detail or "").replace("\0", "").split())
  return body[:179].rstrip() + "…" if len(body) > 180 else body


def antigravity_reply(conversation):
  # Stop omits the reply. Read only the final record of this conversation,
  # never a previous turn, tool output, or the model's thinking field.
  try:
    key = UUID(conversation)
    path = Path.home() / ".gemini/antigravity-cli/brain" / str(key) / ".system_generated/logs/transcript.jsonl"
    if not path.is_file() or path.resolve() != path:
      return ""
    # created_at marks the start of generation. Use the transcript write
    # time so a lengthy response is still fresh when it finishes.
    stat = path.stat()
    if not 0 <= time.time() - stat.st_mtime <= 15:
      return ""
    with path.open("rb") as stream:
      stream.seek(max(0, stat.st_size - 65536))
      record = json.loads(stream.read(65536).rstrip().rsplit(b"\n", 1)[-1])
    if (record.get("type") == "PLANNER_RESPONSE" and record.get("source") == "MODEL"
        and record.get("status") == "DONE" and not record.get("tool_calls")):
      return preview_text(record.get("content"))
  except (OSError, ValueError, TypeError, AttributeError):
    pass
  return ""
