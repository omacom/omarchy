#!/bin/bash

set -euo pipefail

source "$(dirname "${BASH_SOURCE[0]}")/base-test.sh"

require_command lua
require_command python3

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

# Which clicks count as a double-click on a header.
OMARCHY_PATH="$ROOT" LUA_PATH="$ROOT/?.lua;;" lua - <<'LUA' || fail "only a double-click on a floating browser's header asks to maximize"
local cursor, window, timers, ran = {}, nil, {}, 0
local press, release

package.loaded["default.hypr.helpers"] = true
o = { self_framed_apps = "chrome", window = function() end }
hl = {
  get_active_window = function() return window end,
  get_cursor_pos = function() return { x = cursor.x, y = cursor.y } end,
  timer = function(callback) table.insert(timers, callback) end,
  dispatch = function() ran = ran + 1 end,
  dsp = { exec_cmd = function() end },
  bind = function(_, callback, options)
    if options.release then release = callback else press = callback end
  end,
}
require("default.hypr.header-double-click")

local function click(x, y, release_x)
  cursor = { x = x, y = y }
  press()
  cursor.x = release_x or x
  release()
end

local function check(name, expected, changes, clicks)
  window = { address = "0x1", at = { x = 100, y = 50 }, size = { x = 800, y = 600 }, floating = true, fullscreen = 0,
    tags = { "omarchy-self-framed*" } }
  for key, value in pairs(changes) do window[key] = value end
  ran = 0
  clicks()
  for _, callback in ipairs(timers) do callback() end
  timers = {}
  assert(ran == expected, name .. ": maximized " .. ran .. " times")
end

check("double-click", 1, {}, function() click(500, 60) click(502, 61) end)
check("triple-click", 1, {}, function() click(500, 60) click(500, 60) click(500, 60) end)
check("single click", 0, {}, function() click(500, 60) end)
check("slow clicks", 0, {}, function() click(500, 60) timers[1]() click(500, 60) end)
check("clicks apart", 0, {}, function() click(500, 60) click(540, 60) end)
check("second click dragged", 0, {}, function() click(500, 60) click(500, 60, 560) end)
check("below the header", 0, {}, function() click(500, 200) click(500, 200) end)
check("tiled", 0, { floating = false }, function() click(500, 60) click(500, 60) end)
check("fullscreen", 0, { fullscreen = 2 }, function() click(500, 60) click(500, 60) end)
check("another app", 0, { tags = { "terminal*" } }, function() click(500, 60) click(500, 60) end)
LUA
pass "only a double-click on a floating browser's header asks to maximize"

# What counts as empty. grim hands back a picture drawn by the case.
mkdir -p "$tmpdir/bin"
cat >"$tmpdir/bin/grim" <<'EOS'
#!/usr/bin/env python3
import os, sys

columns, rows = 45, 42  # 28x26 at 1.6
kind = os.environ["PICTURE"]
sys.stdout.buffer.write(b"P6\n%d %d\n255\n" % (columns, rows))
for y in range(rows):
    for x in range(columns):
        shade = 40 + (y // 3 if kind == "gradient" else 0)
        if kind == "tab" and y >= 8 or kind == "label" and y in (20, 21) and 5 < x < 15:
            shade = 90
        # The pointer, with its tip at 22,28.
        if y >= 28 and 22 <= x <= 22 + y - 28:
            shade = 255
        sys.stdout.buffer.write(bytes([shade] * 3))
EOS
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"%s/dispatched"\n' "$tmpdir" >"$tmpdir/bin/hyprctl"
chmod +x "$tmpdir/bin"/*

for picture in plain gradient tab label; do
  : >"$tmpdir/dispatched"
  PICTURE=$picture PATH="$tmpdir/bin:$PATH" "$ROOT/bin/omarchy-hyprland-window-header-maximize" 0xabc 500 70 50
  if [[ $picture == "plain" || $picture == "gradient" ]]; then
    grep -q 'maximized.*address:0xabc' "$tmpdir/dispatched" || fail "an empty header ($picture) maximizes the window"
  else
    [[ ! -s $tmpdir/dispatched ]] || fail "a $picture under the pointer is left alone"
  fi
done
pass "an empty header maximizes, and a tab or label is left alone"
