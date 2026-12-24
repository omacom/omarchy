#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

mkdir -p "$TMPDIR/bin" "$TMPDIR/glx-ok-bin" "$TMPDIR/home"
BACKEND_LOG="$TMPDIR/backends.log"
ARGS_LOG="$TMPDIR/args.log"

cat >"$TMPDIR/bin/magick" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$TMPDIR/bin/fake-app" <<'SH'
#!/bin/bash
printf '%s\n' "${QT_QUICK_BACKEND:-}" >>"$BACKEND_LOG"
printf '%s\n' "$*" >"$ARGS_LOG"
if [[ ${FAIL_RHI:-0} == "1" && ${QT_QUICK_BACKEND:-} == "rhi" ]]; then
  exit 1
fi
printf 'png\n' >"$OMARCHY_LOOK_SCREENSHOT"
SH

cat >"$TMPDIR/glx-ok-bin/python3" <<'SH'
#!/bin/bash
cat >/dev/null
exit 0
SH

chmod +x "$TMPDIR/bin/magick" "$TMPDIR/bin/fake-app" "$TMPDIR/glx-ok-bin/python3"

run_look() {
  local extra_path="$1" display_val="$2" no_glx="$3" qt_backend="$4" fail_rhi="$5"
  shift 5
  local out="$TMPDIR/shot.png"

  rm -f "$out" "$BACKEND_LOG" "$ARGS_LOG"
  DISPLAY="$display_val" \
  QT_QPA_OFFSCREEN_NO_GLX="$no_glx" \
  QT_QUICK_BACKEND="$qt_backend" \
  FAIL_RHI="$fail_rhi" \
  BACKEND_LOG="$BACKEND_LOG" \
  ARGS_LOG="$ARGS_LOG" \
  HOME="$TMPDIR/home" \
  PATH="${extra_path:+$extra_path:}$TMPDIR/bin:$ROOT/bin:$PATH" \
    "$ROOT/bin/omarchy-agent-look-app" --after 0 --out "$out" "$@" >/dev/null
}

run_look "$TMPDIR/glx-ok-bin" "" "" "" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "empty DISPLAY skips rhi and runs software once" "backends: $(cat "$BACKEND_LOG")"
pass "empty DISPLAY skips rhi and runs software once"

run_look "$TMPDIR/glx-ok-bin" ":0" "1" "" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "QT_QPA_OFFSCREEN_NO_GLX=1 skips rhi and runs software once" "backends: $(cat "$BACKEND_LOG")"
pass "QT_QPA_OFFSCREEN_NO_GLX=1 skips rhi and runs software once"

run_look "$TMPDIR/glx-ok-bin" ":0" "" "" 0 --software -- "$TMPDIR/bin/fake-app" --flag value
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "--software skips rhi and runs software once" "backends: $(cat "$BACKEND_LOG")"
[[ $(cat "$ARGS_LOG") == "--flag value" ]] ||
  fail "--software preserves program arguments after --" "args: $(cat "$ARGS_LOG")"
pass "--software skips rhi and passes arguments after --"

run_look "$TMPDIR/glx-ok-bin" ":0" "" "software" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "QT_QUICK_BACKEND=software skips rhi and runs software once" "backends: $(cat "$BACKEND_LOG")"
pass "QT_QUICK_BACKEND=software skips rhi and runs software once"

run_look "$TMPDIR/glx-ok-bin" ":0" "" "" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "rhi" ]] ||
  fail "available offscreen GLX uses rhi first" "backends: $(cat "$BACKEND_LOG")"
run_look "$TMPDIR/glx-ok-bin" ":0" "" "" 1 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == $'rhi\nsoftware' ]] ||
  fail "failed rhi falls back to software" "backends: $(cat "$BACKEND_LOG")"
pass "available offscreen GLX uses rhi first and falls back to software"

run_look "" ":99999" "" "" 0 -- "$TMPDIR/bin/fake-app"
[[ $(cat "$BACKEND_LOG") == "software" ]] ||
  fail "unreachable DISPLAY fails the real GLX probe cleanly and runs software once" "backends: $(cat "$BACKEND_LOG")"
pass "unreachable DISPLAY fails the real GLX probe cleanly and runs software once"

status=0
HOME="$TMPDIR/home" PATH="$TMPDIR/bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-agent-look-app" --unknown-flag -- "$TMPDIR/bin/fake-app" >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "unknown option exits 2" "actual status: $status"
pass "unknown option exits 2"
