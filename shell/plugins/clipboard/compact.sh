#!/bin/bash

# Compacts an oversized legacy history file before the shell loads it, applying
# the same limits as ClipboardHistory.js. Normal-sized files are left alone.

set -o pipefail
umask 077

history_path=${1:-}
[[ -f $history_path && ! -L $history_path ]] || exit 0

compact_threshold=$((512 * 1024))
size=$(stat -c %s -- "$history_path" 2>/dev/null) || exit 0
(( size > compact_threshold )) || exit 0

python3 - "$history_path" <<'PY'
import json
import os
import sys
import tempfile

ENTRY_TEXT_LIMIT = 256 * 1024
HISTORY_TEXT_LIMIT = 1024 * 1024
ENTRY_LIMIT = 500

class ArrayReader:
  def __init__(self, stream):
    self.stream = stream
    self.decoder = json.JSONDecoder()
    self.buffer = ""
    self.position = 0
    self.eof = False

  def fill(self):
    chunk = self.stream.read(8 * 1024 * 1024)
    if not chunk:
      self.eof = True
      return False
    if self.position:
      self.buffer = self.buffer[self.position:] + chunk
      self.position = 0
    else:
      self.buffer += chunk
    return True

  def skip_space(self):
    while True:
      while self.position < len(self.buffer) and self.buffer[self.position].isspace():
        self.position += 1
      if self.position < len(self.buffer):
        return True
      if not self.fill():
        return False

  def items(self):
    if not self.skip_space() or self.buffer[self.position] != "[":
      raise ValueError("not a JSON array")
    self.position += 1
    first = True
    while True:
      if not self.skip_space():
        raise ValueError("unterminated JSON array")
      if self.buffer[self.position] == "]":
        return
      if not first:
        if self.buffer[self.position] != ",":
          raise ValueError("missing array comma")
        self.position += 1
        if not self.skip_space():
          raise ValueError("unterminated JSON array")
      first = False
      while True:
        try:
          value, end = self.decoder.raw_decode(self.buffer, self.position)
          break
        except json.JSONDecodeError:
          if not self.fill():
            raise
      self.position = end
      yield value

def js_length(text):
  if text.isascii():
    return len(text)
  return len(text.encode("utf-16-le", "surrogatepass")) // 2

def text_size(text):
  if len(text) > ENTRY_TEXT_LIMIT:
    return -1
  units = js_length(text)
  if units > ENTRY_TEXT_LIMIT:
    return -1
  return units

def normalize(value):
  if isinstance(value, str):
    units = text_size(value)
    if units < 0 or not value.strip():
      return None, 0
    return {"type": "text", "text": value}, units
  if not isinstance(value, dict):
    return None, 0
  kind = value.get("type") or value.get("kind") or ""
  kind = kind if isinstance(kind, str) else str(kind)
  if kind == "text":
    raw = value.get("text")
    text = raw if isinstance(raw, str) else ("" if not raw else str(raw))
    units = text_size(text)
    if units < 0 or not text.strip():
      return None, 0
    return {"type": "text", "text": text}, units
  if kind == "image":
    raw_path = value.get("path")
    path = raw_path if isinstance(raw_path, str) else ("" if not raw_path else str(raw_path))
    if not path:
      return None, 0
    raw_mime = value.get("mime")
    mime = raw_mime if isinstance(raw_mime, str) and raw_mime else "image/png"
    entry = {"type": "image", "path": path, "mime": mime}
    if value.get("capturedAt") is not None:
      captured = value["capturedAt"]
      entry["capturedAt"] = captured if isinstance(captured, str) else str(captured)
    inode = value.get("inode")
    if inode is not None and str(inode).isdigit():
      entry["inode"] = str(inode)
    gen = value.get("gen")
    if gen is not None and str(gen).isdigit():
      entry["gen"] = int(gen)
    return entry, 0
  return None, 0

path = sys.argv[1]

try:
  kept = []
  used = 0
  with open(path, "r", encoding="utf-8") as stream:
    reader = ArrayReader(stream)
    for value in reader.items():
      entry, units = normalize(value)
      if entry is None:
        continue
      if used + units > HISTORY_TEXT_LIMIT:
        break
      used += units
      kept.append(entry)
      if len(kept) >= ENTRY_LIMIT:
        break
except Exception:
  sys.exit(0)

directory = os.path.dirname(path) or "."
fd, temporary = tempfile.mkstemp(prefix=".clipboard-history.", dir=directory)
try:
  os.fchmod(fd, 0o600)
  with os.fdopen(fd, "w", encoding="utf-8") as stream:
    json.dump(kept, stream, ensure_ascii=False, indent=2)
    stream.write("\n")
  os.replace(temporary, path)
except Exception:
  try:
    os.unlink(temporary)
  except OSError:
    pass
PY
