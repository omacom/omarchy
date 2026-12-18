#!/bin/bash

# Claude usage collector fallback to omp, pi, and opencode Anthropic OAuth
# sign-ins when Claude Code's own token is missing, lapsed, or refused.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
import sqlite3
from agent_usage_fixtures import *


def write_claude_creds(token="", expires=0, refresh="", refresh_expires=0, login_ended="", tier="default_claude_max_5x"):
  oauth = {
    "accessToken": token,
    "refreshToken": refresh,
    "expiresAt": expires,
    "refreshTokenExpiresAt": refresh_expires,
    "rateLimitTier": tier,
    "subscriptionType": "max",
  }
  if login_ended:
    oauth["loginEnded"] = login_ended
  write_json(home() / ".claude" / ".credentials.json", {"claudeAiOauth": oauth})


def write_pi_oauth(token, expires, refresh="pi-refresh"):
  write_json(home() / ".pi" / "agent" / "auth.json", {
    "anthropic": {"type": "oauth", "access": token, "refresh": refresh, "expires": expires},
  })


def write_opencode_oauth(token, expires, refresh="oc-refresh"):
  write_json(data_home() / "opencode" / "auth.json", {
    "anthropic": {"type": "oauth", "access": token, "refresh": refresh, "expires": expires},
  })


def write_omp_oauth(token, expires, refresh="omp-refresh"):
  db = home() / ".omp" / "agent" / "agent.db"
  db.parent.mkdir(parents=True, exist_ok=True)
  conn = sqlite3.connect(db)
  conn.execute("CREATE TABLE IF NOT EXISTS auth_credentials (provider TEXT, credential_type TEXT, disabled_cause TEXT, data TEXT)")
  conn.execute("DELETE FROM auth_credentials")
  conn.execute("INSERT INTO auth_credentials VALUES ('anthropic', 'oauth', NULL, ?)", (json.dumps({
    "type": "oauth", "access": token, "refresh": refresh, "expires": expires,
  }),))
  conn.commit()
  conn.close()


def claude(tokens, *args):
  seen = []

  def handler(request):
    token = request.get_header("Authorization").split(" ", 1)[1]
    seen.append(token)
    if token not in tokens:
      return 401
    return {"five_hour": {"utilization": tokens[token]}, "seven_day": {"utilization": 15.0}}

  with FakeHttp({"api.anthropic.com": handler}):
    return collect("claude", *(args or ("--force",))), seen


# 1. Fresh Claude Code token wins over a fresh pi token.
sandbox()
write_claude_creds("claude-fresh", ms_in(3600))
write_pi_oauth("pi-fresh", ms_in(7200))
record, seen = claude({"claude-fresh": 21.0, "pi-fresh": 88.0})
expect("fresh Claude Code token takes precedence over pi",
       (seen, record["limitsStale"], record["limits"][0]["percent"], record["tierLabel"]),
       (["claude-fresh"], False, 0.21, "Max 5x"), record)

# 2. Lapsed Claude Code token falls back to a fresh pi token, keeping plan label.
sandbox()
write_claude_creds("claude-lapsed", ms_in(-300), refresh="claude-ref", refresh_expires=ms_in(86400))
write_pi_oauth("pi-fresh", ms_in(7200))
record, seen = claude({"pi-fresh": 34.0})
expect("lapsed Claude Code token falls back to fresh pi token",
       (seen, record["limitsStale"], record["limits"][0]["percent"], record["tierLabel"], record["usageStatusText"], record["authHelpText"]),
       (["pi-fresh"], False, 0.34, "Max 5x", "", ""), record)

# 3. Empty/ended Claude Code credentials (loginEnded: time_limit) fall back to pi, omp, and opencode.
sandbox()
write_claude_creds("", 0, "", ms_in(-3600), login_ended="time_limit")
write_pi_oauth("pi-fresh", ms_in(7200))
record, seen = claude({"pi-fresh": 42.0})
expect("ended Claude Code login falls back to fresh pi OAuth token",
       (seen, record["limitsStale"], record["limits"][0]["percent"], record["tierLabel"]),
       (["pi-fresh"], False, 0.42, "Max 5x"), record)

sandbox()
write_claude_creds("", 0, "", ms_in(-3600), login_ended="time_limit")
write_omp_oauth("omp-fresh", ms_in(7200))
record, seen = claude({"omp-fresh": 51.0})
expect("ended Claude Code login falls back to fresh omp OAuth token",
       (seen, record["limitsStale"], record["limits"][0]["percent"]),
       (["omp-fresh"], False, 0.51), record)

sandbox()
write_claude_creds("", 0, "", ms_in(-3600), login_ended="time_limit")
write_opencode_oauth("oc-fresh", ms_in(7200))
record, seen = claude({"oc-fresh": 63.0})
expect("ended Claude Code login falls back to fresh opencode OAuth token",
       (seen, record["limitsStale"], record["limits"][0]["percent"]),
       (["oc-fresh"], False, 0.63), record)

# 4. Refused Claude Code token (401) falls back to a fresh pi token.
sandbox()
write_claude_creds("claude-revoked", ms_in(3600))
write_pi_oauth("pi-fresh", ms_in(7200))
record, seen = claude({"pi-fresh": 19.0})
expect("refused Claude Code token falls back to fresh pi token",
       (seen, record["limitsStale"], record["limits"][0]["percent"]),
       (["claude-revoked", "pi-fresh"], False, 0.19), record)

# 5. Non-OAuth entries (API keys) in pi and opencode are ignored.
sandbox()
write_claude_creds("", 0, "", ms_in(-3600), login_ended="time_limit")
pi_auth(None, "anthropic", "sk-ant-api-pi")
opencode_auth(None, "anthropic", "sk-ant-api-oc")
record, seen = claude({"sk-ant-api-pi": 10.0, "sk-ant-api-oc": 10.0})
expect("non-OAuth API keys in pi and opencode are ignored",
       (seen, record["usageStatusText"], record["limits"]),
       ([], "Waiting for auth", []), record)

# 6. Pi-only setup (no ~/.claude directory) reports ready: true and live limits,
#    and reuses the harness cache on a non-forced run right after.
sandbox()
write_pi_oauth("pi-only", ms_in(7200))
record, seen = claude({"pi-only": 27.0})
expect("pi-only machine without ~/.claude is ready with live limits",
       (seen, record["ready"], record["limitsStale"], record["limits"][0]["percent"]),
       (["pi-only"], True, False, 0.27), record)
reused, seen_again = claude({"pi-only": 99.0}, "--limits-only")
expect("subsequent non-forced run reuses harness cache without re-probing",
       (seen_again, reused["limitsStale"], reused["limits"][0]["percent"]),
       ([], False, 0.27), reused)

# 7. Registered multi-account setup never falls back to unattributed harness tokens.
sandbox()
accounts = state_home() / "omarchy" / "agents" / "accounts"
write_claude_creds("", 0, "", ms_in(-3600), login_ended="time_limit")
write_json(accounts / "claude" / "work" / ".credentials.json", {
  "claudeAiOauth": {"accessToken": "token-work", "expiresAt": ms_in(3600), "rateLimitTier": "default_claude_max_5x", "subscriptionType": "max"},
})
registry("claude", [
  {"id": "main", "label": "Main", "home": "", "primary": True, "email": "me@example.com"},
  {"id": "work", "label": "Work", "home": str(accounts / "claude" / "work"), "primary": False, "email": "work@example.com"},
], active="main", threshold=95)
write_pi_oauth("pi-fresh", ms_in(7200))
record, seen = claude({"token-work": 12.0, "pi-fresh": 50.0})
expect("registered multi-account setup does not fall back to harness tokens",
       (seen, record["usageStatusText"], record["accounts"][0]["usageStatusText"]),
       (["token-work"], "Waiting for auth", "Waiting for auth"), record)

# 8. Lapsed harness-only login keeps cached limits stale with harness-specific help text.
sandbox()
write_pi_oauth("pi-only", ms_in(7200), refresh="pi-ref-only")
record, _ = claude({"pi-only": 44.0})
check("pi-only live run populated limits", len(record["limits"]) == 2 and not record["limitsStale"], record)
write_pi_oauth("pi-only", ms_in(-600), refresh="pi-ref-only")
stale_record, seen = claude({"pi-only": 99.0})
expect("lapsed harness-only login keeps cached limits stale with harness advice",
       (seen, stale_record["limitsStale"], stale_record["limits"][0]["percent"], stale_record["usageStatusText"], "Start pi to refresh it" in stale_record["authHelpText"]),
       ([], True, 0.44, "Limits paused", True), stale_record)
PY
