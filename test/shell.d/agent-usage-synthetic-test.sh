#!/bin/bash

# The Synthetic collector's quotas answer: a current plan carries its weekly
# window as planWeeklyLimit, an older credit budget as weeklyTokenLimit, and
# the retired five-hour subscription counter the answer still echoes at zero
# is a meter for neither.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

QUOTAS = "api.synthetic.new/v2/quotas"
RENEWS = iso_in(3600)
answer = {"payload": None}


# Shaped like a current plan's answer: the weekly window as a percentage of
# the allowance, beside the five-hour counter Synthetic retired and still
# sends at zero.
CURRENT = {
  "subscription": {"limit": 500, "requests": 0, "renewsAt": RENEWS},
  "search": {"hourly": {"limit": 250, "requests": 0, "renewsAt": RENEWS}},
  "planWeeklyLimit": {"percentRemaining": 38.4, "nextRegenAt": iso_in(600), "nextRegenPercent": 2},
}

# The older credit-budget spelling of the same weekly window.
CREDITS = {
  "weeklyTokenLimit": {"percentRemaining": 38.4, "maxCredits": "100", "remainingCredits": "38.4",
                       "nextRegenAt": iso_in(600), "nextRegenCredits": "2"},
  "search": {"hourly": {"limit": 250, "requests": 4, "renewsAt": RENEWS}},
}


def quotas(request):
  return answer["payload"]


def signed_in(key="syn-test-key"):
  write_json(home() / ".pi" / "agent" / "auth.json", {"synthetic": {"type": "api", "key": key}})


def synthetic(payload, *args):
  answer["payload"] = payload
  with FakeHttp({QUOTAS: quotas}):
    return collect("synthetic", *(args or ("--force",)))


def meters(record):
  return [(entry["label"], round(entry["percent"], 3)) for entry in record["limits"]]


# ------------------------------------------------------------ the weekly

sandbox()
signed_in()
record = synthetic(CURRENT)
expect("a current plan's weekly window is the meter planWeeklyLimit names, not the retired five-hour counter",
       meters(record), [("Weekly credits", 0.616), ("Search (hourly)", 0.0)], record)

record = synthetic(CREDITS)
expect("an older credit budget's weeklyTokenLimit is the same weekly meter",
       meters(record), [("Weekly credits", 0.616), ("Search (hourly)", 0.016)], record)

# With neither credit object there is a subscription bucket, and it is the
# only meter an account without the credit system has.
record = synthetic({"subscription": {"limit": 135, "requests": 27, "renewsAt": RENEWS}})
expect("an account without the credit system shows the documented subscription bucket",
       meters(record), [("Subscription requests", 0.2)], record)

# ---------------------------------------------------------------- contract

sandbox()
answer["payload"] = CURRENT
adapter = Adapter("synthetic", plant=signed_in, answer={QUOTAS: quotas})
fresh = check_limits_contract(adapter)
expect("Synthetic's weekly meter is a window with no reset, like the credits it counts",
       [fresh["limits"][0]["label"], round(fresh["limits"][0]["percent"], 3), fresh["limits"][0]["resetsAt"]],
       ["Weekly credits", 0.616, ""], fresh)
PY
