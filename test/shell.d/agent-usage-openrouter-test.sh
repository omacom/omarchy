#!/bin/bash

# OpenRouter management-key collector: fill today's tokens from local sessions
# while /activity only has completed UTC days, and keep the account-wide row
# intact once /activity already includes today's local date (west of UTC after
# UTC midnight).

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

freeze_today()

API = "openrouter.ai/api/v1/"
TODAY = fixture_now().astimezone()
TODAY_STR = TODAY.strftime("%Y-%m-%d")
YESTERDAY_STR = (TODAY - timedelta(days=1)).strftime("%Y-%m-%d")
METER = {"data": {"limit": 10, "limit_remaining": 4, "limit_reset": "monthly"}}
CREDITS = {"data": {"total_credits": 10, "total_usage": 1}}


def openrouter(activity):
  os.environ["OPENROUTER_API_KEY"] = "sk-test"
  os.environ["OPENROUTER_MANAGEMENT_KEY"] = "sk-mgmt"
  routes = {API + "activity": activity, API + "key": METER, API + "credits": CREDITS}
  with FakeHttp(routes):
    return collect("openrouter", "--force")


# 1. Normal day: /activity only holds completed UTC days (through yesterday),
# so today's tokens and bar come from this machine's local sessions while
# yesterday's bar and 30-day totals stay account-wide.
sandbox()
opencode_db(message=[("m1", "s1", oc_v1("openrouter", 100, model="anthropic/claude-test"))])
record = openrouter({"data": [{"date": YESTERDAY_STR, "model": "a/b", "prompt_tokens": 10, "completion_tokens": 5, "usage": 0.25}]})
days = {day["date"]: day["messageCount"] for day in record["recentDays"]}
expect("management key keeps account history and fills today from local sessions",
       [record["scope"], record["hasPromptStats"], sorted(record["modelUsage"]),
        record.get("todayScope"), record["todayTotalTokens"], record["todayTokensByModel"],
        days[TODAY_STR], days[YESTERDAY_STR], record["spend"]["days"][-2:]],
       ["account", False, ["b"], "device", 100, {"claude-test": 100}, 100, 15, [0.25, 0.0]], record)

# 2. West of UTC after UTC midnight: /activity already has a completed
# account-wide row dated today locally, and this machine has no local usage.
# Keep the account's token count and spend paired instead of replacing with 0.
sandbox()
record = openrouter({"data": [{"date": TODAY_STR, "model": "a/b", "prompt_tokens": 10, "completion_tokens": 5, "usage": 0.25}]})
days = {day["date"]: day["messageCount"] for day in record["recentDays"]}
expect("completed account row dated today is not overwritten with zero",
       [record["scope"], record.get("todayScope"), record["todayTotalTokens"],
        record["todayTokensByModel"], days[TODAY_STR], record["spend"]["days"][-1]],
       ["account", "account", 15, {"b": 15}, 15, 0.25], record)

# 3. Same UTC-completed row when this machine also has local usage today:
# the account-wide completed row still stays intact.
sandbox()
opencode_db(message=[("m1", "s1", oc_v1("openrouter", 100, model="anthropic/claude-test"))])
record = openrouter({"data": [{"date": TODAY_STR, "model": "a/b", "prompt_tokens": 10, "completion_tokens": 5, "usage": 0.25}]})
days = {day["date"]: day["messageCount"] for day in record["recentDays"]}
expect("completed account row dated today is not overwritten by local usage",
       [record["scope"], record.get("todayScope"), record["todayTotalTokens"],
        record["todayTokensByModel"], days[TODAY_STR], record["spend"]["days"][-1]],
       ["account", "account", 15, {"b": 15}, 15, 0.25], record)

# 4. A spend-only completed account row dated today (e.g. non-token endpoint)
# also stays account-scoped instead of pairing account cost with local tokens.
sandbox()
opencode_db(message=[("m1", "s1", oc_v1("openrouter", 100, model="anthropic/claude-test"))])
record = openrouter({"data": [{"date": TODAY_STR, "model": "a/img", "prompt_tokens": 0, "completion_tokens": 0, "usage": 0.25}]})
days = {day["date"]: day["messageCount"] for day in record["recentDays"]}
expect("spend-only account row dated today is not paired with local tokens",
       [record["scope"], record.get("todayScope"), record["todayTotalTokens"],
        days[TODAY_STR], record["spend"]["days"][-1]],
       ["account", "account", 0, 0, 0.25], record)
PY
