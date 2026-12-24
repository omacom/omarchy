#!/bin/bash

# The Antigravity collector asks only the official agy CLI for limits, one
# probe per account, and never sends a token to Google itself.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

ME = jwt({"email": "me@example.com"})
reset_early = iso_in(2 * 3600)


def machine(agy_script=None, expiry=None):
  sandbox()
  stub = home() / "bin" / "secret-tool"
  stub.parent.mkdir(parents=True, exist_ok=True)
  # An entry of its own for a username when the test writes one.
  stub.write_text('#!/bin/bash\nf="$HOME/keyring-$5.json"\n[[ -e $f ]] || f="$HOME/keyring.json"\n/usr/bin/cat "$f" 2>/dev/null\n')
  stub.chmod(0o755)
  if agy_script is not None:
    agy_bin = home() / "bin" / "agy"
    agy_bin.write_text(agy_script)
    agy_bin.chmod(0o755)
  os.environ["PATH"] = str(stub.parent)
  os.environ["AGY_DIR"] = str(home() / "agy")
  write_json(home() / "keyring.json", {
    "auth_method": "consumer",
    "id_token": ME,
    "token": {"access_token": "token-main", "refresh_token": "refresh-main", "expiry": expiry or iso_in(3600)},
  })


def agy(routes):
  with FakeHttp(routes) as http:
    return collect("agy", "--force"), http


# Limits come from `agy -p /usage` without any HTTP call of the collector's
# own, even if the kept access token has lapsed; epoch-0 reset times are dropped.
reset_week = iso_in(3 * 86400)
reset_3p = iso_in(23 * 3600)
agy_payload = json.dumps({
  "status": "SUCCESS",
  "command": {"name": "usage", "data": {"groups": [
    {"name": "Gemini Models", "buckets": [
      {"id": "gemini-weekly", "name": "Weekly Limit Remaining", "window": "weekly", "remaining_fraction": 0.48, "reset_time": reset_week},
      {"id": "gemini-5h", "name": "Five Hour Limit Remaining", "window": "5h", "remaining_fraction": 0.94, "reset_time": reset_early},
    ]},
    {"name": "Claude and GPT models", "buckets": [
      {"id": "3p-weekly", "name": "Weekly Limit Remaining", "window": "weekly", "remaining_fraction": 0.185, "reset_time": reset_3p},
      {"id": "3p-5h", "name": "Five Hour Limit Remaining", "window": "5h", "remaining_fraction": 1, "reset_time": "1970-01-01T00:00:00Z"},
    ]},
  ]}},
})
machine(agy_script=f"#!/bin/bash\nprintf '%s\\n' '{agy_payload}'\n", expiry=iso_in(-3600))
record, http = agy({})
expect("agy CLI supplies Session, Weekly, and touched Claude/GPT Weekly with zero direct HTTP calls",
       ([(w["title"], round(w["percent"], 3), w["resetsAt"]) for w in record["limits"]], http.requests),
       ([("Session", 0.06, reset_early), ("Weekly", 0.52, reset_week), ("Claude/GPT Weekly", 0.815, reset_3p)], []), record)

# agy 1.6 keeps a second entry for the same account, with its own tokens and
# the plan: the one that lasts longer is read, as switching reads it.
unified = home() / "keyring-antigravity-unified.json"
newer = {
  "auth_method": "consumer", "id_token_email": "me@example.com", "tier_display_name": "Google AI Ultra", "unified": True,
  "token": {"access_token": "token-unified", "refresh_token": "refresh-unified", "expiry": iso_in(7200)},
}
write_json(unified, newer)
record, http = agy({})
expect("of agy's two keyring entries, the one that lasts longer names the plan",
       (record["accountName"], record["tierLabel"]), ("me@example.com", "Ultra"), record)

fallback = home() / ".gemini/antigravity-cli/antigravity-oauth-token"
fallback.parent.mkdir(parents=True)
write_json(fallback, newer)
write_json(unified, {**newer, "id_token_email": "other@example.com"})
record, http = agy({})
expect("conflicting keyring entries do not make the fallback file the active account",
       (record["ready"], record.get("accountName")), (False, None), record)
fallback.unlink()

original = home() / "keyring.json"
original.rename(home() / "keyring.away")
write_json(original, {"token": {"refresh_token": "legacy", "access_token": "old", "expiry": iso_in(3600)}})
write_json(unified, {"tier_display_name": "Google AI Ultra",
                     "token": {"refresh_token": "legacy", "access_token": "new", "expiry": iso_in(7200)}})
record, http = agy({})
expect("old entries with the same refresh token are ranked together even after access tokens change",
       (record["ready"], record["tierLabel"]), (True, "Ultra"), record)
(home() / "keyring.away").replace(original)
unified.unlink()

# With no sign-in in the keyring or either of agy's files, Gemini is signed
# out, not a sign-in made of nothing.
(home() / "keyring.json").rename(home() / "keyring.away")
record, http = agy({})
expect("no sign-in anywhere leaves Gemini signed out", record["ready"], False, record)
(home() / "keyring.away").rename(home() / "keyring.json")

# An auth failure from agy CLI keeps cached limits stale, with nothing to fall
# back on: no token is ever sent to Google but by agy itself.
agy_bin = home() / "bin" / "agy"
agy_bin.write_text('#!/bin/bash\nprintf \'{"status":"ERROR","error":"unauthenticated: please sign in"}\'\nexit 1\n')
agy_bin.chmod(0o755)
record, http = agy({})
expect("agy CLI auth failure reports Sign-in expired, keeps cached limits stale, and skips direct HTTP",
       (record["usageStatusText"], record["limitsStale"], len(record["limits"]), http.requests),
       ("Sign-in expired", True, 3, []), record)

# The real CLI can print a manual sign-in prompt and wait past the probe's
# deadline. This is an auth failure even though there is no JSON response.
import subprocess
from unittest.mock import patch

browser = home() / "bin" / "xdg-open"
browser.write_text('#!/bin/bash\n: > "$HOME/browser-opened"\n')
browser.chmod(0o755)
run = subprocess.run

def login_prompt(cmd, **kwargs):
  if cmd[0] != str(agy_bin):
    return run(cmd, **kwargs)
  run(["xdg-open", "https://example.test/"], env=kwargs.get("env"), check=True)
  raise subprocess.TimeoutExpired(cmd, 20, stderr=b"Authentication required. Please visit the URL to log in:\n")

agy_bin.write_text("#!/bin/bash\nexit 1\n")
with patch.object(subprocess, "run", side_effect=login_prompt):
  record = collect("agy", "--force")
check("the background agy probe does not hand the sign-in URL to the browser",
      not (home() / "browser-opened").exists())
expect("an agy sign-in prompt at the deadline keeps stale limits without scheduling a retry",
       (record["usageStatusText"], record["limitsStale"], len(record["limits"]), record["retryAdvised"]),
       ("Sign-in expired", True, 3, False), record)

def silent_timeout(cmd, **kwargs):
  if cmd[0] != str(agy_bin):
    return run(cmd, **kwargs)
  raise subprocess.TimeoutExpired(cmd, 20)

with patch.object(subprocess, "run", side_effect=silent_timeout):
  record, http = agy({})
expect("a silent agy timeout still schedules a retry",
       (record["retryAdvised"], record["limitsStale"], http.requests),
       (True, True, []), record)

# Unreadable CLI output keeps the previous limits instead of crashing the collector.
agy_bin.write_text("#!/bin/bash\nprintf '\\377'\n")
record, http = agy({})
expect("invalid UTF-8 in agy output keeps cached limits stale",
       (record["limitsStale"], len(record["limits"]), record["retryAdvised"], http.requests),
       (True, 3, False, []), record)

# Another harness's Antigravity sign-in is never read or used: with agy
# absent there are no limits, and no request goes out.
machine()
import sqlite3
omp_db = home() / ".omp" / "agent" / "agent.db"
omp_db.parent.mkdir(parents=True, exist_ok=True)
conn = sqlite3.connect(omp_db)
conn.execute("CREATE TABLE auth_credentials (provider TEXT, credential_type TEXT, disabled_cause TEXT, data TEXT)")
conn.execute("INSERT INTO auth_credentials VALUES ('google-antigravity', 'oauth', NULL, ?)", (json.dumps({
  "type": "oauth", "access": "omp-token", "refresh": "omp-refresh", "expires": iso_in(3600), "email": "me@example.com",
}),))
conn.commit()
conn.close()
write_json(home() / ".pi" / "agent" / "auth.json", {"google-antigravity": {"type": "oauth", "access": "pi-token", "expires": iso_in(3600)}})
record, http = agy({})
expect("without agy, omp's and pi's Antigravity sign-ins are never used and no request goes out",
       (record["limits"], record["usageStatusText"], http.requests),
       ([], "Gemini limits unavailable", []), record)

# Two accounts: the seated one is asked as the person, the other through agy
# run with HOME set to a copy of its own home, the keyring out of reach, and
# its own server.
def payload(fraction):
  return json.dumps({"status": "SUCCESS", "command": {"name": "usage", "data": {"groups": [
    {"name": "Gemini Models", "buckets": [{"id": "gemini-5h", "window": "5h", "remaining_fraction": fraction, "reset_time": reset_early}]},
  ]}}})

machine(agy_script="")
fake = home() / "bin" / "agy"
fake.write_text(f"""#!/bin/bash
printf '%s %s %s\\n' "$HOME" "${{DBUS_SESSION_BUS_ADDRESS:-}}" "$*" >>"{home()}/agy-calls"
if /usr/bin/grep -q refresh-main "$HOME/.gemini/antigravity-cli/antigravity-oauth-token" 2>/dev/null; then printf '%s\\n' '{payload(0.9)}'
elif /usr/bin/grep -q refresh-work "$HOME/.gemini/antigravity-cli/antigravity-oauth-token"; then printf '%s\\n' '{payload(0.3)}'
else exit 1; fi
""")
work = state_home() / "omarchy" / "agents" / "accounts" / "agy" / "work"
write_json(work / ".gemini" / "antigravity-cli" / "antigravity-oauth-token", {
  "auth_method": "consumer", "id_token": jwt({"email": "work@example.com"}),
  "token": {"access_token": "token-work", "refresh_token": "refresh-work", "expiry": iso_in(3600)},
})
write_json(state_home() / "omarchy" / "agents" / "accounts" / "agy.json", {
  "active": "main", "seated": "main", "threshold": 90, "accounts": [
    {"id": "main", "label": "Main", "home": "", "primary": True, "login": str(home())},
    {"id": "work", "label": "Work", "home": str(work), "primary": False, "login": str(work)},
  ]})
record, http = agy({})
by_id = {a["id"]: a for a in record.get("accounts", [])}
expect("each Gemini account carries its own limits and email",
       {i: ([round(w["percent"], 2) for w in a["limits"]], a["email"], a["active"]) for i, a in by_id.items()},
       {"main": ([0.1], "me@example.com", True), "work": ([0.7], "work@example.com", False)}, record)
expect("the record's own limits are the active account's",
       ([round(w["percent"], 2) for w in record["limits"]], record["accountName"], record["accountSwitch"]),
       ([0.1], "me@example.com", {"threshold": 90}), record)
calls = (home() / "agy-calls").read_text().splitlines()
isolated = [c for c in calls if not c.startswith(str(home()) + " ")]
check("every account is probed as itself, from a scratch HOME with the keyring off and its own server",
      len(isolated) == 2 and all(" disabled: " in c and "--no-server" in c and str(work) not in c.split()[0] for c in isolated))
check("probing never changes the account's own sign-in",
      json.loads((work / ".gemini" / "antigravity-cli" / "antigravity-oauth-token").read_text())["token"]["access_token"] == "token-work")
check("no HTTP request of the collector's own", http.requests == [])

write_json(Path(os.environ["AGY_DIR"]) / "settings.json", {"modelProvider": "gemini"})
os.environ["GEMINI_API_KEY"] = "test-gemini-key"
registered, _ = agy({})
expect("Gemini API-key settings keep registered subscriptions refreshed",
       [(a["limits"], a["stale"], a["usageStatusText"]) for a in registered.get("accounts", [])],
       [(a["limits"], False, "") for a in record["accounts"]], registered)

# API-key auth: settings.json modelProvider "gemini" plus GEMINI_API_KEY skips
# `agy -p /usage` and reports no auth error, even beside an OAuth sign-in or
# without one. Either half on its own does not activate API-key mode.
machine(agy_script='#!/bin/bash\n: > "$HOME/agy-probed"\nexit 1\n')
(home() / "keyring.json").unlink()
os.environ.pop("GEMINI_API_KEY", None)
write_json(Path(os.environ["AGY_DIR"]) / "settings.json", {"modelProvider": "gemini"})
record, http = agy({})
expect("modelProvider gemini without GEMINI_API_KEY stays signed out",
       (record["ready"], (home() / "agy-probed").exists()), (False, False), record)

(Path(os.environ["AGY_DIR"]) / "history.jsonl").write_text(json.dumps({"timestamp": iso_in(-60), "conversationId": "c1"}) + "\n")
record, http = agy({})
expect("modelProvider gemini without GEMINI_API_KEY waits for auth when local history exists",
       (record["ready"], record["usageStatusText"], (home() / "agy-probed").exists()),
       (True, "Waiting for auth", False), record)

os.environ["GEMINI_API_KEY"] = "test-gemini-key"
(Path(os.environ["AGY_DIR"]) / "history.jsonl").unlink()
record, http = agy({})
expect("modelProvider gemini with GEMINI_API_KEY and no local history stays unready without probing agy",
       (record["ready"], record["tierLabel"], record["usageStatusText"], record["limits"], (home() / "agy-probed").exists()),
       (False, "", "", [], False), record)

(Path(os.environ["AGY_DIR"]) / "history.jsonl").write_text(json.dumps({"timestamp": iso_in(-60), "conversationId": "c1"}) + "\n")
record, http = agy({})
expect("modelProvider gemini with GEMINI_API_KEY and local history reports API-key login with empty tier without probing agy",
       (record["ready"], record["tierLabel"], record["usageStatusText"], record["authHelpText"], record["limits"], record["limitsStale"], (home() / "agy-probed").exists()),
       (True, "", "", "Signed in with an API key, which has no plan limits.", [], False, False), record)

write_json(home() / "keyring.json", {
  "auth_method": "enterprise", "id_token": ME, "tier_display_name": "Google AI Ultra",
  "token": {"access_token": "token-main", "refresh_token": "refresh-main", "expiry": iso_in(3600)},
})
record, http = agy({})
expect("API-key mode takes precedence over a leftover OAuth sign-in without probing agy",
       (record["ready"], record["usageStatusText"], record["authHelpText"], record["tierLabel"], record.get("accountName"), (home() / "agy-probed").exists()),
       (True, "", "Signed in with an API key, which has no plan limits.", "", None, False), record)

(home() / "keyring.json").unlink()
(Path(os.environ["AGY_DIR"]) / "settings.json").unlink()
record, http = agy({})
expect("GEMINI_API_KEY alone leaves local history waiting for auth",
       (record["usageStatusText"], (home() / "agy-probed").exists()), ("Waiting for auth", False), record)

(Path(os.environ["AGY_DIR"]) / "history.jsonl").unlink()
record, http = agy({})
expect("GEMINI_API_KEY alone without modelProvider gemini stays signed out",
       (record["ready"], (home() / "agy-probed").exists()), (False, False), record)
os.environ.pop("GEMINI_API_KEY", None)
PY
