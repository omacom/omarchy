#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

mock_bin="$TMPDIR/bin"
mkdir -p "$mock_bin" "$TMPDIR/plugin" "$TMPDIR/home"
DISPATCH_LOG="$TMPDIR/dispatch.log"

cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
if [[ $1 == "monitors" ]]; then
  echo '[{"dpmsStatus": true}]'
elif [[ $1 == "dispatch" ]]; then
  shift
  line="$*"
  printf '%s\n' "$line" >>"$DISPATCH_LOG"
  # Extract the JSON-quoted command string from hl.dsp.exec_cmd("...", { ... }).
  cmd=$(jq -Rr 'capture("hl\\.dsp\\.exec_cmd\\((?<c>\"(?:\\\\.|[^\"])*\")") | .c | fromjson' <<<"$line" 2>/dev/null || true)
  if [[ $cmd =~ echo\ \$\$\ \>([^[:space:]\;]+) ]]; then
    pidfile=${BASH_REMATCH[1]//[\\\']/}
    printf '99999\n' >"$pidfile"
  fi
  if [[ $cmd =~ \>([^[:space:]\;]+/log) ]]; then
    log=${BASH_REMATCH[1]//[\\\']/}
    work=${log%/log}
    if [[ -d $work/config ]]; then
      printf 'PREVIEW_SAVED 120x26 120x26\n' >"$log"
      printf 'fake-png' >"$work/shot.png"
    fi
  fi
elif [[ $1 == "clients" ]]; then
  printf '[{"stableId": "win-1", "pid": 99999}]\n'
fi
SH

cat >"$mock_bin/grim" <<'SH'
#!/bin/bash
out="${!#}"
printf 'fake-png' >"$out"
SH

cat >"$mock_bin/magick" <<'SH'
#!/bin/bash
[[ $1 -ef ${!#} ]] || cp "$1" "${!#}"
SH

cat >"$mock_bin/ps" <<'SH'
#!/bin/bash
printf '99999\n'
SH

chmod +x "$mock_bin/hyprctl" "$mock_bin/grim" "$mock_bin/magick" "$mock_bin/ps"

cat >"$TMPDIR/plugin/manifest.json" <<'JSON'
{"id":"test.widget","entryPoints":{"barWidget":"Widget.qml"}}
JSON
cat >"$TMPDIR/plugin/Widget.qml" <<'QML'
import QtQuick
Item { implicitWidth: 100; implicitHeight: 26 }
QML

# Stub a non-scaffolded app binary that exits non-zero when called with OMARCHY_LOOK_SCREENSHOT
# so omarchy-agent-look-app falls back to the Hyprland window capture path.
cat >"$TMPDIR/dummy-app" <<'SH'
#!/bin/bash
exit 1
SH
chmod +x "$TMPDIR/dummy-app"

: >"$DISPATCH_LOG"
HOME="$TMPDIR/home" OMARCHY_PATH="$ROOT" DISPATCH_LOG="$DISPATCH_LOG" \
  PATH="$mock_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-agent-look-app" --after 0 --out "$TMPDIR/app.png" -- "$TMPDIR/dummy-app" >/dev/null

grep -Fq 'workspace = "special:agent-look silent"' "$DISPATCH_LOG" ||
  fail "omarchy-agent-look-app dispatches previews onto special:agent-look silent" "$(cat "$DISPATCH_LOG")"
grep -Fq 'render_unfocused = true' "$DISPATCH_LOG" ||
  fail "omarchy-agent-look-app enables render_unfocused on hidden preview windows" "$(cat "$DISPATCH_LOG")"
pass "omarchy-agent-look-app renders previews on special:agent-look silent without flashing the desktop"

: >"$DISPATCH_LOG"
HOME="$TMPDIR/home" OMARCHY_PATH="$ROOT" DISPATCH_LOG="$DISPATCH_LOG" \
  PATH="$mock_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-agent-look-plugin" "$TMPDIR/plugin" --out "$TMPDIR/plugin.png" >/dev/null

grep -Fq 'workspace = "special:agent-look silent"' "$DISPATCH_LOG" ||
  fail "omarchy-agent-look-plugin dispatches previews onto special:agent-look silent" "$(cat "$DISPATCH_LOG")"
grep -Fq 'render_unfocused = true' "$DISPATCH_LOG" ||
  fail "omarchy-agent-look-plugin enables render_unfocused on hidden preview windows" "$(cat "$DISPATCH_LOG")"
pass "omarchy-agent-look-plugin renders previews on special:agent-look silent without flashing the desktop"
