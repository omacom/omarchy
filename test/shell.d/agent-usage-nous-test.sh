#!/bin/bash

# The Nous Portal collector's own sources: the OAuth login Hermes keeps and
# the portal's account answer. The unused-machine record is held centrally by
# the partition test, and the limits cache by the contract checks.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

ACCOUNT = "/api/oauth/account"
NOW_MS = int(time.time() * 1000)
DAY, WEEK, MONTH = NOW_MS + 3600_000, NOW_MS + 3 * 86_400_000, NOW_MS + 20 * 86_400_000


def gauges(day_bp=2500, week_bp=1000, month_bp=None):
  rows = [{"id": "day", "scope": "all", "label": "Today", "used_bp": day_bp, "resets_at_ms": DAY},
          {"id": "week", "scope": "all", "label": "This week", "used_bp": week_bp, "resets_at_ms": WEEK}]
  if month_bp is not None:
    rows.append({"id": "month", "scope": "all", "label": "This month", "used_bp": month_bp, "resets_at_ms": MONTH})
  return {"gauges": rows, "paused_reason": None, "auto_top_up_enabled": False}


def account(window=None, plan="Hermes Plus", credits=0.0):
  return {"subscription": {"plan": plan, "monthly_credits": 0, "credits_remaining": 0},
          "purchased_credits_remaining": credits,
          "usage_window": gauges() if window is None else window}


def signed_in(token=None, portal="https://portal.nousresearch.com"):
  hermes_home = home() / ".hermes"
  write_json(hermes_home / "auth.json", {"providers": {"nous": {
    "access_token": token or jwt({"sub": "account-one"}),
    "portal_base_url": portal,
    "obtained_at": "2026-12-10T00:00:00+00:00",
  }}})
  return hermes_home


# The portal reports basis points, in the order it lists them, and the record
# carries them as the panel's fractions.
sandbox()
signed_in()
with FakeHttp({ACCOUNT: account(gauges(2500, 100), credits=12.5)}) as http:
  record = collect("nous", "--force")
expect("the portal's gauges become the panel's windows",
       [(w["label"], w["percent"]) for w in record["limits"]], [("Today", 0.25), ("This week", 0.01)], record)
expect("the plan names the row and bought credits are its balance",
       [record["tierLabel"], record["balance"]["remaining"]], ["Hermes Plus", 12.5], record)
expect("the login travels as a bearer token, and nothing else is asked",
       (http.requests[0]["headers"].get("authorization", "").startswith("Bearer header."), http.count), (True, 1), http.requests)

# The server decides which allowances exist: a plan that meters a month says
# so, and one that names its own window keeps that name.
sandbox()
signed_in()
with FakeHttp({ACCOUNT: account(gauges(2500, 1000, 9000))}):
  record = collect("nous", "--force")
expect("a month allowance the portal lists is shown, and one it doesn't is not",
       [w["label"] for w in record["limits"]], ["Today", "This week", "This month"], record)
renamed = gauges(5000, 1000)
renamed["gauges"][0] = {"id": "five_hour", "scope": "all", "label": "Next 5 hours", "used_bp": 5000, "resets_at_ms": DAY}
with FakeHttp({ACCOUNT: account(renamed)}):
  record = collect("nous", "--force")
expect("a window the server names itself keeps that name",
       [w["label"] for w in record["limits"]], ["Next 5 hours", "This week"], record)

# A portal that predates the gauges list reports the same allowances flat.
sandbox()
signed_in()
legacy = {"subscription": {"plan": "Hermes Plus"}, "purchased_credits_remaining": 0,
          "usage_window": {"day_used_bp": 1000, "day_resets_at_ms": DAY, "week_used_bp": 4500, "week_resets_at_ms": WEEK}}
with FakeHttp({ACCOUNT: legacy}):
  record = collect("nous", "--force")
expect("a document with only the flat fields still yields allowances",
       [(w["label"], w["percent"]) for w in record["limits"]], [("Today", 0.1), ("This week", 0.45)], record)

# A check this recent stands in for the next probe, and --force goes anyway.
sandbox()
signed_in()
with FakeHttp({ACCOUNT: account()}) as http:
  collect("nous")
  collect("nous")
  reused = http.count
  collect("nous", "--force")
expect("a recent answer is reused, and a person's refresh is not",
       (reused, http.count), (1, 2), http.requests)

# A refused sign-in keeps the last good numbers and says what to do; a portal
# that never answered keeps them too, and asks to be re-checked sooner.
sandbox()
signed_in()
with FakeHttp({ACCOUNT: account(gauges(4000, 2000), credits=3.0)}):
  collect("nous", "--force")
with FakeHttp({}, mode=401):
  record = collect("nous", "--force")
expect("a refused login keeps the allowances it last read",
       [(len(record["limits"]), record["limitsStale"], record["usageStatusText"], record["retryAdvised"])],
       [(2, True, "Sign-in expired", False)], record)
expect("and names the sign-in to redo in Hermes",
       record["authHelpText"].startswith("Sign in to Nous Portal again in Hermes"), True, record)
with FakeHttp({}, mode="down"):
  record = collect("nous", "--force")
expect("an unreachable portal keeps them, stale, and advises a retry",
       [(len(record["limits"]), record["limitsStale"], record["usageStatusText"], record["retryAdvised"])],
       [(2, True, "", True)], record)

# An allowance the Portal paused is trouble with a remedy, not a failed check.
sandbox()
signed_in()
paused = gauges(1000, 500)
paused["paused_reason"] = "subscription payment failed"
with FakeHttp({ACCOUNT: account(paused)}):
  record = collect("nous", "--force")
expect("a paused allowance says so, with the portal's reason",
       (record["usageStatusText"], "subscription payment failed" in record["authHelpText"]), ("Limits paused", True), record)

# No Hermes sign-in is a machine that doesn't use the subscription.
sandbox()
with FakeHttp({ACCOUNT: account()}):
  record = collect("nous", "--force")
expect("without a Nous login the record has nothing to show",
       (record["ready"], record["limits"], record.get("balance")), (False, [], None), record)
PY
