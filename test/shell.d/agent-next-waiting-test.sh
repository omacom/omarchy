#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

cat >"$test_tmp/herdr" <<'SH'
#!/bin/bash
if [[ $2 == "list" ]]; then
  jq -n --argjson agents "$TEST_AGENTS" '{result: {agents: $agents}}'
else
  echo "$3" >"$TEST_FOCUSED"
fi
SH
chmod +x "$test_tmp/herdr"

# Agents are given as pane:status:state_change_seq.
assert_next() {
  local current="$1" expected="$2" description="$3" agents
  shift 3
  agents=$(printf '%s\n' "$@" | jq -R 'split(":") | {pane_id: .[0], agent_status: .[1], state_change_seq: (.[2] | tonumber)}' | jq -s .)

  : >"$test_tmp/focused"
  PATH="$test_tmp:$PATH" HERDR_ACTIVE_PANE_ID="$current" \
    TEST_AGENTS="$agents" TEST_FOCUSED="$test_tmp/focused" "$ROOT/bin/omarchy-agent-next-waiting"
  [[ $(<"$test_tmp/focused") == "$expected" ]] || fail "$description" "expected $expected, got $(<"$test_tmp/focused")"
  pass "$description"
}

queue=(busy:working:1 done:done:2 new:blocked:9 old:blocked:5 idle:idle:3)
assert_next busy old "the longest blocked agent comes before finished ones" "${queue[@]}"
assert_next old new "a blocked agent steps to the next one instead of staying put" "${queue[@]}"
assert_next new done "finished agents follow the blocked ones" "${queue[@]}"
assert_next done old "the queue wraps around" "${queue[@]}"
assert_next old "" "the only waiting agent already in focus leaves nothing to jump to" old:blocked:5 busy:working:1
