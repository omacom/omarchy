#!/bin/bash

# A unified SuperGrok account bills Cursor (as Grok Build), Grok Bot and the
# Grok CLI against one shared weekly pool. The Grok collector reports that
# pool once, from xAI's credits endpoint; the Cursor and Grok Bot collectors
# read the same pool from Cursor's dashboard as if it were an allowance of
# their own. Each defers to Grok while a Grok sign-in on this machine can
# report the pool, and keeps its reading when none can, so the panel never
# loses the pool's only weekly meter.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

PERIOD_END = iso_in(9 * 86400)
CYCLE_END = ms_in(20 * 86400)

# xAI's credits answer: the shared pool, 43% gone, resetting ahead — the
# meter the Grok collector reports on a unified account.
GROK_CREDITS = {
  "config": {
    "currentPeriod": {"type": "USAGE_PERIOD_TYPE_WEEKLY", "end": PERIOD_END},
    "creditUsagePercent": 43.0,
    "isUnifiedBillingUser": True,
    "billingPeriodEnd": PERIOD_END,
  }
}

marking = {"on": True}

# GetSandUsageStatus on a unified account: the pool's percent with the
# fields naming whose bill it is. A plain account reports a Grok Bot
# allowance of its own, with no unified marking at all.
def sand(request):
  if not marking["on"]:
    return {"usagePercent": 12.0, "hasNonZeroIncludedLimit": True, "nextResetTimestampUtc": PERIOD_END}
  return {
    "usagePercent": 43.0,
    "hasNonZeroIncludedLimit": True,
    "nextResetTimestampUtc": PERIOD_END,
    "isUnified": True,
    "billingBrand": "SAND_BILLING_BRAND_GROK",
  }

def period(request):
  return {
    "planUsage": {"totalPercentUsed": 43, "autoPercentUsed": 41, "apiPercentUsed": 2},
    "spendLimitUsage": {"individualLimit": 2000, "individualUsed": 500},
    "billingCycleEnd": CYCLE_END,
  }

def plan(request):
  return {"planInfo": {"planName": "Premium", "includedUsagePeriod": "WEEKLY", "includedUsageResetsAt": ms_in(9 * 86400)}}

def aggregations(request):
  return {"aggregations": []}

ROUTES = {
  "api2.cursor.sh/aiserver.v1.DashboardService/GetSandUsageStatus": sand,
  "api2.cursor.sh/aiserver.v1.DashboardService/GetCurrentPeriodUsage": period,
  "api2.cursor.sh/aiserver.v1.DashboardService/GetPlanInfo": plan,
  "api2.cursor.sh/aiserver.v1.DashboardService/GetAggregatedUsageEvents": aggregations,
  "cli-chat-proxy.grok.com/v1/billing?format=credits": GROK_CREDITS,
}

# The Cursor sign-in both the Cursor and the Grok Bot collector read, and the
# Grok sign-in the shared pool is deferred to.
def cursor_signin():
  write_json(config_home() / "cursor" / "auth.json", {"accessToken": jwt({"sub": "acc-1", "email": "me@example.com"})})

def grok_signin(signed_in=True):
  grok_home = home() / ".grok"
  grok_home.mkdir(parents=True, exist_ok=True)
  if signed_in:
    write_json(grok_home / "auth.json", {"https://auth.x.ai::client": {"key": "token-grok", "user_id": "u-grok", "expires_at": iso_in(6 * 3600)}})

def grokbot():
  with FakeHttp(ROUTES):
    return collect("grokbot", "--force")

def cursor():
  with FakeHttp(ROUTES):
    return collect("cursor", "--force")

# ------------------------------------------------- unified pool, Grok here

sandbox()
cursor_signin()
grok_signin(True)

record = grokbot()
expect("Grok Bot defers the shared pool to Grok's own meter",
       [record["ready"], record["limits"]], [False, []], record)

record = cursor()
labels = [entry["label"] for entry in record["limits"]]
expect("Cursor keeps only the on-demand budget of the shared pool",
       [record["ready"], labels], [True, ["On-demand $5.00 / $20.00"]], record)

# ------------------------------------------------ unified pool, no Grok here

sandbox()
cursor_signin()
grok_signin(False)

record = grokbot()
expect("with no Grok sign-in to defer to, Grok Bot keeps the pool as the only weekly reading",
       [record["ready"], [entry["label"] for entry in record["limits"]], [entry["percent"] for entry in record["limits"]]],
       [True, ["Weekly"], [0.43]], record)

record = cursor()
expect("with no Grok sign-in to defer to, Cursor keeps its meters",
       [entry["label"] for entry in record["limits"]],
       ["Included total", "Auto models", "Named models", "On-demand $5.00 / $20.00"], record)

# ------------------------------------------------------------- not unified

# A plain account meters Grok Bot apart from Cursor's plan: the reading has
# no unified marking, and no sign-in anywhere changes that.
sandbox()
cursor_signin()
grok_signin(True)
marking["on"] = False

record = grokbot()
expect("a Grok Bot allowance of its own is kept beside a Grok sign-in",
       [[entry["label"] for entry in record["limits"]], [entry["percent"] for entry in record["limits"]]],
       [["Weekly"], [0.12]], record)

record = cursor()
expect("Cursor's plan meters are kept when nothing marks a shared pool",
       [entry["label"] for entry in record["limits"]],
       ["Included total", "Auto models", "Named models", "On-demand $5.00 / $20.00"], record)
PY
