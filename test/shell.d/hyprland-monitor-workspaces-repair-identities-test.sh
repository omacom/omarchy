#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
require_command jq

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# A fake hyprctl serves a fixed monitor list, so descriptions are known.
mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/hyprctl" <<SH
#!/bin/bash
cat "$test_tmp/monitors.json"
SH
chmod +x "$test_tmp/bin/hyprctl"

cat >"$test_tmp/monitors.json" <<'JSON'
[{"name":"eDP-1","description":"Apple Computer Inc Apple Panel 6f925a4f"},
 {"name":"DP-1","description":"iiyama Corporation PL3261UH 1262853400588"},
 {"name":"HDMI-A-1","description":"Dell Inc Dell U2723QE 8K7RM33"}]
JSON

command="$ROOT/bin/omarchy-hyprland-monitor-workspaces-repair-identities"
state_home=$test_tmp/home/.local/state
state=$state_home/omarchy/monitor-workspaces

repair() {
  PATH="$test_tmp/bin:$ROOT/bin:$PATH" XDG_STATE_HOME=$state_home "$command"
}

write_state() {
  mkdir -p "$state_home/omarchy"
  printf '%b' "$1" > "$state"
}

expect_state() {
  local description=$1
  local expected=$2
  local actual
  actual=$(cat "$state")
  if [[ $actual == "$expected" ]]; then
    pass "$description"
  else
    fail "$description" "$(diff <(printf '%s\n' "$expected") <(printf '%s\n' "$actual") || true)"
  fi
}

# A 4.5 state file: the laptop panel holds block 0 under its connector name
# with no connector recorded, a transient headless output holds block 2, and
# an unplugged external holds block 1. Only the connected panel's line is
# re-pointed, block included; the rest are left for the runtime reclaim.
write_state '0\t\teDP-1\n1\tDP-1\tiiyama Corporation PL3261UH 1262853400588\n2\t\tFALLBACK\n'
repair >/dev/null
expect_state "repairs a 4.5 state file for the connected panel" '0	eDP-1	Apple Computer Inc Apple Panel 6f925a4f
1	DP-1	iiyama Corporation PL3261UH 1262853400588
2		FALLBACK'

# A second run finds nothing left to do and changes nothing.
repair >/dev/null
expect_state "a second run changes nothing" '0	eDP-1	Apple Computer Inc Apple Panel 6f925a4f
1	DP-1	iiyama Corporation PL3261UH 1262853400588
2		FALLBACK'

# A state file already in 4.6 shape is untouched.
write_state '0\t\tApple Computer Inc Apple Panel 6f925a4f\n1\tDP-1\tiiyama Corporation PL3261UH 1262853400588\n'
repair >/dev/null
expect_state "leaves a 4.6 state file alone" '0		Apple Computer Inc Apple Panel 6f925a4f
1	DP-1	iiyama Corporation PL3261UH 1262853400588'

# Lines recording the connector and a name-based identity are re-pointed too.
write_state '1\tDP-1\tDP-1\n3\tHDMI-A-1\tHDMI-A-1\n'
repair >/dev/null
expect_state "repairs lines that name the connector in both columns" '1	DP-1	iiyama Corporation PL3261UH 1262853400588
3	HDMI-A-1	Dell Inc Dell U2723QE 8K7RM33'

# A legacy line whose description identity is already taken keeps its line, so
# the file never holds two blocks under one identity.
write_state '0\t\teDP-1\n2\tDP-1\tApple Computer Inc Apple Panel 6f925a4f\n'
repair >/dev/null
expect_state "does not create a duplicate identity" '0		eDP-1
2	DP-1	Apple Computer Inc Apple Panel 6f925a4f'

# Without hyprctl the repair waits (exit 75) and leaves the file alone.
write_state '0\t\teDP-1\n'
mkdir -p "$test_tmp/bin-no-hyprctl"
cat >"$test_tmp/bin-no-hyprctl/hyprctl" <<'SH'
#!/bin/bash
echo error >&2
exit 1
SH
chmod +x "$test_tmp/bin-no-hyprctl/hyprctl"
status=0
PATH="$test_tmp/bin-no-hyprctl:$PATH" XDG_STATE_HOME=$state_home "$command" || status=$?
if (( status == 75 )); then
  pass "waits with exit 75 when hyprctl is unreachable"
else
  fail "waits with exit 75 when hyprctl is unreachable" "exit $status, expected 75"
fi
expect_state "leaves the state file alone while waiting" '0		eDP-1'

# No state file is nothing to repair.
rm -rf "$state_home"
if repair >/dev/null; then
  pass "exits 0 without a state file"
else
  fail "exits 0 without a state file"
fi
