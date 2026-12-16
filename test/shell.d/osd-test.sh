#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

stub_dir="$tmpdir/bin"
calls="$tmpdir/omarchy-shell.calls"
err_file="$tmpdir/stderr"
mkdir -p "$stub_dir"

cat >"$stub_dir/omarchy-shell" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$SHELL_CALLS"
SH
chmod +x "$stub_dir/omarchy-shell"

run_osd() {
  : >"$calls"
  SHELL_CALLS="$calls" PATH="$stub_dir:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-osd" "$@" 2>"$err_file"
}

for bad_duration in -500 -1 abc 1.5; do
  status=0
  run_osd -m PINNED -d "$bad_duration" || status=$?
  (( status == 1 )) || fail "omarchy-osd exits 1 on --duration $bad_duration" "got $status"
  grep -Fxq "Invalid --duration value: $bad_duration" "$err_file" ||
    fail "omarchy-osd names the invalid --duration $bad_duration" "$(<"$err_file")"
  grep -q '^Usage: omarchy osd' "$err_file" ||
    fail "omarchy-osd prints usage on --duration $bad_duration" "$(<"$err_file")"
  [[ ! -s $calls ]] || fail "omarchy-osd shows no OSD on --duration $bad_duration" "$(<"$calls")"
done
pass "omarchy-osd refuses a negative or non-numeric --duration without showing an OSD"

run_osd -m Hello -d 0 || fail "omarchy-osd accepts --duration 0" "$(<"$err_file")"
[[ $(<"$calls") == '-q osd show {"icon":"","message":"Hello","value":"","progressText":"","max":"100","duration":"0"}' ]] ||
  fail "omarchy-osd forwards --duration 0" "$(<"$calls")"
run_osd -m Hello -d 2500 || fail "omarchy-osd accepts --duration 2500" "$(<"$err_file")"
[[ $(<"$calls") == '-q osd show {"icon":"","message":"Hello","value":"","progressText":"","max":"100","duration":"2500"}' ]] ||
  fail "omarchy-osd forwards --duration 2500" "$(<"$calls")"
pass "omarchy-osd forwards a valid --duration"

run_node_test <<'JS'
const osd = requireFromRoot('shell/plugins/osd/OsdModel.js')
assertEqual(osd.stateForShow('', 'Hi', '', '100', '', '-500').duration, 1200, 'a negative OSD duration falls back to the default')
assertEqual(osd.stateForShow('', 'Hi', '', '100', '', '0').duration, 0, 'a zero OSD duration stays sticky')
assertEqual(osd.stateForShow('', 'Hi', '', '100', '', '2500').duration, 2500, 'a positive OSD duration is kept')
JS
