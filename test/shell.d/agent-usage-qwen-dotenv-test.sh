#!/bin/bash

# The Qwen collector reads only regular .env files. A named pipe at ~/.env (a
# secrets manager's mount) must not be opened: it would block or prompt on
# every background refresh.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

require_command timeout
agent_sandbox

mkfifo "$HOME/.env"

status=0
out=$(timeout --kill-after=2 10 "$ROOT/bin/omarchy-agent-usage-qwen" --force 2>/dev/null) || status=$?

[[ $status -eq 0 ]] || fail "qwen collector exits 0 with a named pipe at ~/.env (got $status)"
python3 -c 'import json, sys; json.loads(sys.stdin.read())' <<<"$out" || fail "qwen collector prints JSON with a named pipe at ~/.env"

pass "qwen collector skips a named pipe at ~/.env"
