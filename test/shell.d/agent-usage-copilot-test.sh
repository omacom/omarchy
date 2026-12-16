#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
import os

from agent_usage_fixtures import FakeHttp, collect, expect, home

os.environ["COPILOT_QUOTA_TOKEN"] = "fixture"
(home() / ".copilot").mkdir()

with FakeHttp({"/copilot_internal/user": {
  "access_type_sku": "free_educational_quota",
  "copilot_plan": "individual",
  "quota_snapshots": {"premium_interactions": {
    "percent_remaining": 99.9,
    "quota_remaining": 199.9,
    "unlimited": False,
    "has_quota": True,
    "token_based_billing": True,
    "credits_used": 0,
    "remaining": 199,
    "entitlement": 200,
  }},
}}):
  record = collect("copilot", "--force")

expect("Copilot uses the fractional remaining quota when credits_used is zero",
       [(limit["label"], round(limit["percent"], 6)) for limit in record["limits"]],
       [("Monthly allowance", 0.0005)])
PY
