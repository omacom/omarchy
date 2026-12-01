#!/bin/bash

# OpenRouter collector authentication from pi/omp auth.json, including PKCE
# OAuth sign-ins that store the API key in `access`.
# The key meter follows the budget that blocks the next request, titled
# Monthly, Weekly or Daily, with the service's own reset when it sends one.
# An older /key answer that only names the period keeps the meter and does
# not invent a reset time.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

KEY_URL = "https://openrouter.ai/api/v1/key"
CREDITS_URL = "https://openrouter.ai/api/v1/credits"
OAUTH_KEY = "sk-or-v1-" + "a" * 64
LITERAL_KEY = "sk-or-v1-" + "b" * 64


def openrouter(routes):
  with FakeHttp(routes) as http:
    return collect("openrouter", "--force"), http


def write_pi_session():
  sessions = home() / ".pi" / "agent" / "sessions" / "proj"
  sessions.mkdir(parents=True, exist_ok=True)
  msg = {
    "type": "message",
    "id": "m1",
    "timestamp": iso_in(-60),
    "message": {
      "role": "assistant",
      "provider": "openrouter",
      "model": "anthropic/claude-sonnet-4.5",
      "usage": {"input": 100, "output": 50},
    },
  }
  (sessions / "s1.jsonl").write_text(json.dumps(msg) + "\n")


# Pi OAuth sign-in stores the API key in `access` with an empty `refresh`.
sandbox()
write_json(home() / ".pi" / "agent" / "auth.json", {
  "openrouter": {
    "type": "oauth",
    "access": OAUTH_KEY,
    "refresh": "",
    "expires": 9999999999999,
  },
})
record, http = openrouter({
  KEY_URL: {"data": {"limit": None, "limit_remaining": None}},
  CREDITS_URL: {"data": {"total_credits": 25.0, "total_usage": 4.25}},
})
expect("pi OAuth openrouter entry authenticates and reports live balance",
       (record["ready"], record["usageStatusText"], record["tierLabel"], record["balance"]["remaining"]),
       (True, "", "Prepaid", 20.75), record)
expect("pi OAuth access value is sent as the Bearer token",
       sorted({r["headers"].get("authorization") for r in http.requests}),
       ["Bearer " + OAUTH_KEY], http.requests)

# PI_CODING_AGENT_DIR moves where pi's auth.json is read from.
sandbox()
moved = home() / "custom-pi"
os.environ["PI_CODING_AGENT_DIR"] = str(moved)
write_json(moved / "auth.json", {
  "openrouter": {"type": "oauth", "access": OAUTH_KEY, "refresh": ""},
})
record, http = openrouter({
  KEY_URL: {"data": {"limit": 10.0, "limit_remaining": 7.5, "limit_reset": "daily"}},
  CREDITS_URL: {"data": {"total_credits": 10.0, "total_usage": 2.5}},
})
expect("PI_CODING_AGENT_DIR OAuth entry authenticates",
       (record["ready"], record["usageStatusText"], record["balance"]["remaining"]),
       (True, "", 7.5), record)

# omp auth.json OAuth entry works the same way.
sandbox()
write_json(home() / ".omp" / "agent" / "auth.json", {
  "openrouter": {"type": "oauth", "access": OAUTH_KEY, "refresh": ""},
})
record, _ = openrouter({
  KEY_URL: {"data": {"limit": None, "limit_remaining": None}},
  CREDITS_URL: {"data": {"total_credits": 15.0, "total_usage": 5.0}},
})
expect("omp OAuth openrouter entry authenticates",
       (record["ready"], record["usageStatusText"], record["balance"]["remaining"]),
       (True, "", 10.0), record)

# Literal API-key entries still work.
sandbox()
write_json(home() / ".pi" / "agent" / "auth.json", {
  "openrouter": {"type": "api_key", "key": LITERAL_KEY},
})
record, http = openrouter({
  KEY_URL: {"data": {"limit": None, "limit_remaining": None}},
  CREDITS_URL: {"data": {"total_credits": 20.0, "total_usage": 1.0}},
})
expect("pi literal api_key entry still authenticates",
       (record["ready"], record["usageStatusText"], record["balance"]["remaining"]),
       (True, "", 19.0), record)
expect("pi literal key is sent as the Bearer token",
       sorted({r["headers"].get("authorization") for r in http.requests}),
       ["Bearer " + LITERAL_KEY], http.requests)

# $VAR and !command literal entries and empty OAuth access are still ignored.
for label, entry in [
  ("$VAR key reference", {"type": "api_key", "key": "$OPENROUTER_API_KEY"}),
  ("!command key lookup", {"type": "api_key", "key": "!pass openrouter"}),
  ("empty OAuth access", {"type": "oauth", "access": "  ", "refresh": "", "key": LITERAL_KEY}),
  ("OAuth access that is a $VAR", {"type": "oauth", "access": "$OPENROUTER_API_KEY", "refresh": ""}),
  ("OAuth access that is a !command", {"type": "oauth", "access": "!pass openrouter", "refresh": ""}),
]:
  sandbox()
  write_pi_session()
  write_json(home() / ".pi" / "agent" / "auth.json", {"openrouter": entry})
  record, http = openrouter({})
  expect(f"{label} is ignored and waits for auth",
         (record["ready"], record["usageStatusText"], http.requests),
         (True, "Waiting for auth", []), record)

meter = load_collector("openrouter").key_limit_meter

# A tighter guardrail is what stops the key. The key's own $2000 cap must not
# stand in for it, and the reset is the instant OpenRouter sent.
blocking = meter({
  "limit": 2000,
  "limit_remaining": 500,
  "limit_reset": "monthly",
  "effective_budget": {
    "scope": "member",
    "limit_usd": 50,
    "remaining_usd": 10,
    "reset_interval": "weekly",
    "resets_at": "2026-12-08T00:00:00.000Z",
  },
})
expect("the blocking budget is the meter, on its own clock", blocking, [{
  "label": "Weekly",
  "title": "Weekly",
  "percent": 0.8,
  "resetsAt": "2026-12-08T00:00:00.000Z",
}])

# No budget object: the key's own limit, titled like the other windows, and
# no reset invented from the word "monthly".
own = meter({
  "limit": 2000,
  "limit_remaining": 500,
  "limit_reset": "monthly",
})
expect("a key limit with no reset instant stays blank", own, [{
  "label": "Monthly",
  "title": "Monthly",
  "percent": 0.75,
  "resetsAt": "",
}])
PY
