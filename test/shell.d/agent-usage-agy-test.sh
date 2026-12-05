#!/bin/bash

# Antigravity collector fallback to retrieveUserQuota when
# retrieveUserQuotaSummary omits the Gemini group (as Google AI Ultra does).

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
import sqlite3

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
omp_payload = json.dumps({"reports": [{"provider": "google-antigravity", "metadata": {"email": "me@example.com"}, "limits": [
  {"label": "Gemini Models", "window": {"id": "weekly", "resetsAt": reset_week}, "amount": {"usedFraction": 0.4}},
]}]})


def omp_signin():
  omp_db = home() / ".omp" / "agent" / "agent.db"
  omp_db.parent.mkdir(parents=True, exist_ok=True)
  conn = sqlite3.connect(omp_db)
  conn.execute("CREATE TABLE auth_credentials (provider TEXT, credential_type TEXT, disabled_cause TEXT, data TEXT)")
  conn.execute("INSERT INTO auth_credentials VALUES ('google-antigravity', 'oauth', NULL, ?)", (json.dumps({
    "type": "oauth", "access": "omp-lapsed", "refresh": "omp-refresh", "expires": 1, "email": "me@example.com",
  }),))
  conn.commit()
  conn.close()
  omp_bin = home() / "bin" / "omp"
  omp_bin.write_text(f"#!/bin/bash\nprintf '%s\\n' '{omp_payload}'\n")
  omp_bin.chmod(0o755)


omp_signin()
agy_bin.write_text('#!/bin/bash\nprintf "garbage"\nexit 1\n')
agy_bin.chmod(0o755)
record, http = agy({})
expect("local agy failure falls back to omp usage when a lapsed omp sign-in is available",
       ([(w["title"], round(w["percent"], 2), w["resetsAt"]) for w in record["limits"]], record["limitsStale"]),
       ([("Weekly", 0.4, reset_week)], False), record)

# A sign-in in a locked keyring is left alone, since secret-tool would put the
# keyring's unlock prompt on screen: it doesn't run and Google isn't asked. On
# a machine agy has run on, the record shows and the panel retries until the
# keyring is unlocked; anywhere else nothing shows and nothing retries.
machine(agy_script='#!/bin/bash\necho run >>"$HOME/agy.log"\n')
(home() / "bin" / "secret-tool").write_text('#!/bin/bash\necho run >>"$HOME/secret-tool.log"\n')
busctl = home() / "bin" / "busctl"
busctl.write_text("#!/bin/bash\n[[ $* == *'SearchItems a{ss} 2 service gemini username antigravity' ]] || exit 1\n"
                  "echo '{\"type\":\"aoao\",\"data\":[[],[\"/org/freedesktop/secrets/collection/login/3\"]]}'\n")
busctl.chmod(0o755)
record, _ = agy({})
expect("a locked keyring on a machine agy never ran on shows nothing and retries nothing",
       [record["ready"], record["retryAdvised"]], [False, False], record)
(home() / "agy").mkdir()
record, http = agy({})
expect("a locked sign-in runs no secret-tool, asks Google nothing, and retries",
       [(home() / "secret-tool.log").exists(), http.requests, record["ready"],
        record["usageStatusText"], record["retryAdvised"], "keyring" in record["authHelpText"]],
       [False, [], True, "Gemini limits unavailable", True, True], record)

# Another harness's sign-in that can't answer doesn't end the wait.
write_json(home() / ".pi" / "agent" / "auth.json",
           {"google-antigravity": {"type": "oauth", "access": "pi-token", "refresh": "r", "expires": 1, "email": "me@example.com"}})
record, http = agy({})
expect("a locked sign-in keeps retrying behind a lapsed pi sign-in",
       [http.requests, record["usageStatusText"], record["retryAdvised"]], [[], "Limits paused", True], record)
(home() / ".pi" / "agent" / "auth.json").unlink()

# agy itself unlocks the login collection before it looks, as gh does, so
# with only its sign-in file found and that collection locked, it doesn't run
# and its file token isn't asked of Google either. The file still names the
# account, so the limits agy gave last show stale meanwhile.
def default_collection(state):
  busctl.write_text("#!/bin/bash\n[[ $* == *SearchItems* ]] && echo '{\"type\":\"aoao\",\"data\":[[],[]]}'\n"
                    f"[[ $* == *'aliases/default org.freedesktop.Secret.Collection Locked' ]] && echo 'b {state}'\ntrue\n")


write_json(home() / "agy" / "antigravity-oauth-token",
           {"token": {"access_token": "file-token", "refresh_token": "r", "expiry": iso_in(3600)}})
agy_bin = home() / "bin" / "agy"
agy_bin.write_text(f"#!/bin/bash\nprintf '%s\\n' '{agy_payload}'\n")
default_collection("false")
agy({})
agy_bin.write_text('#!/bin/bash\necho run >>"$HOME/agy.log"\n')
default_collection("true")
record, http = agy({})
expect("a locked login collection keeps agy from running beside its sign-in file, its kept limits shown stale",
       [(home() / "agy.log").exists(), http.requests, record["retryAdvised"], "keyring" in record["authHelpText"],
        len(record["limits"]), record["limitsStale"], record["usageStatusText"]],
       [False, [], True, True, 3, True, ""], record)

# A lapsed pi sign-in can't answer, and agy's sign-in is the one that will
# once the keyring is unlocked, so agy's kept limits and keyring help show.
write_json(home() / ".pi" / "agent" / "auth.json",
           {"google-antigravity": {"type": "oauth", "access": "pi-token", "refresh": "r-pi", "expires": 1, "email": "other@example.com"}})
record, http = agy({})
expect("a lapsed pi sign-in doesn't hide a locked agy sign-in's kept limits",
       [http.requests, record["retryAdvised"], "keyring" in record["authHelpText"],
        len(record["limits"]), record["limitsStale"], record["usageStatusText"]],
       [[], True, True, 3, True, ""], record)
(home() / ".pi" / "agent" / "auth.json").unlink()

# A lapsed omp sign-in still renews and answers while agy waits on the keyring.
omp_signin()
record, http = agy({})
expect("a lapsed omp sign-in answers while agy waits on the keyring",
       ([(w["title"], round(w["percent"], 2)) for w in record["limits"]], record["limitsStale"], record["retryAdvised"], http.requests),
       ([("Weekly", 0.4)], False, False, []), record)
PY
