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
import math
import os
import re
import sys
import tempfile

ENTRY_TEXT_LIMIT = 256 * 1024
HISTORY_TEXT_LIMIT = 1024 * 1024
ENTRY_LIMIT = 500
JSON_SPACE = " \t\r\n"
JS_TRIM = "\t\n\v\f\r                  　﻿"

def reject_constant(value):
  raise ValueError("invalid JSON constant: " + value)

class ArrayReader:
  def __init__(self, stream):
    self.stream = stream
    self.decoder = json.JSONDecoder(parse_constant=reject_constant)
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
      while self.position < len(self.buffer) and self.buffer[self.position] in JSON_SPACE:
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
        self.position += 1
        if self.skip_space():
          raise ValueError("trailing data")
        return
      if not first:
        if self.buffer[self.position] != ",":
          raise ValueError("missing array comma")
        self.position += 1
        if not self.skip_space():
          raise ValueError("unterminated JSON array")
      first = False
      while True:
        start = self.position
        try:
          value, end = self.decoder.raw_decode(self.buffer, start)
        except json.JSONDecodeError:
          if not self.fill():
            raise
          continue
        if end == len(self.buffer) and not self.eof and isinstance(value, (int, float)) and not isinstance(value, bool):
          if self.fill():
            continue
        self.position = end
        yield value
        break

def js_truthy(value):
  if value is None or value is False:
    return False
  if isinstance(value, (int, float)) and not isinstance(value, bool) and value == 0:
    return False
  if isinstance(value, str) and value == "":
    return False
  return True

def js_string(value):
  if value is None:
    return "null"
  if value is True:
    return "true"
  if value is False:
    return "false"
  if isinstance(value, str):
    return value
  if isinstance(value, int):
    return str(value)
  if isinstance(value, float):
    if math.isnan(value):
      return "NaN"
    if math.isinf(value):
      return "Infinity" if value > 0 else "-Infinity"
    if value.is_integer() and abs(value) < 1e21:
      return str(int(value))
    return re.sub(r"e([+-])0+([0-9]+)", r"e\1\2", repr(value))
  if isinstance(value, list):
    return ",".join("" if item is None else js_string(item) for item in value)
  if isinstance(value, dict):
    return "[object Object]"
  return str(value)

def js_coalesce(*values):
  for value in values:
    if js_truthy(value):
      return js_string(value)
  return ""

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
    if units < 0 or not value.strip(JS_TRIM):
      return None, 0
    return {"type": "text", "text": value}, units
  if not isinstance(value, dict):
    return None, 0
  kind = js_coalesce(value.get("type"), value.get("kind"))
  if kind == "text":
    text = js_string(value.get("text")) if js_truthy(value.get("text")) else ""
    units = text_size(text)
    if units < 0 or not text.strip(JS_TRIM):
      return None, 0
    return {"type": "text", "text": text}, units
  if kind == "image":
    raw_path = value.get("path")
    path = js_string(raw_path) if js_truthy(raw_path) else ""
    if not path:
      return None, 0
    raw_mime = value.get("mime")
    mime = js_string(raw_mime) if js_truthy(raw_mime) else "image/png"
    entry = {"type": "image", "path": path, "mime": mime}
    if value.get("capturedAt") is not None:
      entry["capturedAt"] = js_string(value["capturedAt"])
    inode = value.get("inode")
    if inode is not None:
      inode = js_string(inode)
      if re.fullmatch(r"[0-9]+", inode):
        entry["inode"] = inode
    gen = value.get("gen")
    if gen is not None:
      gen = js_string(gen)
      if re.fullmatch(r"[0-9]+", gen):
        entry["gen"] = int(gen)
    return entry, 0
  return None, 0

path = sys.argv[1]

try:
  kept = []
  used = 0
  full = False
  with open(path, "r", encoding="utf-8") as stream:
    reader = ArrayReader(stream)
    for value in reader.items():
      if full:
        continue
      entry, units = normalize(value)
      if entry is None:
        continue
      if used + units > HISTORY_TEXT_LIMIT:
        full = True
        continue
      used += units
      kept.append(entry)
      if len(kept) >= ENTRY_LIMIT:
        full = True
except Exception:
  sys.exit(0)

directory = os.path.dirname(path) or "."
fd, temporary = tempfile.mkstemp(prefix=".clipboard-history.", dir=directory)
try:
  os.fchmod(fd, 0o600)
  output = json.dumps(kept, ensure_ascii=False, indent=2)
  output = re.sub(r"[\ud800-\udfff]", lambda match: "\\u%04x" % ord(match.group(0)), output)
  with os.fdopen(fd, "w", encoding="utf-8") as stream:
    stream.write(output)
    stream.write("\n")
  os.replace(temporary, path)
except Exception:
  try:
    os.unlink(temporary)
  except OSError:
    pass
PY
