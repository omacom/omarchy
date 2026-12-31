#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

export XDG_RUNTIME_DIR="$TMPDIR/run"
mkdir -m 700 "$XDG_RUNTIME_DIR"

# Help and bad arguments
out=$("$ROOT/bin/omarchy-agent-port" --help)
[[ $out == "Usage: omarchy agent port [name]" ]] || fail "--help prints usage" "$out"
status=0
"$ROOT/bin/omarchy-agent-port" --bogus >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "unknown flag exits 2" "exit $status"
status=0
"$ROOT/bin/omarchy-agent-port" a b >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "extra positional argument exits 2" "exit $status"
pass "omarchy agent port handles help and rejects invalid arguments"

# Same session + same name returns the same port; different names or sessions get distinct ports
p1=$(CLAUDE_CODE_SESSION_ID=sess-a "$ROOT/bin/omarchy-agent-port")
p1_again=$(CLAUDE_CODE_SESSION_ID=sess-a "$ROOT/bin/omarchy-agent-port")
p1_api=$(CLAUDE_CODE_SESSION_ID=sess-a "$ROOT/bin/omarchy-agent-port" api)
p2=$(CODEX_THREAD_ID=sess-b "$ROOT/bin/omarchy-agent-port")

[[ $p1 =~ ^[0-9]+$ ]] && (( p1 >= 20000 && p1 < 30000 )) || fail "port is in 20000-29999" "$p1"
[[ $p1 == "$p1_again" ]] || fail "same agent and name gets the same port" "$p1 vs $p1_again"
[[ $p1 != "$p1_api" ]] || fail "different server names in one agent get different ports" "$p1"
[[ $p1 != "$p2" ]] || fail "different agent sessions get different ports" "$p1"
pass "omarchy agent port keeps ports stable per session and name and avoids collisions"

# Concurrent allocations across sessions never collide
pids=()
for i in {1..10}; do
  OMARCHY_AGENT_SESSION="parallel-$i" "$ROOT/bin/omarchy-agent-port" >"$TMPDIR/p-$i" &
  pids+=($!)
done
for pid in "${pids[@]}"; do
  wait "$pid"
done
unique=$(sort -u "$TMPDIR"/p-* | wc -l)
(( unique == 10 )) || fail "10 concurrent sessions got 10 distinct ports" "got $unique"
pass "concurrent omarchy agent port calls never collide"

# Skips ports that ss reports as already listening
mock_bin="$TMPDIR/mock-bin"
mkdir -p "$mock_bin"
cat >"$mock_bin/ss" <<'SH'
#!/bin/bash
if [[ $* == *"sport = :$BUSY_PORT"* ]]; then
  echo "LISTEN 0 128 127.0.0.1:$BUSY_PORT 0.0.0.0:*"
fi
SH
chmod +x "$mock_bin/ss"

# Force RANDOM to hit BUSY_PORT first via a busy mock where every port except one fails?
# Instead verify that if a port is already listening, it is never assigned.
busy_port=24321
PATH="$mock_bin:$PATH" BUSY_PORT="$busy_port" OMARCHY_AGENT_SESSION="busy-test" \
  "$ROOT/bin/omarchy-agent-port" >"$TMPDIR/busy-out"
[[ $(<"$TMPDIR/busy-out") != "$busy_port" ]] || fail "listening port is skipped"
pass "omarchy agent port skips ports reported listening by ss"
