#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# A running btop writes its shown_gpus back on exit, so the strip names it
# and fails without editing while it is open; with nothing to strip it
# succeeds either way.

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mkdir -p "$tmp/bin" "$tmp/home/.config/btop"
cat >"$tmp/bin/pgrep" <<'FAKE'
#!/bin/bash
[[ ${BTOP_RUNNING:-} == "1" ]]
FAKE
chmod +x "$tmp/bin/pgrep"
conf="$tmp/home/.config/btop/btop.conf"

run() {
  HOME="$tmp/home" XDG_CONFIG_HOME="$tmp/home/.config" PATH="$tmp/bin:$PATH" bash "$ROOT/bin/omarchy-btop-hide-amd-gpus"
}

printf 'shown_gpus = "nvidia amd intel apple"\n' >"$conf"
export BTOP_RUNNING=1
rc=0
run >"$tmp/out" 2>/dev/null || rc=$?
(( rc != 0 )) || fail "a running btop makes the strip fail"
[[ $(<"$tmp/out") == "btop" ]] || fail "a running btop is named" "got: $(<"$tmp/out")"
[[ $(<"$conf") == 'shown_gpus = "nvidia amd intel apple"' ]] ||
  fail "a running btop is left unedited" "got: $(<"$conf")"
pass "a running btop is named and left unedited"

export BTOP_RUNNING=0
run
[[ $(<"$conf") == 'shown_gpus = "nvidia intel apple"' ]] ||
  fail "amd is removed when btop is not running" "got: $(<"$conf")"
pass "amd is removed when btop is not running"

run
[[ $(<"$conf") == 'shown_gpus = "nvidia intel apple"' ]] ||
  fail "a second run changes nothing" "got: $(<"$conf")"
pass "a second run changes nothing"

printf 'shown_gpus = "amd"\n' >"$conf"
run
[[ $(<"$conf") == 'shown_gpus = ""' ]] || fail "an amd-only list becomes empty" "got: $(<"$conf")"
pass "an amd-only list becomes empty"

printf 'shown_gpus = "nvidia intel"\n' >"$conf"
export BTOP_RUNNING=1
run
[[ $(<"$conf") == 'shown_gpus = "nvidia intel"' ]] ||
  fail "nothing to strip succeeds even while btop runs" "got: $(<"$conf")"
pass "nothing to strip succeeds even while btop runs"

rm "$conf"
run || fail "a missing btop.conf succeeds"
pass "a missing btop.conf succeeds"

printf 'shown_gpus = "nvidia amd intel apple"\n' >"$tmp/real.conf"
ln -s "$tmp/real.conf" "$conf"
export BTOP_RUNNING=0
run
[[ -L $conf && $(<"$tmp/real.conf") == 'shown_gpus = "nvidia intel apple"' ]] ||
  fail "a symlinked btop.conf is edited through the link"
pass "a symlinked btop.conf is edited through the link"
