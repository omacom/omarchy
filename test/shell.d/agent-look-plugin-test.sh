#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if ! command -v quickshell >/dev/null 2>&1; then
  skip "quickshell not installed; skipping omarchy-agent-look-plugin offscreen test"
  exit 0
fi
if ! command -v magick >/dev/null 2>&1; then
  skip "magick not installed; skipping omarchy-agent-look-plugin offscreen test"
  exit 0
fi
require_command jq

ulimit -c 0 2>/dev/null || true

# Keep the scratch prefix short so Quickshell's runtime IPC socket inside
# $TMPDIR stays well under Linux's 108-byte sun_path limit.
test_tmp=$(mktemp -d /tmp/alp.XXXXXX)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin" "$test_tmp/home" "$test_tmp/plugin" "$test_tmp/tmp"

# Force the offscreen path even on a desktop with an active display, and mimic
# an unreachable Hyprland socket that writes a non-JSON error to stdout.
cat >"$test_tmp/bin/hyprctl" <<'SH'
#!/bin/bash
echo "Couldn't read /tmp/hypr/socket"
exit 1
SH
chmod +x "$test_tmp/bin/hyprctl"

cat >"$test_tmp/plugin/manifest.json" <<'JSON'
{
  "schemaVersion": 1,
  "id": "acme.looktest",
  "name": "Acme Look Test",
  "version": "1.0.0",
  "kinds": ["bar-widget"],
  "entryPoints": {
    "barWidget": "BarWidget.qml"
  }
}
JSON

cat >"$test_tmp/plugin/BarWidget.qml" <<'QML'
import QtQuick

Item {
  property string moduleName: ""
  implicitWidth: label.implicitWidth + 12
  implicitHeight: 24

  Text {
    id: label
    anchors.centerIn: parent
    text: "OK"
    color: "#ffffff"
  }
}
QML

# A regular file cannot host a quickshell/ runtime directory, even as root.
: >"$test_tmp/not-a-dir"

out_png="$test_tmp/preview.png"
err_file="$test_tmp/render.err"
stdout=$(HOME="$test_tmp/home" TMPDIR="$test_tmp/tmp" XDG_RUNTIME_DIR="$test_tmp/not-a-dir" \
  OMARCHY_PATH="$ROOT" PATH="$test_tmp/bin:$PATH" \
  "$ROOT/bin/omarchy-agent-look-plugin" "$test_tmp/plugin" --out "$out_png" 2>"$err_file") ||
  fail "offscreen plugin preview renders when XDG_RUNTIME_DIR is unwritable" "$(cat "$err_file")"

[[ -s $out_png ]] || fail "offscreen plugin preview writes a non-empty PNG"
grep -qF "screenshot: $out_png" <<<"$stdout" || fail "offscreen plugin preview reports the screenshot path" "$stdout"
grep -qE '^widget: [0-9]+x[0-9]+,' <<<"$stdout" || fail "offscreen plugin preview reports widget dimensions" "$stdout"
if grep -q "jq:" "$err_file"; then
  fail "offscreen plugin preview suppresses jq parse errors when hyprctl fails" "$(cat "$err_file")"
fi
leftovers=$(find "$test_tmp/tmp" -mindepth 1 -maxdepth 1)
[[ -z $leftovers ]] || fail "offscreen plugin preview cleans up its scratch and runtime directories" "$leftovers"
pass "offscreen plugin preview renders with a private runtime directory and cleans up"

mkdir -p -m 600 "$test_tmp/blocked/quickshell"
if [[ ! -x $test_tmp/blocked/quickshell ]]; then
  HOME="$test_tmp/home" TMPDIR="$test_tmp/tmp" XDG_RUNTIME_DIR="$test_tmp/blocked" \
    OMARCHY_PATH="$ROOT" PATH="$test_tmp/bin:$PATH" \
    "$ROOT/bin/omarchy-agent-look-plugin" "$test_tmp/plugin" --out "$test_tmp/blocked.png" >/dev/null 2>"$err_file" ||
    fail "offscreen preview falls back when quickshell/ lacks search permission" "$(cat "$err_file")"
  [[ -s $test_tmp/blocked.png ]] || fail "offscreen preview writes a PNG despite inaccessible quickshell/"
  pass "offscreen preview handles a writable but inaccessible quickshell/ directory"
fi

# When XDG_RUNTIME_DIR is healthy and writable, offscreen previews must keep it
# so widgets that connect to session sockets (e.g. PipeWire) still work while
# the display is off.
mkdir -m 700 "$test_tmp/good-runtime"
out_png="$test_tmp/preview-good-rt.png"
err_file="$test_tmp/good-rt.err"
HOME="$test_tmp/home" TMPDIR="$test_tmp/tmp" XDG_RUNTIME_DIR="$test_tmp/good-runtime" \
  OMARCHY_PATH="$ROOT" PATH="$test_tmp/bin:$PATH" \
  "$ROOT/bin/omarchy-agent-look-plugin" "$test_tmp/plugin" --out "$out_png" >/dev/null 2>"$err_file" ||
  fail "offscreen plugin preview renders when XDG_RUNTIME_DIR is usable" "$(cat "$err_file")"
[[ -s $out_png ]] || fail "offscreen plugin preview writes a non-empty PNG with usable XDG_RUNTIME_DIR"
[[ -d $test_tmp/good-runtime/quickshell ]] ||
  fail "offscreen plugin preview preserves a usable session XDG_RUNTIME_DIR"
pass "offscreen plugin preview preserves a usable session XDG_RUNTIME_DIR"

# A failed offscreen preview with unset XDG_RUNTIME_DIR must exit cleanly
# without leaving an empty look-*.png behind in TMPDIR.
err_file="$test_tmp/fail.err"
if env -u XDG_RUNTIME_DIR HOME="$test_tmp/home" TMPDIR="$test_tmp/tmp" \
  OMARCHY_PATH="$ROOT" PATH="$test_tmp/bin:$PATH" \
  "$ROOT/bin/omarchy-agent-look-plugin" "$test_tmp/plugin" --set noSuchProp=1 >"$test_tmp/fail.out" 2>"$err_file"; then
  fail "offscreen plugin preview fails when --set targets a missing property"
fi
grep -qF "the widget has no property noSuchProp" "$err_file" ||
  fail "offscreen plugin preview reports the missing --set property" "$(cat "$err_file")"
leftovers=$(find "$test_tmp/tmp" -mindepth 1 -maxdepth 1)
[[ -z $leftovers ]] || fail "failed plugin preview leaves no empty preview PNG or temp dir behind" "$leftovers"
pass "failed offscreen plugin preview with unset XDG_RUNTIME_DIR reports the error and leaves no empty PNG"

# When offscreen Quickshell exits early with a non-plugin startup error, stop
# polling promptly and surface the Quickshell error instead of hiding it.
mkdir -p "$test_tmp/empty-omarchy/shell"
err_file="$test_tmp/startup.err"
start_seconds=$SECONDS
if env -u XDG_RUNTIME_DIR HOME="$test_tmp/home" TMPDIR="$test_tmp/tmp" \
  OMARCHY_PATH="$test_tmp/empty-omarchy" PATH="$test_tmp/bin:$PATH" \
  "$ROOT/bin/omarchy-agent-look-plugin" "$test_tmp/plugin" >"$test_tmp/startup.out" 2>"$err_file"; then
  fail "offscreen plugin preview fails when Quickshell cannot load shell.qml"
fi
elapsed=$(( SECONDS - start_seconds ))
(( elapsed < 10 )) || fail "offscreen plugin preview stops polling promptly when Quickshell exits early (took ${elapsed}s)" "$(cat "$err_file")"
grep -qF "qs.Commons" "$err_file" ||
  fail "offscreen plugin preview surfaces Quickshell startup errors when no plugin errors match" "$(cat "$err_file")"
leftovers=$(find "$test_tmp/tmp" -mindepth 1 -maxdepth 1)
[[ -z $leftovers ]] || fail "early-exit plugin preview leaves no empty preview PNG or temp dir behind" "$leftovers"
pass "early-exit offscreen Quickshell failure surfaces the error promptly without waiting out the timeout"
