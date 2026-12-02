#!/bin/bash

# OpenRouter balance handling: /credits returns cumulative lifetime totals
# rather than a current top-up, so the balance omits funded/spent (preventing
# a permanent low-balance alarm once lifetime spend passes 90%) and reports
# "Out of credits" when remaining reaches zero.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

KEY = "sk-or-v1-test-key"
MGMT = "sk-or-v1-mgmt-key"


def setup_machine(api_key=KEY, management_key=""):
  sandbox()
  os.environ.pop("OPENROUTER_API_KEY", None)
  os.environ.pop("OPENROUTER_MANAGEMENT_KEY", None)
  if api_key:
    os.environ["OPENROUTER_API_KEY"] = api_key
  if management_key:
    os.environ["OPENROUTER_MANAGEMENT_KEY"] = management_key


def run_openrouter(routes, *args):
  with FakeHttp(routes) as http:
    return collect("openrouter", *args), http


# 1. High lifetime spend with positive remaining credit ($100 bought, $95 used,
# $5 left) leaves funded at 0 so the panel does not permanently alarm.
setup_machine()
record, _ = run_openrouter({
  "/key": {"data": {"limit": None, "limit_remaining": None}},
  "/credits": {"data": {"total_credits": 100.0, "total_usage": 95.0}},
}, "--force")
write_json(Path(os.environ["SANDBOX"]) / "openrouter-record.json", record)
expect("high lifetime spend keeps remaining and omits funded/spent",
       record["balance"],
       {"remaining": 5.0, "funded": 0.0, "spent": 0.0, "currency": "USD", "estimated": False},
       record)
expect("positive remaining balance carries no status warning",
       (record["usageStatusText"], record["authHelpText"]),
       ("", ""),
       record)

# Management-key balance path follows the same contract.
setup_machine(api_key="", management_key=MGMT)
record, _ = run_openrouter({
  "/activity": {"data": []},
  "/credits": {"data": {"total_credits": 250.0, "total_usage": 240.0}},
}, "--force")
expect("management key reads /credits with remaining only and funded 0",
       (record["balance"], record["usageStatusText"]),
       ({"remaining": 10.0, "funded": 0.0, "spent": 0.0, "currency": "USD", "estimated": False}, ""),
       record)

# 2. Exhausted balance (remaining == 0, or overdrawn) reports Out of credits.
setup_machine()
record, _ = run_openrouter({
  "/key": {"data": {"limit": None, "limit_remaining": None}},
  "/credits": {"data": {"total_credits": 100.0, "total_usage": 100.0}},
}, "--force")
expect("zero remaining balance keeps remaining 0 without funded",
       record["balance"],
       {"remaining": 0.0, "funded": 0.0, "spent": 0.0, "currency": "USD", "estimated": False},
       record)
expect("zero remaining balance sets Out of credits status and help",
       (record["usageStatusText"], "openrouter.ai/credits" in record["authHelpText"]),
       ("Out of credits", True),
       record)

setup_machine()
record, _ = run_openrouter({
  "/key": {"data": {"limit": None, "limit_remaining": None}},
  "/credits": {"data": {"total_credits": 100.0, "total_usage": 101.25}},
}, "--force")
expect("overdrawn balance clamps remaining to 0 and sets Out of credits",
       (record["balance"]["remaining"], record["usageStatusText"]),
       (0.0, "Out of credits"),
       record)

# 3. Account that has never bought credits omits balance and does not report Out of credits.
setup_machine()
record, _ = run_openrouter({
  "/key": {"data": {"limit": None, "limit_remaining": None}},
  "/credits": {"data": {"total_credits": 0.0, "total_usage": 0.0}},
}, "--force")
expect("zero total_credits omits balance and Out of credits",
       (record.get("balance"), record["usageStatusText"]),
       (None, ""),
       record)

# 4. Pre-existing cache from an older collector (carrying lifetime funded) is
# normalized on both fresh reuse and stale fallback.
setup_machine()
mod = load_collector("openrouter")
cache_path = mod.limits_cache_path("openrouter", KEY, kind="credits")
write_json(cache_path, {
  "fetchedAtMs": int(time.time() * 1000),
  "limits": [],
  "balance": {"remaining": 5.0, "funded": 100.0, "spent": 95.0, "currency": "USD", "estimated": False},
})
record, _ = run_openrouter({
  "/key": {"data": {"limit": None, "limit_remaining": None}},
  "/credits": 500,
})
expect("fresh legacy cache drops lifetime funded and spent on read",
       record["balance"],
       {"remaining": 5.0, "funded": 0.0, "spent": 0.0, "currency": "USD", "estimated": False},
       record)

record, _ = run_openrouter({
  "/key": {"data": {"limit": None, "limit_remaining": None}},
  "/credits": 500,
}, "--force")
expect("stale fallback from legacy cache drops lifetime funded and marks stale",
       (record["balance"], record["limitsStale"], record["usageStatusText"]),
       ({"remaining": 5.0, "funded": 0.0, "spent": 0.0, "currency": "USD", "estimated": False}, True, ""),
       record)

# Stale zero balance still reports Out of credits alongside the transport error.
write_json(cache_path, {
  "fetchedAtMs": int(time.time() * 1000),
  "limits": [],
  "balance": {"remaining": 0.0, "funded": 100.0, "spent": 100.0, "currency": "USD", "estimated": False},
})
record, _ = run_openrouter({
  "/key": {"data": {"limit": None, "limit_remaining": None}},
  "/credits": 500,
}, "--force")
expect("stale zero balance keeps Out of credits with stale flag and error detail",
       (record["balance"]["funded"], record["limitsStale"], record["usageStatusText"], bool(record["authHelpText"])),
       (0.0, True, "Out of credits", True),
       record)

# 5. A key credit limit meter still works alongside the un-funded balance.
setup_machine()
record, _ = run_openrouter({
  "/key": {"data": {"limit": 10.0, "limit_remaining": 0.5, "limit_reset": "monthly"}},
  "/credits": {"data": {"total_credits": 100.0, "total_usage": 95.0}},
}, "--force")
expect("key limit meter remains intact beside the balance",
       ([(w["title"], round(w["percent"], 2)) for w in record["limits"]], record["balance"]["funded"]),
       ([("Monthly key limit", 0.95)], 0.0),
       record)
PY

# Feed the collector's actual emitted record through Main.qml's balanceValue
# and Panel.qml's balanceAlarming to verify the end-to-end contract.
run_node_test <<'JS'
const fs = require('fs')
const mainSource = fs.readFileSync(root + '/shell/plugins/agents/Main.qml', 'utf8')
const panelSource = fs.readFileSync(root + '/shell/plugins/agents/Panel.qml', 'utf8')
const balanceValue = new Function(mainSource.match(/function balanceValue\([^]*?\n  \}/)[0] + '\nreturn balanceValue')()
const balanceAlarming = new Function(panelSource.match(/function balanceAlarming\([^]*?\n  \}/)[0] + '\nreturn balanceAlarming')()
const record = JSON.parse(fs.readFileSync(process.env.SANDBOX + '/openrouter-record.json', 'utf8'))
const parsed = balanceValue(record.balance)
assertEqual(parsed.remaining, 5.0, 'Main.qml keeps the positive OpenRouter remaining balance')
assertEqual(parsed.funded, 0, 'Main.qml keeps funded at 0 for OpenRouter')
assertEqual(balanceAlarming(parsed), false,
  'Panel.qml balanceAlarming does not fire on OpenRouter high lifetime spend with positive credit')
JS
