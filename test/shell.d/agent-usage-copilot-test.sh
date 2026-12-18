#!/bin/bash

# Copilot's own quota source: its plan SKU and monthly account allowances.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

sandbox()
os.environ["COPILOT_QUOTA_TOKEN"] = "token-main"
write_json(home() / ".config" / "omarchy" / "agents" / "copilot.json", {"remote": True})

reset = iso_in(20 * 86400)
payload = {
  "access_type_sku": "free_limited_copilot",
  "copilot_plan": "individual",
  "quota_reset_date_utc": reset,
  "quota_snapshots": {
    "premium_interactions": {"entitlement": 0, "remaining": 0, "unlimited": False},
    "chat": {
      "entitlement": 200,
      "remaining": 177,
      "quota_remaining": 177,
      "percent_remaining": 88.5,
      "credits_used": 22,
      "unlimited": False,
    },
    "completions": {
      "entitlement": 2000,
      "remaining": 2000,
      "percent_remaining": 100,
      "credits_used": 0,
      "unlimited": False,
    },
  },
}

with FakeHttp({"api.github.com/copilot_internal/user": lambda _request: payload}) as http:
  record = collect("copilot", "--force")
  expect(
    "Copilot Free uses its SKU and distinct monthly chat and completions meters",
    (
      record["tierLabel"],
      [(limit["title"], round(limit["percent"], 3)) for limit in record["limits"]],
    ),
    ("Free", [("Chat Monthly", 0.115), ("Completions Monthly", 0.0)]),
    record,
  )
  expect(
    "Free chat usage follows the balance fields when credits_used disagrees",
    round(record["limits"][0]["percent"] * 200),
    23,
    record,
  )

  payload["quota_snapshots"].pop("premium_interactions")
  record = collect("copilot", "--force")
  expect(
    "Copilot Free still meters allowances when premium_interactions is absent",
    (record["tierLabel"], len(record["limits"])),
    ("Free", 2),
    record,
  )

  payload["quota_snapshots"]["chat"] = {"entitlement": 200}
  record = collect("copilot", "--force")
  expect(
    "an unreadable Free snapshot keeps both cached meters marked stale",
    (
      record["tierLabel"],
      record["limitsStale"],
      [(limit["title"], round(limit["percent"], 3)) for limit in record["limits"]],
    ),
    ("Free", True, [("Chat Monthly", 0.115), ("Completions Monthly", 0.0)]),
    record,
  )

  cache = limits_cache_files("copilot")[0]
  cached = json.loads(cache.read_text())
  cached["resetsAt"] = iso_in(-3600)
  cache.write_text(json.dumps(cached))
  record = collect("copilot")
  expect(
    "a cached Free allowance resets both monthly meters",
    [limit["percent"] for limit in record["limits"]],
    [0.0, 0.0],
    record,
  )

  payload.update({
    "access_type_sku": "individual_pro",
    "copilot_plan": "individual",
    "quota_snapshots": {
      "premium_interactions": {
        "entitlement": 100,
        "remaining": 80,
        "credits_used": 20,
        "unlimited": False,
      },
    },
  })
  record = collect("copilot", "--force")
  expect(
    "non-Free Copilot accounts keep the existing premium allowance meter",
    (record["tierLabel"], [(limit["label"], limit["percent"]) for limit in record["limits"]]),
    ("Pro", [("Monthly allowance", 0.2)]),
    record,
  )
PY
