#!/bin/bash

# Compacts an oversized legacy history file before the shell loads it, applying
# the same limits as ClipboardHistory.js. Normal-sized files are left alone.

set -o pipefail
umask 077

history_path=${1:-}
[[ -f $history_path && ! -L $history_path ]] || exit 0

compact_threshold=$((256 * 1024))
size=$(stat -c %s -- "$history_path" 2>/dev/null) || exit 1
(( size > compact_threshold )) || exit 0

python3 - "$history_path" "$size" <<'PY'
import json
import math
import os
import re
import sys
import tempfile

ENTRY_TEXT_LIMIT = 256 * 1024
HISTORY_TEXT_LIMIT = 1024 * 1024
ENTRY_LIMIT = 500
HISTORY_FILE_LIMIT = 12 * 1024 * 1024
JSON_SPACE = " \t\r\n"
JS_TRIM = "\t\n\v\f\r                  　﻿"
CHUNK_SIZE = 1024 * 1024
RAW_STRING_LIMIT = ENTRY_TEXT_LIMIT * 6
NUMBER_LIMIT = 4300
LIST_LIMIT = 10000
MAX_DEPTH = 200
STRING_BODY = re.compile(r'[^"\\\x00-\x1f]+')
NUMBER = re.compile(r"-?(?:0|[1-9][0-9]*)(?:\.[0-9]+)?(?:[eE][+-]?[0-9]+)?")
HEX_DIGITS = frozenset("0123456789abcdefABCDEF")
NEEDED_FIELDS = frozenset(("type", "kind", "text", "path", "mime", "capturedAt", "inode", "gen"))
OVERSIZED = object()

class ArrayReader:
  def __init__(self, stream):
    self.stream = stream
    self.buffer = ""
    self.position = 0
    self.eof = False

  def fill(self):
    chunk = self.stream.read(CHUNK_SIZE)
    if not chunk:
      self.eof = True
      return False
    self.buffer = self.buffer[self.position:] + chunk
    self.position = 0
    return True

  def ensure(self, count):
    while len(self.buffer) - self.position < count:
      if not self.fill():
        return False
    return True

  def skip_space(self):
    while True:
      while self.position < len(self.buffer) and self.buffer[self.position] in JSON_SPACE:
        self.position += 1
      if self.position < len(self.buffer):
        return True
      if not self.fill():
        return False

  def parse_string(self):
    if not self.ensure(1) or self.buffer[self.position] != '"':
      raise ValueError("expected string")
    self.position += 1
    collected = []
    pending = []
    raw_count = 0
    oversized = False
    while True:
      if self.position == len(self.buffer) and not self.fill():
        raise ValueError("unterminated string")
      match = STRING_BODY.match(self.buffer, self.position)
      if match:
        body = match.group(0)
        self.position = match.end()
        if not oversized:
          raw_count += len(body)
          if raw_count > RAW_STRING_LIMIT:
            oversized = True
            collected.clear()
            pending.clear()
          else:
            pending.append(body)
            if len(pending) >= 1024:
              collected.append("".join(pending))
              pending.clear()
        continue
      char = self.buffer[self.position]
      if char == '"':
        self.position += 1
        if oversized:
          return OVERSIZED
        return json.loads('"' + "".join(collected) + "".join(pending) + '"')
      if char != "\\":
        raise ValueError("invalid string character")
      if not self.ensure(2):
        raise ValueError("unterminated escape")
      code = self.buffer[self.position + 1]
      if code == "u":
        if not self.ensure(6):
          raise ValueError("unterminated unicode escape")
        digits = self.buffer[self.position + 2:self.position + 6]
        if any(digit not in HEX_DIGITS for digit in digits):
          raise ValueError("invalid unicode escape")
        length = 6
      elif code in '"\\/bfnrt':
        length = 2
      else:
        raise ValueError("invalid escape")
      sequence = self.buffer[self.position:self.position + length]
      self.position += length
      if not oversized:
        raw_count += length
        if raw_count > RAW_STRING_LIMIT:
          oversized = True
          collected.clear()
          pending.clear()
        else:
          pending.append(sequence)
          if len(pending) >= 1024:
            collected.append("".join(pending))
            pending.clear()

  def scan_number(self):
    while True:
      match = NUMBER.match(self.buffer, self.position)
      if match:
        end = match.end()
        if end - self.position > NUMBER_LIMIT:
          raise ValueError("number too long")
        if end < len(self.buffer):
          if self.buffer[end] in JSON_SPACE + ",]}":
            self.position = end
            return match.group(0)
          # A decimal point or exponent may be split at a chunk boundary.
          if len(self.buffer) - end > 2 or self.buffer[end:] not in (".", "e", "E", "e+", "e-", "E+", "E-"):
            raise ValueError("invalid number")
        elif self.eof:
          self.position = end
          return match.group(0)
      elif self.buffer[self.position:] != "-":
        raise ValueError("invalid number")
      if self.eof:
        raise ValueError("unterminated number")
      self.fill()

  def parse_literal(self, token, value=False):
    for expected in token:
      if not self.ensure(1) or self.buffer[self.position] != expected:
        raise ValueError("invalid literal")
      self.position += 1
    return value

  def array_next(self, first):
    if not self.skip_space():
      raise ValueError("unterminated array")
    if self.buffer[self.position] == "]":
      self.position += 1
      return False
    if not first:
      if self.buffer[self.position] != ",":
        raise ValueError("missing array comma")
      self.position += 1
      if not self.skip_space():
        raise ValueError("unterminated array")
    return True

  def parse_array(self, depth):
    self.position += 1
    result = []
    first = True
    while self.array_next(first):
      first = False
      if isinstance(result, list) and len(result) >= LIST_LIMIT:
        self.skip_value(depth + 1)
        result = OVERSIZED
        continue
      value = self.parse_value(depth + 1)
      if isinstance(result, list):
        result.append(value)
    return result

  def parse_object(self, depth):
    self.position += 1
    result = {}
    if not self.skip_space():
      raise ValueError("unterminated object")
    if self.buffer[self.position] == "}":
      self.position += 1
      return result
    while True:
      if not self.skip_space():
        raise ValueError("unterminated object")
      key = self.parse_string()
      if not self.skip_space() or self.buffer[self.position] != ":":
        raise ValueError("missing object colon")
      self.position += 1
      if key is not OVERSIZED and key in NEEDED_FIELDS:
        result[key] = self.parse_value(depth + 1)
      else:
        self.skip_value(depth + 1)
      if not self.skip_space():
        raise ValueError("unterminated object")
      char = self.buffer[self.position]
      if char == "}":
        self.position += 1
        return result
      if char != ",":
        raise ValueError("missing object comma")
      self.position += 1

  def parse_value(self, depth):
    if depth > MAX_DEPTH:
      raise ValueError("nesting too deep")
    if not self.skip_space():
      raise ValueError("unexpected end of input")
    char = self.buffer[self.position]
    if char == '"':
      return self.parse_string()
    if char == "{":
      return self.parse_object(depth)
    if char == "[":
      return self.parse_array(depth)
    if char == "t":
      return self.parse_literal("true", True)
    if char == "f":
      return self.parse_literal("false")
    if char == "n":
      return self.parse_literal("null", None)
    if char == "-" or "0" <= char <= "9":
      return json.loads(self.scan_number())
    raise ValueError("invalid value")

  def skip_array(self, depth):
    self.position += 1
    first = True
    while self.array_next(first):
      first = False
      self.skip_value(depth + 1)

  def skip_object(self, depth):
    self.position += 1
    if not self.skip_space():
      raise ValueError("unterminated object")
    if self.buffer[self.position] == "}":
      self.position += 1
      return
    while True:
      if not self.skip_space() or self.buffer[self.position] != '"':
        raise ValueError("invalid object key")
      self.parse_string()
      if not self.skip_space() or self.buffer[self.position] != ":":
        raise ValueError("missing object colon")
      self.position += 1
      self.skip_value(depth + 1)
      if not self.skip_space():
        raise ValueError("unterminated object")
      char = self.buffer[self.position]
      if char == "}":
        self.position += 1
        return
      if char != ",":
        raise ValueError("missing object comma")
      self.position += 1

  def skip_value(self, depth):
    if depth > MAX_DEPTH:
      raise ValueError("nesting too deep")
    if not self.skip_space():
      raise ValueError("unexpected end of input")
    char = self.buffer[self.position]
    if char == '"':
      self.parse_string()
    elif char == "{":
      self.skip_object(depth)
    elif char == "[":
      self.skip_array(depth)
    elif char == "t":
      self.parse_literal("true")
    elif char == "f":
      self.parse_literal("false")
    elif char == "n":
      self.parse_literal("null")
    elif char == "-" or "0" <= char <= "9":
      self.scan_number()
    else:
      raise ValueError("invalid value")

  def items(self):
    if not self.skip_space() or self.buffer[self.position] != "[":
      raise ValueError("not a JSON array")
    self.position += 1
    first = True
    while self.array_next(first):
      first = False
      yield self.parse_value(0)
    if self.skip_space() or self.position < len(self.buffer):
      raise ValueError("trailing data")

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
    parts = []
    for item in value:
      if item is None:
        parts.append("")
      else:
        part = js_string(item)
        if part is OVERSIZED:
          return OVERSIZED
        parts.append(part)
    return ",".join(parts)
  if isinstance(value, dict):
    return "[object Object]"
  return str(value)

def js_coalesce(*values):
  for value in values:
    if js_truthy(value):
      return value
  return None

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
  kind_value = js_coalesce(value.get("type"), value.get("kind"))
  if kind_value is OVERSIZED:
    return None, 0
  kind = js_string(kind_value) if kind_value is not None else ""
  if kind is OVERSIZED:
    return None, 0
  if kind == "text":
    raw_text = value.get("text")
    if raw_text is OVERSIZED:
      return None, 0
    text = js_string(raw_text) if js_truthy(raw_text) else ""
    if text is OVERSIZED:
      return None, 0
    units = text_size(text)
    if units < 0 or not text.strip(JS_TRIM):
      return None, 0
    return {"type": "text", "text": text}, units
  if kind == "image":
    raw_path = value.get("path")
    if raw_path is OVERSIZED:
      return None, 0
    path = js_string(raw_path) if js_truthy(raw_path) else ""
    if path is OVERSIZED or not path:
      return None, 0
    raw_mime = value.get("mime")
    if raw_mime is OVERSIZED:
      return None, 0
    mime = js_string(raw_mime) if js_truthy(raw_mime) else "image/png"
    if mime is OVERSIZED:
      return None, 0
    entry = {"type": "image", "path": path, "mime": mime}
    captured = value.get("capturedAt")
    if captured is not None:
      if captured is OVERSIZED:
        return None, 0
      captured = js_string(captured)
      if captured is OVERSIZED:
        return None, 0
      entry["capturedAt"] = captured
    inode = value.get("inode")
    if inode is not None:
      if inode is OVERSIZED:
        return None, 0
      inode = js_string(inode)
      if inode is OVERSIZED:
        return None, 0
      if re.fullmatch(r"[0-9]+", inode):
        entry["inode"] = inode
    gen = value.get("gen")
    if gen is not None:
      if gen is OVERSIZED:
        return None, 0
      gen = js_string(gen)
      if gen is OVERSIZED:
        return None, 0
      if re.fullmatch(r"[0-9]+", gen):
        entry["gen"] = int(gen)
    return entry, 0
  return None, 0

path = sys.argv[1]
size = int(sys.argv[2])

try:
  kept = []
  used = 0
  full = False
  count = 0
  changed = False
  with open(path, "r", encoding="utf-8") as stream:
    reader = ArrayReader(stream)
    for value in reader.items():
      count += 1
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
      changed = changed or entry != value
      if len(kept) >= ENTRY_LIMIT:
        full = True
except ValueError:
  # Preserve every quarantined history, and keep the clipboard closed if
  # the current history could not be moved out of the way.
  directory = os.path.dirname(path) or "."
  fd, backup = tempfile.mkstemp(prefix=os.path.basename(path) + ".corrupt.", dir=directory)
  os.close(fd)
  try:
    os.replace(path, backup)
  except OSError:
    os.unlink(backup)
    raise
  sys.exit(0)

if not changed and len(kept) == count and size <= HISTORY_FILE_LIMIT:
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
  raise
PY
