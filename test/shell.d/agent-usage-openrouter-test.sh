#!/bin/bash

# The OpenRouter key meter follows the same window the other agents show:
# the budget that blocks the next request, titled Monthly, Weekly or Daily,
# with the service's own reset when it sends one. An older /key answer that
# only names the period keeps the meter and does not invent a reset time.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

meter = load_collector("openrouter").key_limit_meter

# A tighter guardrail is what stops the key. The key's own $2000 cap must not
# stand in for it, and the reset is the instant OpenRouter sent.
blocking = meter({
  "limit": 2000,
  "limit_remaining": 500,
  "limit_reset": "monthly",
  "effective_budget": {
    "scope": "member",
    "limit_usd": 50,
    "remaining_usd": 10,
    "reset_interval": "weekly",
    "resets_at": "2026-12-08T00:00:00.000Z",
  },
})
expect("the blocking budget is the meter, on its own clock", blocking, [{
  "label": "Weekly",
  "title": "Weekly",
  "percent": 0.8,
  "resetsAt": "2026-12-08T00:00:00.000Z",
}])

# No budget object: the key's own limit, titled like the other windows, and
# no reset invented from the word "monthly".
own = meter({
  "limit": 2000,
  "limit_remaining": 500,
  "limit_reset": "monthly",
})
expect("a key limit with no reset instant stays blank", own, [{
  "label": "Monthly",
  "title": "Monthly",
  "percent": 0.75,
  "resetsAt": "",
}])
PY
