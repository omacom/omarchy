#!/bin/bash

# What the Codex collector makes of the app-server's answers.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

fake_codex "$HOME"

# The panel skips a record that isn't ready and has nothing to count.
record=$(run_collector "$HOME" codex CODEX_RATE_LIMITS='{"planType": "business", "primary": null, "secondary": null}')
expect_jq "a new sign-in on a plan without limits is ready with its plan" \
  '[.ready, .tierLabel, .limits, .totalSessions]' '[true,"Enterprise",[],0]' "$record"

rm -r "$HOME/.codex/auth.json" "$HOME/.cache"
record=$(run_collector "$HOME" codex)
expect_jq "a signed-out Codex that was never used is not ready" \
  '[.ready, .usageStatusText]' '[false,"Waiting for auth"]' "$record"
