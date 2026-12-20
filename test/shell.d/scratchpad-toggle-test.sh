#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"
calls="$test_tmp/hyprctl-calls"

cat >"$mock_bin/hyprctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"${HYPRCTL_CALLS:?}"
case "$1 $2" in
  "monitors -j")
    printf '%s\n' "${HYPRCTL_MONITORS:?}"
    ;;
  "clients -j")
    printf '%s\n' "${HYPRCTL_CLIENTS:?}"
    ;;
  *)
    exit 0
    ;;
esac
SH
chmod +x "$mock_bin/hyprctl"

run_toggle() {
  HYPRCTL_CALLS="$calls" HYPRCTL_MONITORS="$1" HYPRCTL_CLIENTS="$2" \
    PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-hyprland-scratchpad-toggle"
}

: >"$calls"
run_toggle '[{"specialWorkspace":{"name":""}}]' '[]'
! grep -q 'toggle_special' "$calls" || fail "an empty hidden scratchpad is not opened" "$(cat "$calls")"
pass "an empty hidden scratchpad stays closed"

: >"$calls"
run_toggle '[{"specialWorkspace":{"name":""}}]' '[{"workspace":{"name":"special:scratchpad"}}]'
grep -q 'toggle_special("scratchpad")' "$calls" || fail "a hidden scratchpad with a window still opens" "$(cat "$calls")"
pass "a hidden scratchpad with a window still opens"

: >"$calls"
run_toggle '[{"specialWorkspace":{"name":"special:scratchpad"}}]' '[]'
grep -q 'toggle_special("scratchpad")' "$calls" || fail "an open empty scratchpad can still be closed" "$(cat "$calls")"
pass "an open empty scratchpad can still be closed"
