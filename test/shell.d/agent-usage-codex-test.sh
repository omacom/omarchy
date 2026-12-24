#!/bin/bash

# Codex collector readiness for signed-in plans without rate-limit windows
# (such as Enterprise seats with empty limits and zero local sessions),
# cached re-runs of those plans, unused machines, and signed-out homes.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

# Signed-in account on a plan without rate-limit windows and zero local sessions.
enterprise=$(new_home enterprise)
fake_codex "$enterprise"
no_limits='{"planType":"business","primary":null,"secondary":null,"individualLimit":null}'

record=$(run_collector "$enterprise" codex CODEX_RATE_LIMITS="$no_limits")
expect_jq "signed-in Codex plan with no rate limits and 0 sessions is ready" \
  '{ready, tierLabel, limits, totalSessions}' \
  '{"ready":true,"tierLabel":"Enterprise","limits":[],"totalSessions":0}' "$record"

# Cached re-run without --force reuses the no-limits plan without starting Codex again.
record=$(run_collector "$enterprise" codex CODEX_FAKE=died --)
expect_jq "cached re-run of a no-limits Codex plan stays ready with its tier" \
  '{ready, tierLabel, limits}' \
  '{"ready":true,"tierLabel":"Enterprise","limits":[]}' "$record"

starts=$(wc -l <"$enterprise/codex-starts")
if (( starts == 1 )); then
  pass "cached re-run of a no-limits Codex plan reuses the cached probe"
else
  fail "cached re-run of a no-limits Codex plan reuses the cached probe" "expected 1 codex start, got $starts"
fi

# Unused machine: no codex binary, no ~/.codex home, and no sessions.
unused=$(new_home unused)
record=$(run_collector "$unused" codex)
expect_jq "unused machine reports Codex as not ready with no tier" \
  '{ready, tierLabel, limits}' \
  '{"ready":false,"tierLabel":"","limits":[]}' "$record"

# Signed-out Codex home: binary and ~/.codex exist, but no auth.json and 0 sessions.
signed_out=$(new_home signed-out)
fake_codex "$signed_out"
rm "$signed_out/.codex/auth.json"
record=$(run_collector "$signed_out" codex)
expect_jq "signed-out Codex home with 0 sessions is not ready" \
  '{ready, tierLabel, limits, usageStatusText}' \
  '{"ready":false,"tierLabel":"","limits":[],"usageStatusText":"Waiting for auth"}' "$record"
