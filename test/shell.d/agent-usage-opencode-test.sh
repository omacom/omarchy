#!/bin/bash

# The OpenCode collector's prepaid side: the Console billing answer that gives
# the credit balance and the API usage charged to it, beside the Go meters.
# The limits themselves are held centrally by the contract checks; this covers
# where the balance and spend come from, which credential reads them, and what
# is kept when the billing endpoint fails.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

GO = {"usage": {
  "rolling": {"status": "ok", "percent": 20, "resetsAt": "2026-12-09T01:00:00.000Z"},
  "weekly": {"status": "ok", "percent": 8, "resetsAt": "2026-12-14T00:00:00.000Z"},
  "monthly": {"status": "ok", "percent": 13, "resetsAt": "2026-12-10T00:00:00.000Z"},
}}
STATUS = {"billing": {"billingMode": "prepaid", "availableMicroCents": "3011647758"}}
USAGE = {"workspace": {"daily": [
  {"date": "2026-12-07", "totalCostMicroCents": "100000000", "goCostMicroCents": "100000000"},
  {"date": "2026-12-08", "totalCostMicroCents": "209645340", "goCostMicroCents": "66091643"},
]}}
LEDGER = [
  {"entryType": "credit_purchase", "amountMicroCents": "5000000000"},
  {"entryType": "migration_opening_balance", "amountMicroCents": "443835565"},
]
MODELS = {"items": [
  {"model": "gemini-4-neon", "provider": "opencode", "totalCostMicroCents": "143553700",
   "totalRequests": "10", "totalInputTokens": "100", "totalOutputTokens": "50",
   "totalCacheReadTokens": "0", "totalCacheWrite5mTokens": "0", "totalCacheWrite1hTokens": "0"},
  {"model": "claude-haiku-5-5", "provider": "opencode", "totalCostMicroCents": "4867",
   "totalRequests": "1", "totalInputTokens": "4", "totalOutputTokens": "25",
   "totalCacheReadTokens": "0", "totalCacheWrite5mTokens": "0", "totalCacheWrite1hTokens": "0"},
  {"model": "glm-5.4", "provider": "opencode-go", "totalCostMicroCents": "100000000",
   "totalRequests": "2", "totalInputTokens": "100", "totalOutputTokens": "50",
   "totalCacheReadTokens": "0", "totalCacheWrite5mTokens": "0", "totalCacheWrite1hTokens": "0"},
], "pageInfo": {"page": 1, "pageSize": 100, "total": 3, "pageCount": 1}}
STATUS2 = {"billing": {"billingMode": "prepaid", "availableMicroCents": "4000000000"}}
MODELS2 = {"items": [
  {"model": "glm-5.3", "provider": "opencode", "totalCostMicroCents": "200000000",
   "totalRequests": "2", "totalInputTokens": "100", "totalOutputTokens": "50",
   "totalCacheReadTokens": "0", "totalCacheWrite5mTokens": "0", "totalCacheWrite1hTokens": "0"},
], "pageInfo": {"page": 1, "pageSize": 100, "total": 1, "pageCount": 1}}
ROUTES = {
  "/zen/go/v1/usage": GO,
  "/api/billing/drawer/status": STATUS,
  "/api/billing/drawer/usage": USAGE,
  "/api/billing/ledger": LEDGER,
  "/api/usage/models": MODELS,
}


def signed_in(console=True, key=True, server="https://opencode.ai/console", org_id="wrk_test", expired=False):
  """An opencode home with a Go key in auth.json and, optionally, the Console
  OAuth session that can read billing."""
  db = data_home() / "opencode" / "opencode.db"
  if not db.exists():
    db = opencode_db()
  if key:
    opencode_auth(None, "opencode-go", "sk_test")
  conn = sqlite3.connect(db)
  conn.execute("CREATE TABLE IF NOT EXISTS credential (integration_id text, value text, active integer, time_updated integer)")
  conn.execute("DELETE FROM credential")
  if console:
    delta = -3600 if expired else 3600
    conn.execute("INSERT INTO credential VALUES (?, ?, 1, ?)", (
      "opencode",
      json.dumps({
        "type": "oauth",
        "access": "st_test",
        "expires": int((fixture_now().timestamp() + delta) * 1000),
        "metadata": {"server": server, "orgID": org_id},
      }),
      1,
    ))
  conn.commit()
  conn.close()


def run(routes=None, mode="up", force=True):
  http = FakeHttp(routes or ROUTES, mode=mode)
  with http:
    record = collect("opencode", "--force") if force else collect("opencode")
  return record, http


# --------------------------------------------------- balance and API usage

sandbox()
signed_in()
record, http = run()
expect("the Console balance is the workspace's remaining prepaid credit",
       record["balance"]["remaining"], 30.116478, record)
expect("the balance meter's funded total is what the credit ledger ever funded",
       record["balance"]["funded"], 54.438356, record)
expect("the balance records what the credit ledger ever charged",
       record["balance"]["spent"], 24.321878, record)
expect("API usage is the day's total cost minus the part Go covered",
       record["spend"]["amount"], 1.435537, record)
expect("API usage keeps a bar for each day Console counted, today last",
       record["spend"]["days"], [0.0, 1.435537], record)
expect("API usage is labeled, so it shows beside the balance rather than instead of it",
       record["spend"]["label"], "API usage", record)
expect("API usage is dated by Console's UTC days",
       [record["spend"]["through"], record["spend"]["utc"]], ["2026-12-08", True], record)
expect("API usage carries the dearest API models of the last 30 days, not Go's",
       record["spend"]["models"],
       [{"model": "gemini-4-neon", "amount": 1.435537, "requests": 10, "tokens": 150}], record)

models_urls = [r["url"] for r in http.requests if "/api/usage/models" in r["url"]]
expect("the models breakdown asks Console for the rolling 30-day window",
       len(models_urls) == 1 and "range=30d" in models_urls[0], True, models_urls)

billing = [r["headers"] for r in http.requests if "/api/billing/" in r["url"]]
expect("billing is read with the Console session, never the inference key",
       [(h.get("authorization"), h.get("x-org-id")) for h in billing],
       [("Bearer st_test", "wrk_test")] * 3, record)
go = [r["headers"] for r in http.requests if "/zen/go/v1/usage" in r["url"]]
expect("the Go meters still use the key first", go[0].get("authorization"), "Bearer sk_test", record)

# The credential's own server is trusted only when it is OpenCode's Console,
# so a tampered database cannot send the session token somewhere else or
# traverse out of /console. The retired console.opencode.ai host maps onto
# the current one.
for bad_server in (
  "https://console.example/console",
  "https://opencode.ai/console/../../evil",
  "https://opencode.ai/console?x=1",
  "https://user:pass@opencode.ai/console",
  "http://opencode.ai/console",
):
  sandbox()
  signed_in(server=bad_server)
  record, http = run()
  urls = [r["url"] for r in http.requests if "/api/billing/" in r["url"]]
  expect(f"an untrusted server ({bad_server}) falls back to the default Console origin",
         len(urls) == 3 and all(url.startswith("https://opencode.ai/console/api/billing/") for url in urls),
         True, urls)
sandbox()
signed_in(server="https://console.opencode.ai")
record, http = run()
urls = [r["url"] for r in http.requests if "/api/billing/" in r["url"]]
expect("the retired Console host maps onto the current one",
       len(urls) == 3 and all(url.startswith("https://opencode.ai/console/api/billing/") for url in urls),
       True, urls)

# A failed billing check keeps the last good balance and spend, the way a
# failed limits check keeps the last windows — including a partial outage
# where one billing endpoint 500s while another answers.
sandbox()
signed_in()
record, _ = run()
kept, _ = run(mode=500)
expect("a failed billing check keeps the last balance and API usage",
       [kept.get("balance"), kept.get("spend")],
       [record["balance"], record["spend"]], kept)
partial, _ = run({**ROUTES, "/api/billing/drawer/status": 500})
expect("a partial billing failure keeps the cached balance instead of wiping it",
       partial.get("balance"), record["balance"], partial)
partial_models, _ = run({**ROUTES, "/api/usage/models": 500})
expect("a failed models fetch keeps the cached model breakdown",
       (partial_models.get("spend") or {}).get("models"), record["spend"]["models"], partial_models)

# A partial answer keeps each good part: a fresh balance survives a failed
# daily usage read, and the cached daily series survives while the models
# answer still updates the breakdown.
sandbox()
signed_in()
record, _ = run()
partial_balance, _ = run({**ROUTES, "/api/billing/drawer/status": STATUS2,
                          "/api/billing/drawer/usage": 500,
                          "/api/usage/models": MODELS2})
expect("a fresh balance survives a failed daily usage fetch",
       partial_balance["balance"]["remaining"], 40.0, partial_balance)
expect("a failed daily usage keeps the cached daily series",
       [partial_balance["spend"]["days"], partial_balance["spend"]["through"]],
       [record["spend"]["days"], record["spend"]["through"]], partial_balance)
expect("a failed daily usage still updates the model breakdown",
       [m["model"] for m in partial_balance["spend"]["models"]], ["glm-5.3"], partial_balance)
after_failure, _ = run(mode=500)
expect("the fresh balance and cached daily series survive the next total failure",
       [after_failure["balance"]["remaining"], after_failure["spend"]["days"]],
       [40.0, record["spend"]["days"]], after_failure)

# An expired Console session skips billing requests and keeps the last cached
# balance rather than firing doomed probes.
sandbox()
signed_in()
record, _ = run()
signed_in(expired=True)
expired_record, expired_http = run()
expect("an expired Console session makes no billing requests",
       [r["url"] for r in expired_http.requests if "/api/billing/" in r["url"] or "/api/usage/models" in r["url"]],
       [], expired_http.requests)
expect("an expired Console session keeps the last cached balance",
       expired_record.get("balance"), record["balance"], expired_record)

# Switching workspaces with the same OAuth token uses a separate credit cache.
signed_in(org_id="wrk_other")
other_record, _ = run({**ROUTES, "/api/billing/drawer/status": {
  "billing": {"billingMode": "prepaid", "availableMicroCents": "500000000"},
}}, force=False)
expect("switching workspace id reads its own credit cache instead of reusing the old one",
       other_record["balance"]["remaining"], 5.0, other_record)

# Only the four dearest API models clearing a cent are kept.
sandbox()
signed_in()
many_models = {"items": [
  {"model": f"model-{i}", "provider": "opencode", "totalCostMicroCents": str(cost), "totalRequests": "1",
   "totalInputTokens": "10", "totalOutputTokens": "10"}
  for i, cost in enumerate([100_000_000, 500_000_000, 200_000_000, 400_000_000, 300_000_000, 500_000], 1)
]}
record, _ = run({**ROUTES, "/api/usage/models": many_models})
expect("only the top four API models of at least a cent are kept, dearest first",
       [m["model"] for m in record["spend"]["models"]],
       ["model-2", "model-4", "model-5", "model-3"], record)

# When drawer/usage has no API charges yet (e.g. start of a cycle) but the
# rolling 30-day model breakdown does, spend is synthesized from the models
# and still informs the no-ledger balance meter denominator.
sandbox()
signed_in()
record, _ = run({
  "/zen/go/v1/usage": GO,
  "/api/billing/drawer/status": STATUS,
  "/api/billing/drawer/usage": {"workspace": {"daily": []}},
  "/api/usage/models": MODELS,
})
expect("30-day models still produce API spend when drawer/usage is empty",
       record["spend"]["models"][0]["model"], "gemini-4-neon", record)
expect("synthesized model spend feeds the no-ledger balance fallback",
       record["balance"]["spent"], 1.435586, record)

# Absurd microcent values are rejected rather than poisoning the balance.
sandbox()
signed_in()
record, _ = run({**ROUTES, "/api/billing/drawer/status": {
  "billing": {"billingMode": "prepaid", "availableMicroCents": "1e300"},
}})
expect("absurdly large microcent amounts are ignored",
       record.get("balance"), None, record)

# Without a ledger the meter still gets a denominator: this month's opening
# credits plus whatever API usage charged to them.
sandbox()
signed_in()
record, _ = run({key: value for key, value in ROUTES.items() if key != "/api/billing/ledger"})
expect("without a ledger the meter falls back to the month's opening credits",
       [record["balance"]["funded"], record["balance"]["spent"]], [31.552015, 1.435537], record)

# A key alone cannot read billing: the record is the Go meters and local
# stats, with no invented balance.
sandbox()
signed_in(console=False)
record, http = run({"/zen/go/v1/usage": GO})
expect("a key without a Console session has no credit balance or spend",
       [record.get("balance"), record.get("spend")], [None, None], record)
expect("and no billing request is made with the key",
       [r["url"] for r in http.requests if "/api/billing/" in r["url"]], [], record)

# An invoiced workspace has a credit limit, not a prepaid balance to show.
sandbox()
signed_in()
record, _ = run({**ROUTES, "/api/billing/drawer/status": {
  "billing": {"billingMode": "invoiced", "availableMicroCents": "3011647758"},
}})
expect("an invoiced workspace shows no prepaid balance, only the API usage",
       [record.get("balance"), bool(record.get("spend"))], [None, True], record)

# No API usage means no row: the balance alone is enough.
sandbox()
signed_in()
record, _ = run({
  "/zen/go/v1/usage": GO,
  "/api/billing/drawer/status": STATUS,
  "/api/billing/drawer/usage": {"workspace": {"daily": [
    {"date": "2026-12-08", "totalCostMicroCents": "100000000", "goCostMicroCents": "100000000"},
  ]}},
})
expect("a day Go covered entirely leaves no API usage row",
       [record.get("spend"), record["balance"]["spent"], record["balance"]["funded"]],
       [None, 0, record["balance"]["remaining"]], record)
PY
