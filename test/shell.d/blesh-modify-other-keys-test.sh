#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

scratch=$(mktemp -d)
cleanup() {
  rm -rf -- "$scratch"
}
trap cleanup EXIT

# Keep the rest of interactive startup out of the way, the way
# dev-env-path-test.sh isolates init, so only the ble.sh path is under test.
mkdir -p "$scratch/bin" "$scratch/home" "$scratch/cache"
for tool in mise starship zoxide; do
  printf '#!/bin/bash\nexit 1\n' >"$scratch/bin/$tool"
  chmod +x "$scratch/bin/$tool"
done

# Runs the real interactive startup (default/bash/init) with a stubbed ble.sh
# already loaded, sources it <sources> times, calls
# ble/term/modifyOtherKeys/leave, and prints "<level-set>:<orig-called>".
run_startup() {
  local da2r="$1" external="$2" sources="$3"

  OMARCHY_TEST_BLESU_DA2R="$da2r" OMARCHY_TEST_BLESU_EXTERNAL="$external" \
  OMARCHY_TEST_BLESU_SOURCES="$sources" \
  HOME="$scratch/home" XDG_CACHE_HOME="$scratch/cache" TERM=xterm-256color \
  OMARCHY_PATH="$ROOT" PATH="$scratch/bin:/usr/bin" \
    "$BASH" --norc -ic '
      updated=""
      orig_called=0
      ble/term/modifyOtherKeys/.update() { updated="$1"; }
      ble/term/modifyOtherKeys/leave() { orig_called=1; }
      bleopt_term_modifyOtherKeys_external=$OMARCHY_TEST_BLESU_EXTERNAL
      _ble_term_DA2R=$OMARCHY_TEST_BLESU_DA2R
      for _ in $(seq "$OMARCHY_TEST_BLESU_SOURCES"); do
        source "$OMARCHY_PATH/default/bash/init"
      done
      ble/term/modifyOtherKeys/leave
      printf "%s:%s" "$updated" "$orig_called"
    ' 2>/dev/null
}

out=$(run_startup "1;012800;0" auto 1)
[[ $out == "1:0" ]] ||
  fail "interactive startup resets foot modifyOtherKeys to 1 when ble.sh leaves it at 2" "$out"
pass "interactive startup resets foot modifyOtherKeys to 1 when ble.sh leaves it at 2"

out=$(run_startup "64;2500;0" auto 1)
[[ $out == ":1" ]] ||
  fail "interactive startup delegates to the original leave on non-foot terminals" "$out"
pass "interactive startup delegates to the original leave on non-foot terminals"

out=$(run_startup "1;012800;0" 2 1)
[[ $out == ":1" ]] ||
  fail "interactive startup respects an explicit bleopt_term_modifyOtherKeys_external" "$out"
pass "interactive startup respects an explicit bleopt_term_modifyOtherKeys_external"

out=$(run_startup "1;012800;0" auto 2)
[[ $out == "1:0" ]] ||
  fail "repeated interactive startup does not re-wrap ble.sh leave" "$out"
pass "repeated interactive startup does not re-wrap ble.sh leave"
