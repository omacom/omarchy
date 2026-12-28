#!/bin/bash

# The Copilot collector's own answer from GitHub's quota endpoint. A seat with
# no allowance of its own (unlimited, its credits pooled across the
# organization) still says what it spent under token-based billing, and that
# is what the section shows in place of a meter.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

sandbox()
(home() / ".copilot").mkdir()
os.environ["GH_TOKEN"] = "token-seat"


# Shaped like a Business seat's answer: the premium snapshot is unlimited with
# no entitlement, yet credits_used counts this month's AI credits.
def seat(credits_used=4182, token_based=True):
  snapshot = {"unlimited": True, "entitlement": 0, "remaining": 0, "quota_remaining": 0.0,
              "percent_remaining": 100.0, "overage_permitted": True, "token_based_billing": token_based}
  if credits_used is not None:
    snapshot["credits_used"] = credits_used
  return {"copilot_plan": "business", "quota_reset_date_utc": iso_in(9 * 86400),
          "quota_snapshots": {"premium_interactions": snapshot}}


def copilot(answer):
  with FakeHttp({"api.github.com/copilot_internal/user": answer}):
    return collect("copilot", "--force")


record = copilot(seat())
expect("an uncapped seat shows this month's spend, a cent per AI credit, uncapped",
       [record["ready"], record["limits"], record["tierLabel"], record.get("spend")],
       [True, [], "Business", {"amount": 41.82, "cap": 0, "currency": "USD", "days": [], "monthly": True}], record)

record = copilot(seat(credits_used=None))
expect("an uncapped seat that sends no credits_used shows no spend rather than $0",
       record.get("spend"), None, record)

record = copilot(seat(token_based=False))
expect("an uncapped seat outside token-based billing counts requests, not credits, so shows no spend",
       record.get("spend"), None, record)
PY
