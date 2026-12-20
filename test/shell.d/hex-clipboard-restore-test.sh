#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export HOME="$test_tmp/home" OMARCHY_PATH="$ROOT"
mkdir -p "$test_tmp/bin" "$HOME"
export PATH="$test_tmp/bin:$ROOT/bin:$PATH"
export CLIP_LOG="$test_tmp/clip" CLIP_VALUE="keep me" CLIP_FILE="$test_tmp/clipboard"

cat >"$test_tmp/bin/omarchy-cmd-missing" <<'SH'
#!/bin/bash
exit 1
SH
cat >"$test_tmp/bin/hex" <<'SH'
#!/bin/bash
if [[ $* == "dictation stop --print" ]]; then
  echo transcript
  exit 0
fi
exit 0
SH
cat >"$test_tmp/bin/omarchy-clipboard-paste-text" <<'SH'
#!/bin/bash
printf 'paste %s\n' "$*" >>"$CLIP_LOG"
printf 'transcript' >"$CLIP_FILE"
SH
cat >"$test_tmp/bin/wl-paste" <<'SH'
#!/bin/bash
if [[ $1 == --list-types ]]; then
  echo text/plain
  exit 0
fi
printf '%s' "$CLIP_VALUE"
SH
cat >"$test_tmp/bin/wl-copy" <<'SH'
#!/bin/bash
if [[ $1 == --clear ]]; then
  : >"$CLIP_FILE"
  printf 'clear\n' >>"$CLIP_LOG"
  exit 0
fi
cat >"$CLIP_FILE"
printf 'restore %s\n' "$*" >>"$CLIP_LOG"
SH
chmod +x "$test_tmp/bin/"*

"$ROOT/bin/omarchy-dictation-hex" stop
[[ $(cat "$CLIP_FILE") == "keep me" ]] ||
  fail "Hex dictation puts the previous clipboard back after pasting"
grep -F 'paste --universal transcript' "$CLIP_LOG" >/dev/null ||
  fail "Hex dictation still pastes the transcript"
pass "Hex dictation restores the live clipboard after pasting the transcript"
