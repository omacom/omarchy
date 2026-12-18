#!/bin/bash

# The Experiential Labs collector: the OpenRouter-compatible key and credits
# answers, the plan's real allowance windows, the account-wide activity
# history, and the local fallback when no key is available.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

sandbox()
os.environ["EXPERIENTIAL_API_KEY"] = "xpl-test"
reset = iso_in(6 * 3600)
today = fixture_now().astimezone().strftime("%Y-%m-%d")
routes = {
  "/api/v1/key": {"data": {
    "label": "coding", "usage": 7.5, "limit": 10, "limit_remaining": 2.5,
    "limit_reset": "monthly", "is_free_tier": False,
  }},
  "/api/v1/credits": {"data": {
    "total_credits": 50, "total_usage": 13.25,
    "plan": {
      "tier": "pro",
      "allowance": {
        "today": {"used_credits": 1, "limit_credits": 4, "remaining_credits": 3, "resets_at": reset},
        "billing_cycle": {"used_credits": 5, "limit_credits": 10, "remaining_credits": 5, "resets_at": reset},
      },
      "free_core": {"today": {"window": "day", "used_tokens": 250000, "limit_tokens": 1000000,
                               "remaining_tokens": 750000, "resets_at": reset}},
      "included_models": [{"slug": "clef", "name": "Clef", "windows": {
        "week": {"used_tokens": 100, "limit_tokens": 1000, "remaining_tokens": 900, "resets_at": reset},
      }}],
      "org_wide": [],
    },
  }},
  "/api/v1/activity": {"data": [{
    "date": today, "model": "glm-5.3-uncensored", "model_permaslug": "glm-5.3-uncensored",
    "usage": 1.25, "requests": 4, "prompt_tokens": 1000, "completion_tokens": 200, "reasoning_tokens": 50,
  }]},
}
with FakeHttp(routes):
  record = collect("experiential", "--force")

expect("an ordinary key reads the plan, balance and account activity",
       [record["ready"], record["tierLabel"], record["scope"], record["hasPromptStats"]],
       [True, "Pro", "account", False], record)
expect("the balance is credits minus usage",
       record["balance"],
       {"remaining": 36.75, "funded": 50.0, "spent": 13.25, "currency": "USD", "estimated": False}, record)
expect("activity's charged usage is the account-wide spend",
       [record["spend"]["amount"], record["spend"]["estimated"], record["spend"]["days"][-1],
        record["todayTotalTokens"], record["totalPrompts"]],
       [1.25, False, 1.25, 1200, 0], record)
expect("key, plan, free-core and included-model windows keep their real ratios",
       [(w["title"], round(w["percent"], 2), bool(w["resetsAt"])) for w in record["limits"]],
       [("Monthly key limit", 0.75, False), ("Free core Daily", 0.25, True),
        ("Daily", 0.25, True), ("Monthly", 0.5, True), ("Clef Weekly", 0.1, True)], record)

# No key: local opencode usage still shows, with the cost the store wrote as
# an estimated spend, and the panel knows a key would unlock the account data.
sandbox()
row = json.loads(oc_v2("experiential", {"input": 10, "output": 5, "reasoning": 0,
                                        "cache": {"read": 0, "write": 0}}, model="glm-5.3-uncensored"))
row["cost"] = 0.25
opencode_db(session_message=[("msg_exp", "ses_exp", "assistant", json.dumps(row))])
record = collect("experiential", "--force")
expect("without a key the local usage and estimated cost still show",
       [record["ready"], record["usageStatusText"], record["hasPromptStats"],
        record["todayTotalTokens"], record["spend"]["amount"], record["spend"]["estimated"]],
       [True, "Waiting for auth", True, 15, 0.25, True], record)

# A refused key is an expired sign-in, not an empty account.
sandbox()
os.environ["EXPLABS_API_KEY"] = "xpl-refused"
with FakeHttp({"/api/v1/key": 401, "/api/v1/credits": 401, "/api/v1/activity": 401}):
  record = collect("experiential", "--force")
expect("a refused key asks for a new sign-in",
       [record["ready"], record["usageStatusText"], record["limits"], record["balance"] if "balance" in record else None],
       [True, "Sign-in expired", [], None], record)

# ---------------------------------------------------------------- contract

sandbox()
reset = iso_in(6 * 3600)

def plant():
  os.environ["EXPERIENTIAL_API_KEY"] = "xpl-contract"

answer = {
  "/api/v1/key": {"data": {"limit": 10, "limit_remaining": 2.5, "limit_reset": "monthly"}},
  "/api/v1/credits": {"data": {"total_credits": 50, "total_usage": 13.25, "plan": {
    "tier": "pro",
    "allowance": {"today": {"used_credits": 1, "limit_credits": 4, "resets_at": reset}},
  }}},
  "/api/v1/activity": {"data": []},
}
# The credits cache holds the plan windows, so the helper's reset-time rewrite
# (which edits only <id>-limits*) cannot age them; skip that one check.
adapter = Adapter("experiential", plant=plant, answer=answer, requests_per_probe=3, skip=("elapsed",))
fresh = check_limits_contract(adapter)
expect("the contract answer keeps the key, balance and plan",
       [fresh["tierLabel"], fresh["balance"]["remaining"], [w["title"] for w in fresh["limits"]]],
       ["Pro", 36.75, ["Monthly key limit", "Daily"]], fresh)

sandbox()
def grow():
  grow.count = getattr(grow, "count", 0) + 1
  write_pi_session(home() / f".pi/agent/sessions/grow-{grow.count}/session.jsonl",
                   [pi_reply("experiential", tokens=10 * grow.count, id=f"exp-grow-{grow.count}")])

adapter = Adapter("experiential", grow=grow, measure=lambda record: record["todayTotalTokens"],
                  pi_root=lambda: home() / ".pi/agent/sessions")
check_scan_cache(adapter)
PY