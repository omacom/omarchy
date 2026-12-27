#!/bin/bash

# Several accounts registered with `omarchy agent account`: the Claude and
# Codex records list each one with its own plan and limits, asked with its
# own sign-in, while the record's own fields describe the active account.
# Grok's accounts are covered in its own test, and the registry's reading in
# the shared test.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

# ------------------------------------------------------------------- claude

python3 - <<'PY'
from hashlib import sha256
from agent_usage_fixtures import *

sandbox()
accounts = state_home() / "omarchy" / "agents" / "accounts"


def credentials(directory, token, expires, tier):
  write_json(Path(directory) / ".credentials.json", {"claudeAiOauth": {"accessToken": token, "expiresAt": expires, "rateLimitTier": tier, "subscriptionType": "max"}})


credentials(home() / ".claude", "token-main", ms_in(3600), "default_claude_max_20x")
credentials(accounts / "claude" / "work", "token-work", ms_in(3600), "default_claude_max_5x")
credentials(accounts / "claude" / "old", "token-old", 1000, "default_claude_max_5x")
(home() / ".claude" / "projects").mkdir()

# A parked account whose sign-in lapsed still has its last numbers on disk.
write_json(cache_root() / "claude-profiles" / f"{sha256(b'token-old').hexdigest()}.json", {"accountId": "u-old", "email": "old@example.com"})
write_json(cache_root() / "claude-limits-oauth-u-old.json", {"fetchedAtMs": 1, "limits": [{"label": "Weekly (7-day)", "percent": 0.4, "resetsAt": iso_in(3 * 3600)}]})

registry("claude", [
  {"id": "main", "label": "Main", "home": "", "primary": True, "email": "me@example.com"},
  {"id": "work", "label": "Work", "home": str(accounts / "claude" / "work"), "primary": False, "email": "work@example.com", "accountId": "u-work"},
  {"id": "old", "label": "Old", "home": str(accounts / "claude" / "old"), "primary": False, "email": "old@example.com"},
], active="work", threshold=95)

# Anthropic answers per token, so each account's probe is told apart by the
# credential it carried.
USAGE = {"token-main": 97.0, "token-work": 12.0}
PROFILES = {
  "token-main": ("u-main", "me@example.com", "default_claude_max_20x"),
  "token-work": ("u-work", "work@example.com", "default_claude_max_5x"),
  "token-new": ("u-new", "me@example.com", "default_claude_max_20x"),
  "token-pro": ("u-pro", "main@example.com", "default_claude_pro"),
}


def per_token(request):
  token = request.get_header("Authorization").split(" ", 1)[1]
  if token not in USAGE:
    return urllib.error.URLError("down")
  return {"five_hour": {"utilization": USAGE[token]}, "seven_day": {"utilization": 5.0}}


def oauth_profile(request):
  token = request.get_header("Authorization").removeprefix("Bearer ")
  account_id, email, tier = PROFILES[token]
  return {"account": {"uuid": account_id, "email": email}, "organization": {"rate_limit_tier": tier}}


def claude(routes=None):
  with FakeHttp({"/api/oauth/profile": oauth_profile, **(routes or {"/api/oauth/usage": per_token})}):
    return collect("claude", "--force")


record = claude()
expect("Claude record lists every registered account with its own plan",
       [{key: account[key] for key in ("id", "active", "plan", "stale")} for account in record["accounts"]],
       [{"id": "main", "active": False, "plan": "Max 20x", "stale": False},
        {"id": "work", "active": True, "plan": "Max 5x", "stale": False},
        {"id": "old", "active": False, "plan": "Max 5x", "stale": True}], record)
expect("Claude record probes each account with its own sign-in", [account["limits"][0]["percent"] for account in record["accounts"]], [0.97, 0.12, 0.4], record)
expect("a lapsed account keeps its last-known limits and says why", record["accounts"][2]["usageStatusText"], "Sign-in expired", record)
expect("the record's own limits describe the active account", [record["tierLabel"], record.get("accountName"), record["limits"][0]["percent"]], ["Max 5x", "work@example.com", 0.12], record)
expect("each account keeps its own limits cache, keyed by subscription",
       [(cache_root() / name).is_file() for name in ("claude-limits-oauth-u-main.json", "claude-limits-oauth-u-work.json")], [True, True])

# A switch moves logins holding the registry lock, so a collection waits for
# it rather than reading where a login was and then what is there now.
import fcntl, threading
(accounts / ".claude.lock").touch()
with open(accounts / ".claude.lock") as switching:
  fcntl.flock(switching, fcntl.LOCK_EX)
  waited = {}
  collector = threading.Thread(target=lambda: waited.update(record=claude()))
  collector.start()
  collector.join(1.5)
  mid_switch = collector.is_alive()
  fcntl.flock(switching, fcntl.LOCK_UN)
collector.join(10)
check("a collection waits for a switch in progress", mid_switch and "record" in waited, waited)

# Once every window a lapsed account last saw has reset, it has its whole
# allowance back: that reads as 0%, not as nothing known.
ANY = {"api.anthropic.com": {"five_hour": {"utilization": 30.0}}}
old_cache = write_json(cache_root() / "claude-limits-oauth-u-old.json", {"fetchedAtMs": 1, "limits": [{"label": "Session (5-hour)", "percent": 0.99, "resetsAt": iso_in(-300)}]})


def rested(record):
  account = record["accounts"][2]
  return {"stale": account["stale"], "limits": [{"label": entry["label"], "empty": entry["percent"] == 0} for entry in account["limits"]]}


record = claude(ANY)
expect("a lapsed account whose windows all reset reads as untouched", rested(record), {"stale": True, "limits": [{"label": "Session (5-hour)", "empty": True}]}, record)

# A cache stamped ahead of a clock that later stepped back is still what the
# account last saw, so its reset windows still read as untouched.
future = time.time() + 3600
os.utime(old_cache, (future, future))
record = claude(ANY)
expect("a future-dated cache of reset windows still reads as untouched", rested(record), {"stale": True, "limits": [{"label": "Session (5-hour)", "empty": True}]}, record)

# Signing the primary home in to another subscription must not inherit the
# last one's numbers when the first probe for the new one fails.
write_json(home() / ".claude.json", {"oauthAccount": {"accountUuid": "u-new"}})
credentials(home() / ".claude", "token-new", ms_in(3600), "default_claude_max_20x")
write_json(cache_root() / "claude-limits-oauth-u-main.json", {"fetchedAtMs": ms_in(0), "limits": [{"label": "Session (5-hour)", "percent": 0.55, "resetsAt": iso_in(3 * 3600)}]})
record = claude()
check("a primary home signed in to another subscription doesn't inherit its limits",
      0.55 not in [entry["percent"] for entry in record["accounts"][0]["limits"]], record)
(home() / ".claude.json").unlink()

# A registry with one account changes nothing about the record.
registry("claude", [{"id": "main", "label": "Main", "home": "", "primary": True, "email": "me@example.com"}], active="main", threshold=95)
record = claude(ANY)
expect("a single account record is unchanged, and limits checked just now aren't stale",
       ["accounts" in record, record["limits"][0]["percent"], record["limitsStale"], record["limitsFetchedAt"] > 0], [False, 0.3, False, True], record)

# A failed probe falls back on hour-old numbers, and the record says so.
hour_ago = ms_in(-3600)
write_json(cache_root() / "claude-limits-oauth-u-new.json", {"fetchedAtMs": hour_ago, "limits": [{"label": "Session (5-hour)", "percent": 0.42, "resetsAt": iso_in(3 * 3600)}]})
with FakeHttp(mode="down"):
  record = collect("claude", "--force")
expect("the record says when its limits are kept from an earlier check",
       [record["limitsStale"], record["limitsFetchedAt"], record["limits"][0]["percent"]], [True, hour_ago, 0.42], record)

# Claude Desktop can overwrite Main's profile without changing its CLI login.
shared_profile = {"oauthAccount": {"accountUuid": "u-work", "emailAddress": "work@example.com", "organizationRateLimitTier": "default_claude_max_5x"}}
write_json(home() / ".claude.json", shared_profile)
write_json(accounts / "claude" / "work" / ".claude.json", shared_profile)
write_json(home() / ".claude" / ".credentials.json", {"claudeAiOauth": {
  "accessToken": "token-pro", "expiresAt": ms_in(3600), "subscriptionType": "pro", "rateLimitTier": "default_claude_pro",
}})
registry("claude", [
  {"id": "main", "label": "Main", "home": "", "primary": True, "accountId": "u-work"},
  {"id": "work", "label": "Work", "home": str(accounts / "claude" / "work"), "accountId": "u-work"},
], active="main")
USAGE["token-pro"] = 42.0
claude()
with FakeHttp(mode="down"):
  offline = collect("claude", "--force")
expect("a Desktop profile overwrite doesn't mix plans, identity or cached limits",
       [[row["email"], row["plan"], row["limits"][0]["percent"]] for row in offline["accounts"]],
       [["main@example.com", "Pro", 0.42], ["work@example.com", "Max 5x", 0.12]], offline)

credentials(home() / ".claude", "token-premium", ms_in(3600), "default_claude_max_5x")
registry("claude", [{"id": "main", "label": "Main", "primary": True}], active="main")
USAGE["token-premium"] = 25.0
with FakeHttp({"/api/oauth/profile": 503, "/api/oauth/usage": per_token}):
  collect("claude", "--force")
PROFILES["token-premium"] = ("u-premium", "premium@example.com", "default_claude_max_5x")
record = claude({"/api/oauth/usage": 429})
expect("resolving the OAuth profile retains limits fetched with the same token",
       [record.get("accountName"), [limit["percent"] for limit in record["limits"]]], ["premium@example.com", [0.25, 0.05]], record)
PROFILES["token-premium"] = ("u-premium", "premium@example.com", "default_claude_max_20x")
record = claude({"/api/oauth/usage": 429})
expect("forcing refresh updates the tier without a new access token", record["tierLabel"], "Max 20x", record)

os.utime(cache_root() / "claude-profiles" / f"{sha256(b'token-premium').hexdigest()}.json", (future, future))
PROFILES["token-premium"] = ("u-premium", "new@example.com", "default_claude_max_5x")
with FakeHttp({"/api/oauth/profile": oauth_profile, "/api/oauth/usage": per_token}):
  record = collect("claude")
expect("a future-dated profile is refreshed after a clock rollback", [record.get("accountName"), record["tierLabel"]], ["new@example.com", "Max 5x"], record)
PY

# -------------------------------------------------------------------- codex

home=$(new_home codex)
accounts="$home/.local/state/omarchy/agents/accounts"
mkdir -p "$home/.codex/sessions" "$accounts/codex/side"
touch "$home/.codex/auth.json" "$accounts/codex/side/auth.json"
cat >"$accounts/codex.json" <<JSON
{
  "active": "main",
  "accounts": [
    {"id": "main", "label": "Main", "home": "", "primary": true},
    {"id": "side", "label": "Side", "home": "$accounts/codex/side", "primary": false}
  ]
}
JSON

# A stand-in app-server that answers for whichever home it was started in.
stub_cli "$home" codex >/dev/null <<PY
#!$(command -v python3)
import json, os, sys
used = 91 if os.environ.get("CODEX_HOME", "").endswith("/side") else 40
for line in sys.stdin:
  message = json.loads(line)
  if "id" not in message:
    continue
  result = {}
  if message["method"] == "account/rateLimits/read":
    result = {"rateLimits": {"planType": "pro", "primary": {"usedPercent": used, "windowDurationMins": 300}}}
  print(json.dumps({"id": message["id"], "result": result}), flush=True)
PY

record=$(run_collector "$home" codex)
expect_jq "Codex record asks each account's own app-server" '[.accounts[] | {id, active, used: .limits[0].percent}]' \
  '[{"id":"main","active":true,"used":0.4},{"id":"side","active":false,"used":0.91}]' "$record"
expect_jq "Codex record's own limits describe the active account" '.limits[0].percent' '0.4' "$record"

record=$(run_collector "$home" codex CODEX_HOME="$accounts/codex/side")
expect_jq "Main's Codex limits come from ~/.codex whatever CODEX_HOME says" '[.accounts[] | .limits[0].percent]' '[0.4,0.91]' "$record"

# A secondary home nobody signed in to is waiting for auth, even while
# ~/.codex holds a login, and its app-server is never started.
rm "$accounts/codex/side/auth.json"
record=$(run_collector "$home" codex)
expect_jq "a signed-out Codex home waits for auth on its own" '[.accounts[] | {id, used: .limits[0].percent, status: .usageStatusText}]' \
  '[{"id":"main","used":0.4,"status":""},{"id":"side","used":null,"status":"Waiting for auth"}]' "$record"

# ------------------------------------------------------------------ harness

# run_collector carries the caller's TZ into its bare environment. In a zone
# whose day differs from the system zone's (+14 and -12 hours are never both
# on it), a collector run that way dates its record by that zone; the days
# either side of the run cover one straddling that zone's midnight.
zone=Pacific/Kiritimati
if [[ $(TZ=$zone date +%F) == "$(env -u TZ date +%F)" ]]; then
  zone=Etc/GMT+12
fi
before=$(TZ=$zone date +%F)
record=$(TZ=$zone run_collector "$(new_home)" codex)
after=$(TZ=$zone date +%F)
day=$(jq -r '.recentDays[-1].date' <<<"$record")
if [[ $day == "$before" || $day == "$after" ]]; then
  pass "run_collector hands the collector the caller's TZ"
else
  fail "run_collector hands the collector the caller's TZ" "TZ=$zone day $before, record ends $day"
fi

# Both sandboxes drop the same developer variables, MISE_DATA_DIR (where
# Codex looks for mise's shims) among them.
if python3 -c '
import os, sys
os.environ["MISE_DATA_DIR"] = "/developer/mise"
import agent_usage_fixtures as f
shell = sys.argv[1].removeprefix("^(").removesuffix(")").split("|")
f.sandbox()
sys.exit(sorted(shell) != sorted(f.DEVELOPER_PREFIXES) or "MISE_DATA_DIR" in os.environ)
' "$AGENT_DEVELOPER_PREFIXES" && [[ MISE_DATA_DIR =~ $AGENT_DEVELOPER_PREFIXES ]]; then
  pass "both sandboxes drop the same developer variables, mise's included"
else
  fail "both sandboxes drop the same developer variables, mise's included"
fi
