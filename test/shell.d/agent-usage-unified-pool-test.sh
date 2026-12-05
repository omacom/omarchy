#!/bin/bash

# Collectors keep and tag their readings. The panel decides what to show.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

projection_records=$(mktemp)
trap 'rm -f "$projection_records"' EXIT

# Isolate the collectors while leaving Node in the test runner's toolchain.
(
  agent_sandbox
  python3 - "$projection_records" <<'PY'
from agent_usage_fixtures import *

PERIOD_END_SECONDS = int(time.time()) + 9 * 86400
PERIOD_END = datetime.fromtimestamp(PERIOD_END_SECONDS + 0.4, timezone.utc).isoformat()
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

marking = {"on": True, "fail": False}

# GetSandUsageStatus on a unified account: the pool's percent with the
# fields naming whose bill it is. A plain account reports a Grok Bot
# allowance of its own, with no unified marking at all.
def sand(request):
  if marking["fail"]:
    return 503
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
  return {"planInfo": {"planName": "Premium", "includedUsagePeriod": "WEEKLY", "includedUsageResetsAt": PERIOD_END_SECONDS}}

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

def grok_signin(expires_in=6 * 3600):
  write_json(home() / ".grok" / "auth.json", {"https://auth.x.ai::client": {
    "key": "token-grok", "user_id": "u-grok", "email": "me@example.com",
    "expires_at": iso_in(expires_in), "refresh_token": "fixture",
  }})

def record(agent, *args):
  with FakeHttp(ROUTES):
    return collect(agent, *args)

def shared(row):
  return [limit["label"] for limit in row["limits"] if limit.get("sharedGrokPool") is True]

sandbox()
cursor_signin()
grok_signin()

grok_row = record("grok", "--force")
expect("Grok marks a measured unified weekly limit", [grok_row["accountName"], shared(grok_row)],
       ["me@example.com", ["Weekly"]], grok_row)
expect("the Grok marker survives a cache hit", shared(record("grok")), ["Weekly"])
bot_row = record("grokbot", "--force")
expect("Grok Bot retains its weekly reading even with Grok signed in",
       [bot_row["ready"], shared(bot_row)], [True, ["Weekly"]], bot_row)
cursor_row = record("cursor", "--force")
expect("Cursor marks only the included weekly meters",
       shared(cursor_row), ["Included total", "Auto models", "Named models"], cursor_row)
expect("Cursor on-demand still stands apart",
       cursor_row["limits"][-1]["label"], "On-demand $5.00 / $20.00", cursor_row)
write_json(Path(sys.argv[1]), [cursor_row, bot_row, grok_row])

marking["fail"] = True
bot_stale = record("grokbot", "--force")
expect("a failed check retains Grok Bot's meter and marker",
       [bot_stale["limitsStale"], shared(bot_stale)], [True, ["Weekly"]], bot_stale)
expect("a failed classification check preserves Cursor's last confirmed marker",
       shared(record("cursor", "--force")), ["Included total", "Auto models", "Named models"])
marking["fail"] = False
marking["on"] = False
expect("a successful non-unified answer clears Cursor's marker", shared(record("cursor", "--force")), [])
bot_plain = record("grokbot", "--force")
expect("a genuine Grok Bot allowance is kept and unmarked",
       [shared(bot_plain), bot_plain["limits"][0]["percent"]], [[], 0.12], bot_plain)

sandbox()
cursor_signin()
grok_signin(expires_in=-3600)
paused = record("grok", "--force")
expect("an expired Grok login with no cached reading publishes no replacement",
       [paused["usageStatusText"], shared(paused)], ["Limits paused", []], paused)
marking["on"] = True
expect("dashboard keeps the reading when Grok is paused", shared(record("grokbot", "--force")), ["Weekly"])
PY
)

PROJECTION_RECORDS="$projection_records" run_node_test <<'JS'
const fs = require('fs')
const source = fs.readFileSync(root + '/shell/plugins/agents/Main.qml', 'utf8')
const project = new Function(source.match(/function preferGrokPool\([^]*?\n  \}/)[0] + '\nreturn preferGrokPool')()
const records = JSON.parse(fs.readFileSync(process.env.PROJECTION_RECORDS, 'utf8'))
const rows = project(records.map(record => ({ ...record, providerId: record.id })))
assertDeepEqual(rows.map(row => [row.providerId, row.limits.map(limit => limit.label)]),
  [['cursor', ['On-demand $5.00 / $20.00']], ['grok', ['Weekly']]],
  'whole and fractional reset seconds for the same pool render once')
JS
