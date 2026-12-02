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
  stub.write_text('#!/bin/bash\n[[ -r "$HOME/keyring.json" ]] && printf \'%s\\n\' "$(<"$HOME/keyring.json")"\n')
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

# When agy cannot use the saved sign-in and tries to launch a browser via
# xdg-open / $BROWSER and wait for a login code, the collector blocks every
# browser launch, stops immediately without advising retries, and preserves
# cached limits as stale.
launch_log = home() / "browser-launches.log"
for spy_name in ("xdg-open", "spy-browser"):
  spy = home() / "bin" / spy_name
  spy.write_text(f"#!/bin/bash\nprintf '%s %s\\n' '{spy_name}' \"$*\" >> '{launch_log}'\n")
  spy.chmod(0o755)
agy_bin.write_text(
  f"#!{sys.executable}\n"
  "import os, subprocess, time\n"
  "subprocess.run(['xdg-open', 'https://accounts.google.com/o/oauth2/auth?client_id=test'], check=False)\n"
  "browser = os.environ.get('BROWSER')\n"
  "if browser:\n"
  "  subprocess.run([browser, 'https://accounts.google.com/o/oauth2/auth?via=browser'], check=False)\n"
  "print('Waiting for login code...', flush=True)\n"
  "time.sleep(30)\n"
)
agy_bin.chmod(0o755)
saved_display_env = {k: os.environ.get(k) for k in ("BROWSER", "DISPLAY", "WAYLAND_DISPLAY", "XDG_CURRENT_DESKTOP")}
os.environ.update(
  BROWSER=str(home() / "bin" / "spy-browser"),
  DISPLAY=":0",
  WAYLAND_DISPLAY="wayland-1",
  XDG_CURRENT_DESKTOP="Hyprland",
)
try:
  started = time.monotonic()
  record, http = agy({TIER: {}, SUMMARY: {}})
  elapsed = time.monotonic() - started
finally:
  for key, value in saved_display_env.items():
    if value is None:
      os.environ.pop(key, None)
    else:
      os.environ[key] = value
expect("agy interactive sign-in triggers zero browser launches, preserves cached limits, and advises no retry",
       (launch_log.exists(), record["usageStatusText"], record["retryAdvised"], record["limitsStale"], len(record["limits"]), http.requests, elapsed < 10),
       (False, "Sign-in expired", False, True, 3, [], True), record)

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

# Even without calling xdg-open (headless fallback) or having cached limits,
# an interactive OAuth URL / login-code wait stops immediately as Sign-in
# expired with retryAdvised false and zero browser launches.
machine(agy_script=(
  f"#!{sys.executable}\n"
  "import sys, time\n"
  "print('Open this URL to sign in: https://accounts.google.com/o/oauth2/auth', file=sys.stderr, flush=True)\n"
  "print('Enter login code:', file=sys.stderr, flush=True)\n"
  "time.sleep(30)\n"
), expiry=iso_in(-3600))
launch_log = home() / "browser-launches.log"
spy = home() / "bin" / "xdg-open"
spy.write_text(f"#!/bin/bash\nprintf '%s\\n' \"$*\" >> '{launch_log}'\n")
spy.chmod(0o755)
started = time.monotonic()
record, http = agy({})
elapsed = time.monotonic() - started
expect("headless agy login prompt without cache reports Sign-in expired with retryAdvised false",
       (launch_log.exists(), record["usageStatusText"], record["retryAdvised"], record["limits"], record["limitsStale"], elapsed < 10),
       (False, "Sign-in expired", False, [], False, True), record)

# If agy calls xdg-open and exits immediately with no auth text, the blocked
# browser launch alone classifies the probe as Sign-in expired without retry.
agy_bin = home() / "bin" / "agy"
agy_bin.write_text(
  f"#!{sys.executable}\n"
  "import subprocess, sys\n"
  "subprocess.run(['xdg-open', 'https://accounts.google.com/o/oauth2/auth'], check=False)\n"
  "sys.exit(1)\n"
)
agy_bin.chmod(0o755)
record, http = agy({})
expect("blocked xdg-open before silent non-zero exit still reports Sign-in expired without retry",
       (launch_log.exists(), record["usageStatusText"], record["retryAdvised"]),
       (False, "Sign-in expired", False), record)

# A genuine silent timeout (no browser launch, no auth prompt) still advises a
# retry as a transport failure.
agy_bin.write_text(
  f"#!{sys.executable}\n"
  "import time\n"
  "time.sleep(30)\n"
)
agy_bin.chmod(0o755)
mod = load_collector("agy")
mod.AGY_USAGE_TIMEOUT = 0.25
with FakeHttp({}) as http:
  record = run_main(mod, "--force")
expect("genuine silent agy timeout still reports Gemini limits unavailable with retryAdvised true",
       (launch_log.exists(), record["usageStatusText"], record["retryAdvised"]),
       (False, "Gemini limits unavailable", True), record)
PY
