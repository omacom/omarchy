#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command lua

test_emoji_insert_focus() {
  local tmp bin log focus_file clipboard_log scenario no_warps
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' RETURN
  bin="$tmp/bin"
  log="$tmp/calls.log"
  focus_file="$tmp/focus"
  clipboard_log="$tmp/clipboard.log"
  mkdir -p "$bin"

  cat >"$bin/wl-copy" <<'EOF'
#!/bin/bash
cat >"$TEST_CLIPBOARD_LOG"
exec sleep 5
EOF
  cat >"$bin/wl-paste" <<'EOF'
#!/bin/bash
if [[ -n $TEST_STALE ]]; then
  printf 'previous selection'
else
  cat "$TEST_CLIPBOARD_LOG"
fi
EOF
  cat >"$bin/wtype" <<EOF
#!/bin/bash
printf 'wtype %s\n' "\$*" >>"$log"
EOF
  cat >"$bin/hyprctl" <<EOF
#!/bin/bash
if [[ \$1 == "eval" ]]; then
  printf 'hyprctl-eval\n' >>"$log"
  exec lua - "\$2" >"$focus_file" <<'LUA'
local active = os.getenv("TEST_ACTIVE_WINDOW")
local previous = os.getenv("TEST_NO_WARPS") == "true"
local no_warps = previous
hl = {
  get_config = function(key) assert(key == "cursor.no_warps"); return no_warps end,
  config = function(options) no_warps = options.cursor.no_warps end,
  dsp = { focus = function(options) return options.window end },
  dispatch = function(selector)
    assert(no_warps == true)
    if not os.getenv("TEST_CLOSED") then active = selector:match("^address:(0x%x+)$") end
  end
}
assert(load(arg[1]))()
assert(no_warps == previous)
print(active)
LUA
elif [[ \$1 == "-j" && \$2 == "layers" ]]; then
  if [[ -n \$TEST_PANEL && ( -n \$TEST_ALREADY_OPEN || -s "$clipboard_log" ) ]]; then
    printf '{"screen":{"levels":{"3":[{"namespace":"%s"}]}}}\\n' "\$TEST_PANEL"
  else
    echo '{}'
  fi
  exit 0
elif [[ \$1 == "-j" && \$2 == "activewindow" ]]; then
  printf 'hyprctl-activewindow\n' >>"$log"
  active=\$(<"$focus_file")
  if [[ -s "$clipboard_log" ]]; then active=\${TEST_AFTER_COPY_WINDOW:-\$active}; fi
  printf '{"address":"%s","class":"%s"}\n' "\$active" "\${TEST_CLASS:-zen}"
  exit 0
elif [[ \$1 == "dispatch" && \$2 == "o.universal_paste" ]]; then
  echo universal-paste >>"$log"
  [[ -n \$TEST_DISPATCH_FAIL ]] || exit 0
  if [[ -n \$TEST_FOCUS_LOST ]]; then echo 0xdeadbeef >"$focus_file"; fi
  exit 1
fi
printf 'hyprctl-other %s\n' "\$*" >>"$log"
EOF
  chmod +x "$bin/wl-copy" "$bin/wl-paste" "$bin/wtype" "$bin/hyprctl"
  local -a test_env=(PATH="$bin:$PATH" TEST_CLIPBOARD_LOG="$clipboard_log")

  # 1. Valid target window: refocus with no_warps before pasting.
  for no_warps in false true; do
    : >"$log"
    : >"$focus_file"
    env "${test_env[@]}" TEST_ACTIVE_WINDOW="0xdeadbeef" TEST_NO_WARPS="$no_warps" \
      "$ROOT/bin/omarchy-menu-emoji-insert" "😀" "0xABC123"
    [[ $(cat "$log") == $'hyprctl-eval\nhyprctl-activewindow\nhyprctl-activewindow\nuniversal-paste' ]] ||
      fail "omarchy-menu-emoji-insert refocuses Zen before universal paste" "$(cat "$log")"
    [[ $(<"$focus_file") == "0xabc123" ]] ||
      fail "omarchy-menu-emoji-insert targets normalized lowercase address" "$(cat "$focus_file")"
  done
  pass "omarchy-menu-emoji-insert restores origin window without cursor warp before pasting"

  : >"$log"
  env "${test_env[@]}" TEST_CLASS=Emacs "$ROOT/bin/omarchy-menu-emoji-insert" "😀" "0xabc123"
  grep -q '^wtype -M shift -k Insert -m shift$' "$log" && ! grep -q '^universal-paste' "$log" ||
    fail "emoji insert keeps Shift+Insert in graphical Emacs" "$(cat "$log")"
  pass "emoji insert avoids scrolling graphical Emacs"

  for scenario in "" lost; do
    : >"$log"
    env "${test_env[@]}" TEST_DISPATCH_FAIL=1 TEST_FOCUS_LOST="$scenario" \
      "$ROOT/bin/omarchy-menu-emoji-insert" "😀" "0xabc123"
    grep -q '^universal-paste' "$log" || fail "emoji insert attempts universal paste"
    if [[ -z $scenario ]]; then
      grep -q '^wtype -M shift -k Insert -m shift$' "$log" || fail "missing paste fallback"
    elif grep -q '^wtype ' "$log"; then
      fail "emoji insert sent the fallback after focus changed"
    fi
  done
  pass "emoji insert falls back only while the target still has focus"

  # 2. A closed origin must leave the clipboard and the other window alone.
  : >"$log"
  : >"$clipboard_log"
  env "${test_env[@]}" TEST_ACTIVE_WINDOW="0xdeadbeef" TEST_CLOSED=1 "$ROOT/bin/omarchy-menu-emoji-insert" "😀" "0xabc123"
  [[ $(cat "$log") == $'hyprctl-eval\nhyprctl-activewindow' ]] ||
    fail "omarchy-menu-emoji-insert skips paste when origin window is not active" "$(cat "$log")"
  [[ ! -s $clipboard_log ]] || fail "omarchy-menu-emoji-insert leaves the clipboard alone when refocus fails"
  pass "omarchy-menu-emoji-insert aborts before touching the clipboard when refocus fails"

  : >"$log"
  env "${test_env[@]}" TEST_ACTIVE_WINDOW="0xabc123" TEST_AFTER_COPY_WINDOW="0xdeadbeef" \
    "$ROOT/bin/omarchy-menu-emoji-insert" "😀" "0xabc123"
  if grep -Eq '^(wtype |universal-paste)' "$log"; then
    fail "omarchy-menu-emoji-insert skips paste when focus changes during clipboard setup" "$(cat "$log")"
  fi
  pass "omarchy-menu-emoji-insert checks focus again after clipboard setup"

  for scenario in omarchy-menu omarchy-theme-browser omarchy-disk-lock; do
    : >"$log"
    : >"$clipboard_log"
    env "${test_env[@]}" TEST_ACTIVE_WINDOW="0xabc123" TEST_ALREADY_OPEN=1 TEST_PANEL="$scenario" \
      "$ROOT/bin/omarchy-menu-emoji-insert" "😀" "0xabc123"
    if [[ -s $clipboard_log || -s $log ]]; then
      fail "emoji insert leaves the clipboard and $scenario alone" "$(cat "$log")"
    fi
  done
  pass "emoji insert stops before copying when a keyboard panel is open"

  for scenario in TEST_PANEL=omarchy-dock-apps TEST_STALE=1; do
    : >"$log"
    : >"$clipboard_log"
    env "${test_env[@]}" TEST_ACTIVE_WINDOW="0xabc123" "$scenario" \
      "$ROOT/bin/omarchy-menu-emoji-insert" "😀" "0xabc123"
    [[ -s $clipboard_log ]] || fail "emoji insert reaches clipboard setup for $scenario"
    if grep -Eq '^(wtype |universal-paste)' "$log"; then
      fail "emoji insert skips paste for $scenario" "$(cat "$log")"
    fi
  done
  pass "emoji insert stops when Apps takes the keyboard or the clipboard still holds old text"

  # 3. Invalid window address: ignored safely, no hyprctl invocation.
  : >"$log"
  env "${test_env[@]}" "$ROOT/bin/omarchy-menu-emoji-insert" "😀" "not-a-window"
  [[ $(cat "$log") == "wtype -M shift -k Insert -m shift" ]] ||
    fail "omarchy-menu-emoji-insert rejects non-hex window address" "$(cat "$log")"
  pass "omarchy-menu-emoji-insert ignores malformed window address"

  # 4. Omitted window address: backwards-compatible direct paste.
  : >"$log"
  env "${test_env[@]}" "$ROOT/bin/omarchy-menu-emoji-insert" "😀"
  [[ $(cat "$log") == "wtype -M shift -k Insert -m shift" ]] ||
    fail "omarchy-menu-emoji-insert still pastes with a single emoji argument" "$(cat "$log")"
  pass "omarchy-menu-emoji-insert keeps 1-argument compatibility"

  : >"$log"
  printf '#!/bin/bash\nexit 1\n' >"$bin/wl-copy"
  (
    # Wait for the failed copy even on a busy runner.
    sleep() { wait; }
    export -f sleep
    if env "${test_env[@]}" "$ROOT/bin/omarchy-menu-emoji-insert" "😀"; then
      fail "emoji insertion reports a failed copy as success"
    fi
    [[ ! -s $log ]] || fail "emoji insertion pastes after the clipboard owner exits" "$(cat "$log")"
  )
  pass "emoji insertion reports failure without pasting when the clipboard owner exits"
}

test_emoji_insert_focus

run_node_test <<'JS'
const qml = require('fs').readFileSync(path.join(root, 'shell/plugins/emojis/Emojis.qml'), 'utf8')
const workspace = { name: '1', monitor: { lastIpcObject: {} } }
workspace.monitor.activeWorkspace = workspace
const active = { activated: true, address: 'abc', workspace }
const picker = {
  Hyprland: { activeToplevel: active, focusedWorkspace: { name: '2' } },
  Quickshell: { execDetached(args) { picker.command = args } },
  omarchyPath: root,
  dismiss() {}
}
picker.root = picker
for (const name of ['currentTargetWindowAddress', 'applySelected']) {
  const fn = qml.match(new RegExp('  function ' + name + '\\([^)]*\\) \\{[\\s\\S]*?\\n  \\}'))
  require('vm').runInNewContext(fn[0], picker)
}
picker.targetWindowAddress = picker.currentTargetWindowAddress()
picker.applySelected('😀')
assertDeepEqual(picker.command, [root + '/bin/omarchy-menu-emoji-insert', '😀', '0xabc'], 'the picker keeps the keyboard window on another visible monitor')
workspace.monitor.activeWorkspace = { name: '3' }
picker.command = null
picker.targetWindowAddress = picker.currentTargetWindowAddress()
picker.applySelected('😀')
assertEqual(picker.command, null, 'a hidden workspace never triggers an untargeted paste')
workspace.name = 'special:scratchpad'
workspace.monitor.lastIpcObject.specialWorkspace = { name: workspace.name }
assertEqual(picker.currentTargetWindowAddress(), '0xabc', 'a visible scratchpad keeps its target window')
JS

require_quickshell "emoji picker scroll and pointer gate test"

run_qml_fixture emojis-scroll "emoji picker wheel scrolls by rows and gates hover under a stationary pointer" Ui Commons
