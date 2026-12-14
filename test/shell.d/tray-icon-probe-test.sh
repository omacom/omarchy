#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "tray icon image:// Canvas probe test"
require_command python3

qml_fixture_scratch
icon_dir="$QML_FIXTURE_TMP/icons"
mkdir -p "$icon_dir"

python3 - "$icon_dir" <<'PY'
import os, struct, sys, zlib

icon_dir = sys.argv[1]

def write_png(name, fill):
  w, h = 24, 24
  rows = []
  for y in range(h):
    row = bytearray([0])
    for x in range(w):
      row.extend(fill(x, y))
    rows.append(bytes(row))
  def chunk(t, d):
    return struct.pack(">I", len(d)) + t + d + struct.pack(">I", zlib.crc32(t + d) & 0xFFFFFFFF)
  ihdr = struct.pack(">IIBBBBB", w, h, 8, 6, 0, 0, 0)
  data = b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", ihdr) + chunk(b"IDAT", zlib.compress(b"".join(rows))) + chunk(b"IEND", b"")
  with open(os.path.join(icon_dir, name), "wb") as handle:
    handle.write(data)

mono = lambda x, y: (255, 255, 255, 255) if 4 <= x < 20 and 4 <= y < 20 else (0, 0, 0, 0)
color = lambda x, y: (234, 67, 53, 255) if x < 12 and y < 12 else ((52, 168, 83, 255) if y < 12 else ((251, 188, 5, 255) if x < 12 else (66, 133, 244, 255)))
badge = lambda x, y: (235, 48, 48, 255) if 17 <= x < 22 and 2 <= y < 7 else mono(x, y)

write_png("test-mono.png", mono)
write_png("test-mono-symbolic.png", mono)
write_png("test-color.png", color)
write_png("test-badge.png", badge)
PY

OMARCHY_TRAY_TEST_ICON_DIR="$icon_dir" \
  run_qml_fixture tray-icon-probe "TrayIcon Canvas probe classifies image:// icons, tints monochrome glyphs, and unloads" Ui Commons plugins
