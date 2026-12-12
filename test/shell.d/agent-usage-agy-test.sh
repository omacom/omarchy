#!/bin/bash

# Antigravity collector fallback to retrieveUserQuota when
# retrieveUserQuotaSummary omits the Gemini group (as Google AI Ultra does).

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

TIER = "v1internal:loadCodeAssist"
SUMMARY = "v1internal:retrieveUserQuotaSummary"
QUOTA = "v1internal:retrieveUserQuota"
ME = jwt({"email": "me@example.com"})


def machine(agy_script=None, expiry=None):
  sandbox()
  stub = home() / "bin" / "secret-tool"
  stub.parent.mkdir(parents=True, exist_ok=True)
  stub.write_text('#!/bin/bash\n/usr/bin/cat "$HOME/keyring.json" 2>/dev/null\n')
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


# Ultra summary has only Claude/GPT; fallback reads Gemini's 5-hour bucket from
# retrieveUserQuota and ignores Claude/GPT and tab_* entries.
machine()
reset_early = iso_in(2 * 3600)
reset_late = iso_in(4 * 3600)
record, http = agy({
  TIER: {"paidTier": {"id": "g1-ultra-tier", "name": "Google AI Ultra"}, "cloudaicompanionProject": "aicode-consumers"},
  SUMMARY: {"groups": [{"displayName": "Claude and GPT models", "buckets": [
    {"bucketId": "3p-5h", "window": "5h", "remainingFraction": 1.0},
    {"bucketId": "3p-weekly", "window": "weekly", "remainingFraction": 0.9},
  ]}]},
  QUOTA: {"buckets": [
    {"modelId": "claude-opus-5-5-high", "remainingFraction": 0.2, "resetTime": reset_early},
    {"modelId": "tab_flash_lite_preview", "remainingFraction": 0.1, "resetTime": reset_early},
    {"modelId": "gemini-2.5-flash", "remainingFraction": 0.93, "resetTime": reset_late},
    {"modelId": "gemini-4-hydrogen-sonar", "remainingFraction": 0.85, "resetTime": reset_early},
    {"modelId": "models/gemini-2.5-pro", "remainingFraction": 0.85, "resetTime": reset_late},
  ]},
})
expect("Ultra falls back to retrieveUserQuota for Gemini and puts Session ahead of scoped 3P limits",
       [(w["title"], round(w["percent"], 2), w["resetsAt"]) for w in record["limits"]],
       [("Session", 0.15, reset_early), ("Claude/GPT Weekly", 0.1, "")], record)
expect("fallback sends the project from loadCodeAssist",
       [json.loads(r["data"]) for r in http.requests if r["url"].endswith(QUOTA)],
       [{"project": "aicode-consumers"}], http.requests)

# A transient 500 on retrieveUserQuota preserves the cached Gemini limit as
# stale rather than overwriting it with empty limits.
record, _ = agy({
  TIER: {"paidTier": {"id": "g1-ultra-tier", "name": "Google AI Ultra"}},
  SUMMARY: {"groups": [{"displayName": "Claude and GPT models", "buckets": [{"window": "5h", "remainingFraction": 1.0}]}]},
  QUOTA: 500,
})
expect("transient 500 on retrieveUserQuota keeps cached limits stale",
       (record["limitsStale"], [round(w["percent"], 2) for w in record["limits"]]),
       (True, [0.15, 0.1]), record)

# An untouched Gemini bucket (0% used) drops Google's rolling now+5h reset.
machine()
record, _ = agy({
  TIER: {"paidTier": {"id": "g1-ultra-tier", "name": "Google AI Ultra"}},
  SUMMARY: {"groups": [{"displayName": "Claude and GPT models", "buckets": [{"window": "5h", "remainingFraction": 1.0}]}]},
  QUOTA: {"buckets": [{"modelId": "gemini-3-flash", "remainingFraction": 1.0, "resetTime": iso_in(5 * 3600)}]},
})
expect("untouched Gemini fallback bucket omits synthetic reset time",
       [(w["title"], w["percent"], w["resetsAt"]) for w in record["limits"]],
       [("Session", 0.0, "")], record)

# When retrieveUserQuotaSummary already carries a Gemini group, retrieveUserQuota
# is never called.
machine()
record, http = agy({
  TIER: {"paidTier": {"id": "g1-pro-tier", "name": "Google AI Pro"}},
  SUMMARY: {"groups": [{"displayName": "Gemini Models", "buckets": [{"window": "5h", "remainingFraction": 0.75, "resetTime": reset_early}]}]},
})
expect("summary with Gemini group does not call retrieveUserQuota",
       ([w["percent"] for w in record["limits"]], [r["url"] for r in http.requests if r["url"].endswith(QUOTA)]),
       ([0.25], []), record)

# A 404 on retrieveUserQuota degrades cleanly to the summary's limits instead of
# failing the whole check.
machine()
record, _ = agy({
  TIER: {"paidTier": {"id": "g1-ultra-tier", "name": "Google AI Ultra"}},
  SUMMARY: {"groups": [{"displayName": "Claude and GPT models", "buckets": [{"window": "5h", "remainingFraction": 1.0}]}]},
  QUOTA: 404,
})
expect("404 on retrieveUserQuota degrades cleanly to summary limits",
       [record["tierLabel"], record["limits"], record["usageStatusText"]],
       ["Ultra", [], ""], record)

# When the official agy CLI is installed, limits come from `agy -p /usage`
# without making direct HTTP calls to Google's private API, even if the cached
# access token has lapsed; epoch-0 reset times are dropped.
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

# An auth failure from agy CLI keeps cached limits stale and never falls back
# to calling Google's private API directly with agy's OAuth token.
agy_bin = home() / "bin" / "agy"
agy_bin.write_text('#!/bin/bash\nprintf \'{"status":"ERROR","error":"unauthenticated: please sign in"}\'\nexit 1\n')
agy_bin.chmod(0o755)
record, http = agy({TIER: {}, SUMMARY: {}})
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

# A local agy CLI failure still lets a lapsed omp sign-in renew and answer.
import sqlite3
omp_db = home() / ".omp" / "agent" / "agent.db"
omp_db.parent.mkdir(parents=True, exist_ok=True)
conn = sqlite3.connect(omp_db)
conn.execute("CREATE TABLE auth_credentials (provider TEXT, credential_type TEXT, disabled_cause TEXT, data TEXT)")
conn.execute("INSERT INTO auth_credentials VALUES ('google-antigravity', 'oauth', NULL, ?)", (json.dumps({
  "type": "oauth", "access": "omp-lapsed", "refresh": "omp-refresh", "expires": 1, "email": "me@example.com",
}),))
conn.commit()
conn.close()
omp_payload = json.dumps({"reports": [{"provider": "google-antigravity", "metadata": {"email": "me@example.com"}, "limits": [
  {"label": "Gemini Models", "window": {"id": "weekly", "resetsAt": reset_week}, "amount": {"usedFraction": 0.4}},
]}]})
omp_bin = home() / "bin" / "omp"
omp_bin.write_text(f"#!/bin/bash\nprintf '%s\\n' '{omp_payload}'\n")
omp_bin.chmod(0o755)
agy_bin.write_text('#!/bin/bash\nprintf "garbage"\nexit 1\n')
agy_bin.chmod(0o755)
record, http = agy({})
expect("local agy failure falls back to omp usage when a lapsed omp sign-in is available",
       ([(w["title"], round(w["percent"], 2), w["resetsAt"]) for w in record["limits"]], record["limitsStale"]),
       ([("Weekly", 0.4, reset_week)], False), record)

# Multi-account agy: seated account reads newest keyring username (antigravity-unified
# over antigravity) and probes live via agy CLI while holding the accounts lock;
# parked accounts show only their last cached limits without calling Cloud Code;
# single-account registry stays unchanged.
sandbox()
os.environ.pop("AGY_DIR", None)
stub = home() / "bin" / "secret-tool"
stub.parent.mkdir(parents=True, exist_ok=True)
stub.write_text('''#!/bin/bash
cmd=$1; shift
user=""
while (( $# > 1 )); do [[ $1 == "username" ]] && user=$2; shift; done
slot="$HOME/keyring.${user:-default}"
[[ $cmd == "lookup" && -e $slot ]] && /usr/bin/cat "$slot"
''')
stub.chmod(0o755)
lock_log = home() / "agy-lock-check"
agy_bin = home() / "bin" / "agy"
agy_bin.write_text(f"""#!/bin/bash
lock="${{XDG_STATE_HOME:-$HOME/.local/state}}/omarchy/agents/accounts/.agy.lock"
if [[ -e $lock ]]; then
  if /usr/bin/flock -n -x "$lock" /usr/bin/true 2>/dev/null; then
    echo "unlocked" >"{lock_log}"
  else
    echo "locked" >"{lock_log}"
  fi
fi
printf '%s\\n' '{agy_payload}'
""")
agy_bin.chmod(0o755)
os.environ["PATH"] = str(stub.parent) + ":/usr/bin:/bin"

WORK = jwt({"sub": "sub-work", "email": "work@example.com"})
FRESH_PARKED = jwt({"sub": "sub-third", "email": "third@example.com"})
write_json(home() / "keyring.antigravity", {
  "auth_method": "consumer", "id_token": ME, "user_tier": "Google AI Free",
  "token": {"access_token": "old-main", "refresh_token": "r-main", "expiry": iso_in(600)},
})
write_json(home() / "keyring.antigravity-unified", {
  "auth_method": "consumer", "id_token": ME, "user_tier": "Google AI Ultra",
  "token": {"access_token": "fresh-main", "refresh_token": "r-main", "expiry": iso_in(3600)},
})
accounts_dir = state_home() / "omarchy" / "agents" / "accounts"
write_json(accounts_dir / "agy" / "work" / "antigravity-oauth-token", {
  "auth_method": "consumer", "id_token": WORK, "user_tier": "Google AI Pro",
  "token": {"access_token": "token-work", "refresh_token": "r-work", "expiry": iso_in(3600)},
})
write_json(accounts_dir / "agy" / "third" / "antigravity-oauth-token", {
  "auth_method": "consumer", "id_token": FRESH_PARKED, "user_tier": "Google AI Pro",
  "token": {"access_token": "token-third", "refresh_token": "r-third", "expiry": iso_in(3600)},
})

# One-account registry leaves the record in single-account shape.
registry("agy", [{"id": "main", "label": "Main", "home": "", "primary": True, "email": "me@example.com"}], active="main", threshold=95)
single, http = agy({})
expect("single-account agy registry emits unchanged single-account record and prefers antigravity-unified",
       ("accounts" in single, single["tierLabel"], single["accountName"], http.requests),
       (False, "Ultra", "me@example.com", []), single)

# Seed Work's last known limits cache (as written when Work was seated earlier).
sys.path.insert(0, str(Path(os.environ["OMARCHY_PATH"]) / "shell" / "plugins" / "agents"))
from collectors import LimitsCache
LimitsCache("agy", "work@example.com").save(
  [{"label": "Session (5-hour)", "title": "Session", "percent": 0.75, "resetsAt": reset_early}],
  tierLabel="Pro",
)

# Multi-account registry: seated uses agy CLI under lock; parked accounts use
# cached limits only and never call Google's private API.
registry("agy", [
  {"id": "main", "label": "Main", "home": "", "primary": True, "email": "me@example.com", "login": str(home() / ".gemini/antigravity-cli")},
  {"id": "work", "label": "Work", "home": str(accounts_dir / "agy" / "work"), "primary": False, "email": "work@example.com", "login": str(accounts_dir / "agy" / "work")},
  {"id": "third", "label": "Third", "home": str(accounts_dir / "agy" / "third"), "primary": False, "email": "third@example.com", "login": str(accounts_dir / "agy" / "third")},
], active="main", threshold=95)

multi, http = agy({
  TIER: {"paidTier": {"id": "g1-pro-tier", "name": "Google AI Pro"}},
  SUMMARY: {"groups": [{"displayName": "Gemini Models", "buckets": [{"window": "5h", "remainingFraction": 0.1, "resetTime": reset_early}]}]},
})
expect("parked agy accounts never call Google's private API",
       http.requests, [], http.requests)
expect("agy CLI probe runs while the accounts lock is held",
       lock_log.read_text().strip(), "locked", lock_log.read_text())
expect("multi-account agy probes seated live and reports parked accounts from cached limits marked stale",
       [(a["id"], a["active"], a["plan"], a["email"], a["stale"], a["usageStatusText"],
         round(a["limits"][0]["percent"], 2) if a["limits"] else None) for a in multi["accounts"]],
       [
         ("main", True, "Ultra", "me@example.com", False, "", 0.06),
         ("work", False, "Pro", "work@example.com", True, "Limits paused", 0.75),
         ("third", False, "Pro", "third@example.com", False, "Limits paused", None),
       ], multi)
expect("multi-account agy top-level fields describe active account and carry threshold",
       (multi["tierLabel"], multi["accountName"], round(multi["limits"][0]["percent"], 2), multi["accountSwitch"]["threshold"]),
       ("Ultra", "me@example.com", 0.06, 95), multi)

# While a login is parked mid-add with a live owner, the collector skips probing
# agy CLI and keeps the seated account's cached limits.
lock_log.unlink(missing_ok=True)
live_started = Path(f"/proc/{os.getpid()}/stat").read_text().rsplit(")", 1)[1].split()[19]
write_json(accounts_dir / "agy" / ".pending" / "login-mid" / ".omarchy-login.json", {
  "label": "Mid", "owner": os.getpid(), "started": live_started,
})
write_json(accounts_dir / "agy" / ".pending" / "login-mid" / ".omarchy-parked-login", {
  "blob": {"raw": "{}", "data": {
    "auth_method": "consumer", "id_token": ME, "user_tier": "Google AI Ultra",
    "token": {"access_token": "fresh-main", "refresh_token": "r-main", "expiry": iso_in(3600)},
  }}
})
(home() / "keyring.antigravity-unified").unlink()
(home() / "keyring.antigravity").unlink()
mid, http = agy({})
expect("collector skips agy CLI probe while a login is parked by a live owner and keeps cached limits",
       (lock_log.exists(), http.requests, mid["limitsStale"], round(mid["limits"][0]["percent"], 2), "another sign-in is in progress" in mid["authHelpText"]),
       (False, [], True, 0.06, True), mid)

# When the parked owner is dead and the live slot is still empty (e.g. a running
# session prevented reclaim), keep cached limits with a restore/quit message
# rather than claiming another sign-in is in progress.
dead_proc = subprocess.Popen(["/usr/bin/true"])
dead_proc.wait()
write_json(accounts_dir / "agy" / ".pending" / "login-mid" / ".omarchy-login.json", {
  "label": "Mid", "owner": dead_proc.pid, "started": "0",
})
dead_empty, http = agy({})
expect("dead parked owner with empty live slot shows restore message instead of sign-in in progress",
       (lock_log.exists(), http.requests, dead_empty["limitsStale"], round(dead_empty["limits"][0]["percent"], 2),
        "another sign-in is in progress" in dead_empty["authHelpText"],
        "Quit running Gemini sessions" in dead_empty["authHelpText"]),
       (False, [], True, 0.06, False, True), dead_empty)

# When the parked owner is dead and a live login is present, the dead parked
# file must not hide live limits.
write_json(home() / "keyring.antigravity-unified", {
  "auth_method": "consumer", "id_token": ME, "user_tier": "Google AI Ultra",
  "token": {"access_token": "fresh-main", "refresh_token": "r-main", "expiry": iso_in(3600)},
})
dead_live, http = agy({})
expect("dead parked owner does not hide live limits when the live slot is signed in",
       (lock_log.read_text().strip(), http.requests, dead_live["limitsStale"], dead_live["authHelpText"], round(dead_live["limits"][0]["percent"], 2)),
       ("locked", [], False, "", 0.06), dead_live)

# Single-account mode with a dead parked owner also returns live limits instead
# of treating the stale parked file as an active sign-in.
saved_reg = (accounts_dir / "agy.json").read_text()
(accounts_dir / "agy.json").unlink()
single_dead, http = agy({})
expect("single-account mode ignores dead parked owner when the live slot is signed in",
       (single_dead["limitsStale"], single_dead["authHelpText"], round(single_dead["limits"][0]["percent"], 2), http.requests),
       (False, "", 0.06, []), single_dead)
(accounts_dir / "agy.json").write_text(saved_reg)

import shutil
shutil.rmtree(accounts_dir / "agy" / ".pending")

# End-to-end omarchy-agent-usage-update writes usage/agy.json with one entry per account.
notif = home() / "bin" / "omarchy-notification-send"
notif.write_text("#!/bin/bash\n")
notif.chmod(0o755)
upd_env = {**os.environ, "PATH": f"{stub.parent}:{os.environ['OMARCHY_PATH']}/bin:/usr/bin:/bin"}
subprocess.run([f"{os.environ['OMARCHY_PATH']}/bin/omarchy-agent-usage-update", "--force", "agy"], env=upd_env, check=True)
written = json.loads((state_home() / "omarchy" / "agents" / "usage" / "agy.json").read_text())
expect("omarchy-agent-usage-update emits one agy record per account",
       [(a["id"], a["email"]) for a in written["accounts"]],
       [("main", "me@example.com"), ("work", "work@example.com"), ("third", "third@example.com")], written)
PY
