#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
import math
import os
from agent_usage_fixtures import FakeHttp, check, collect, sandbox

reported = {
  "credits_used": 0,
  "quota_remaining": 199.9,
  "remaining": 199,
  "percent_remaining": 99.9,
  "entitlement": 200,
  "unlimited": False,
  "has_quota": True,
  "token_based_billing": True,
}
for label, snapshot, expected in (
  ("zero credits used falls back to fractional remaining", reported, 0.0005),
  ("positive credits used takes precedence", {**reported, "credits_used": 40}, 0.2),
  ("explicit zero needs no remaining field", {"credits_used": 0, "entitlement": 200}, 0.0),
):
  home = sandbox()
  (home / ".copilot").mkdir()
  os.environ["COPILOT_QUOTA_TOKEN"] = "dummy-copilot-test-token"
  payload = {
    "access_type_sku": "free_educational_quota",
    "copilot_plan": "individual",
    "quota_snapshots": {"premium_interactions": snapshot},
  }
  with FakeHttp({"api.github.com/copilot_internal/user": payload}):
    record = collect("copilot", "--force")
  limits = record["limits"]
  check(label, len(limits) == 1 and limits[0]["label"] == "Monthly allowance"
        and math.isclose(limits[0]["percent"], expected, abs_tol=1e-12), record)
PY
