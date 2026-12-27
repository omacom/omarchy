#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# Headless omarchy-menu-emoji-insert focus, overlay-close, and clipboard readiness tests.
test_emoji_insert() {
  local tmp bin state_dir event_log eval_log clipboard_file paste_snapshot count_file rc
  tmp=$(mktemp -d)
  trap 'rm -rf "$tmp"' RETURN
  bin="$tmp/bin"
  state_dir="$tmp/state"
  event_log="$tmp/events"
  eval_log="$tmp/eval"
  clipboard_file="$tmp/clipboard"
  paste_snapshot="$tmp/paste-snapshot"
  count_file="$tmp/copy-count"
  mkdir -p "$bin" "$state_dir" "$tmp/home"

  cat >"$bin/hyprctl" <<'EOF'
#!/bin/bash
state_dir="${HYPR_STATE_DIR}"

read_state() {
  local name="$1" default="${2:-}"
  if [[ -f "$state_dir/$name" ]]; then
    cat "$state_dir/$name"
  else
    printf '%s' "$default"
  fi
}

write_state() {
  local name="$1" value="$2"
  local tmp="$state_dir/$name.tmp.$$"
  printf '%s' "$value" >"$tmp"
  mv -f "$tmp" "$state_dir/$name"
}

if [[ ${1:-} == "layers" && ${2:-} == "-j" ]]; then
  polls=$(read_state layer_polls 0)
  polls=$((polls + 1))
  write_state layer_polls "$polls"
  overlay=$(read_state overlay)
  if [[ -n ${HYPR_OVERLAY_AFTER_COPY:-} && -f ${WL_COPY_OUT:-} && $(<"$WL_COPY_OUT") != "stale clipboard" ]]; then
    overlay="$HYPR_OVERLAY_AFTER_COPY"
  fi
  if [[ $overlay == "unreadable" ]]; then
    exit 1
  elif [[ $overlay == "empty" ]]; then
    exit 0
  elif [[ -n $overlay ]]; then
    printf '{"eDP-1":{"levels":{"3":[{"namespace":"%s"}]}}}\n' "$overlay"
  elif [[ -n ${HYPR_LAYERS_JSON:-} ]]; then
    printf '%s\n' "$HYPR_LAYERS_JSON"
  elif [[ ${HYPR_OVERLAY_STUCK:-0} == "1" ]] || (( polls < ${HYPR_OVERLAY_CLOSE_ON_POLL:-1} )); then
    printf '{"eDP-1":{"levels":{"3":[{"namespace":"omarchy-emojis"}]}}}\n'
  else
    printf '{"eDP-1":{"levels":{"3":[]}}}\n'
  fi
  exit 0
fi

if [[ ${1:-} == "clients" && ${2:-} == "-j" ]]; then
  printf '%s\n' "${HYPR_CLIENTS_JSON:-[]}"
  exit 0
fi

if [[ ${1:-} == "activewindow" && ${2:-} == "-j" ]]; then
  active=$(read_state active "${HYPR_ACTIVE_WINDOW:-}")
  if [[ -n ${HYPR_ACTIVE_AFTER_COPY:-} && -f ${WL_COPY_OUT:-} && $(<"$WL_COPY_OUT") != "stale clipboard" ]]; then
    active="$HYPR_ACTIVE_AFTER_COPY"
  fi
  printf '{"address":"%s","class":"%s"}\n' "$active" "${HYPR_ACTIVE_CLASS:-foot}"
  exit 0
fi

if [[ ${1:-} == "eval" ]]; then
  printf '%s\n' "$2" >"${EVAL_LOG}"
  printf 'eval:focus\n' >>"${EVENT_LOG}"
  attempts=$(read_state focus_attempts 0)
  attempts=$((attempts + 1))
  write_state focus_attempts "$attempts"
  if [[ $2 =~ address:(0x[0-9a-fA-F]+) ]]; then
    target="${BASH_REMATCH[1]}"
    if (( attempts >= ${HYPR_FOCUS_SUCCEEDS_ON:-1} )) && [[ ${HYPR_FOCUS_FAIL:-0} != "1" ]]; then
      write_state active "$target"
    fi
  fi
  exit 0
fi

if [[ ${1:-} == "dispatch" ]]; then
  if [[ ${2:-} == "o.universal_paste" && ${HYPR_FAIL_UNIVERSAL_PASTE:-0} == "1" ]]; then
    if [[ -n ${HYPR_ACTIVE_AFTER_UNIVERSAL_FAIL:-} ]]; then
      write_state active "$HYPR_ACTIVE_AFTER_UNIVERSAL_FAIL"
    fi
    if [[ -n ${HYPR_OVERLAY_AFTER_UNIVERSAL_FAIL:-} ]]; then
      write_state overlay "$HYPR_OVERLAY_AFTER_UNIVERSAL_FAIL"
    fi
    exit 7
  fi
  if [[ ${2:-} == "o.universal_paste" && -n ${PASTE_SNAPSHOT_OUT:-} && -f ${WL_COPY_OUT:-} ]]; then
    cat "$WL_COPY_OUT" >"$PASTE_SNAPSHOT_OUT"
  fi
  printf 'dispatch:%s\n' "$2" >>"${EVENT_LOG}"
  exit 0
fi
exit 1
EOF

  cat >"$bin/wtype" <<'EOF'
#!/bin/bash
printf 'wtype:%s\n' "$*" >>"${EVENT_LOG}"
EOF

  cat >"$bin/wl-copy" <<'EOF'
#!/bin/bash
mode="${WL_COPY_MODE:-normal}"
count_file="${WL_COPY_COUNT_FILE:-}"
run=1
if [[ -n $count_file ]]; then
  if [[ -f $count_file ]]; then
    run=$(( $(<"$count_file") + 1 ))
  fi
  tmp_c="${count_file}.tmp.$$"
  printf '%s' "$run" >"$tmp_c"
  mv -f "$tmp_c" "$count_file"
fi

value=""
while (( $# > 0 )); do
  case "$1" in
    --type) shift 2 ;;
    --sensitive|--foreground) shift ;;
    --) shift; value="${1:-}"; break ;;
    *) value="$1"; break ;;
  esac
done

write_clipboard() {
  local tmp_out="${WL_COPY_OUT}.tmp.$$"
  printf '%s' "$1" >"$tmp_out"
  mv -f "$tmp_out" "$WL_COPY_OUT"
}

case "$mode" in
  fail)
    exit 1
    ;;
  delayed)
    sleep 0.25
    write_clipboard "$value"
    exec sleep 5
    ;;
  steal-once)
    if (( run == 1 )); then
      exit 0
    fi
    write_clipboard "$value"
    exec sleep 5
    ;;
  *)
    write_clipboard "$value"
    exec sleep 5
    ;;
esac
EOF

  cat >"$bin/wl-paste" <<'EOF'
#!/bin/bash
[[ -f ${WL_COPY_OUT:-} ]] || exit 1
cat "$WL_COPY_OUT"
EOF

  chmod +x "$bin/hyprctl" "$bin/wtype" "$bin/wl-copy" "$bin/wl-paste"

  reset_state() {
    rm -f "$state_dir"/* "$event_log" "$eval_log" "$clipboard_file" "$paste_snapshot" "$count_file"
    : >"$event_log"
  }

  local -a base_env=(
    HOME="$tmp/home"
    HYPR_STATE_DIR="$state_dir"
    EVENT_LOG="$event_log"
    EVAL_LOG="$eval_log"
    WL_COPY_OUT="$clipboard_file"
    PASTE_SNAPSHOT_OUT="$paste_snapshot"
    WL_COPY_COUNT_FILE="$count_file"
    PATH="$bin:$PATH"
  )

  # 1. Refocus succeeds on retry #3 with no_warps, then copies and pastes.
  reset_state
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xdead" HYPR_CLIENTS_JSON='[{"address":"0xbeef"}]' \
    HYPR_OVERLAY_CLOSE_ON_POLL=2 HYPR_FOCUS_SUCCEEDS_ON=3 \
    "$ROOT/bin/omarchy-menu-emoji-insert" --window beef "😀"
  [[ $(<"$clipboard_file") == "😀" ]] || fail "emoji insert copies emoji after refocus retry"
  [[ $(<"$event_log") == $'eval:focus\neval:focus\neval:focus\ndispatch:o.universal_paste' ]] ||
    fail "emoji insert retries focus until active and dispatches universal paste" "$(<"$event_log")"
  grep -Fq "no_warps = true" "$eval_log" && grep -Fq "no_warps = prev" "$eval_log" ||
    fail "emoji insert restores cursor.no_warps around focus" "$(<"$eval_log")"
  pass "emoji insert retries focus without cursor warp and dispatches universal paste"

  # 2. Already focused target skips refocus.
  reset_state
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" HYPR_CLIENTS_JSON='[{"address":"0xbeef"}]' \
    "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xBEEF "😀"
  [[ $(<"$event_log") == "dispatch:o.universal_paste" ]] ||
    fail "emoji insert skips refocus when origin is already active" "$(<"$event_log")"
  pass "emoji insert skips refocus when origin is already active"

  # 3. Closed origin aborts cleanly before touching the clipboard.
  reset_state
  printf 'stale clipboard' >"$clipboard_file"
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xdead" HYPR_CLIENTS_JSON='[{"address":"0xdead"}]' \
    "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "😀"
  [[ $(<"$clipboard_file") == "stale clipboard" ]] ||
    fail "emoji insert leaves clipboard untouched when origin window closed"
  [[ ! -e $count_file ]] || fail "emoji insert never invokes wl-copy when origin window closed"
  [[ ! -s $event_log ]] || fail "emoji insert never pastes when origin window closed" "$(<"$event_log")"
  pass "emoji insert aborts before touching clipboard when origin window closed"

  # 4. Focus lost during clipboard setup aborts without pasting.
  reset_state
  printf 'stale clipboard' >"$clipboard_file"
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" HYPR_ACTIVE_AFTER_COPY="0xdead" \
    HYPR_CLIENTS_JSON='[{"address":"0xbeef"},{"address":"0xdead"}]' \
    "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "😀"
  [[ ! -s $event_log ]] || fail "emoji insert skips paste when focus changes during clipboard setup" "$(<"$event_log")"
  pass "emoji insert re-checks origin focus after clipboard setup and aborts if focus changed"

  # 5. Overlay stuck open aborts before touching clipboard.
  reset_state
  printf 'stale clipboard' >"$clipboard_file"
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" HYPR_CLIENTS_JSON='[{"address":"0xbeef"}]' \
    HYPR_OVERLAY_STUCK=1 \
    "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "😀"
  [[ ! -e $count_file && ! -s $event_log ]] ||
    fail "emoji insert aborts without copying or pasting if overlay never closes" "$(<"$event_log")"
  pass "emoji insert aborts when overlay layer fails to close"

  # 6. Malformed --window fails closed (exit 1) before touching clipboard.
  reset_state
  printf 'stale clipboard' >"$clipboard_file"
  rc=0
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xdead" \
    "$ROOT/bin/omarchy-menu-emoji-insert" --window 'bad;id' "😀" 2>/dev/null || rc=$?
  (( rc == 1 )) || fail "emoji insert exits 1 on malformed --window (rc=$rc)"
  [[ ! -e $count_file && ! -s $event_log ]] ||
    fail "emoji insert rejects malformed --window before touching clipboard or pasting"
  pass "emoji insert fails closed on malformed --window"

  # 7. Graphical Emacs uses Shift+Insert rather than universal paste (Ctrl+V).
  reset_state
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" HYPR_ACTIVE_CLASS="Emacs" \
    HYPR_CLIENTS_JSON='[{"address":"0xbeef"}]' \
    "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "😀"
  [[ $(<"$event_log") == "wtype:-M shift -k Insert -m shift" ]] ||
    fail "emoji insert uses Shift+Insert for graphical Emacs" "$(<"$event_log")"
  pass "emoji insert uses Shift+Insert for graphical Emacs"

  # 8. Universal paste failure falls back to Shift+Insert when origin still focused,
  #    and aborts if focus changed before fallback.
  reset_state
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" HYPR_FAIL_UNIVERSAL_PASTE=1 \
    HYPR_CLIENTS_JSON='[{"address":"0xbeef"}]' \
    "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "😀"
  [[ $(<"$event_log") == "wtype:-M shift -k Insert -m shift" ]] ||
    fail "emoji insert falls back to Shift+Insert when o.universal_paste fails" "$(<"$event_log")"
  reset_state
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" HYPR_FAIL_UNIVERSAL_PASTE=1 \
    HYPR_ACTIVE_AFTER_UNIVERSAL_FAIL="0xdead" HYPR_CLIENTS_JSON='[{"address":"0xbeef"}]' \
    "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "😀"
  [[ ! -s $event_log ]] ||
    fail "emoji insert skips Shift+Insert fallback when origin lost focus" "$(<"$event_log")"
  pass "emoji insert re-checks origin focus before Shift+Insert fallback"

  # 9. Cold/delayed wl-copy must publish emoji before paste fires.
  reset_state
  printf 'stale clipboard' >"$clipboard_file"
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" HYPR_CLIENTS_JSON='[{"address":"0xbeef"}]' \
    WL_COPY_MODE="delayed" "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "🚀"
  [[ $(<"$paste_snapshot") == "🚀" ]] ||
    fail "emoji insert pasted before delayed wl-copy updated clipboard" "$(<"$paste_snapshot")"
  [[ $(<"$event_log") == "dispatch:o.universal_paste" ]] ||
    fail "emoji insert dispatches paste once delayed wl-copy is ready" "$(<"$event_log")"
  pass "emoji insert waits for slow wl-copy instead of pasting stale clipboard"

  # 10. Stolen clipboard ownership retries wl-copy once and pastes.
  reset_state
  printf 'stale clipboard' >"$clipboard_file"
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" HYPR_CLIENTS_JSON='[{"address":"0xbeef"}]' \
    WL_COPY_MODE="steal-once" "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "🎯"
  [[ $(<"$clipboard_file") == "🎯" && $(<"$count_file") == "2" ]] ||
    fail "emoji insert retries wl-copy once after losing ownership"
  [[ $(<"$event_log") == "dispatch:o.universal_paste" ]] ||
    fail "emoji insert pastes after recovering clipboard ownership" "$(<"$event_log")"
  pass "emoji insert retries wl-copy once if clipboard ownership is lost before paste"

  # 11. Failed wl-copy exits non-zero without pasting stale clipboard.
  reset_state
  printf 'stale clipboard' >"$clipboard_file"
  rc=0
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" HYPR_CLIENTS_JSON='[{"address":"0xbeef"}]' \
    WL_COPY_MODE="fail" "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "🔥" || rc=$?
  (( rc != 0 )) || fail "emoji insert exits non-zero when wl-copy fails"
  [[ ! -s $event_log ]] || fail "emoji insert does not paste when wl-copy fails" "$(<"$event_log")"
  pass "emoji insert aborts without pasting stale clipboard when wl-copy fails"

  # 12. Omitted --window keeps single-argument CLI compatibility, even into an
  #     open menu.
  reset_state
  env "${base_env[@]}" HYPR_LAYERS_JSON='{"eDP-1":{"levels":{"3":[{"namespace":"omarchy-menu"}]}}}' \
    "$ROOT/bin/omarchy-menu-emoji-insert" "😀"
  [[ $(<"$event_log") == "dispatch:o.universal_paste" ]] ||
    fail "emoji insert keeps 1-argument CLI compatibility without --window" "$(<"$event_log")"
  pass "emoji insert keeps 1-argument CLI compatibility without --window"

  reset_state
  env "${base_env[@]}" HYPR_LAYERS_JSON='{"eDP-1":{"levels":{"3":[{"namespace":"omarchy-menu"}]}}}' \
    HYPR_FAIL_UNIVERSAL_PASTE=1 "$ROOT/bin/omarchy-menu-emoji-insert" "😀"
  [[ $(<"$event_log") == "wtype:-M shift -k Insert -m shift" ]] ||
    fail "emoji insert without --window falls back to Shift+Insert in an open menu" "$(<"$event_log")"
  pass "emoji insert without --window falls back to Shift+Insert in an open menu"

  # 13. An overlay opened during clipboard setup, or before the fallback, takes
  #     the keyboard while the origin stays active. Unreadable layers also abort.
  local overlay
  for overlay in omarchy-menu omarchy-emojis omarchy-clipboard unreadable empty; do
    reset_state
    env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" HYPR_OVERLAY_AFTER_COPY="$overlay" \
      "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "😀"
    [[ $(<"$clipboard_file") == "😀" && ! -s $event_log ]] ||
      fail "emoji insert skips paste when layers become $overlay during clipboard setup" "$(<"$event_log")"

    reset_state
    env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" HYPR_FAIL_UNIVERSAL_PASTE=1 \
      HYPR_OVERLAY_AFTER_UNIVERSAL_FAIL="$overlay" \
      "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "😀"
    [[ -e $state_dir/overlay && ! -s $event_log ]] ||
      fail "emoji insert skips Shift+Insert fallback when layers become $overlay" "$(<"$event_log")"
  done
  pass "emoji insert re-checks overlay layers before paste and before fallback"

  # 14. Layers that never become readable abort before touching the clipboard.
  reset_state
  printf 'unreadable' >"$state_dir/overlay"
  env "${base_env[@]}" HYPR_ACTIVE_WINDOW="0xbeef" "$ROOT/bin/omarchy-menu-emoji-insert" --window 0xbeef "😀"
  [[ ! -e $count_file && ! -s $event_log ]] ||
    fail "emoji insert aborts when overlay layers cannot be read" "$(<"$event_log")"
  pass "emoji insert aborts when overlay layers cannot be read"
}

test_emoji_insert

require_quickshell "emoji picker scroll and pointer gate test"

run_qml_fixture emojis-scroll "emoji picker wheel scrolls by rows and gates hover under a stationary pointer" Ui Commons
