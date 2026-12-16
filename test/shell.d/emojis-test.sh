#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Test omarchy-menu-emoji-insert focus restoration and guards with stub tools.
test_emoji_insert_focus() {
  local tmp bin log eval_log
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' RETURN
  bin="$tmp/bin"
  log="$tmp/calls.log"
  eval_log="$tmp/eval.log"
  mkdir -p "$bin"

  cat >"$bin/wl-copy" <<'EOF'
#!/bin/bash
cat >/dev/null
sleep 5
EOF
  cat >"$bin/wtype" <<EOF
#!/bin/bash
printf 'wtype %s\n' "\$*" >>"$log"
EOF
  cat >"$bin/hyprctl" <<EOF
#!/bin/bash
if [[ \$1 == "eval" ]]; then
  printf 'hyprctl-eval\n' >>"$log"
  printf '%s\n' "\$2" >"$eval_log"
  exit 0
elif [[ \$1 == "-j" && \$2 == "activewindow" ]]; then
  printf 'hyprctl-activewindow\n' >>"$log"
  printf '{"address":"%s"}\n' "\${TEST_ACTIVE_WINDOW:-}"
  exit 0
fi
printf 'hyprctl-other %s\n' "\$*" >>"$log"
EOF
  chmod +x "$bin/wl-copy" "$bin/wtype" "$bin/hyprctl"

  # 1. Valid target window: refocus with no_warps before pasting.
  : >"$log"
  : >"$eval_log"
  PATH="$bin:$PATH" TEST_ACTIVE_WINDOW="0xabc123" "$ROOT/bin/omarchy-menu-emoji-insert" "😀" "0xABC123"
  [[ $(cat "$log") == $'hyprctl-eval\nhyprctl-activewindow\nwtype -M shift -k Insert -m shift' ]] ||
    fail "omarchy-menu-emoji-insert refocuses origin window before wtype" "$(cat "$log")"
  grep -Fq "address:0xabc123" "$eval_log" ||
    fail "omarchy-menu-emoji-insert targets normalized lowercase address" "$(cat "$eval_log")"
  grep -Fq "no_warps = true" "$eval_log" && grep -Fq "no_warps = prev" "$eval_log" ||
    fail "omarchy-menu-emoji-insert suppresses cursor warps around focus" "$(cat "$eval_log")"
  pass "omarchy-menu-emoji-insert restores origin window without cursor warp before pasting"

  # 2. Unrestorable origin window (e.g. closed): skip wtype instead of pasting into wrong window.
  : >"$log"
  PATH="$bin:$PATH" TEST_ACTIVE_WINDOW="0xdeadbeef" "$ROOT/bin/omarchy-menu-emoji-insert" "😀" "0xabc123"
  [[ $(cat "$log") == $'hyprctl-eval\nhyprctl-activewindow' ]] ||
    fail "omarchy-menu-emoji-insert skips paste when origin window is not active" "$(cat "$log")"
  pass "omarchy-menu-emoji-insert aborts paste when origin window cannot be refocused"

  # 3. Invalid window address: ignored safely, no hyprctl invocation.
  : >"$log"
  PATH="$bin:$PATH" "$ROOT/bin/omarchy-menu-emoji-insert" "😀" "'; os.execute('bad')"
  [[ $(cat "$log") == "wtype -M shift -k Insert -m shift" ]] ||
    fail "omarchy-menu-emoji-insert rejects non-hex window address" "$(cat "$log")"
  pass "omarchy-menu-emoji-insert ignores malformed window address"

  # 4. Omitted window address: backwards-compatible direct paste.
  : >"$log"
  PATH="$bin:$PATH" "$ROOT/bin/omarchy-menu-emoji-insert" "😀"
  [[ $(cat "$log") == "wtype -M shift -k Insert -m shift" ]] ||
    fail "omarchy-menu-emoji-insert still pastes with a single emoji argument" "$(cat "$log")"
  pass "omarchy-menu-emoji-insert keeps 1-argument compatibility"
}

test_emoji_insert_focus

require_quickshell "emoji picker scroll and pointer gate test"

run_qml_fixture emojis-scroll "emoji picker wheel scrolls by rows and gates hover under a stationary pointer" Ui Commons
