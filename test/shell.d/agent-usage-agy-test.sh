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
       [("Session", 0.15, reset_early), ("Claude/GPT Session", 0.0, ""), ("Claude/GPT Weekly", 0.1, "")], record)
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
       (True, [0.15, 0.0, 0.1]), record)

# An untouched Gemini bucket (0% used) drops Google's rolling now+5h reset.
machine()
record, _ = agy({
  TIER: {"paidTier": {"id": "g1-ultra-tier", "name": "Google AI Ultra"}},
  SUMMARY: {"groups": [{"displayName": "Claude and GPT models", "buckets": [{"window": "5h", "remainingFraction": 1.0}]}]},
  QUOTA: {"buckets": [{"modelId": "gemini-3-flash", "remainingFraction": 1.0, "resetTime": iso_in(5 * 3600)}]},
})
expect("untouched Gemini fallback bucket omits synthetic reset time",
       [(w["title"], w["percent"], w["resetsAt"]) for w in record["limits"]],
       [("Session", 0.0, ""), ("Claude/GPT Session", 0.0, "")], record)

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
  SUMMARY: {"groups": [{"displayName": "Claude and GPT models", "buckets": [
    {"window": "weekly", "remainingFraction": 1.0},
    {"window": "5h", "remainingFraction": 1.0, "disabled": True},
  ]}]},
  QUOTA: 404,
})
expect("404 leaves the full Claude/GPT allowance scoped and skips the disabled window",
       [record["tierLabel"], [(w["title"], w["percent"]) for w in record["limits"]], record["usageStatusText"]],
       ["Ultra", [("Claude/GPT Weekly", 0.0)], ""], record)

# Before first use, both Claude/GPT windows are full. Keep them scoped,
# drop the placeholder reset and ignore unreadable or unrelated windows.
full_payload = json.dumps({
  "status": "SUCCESS",
  "command": {"name": "usage", "data": {"groups": [
    {"name": "Gemini Models", "buckets": [{"window": "weekly", "remaining_fraction": 0.43}]},
    {"name": "Claude and GPT models", "buckets": [
      {"window": "5h", "remaining_fraction": 1, "reset_time": "1970-01-01T00:00:00Z"},
      {"window": "weekly", "remaining_fraction": 1},
      {"window": "5h", "remaining_fraction": "unknown"},
    ]},
    {"name": "Other models", "buckets": [{"window": "weekly", "remaining_fraction": 1}]},
  ]}},
})
machine(agy_script=f"#!/bin/bash\nprintf '%s\\n' '{full_payload}'\n")
record, http = agy({})
expect("agy CLI keeps both unused Claude/GPT windows alongside Gemini",
       ([(w["title"], w["percent"], w["resetsAt"]) for w in record["limits"]], http.requests),
       ([("Weekly", 0.57, ""), ("Claude/GPT Session", 0.0, ""), ("Claude/GPT Weekly", 0.0, "")], []), record)

# When the official agy CLI is installed, limits come from `agy -p /usage`
# without making direct HTTP calls to Google's private API, even if the cached
# access token has lapsed.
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
    ]},
  ]}},
})
machine(agy_script=f"#!/bin/bash\nprintf '%s\\n' '{agy_payload}'\n", expiry=iso_in(-3600))
record, http = agy({})
cli_limits = record["limits"]
expect("agy CLI supplies Session, Weekly, and touched Claude/GPT Weekly with zero direct HTTP calls",
       ([(w["title"], round(w["percent"], 3), w["resetsAt"]) for w in cli_limits], http.requests),
       ([("Session", 0.06, reset_early), ("Weekly", 0.52, reset_week), ("Claude/GPT Weekly", 0.815, reset_3p)], []), record)

# An auth failure from agy CLI keeps cached limits stale and never falls back
# to calling Google's private API directly with agy's OAuth token.
agy_bin = home() / "bin" / "agy"
agy_bin.write_text('#!/bin/bash\nprintf \'{"status":"ERROR","error":"unauthenticated: please sign in"}\'\nexit 1\n')
agy_bin.chmod(0o755)
record, http = agy({TIER: {}, SUMMARY: {}})
expect("agy CLI auth failure reports Sign-in expired, keeps cached limits stale, and skips direct HTTP",
       (record["usageStatusText"], record["limitsStale"], record["limits"], http.requests),
       ("Sign-in expired", True, cli_limits, []), record)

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
       (record["usageStatusText"], record["limitsStale"], record["limits"], record["retryAdvised"]),
       ("Sign-in expired", True, cli_limits, False), record)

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
       (record["limitsStale"], record["limits"], record["retryAdvised"], http.requests),
       (True, cli_limits, False, []), record)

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
# parked accounts probe live in an isolated temporary HOME with file-only token
# storage and persist refreshed tokens back without touching the seated login;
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

probe_log = home() / "agy-probes.jsonl"
agy_bin = home() / "bin" / "agy"
agy_bin.write_text('''#!/usr/bin/python3
import fcntl, json, os, shutil, stat
from pathlib import Path

log_path = Path(os.environ["TEST_AGY_LOG"])
real_home = Path(os.environ["TEST_AGY_REAL_HOME"])
state_dir = Path(os.environ.get("XDG_STATE_HOME") or (real_home / ".local" / "state"))
lock_path = state_dir / "omarchy" / "agents" / "accounts" / ".agy.lock"
lock_state = "missing"
if lock_path.exists():
  with lock_path.open("a") as handle:
    try:
      fcntl.flock(handle, fcntl.LOCK_SH | fcntl.LOCK_NB)
      fcntl.flock(handle, fcntl.LOCK_UN)
      lock_state = "unlocked"
    except BlockingIOError:
      lock_state = "locked"

probe_home = Path(os.environ.get("HOME", ""))
token_file = probe_home / ".gemini" / "antigravity-cli" / "antigravity-oauth-token"
files_in_home = sorted(
  str(p.relative_to(probe_home))
  for p in probe_home.rglob("*")
  if p.is_file()
) if probe_home != real_home and probe_home.is_dir() else []

token_data = None
token_mode = None
if token_file.is_file():
  token_mode = stat.S_IMODE(token_file.stat().st_mode)
  try:
    token_data = json.loads(token_file.read_text())
  except ValueError:
    token_data = None

access = ""
if isinstance(token_data, dict):
  nested = token_data.get("token") if isinstance(token_data.get("token"), dict) else {}
  access = str(nested.get("access_token") or token_data.get("access_token") or "")

xdg_open = shutil.which("xdg-open")
with log_path.open("a") as out:
  out.write(json.dumps({
    "home": str(probe_home),
    "isRealHome": probe_home == real_home,
    "forceFile": os.environ.get("AGY_CLI_FORCE_FILE_TOKEN_STORAGE"),
    "dbus": os.environ.get("DBUS_SESSION_BUS_ADDRESS"),
    "hasAgyDir": "AGY_DIR" in os.environ,
    "lock": lock_state,
    "filesInHome": files_in_home,
    "tokenMode": oct(token_mode) if token_mode is not None else None,
    "access": access,
    "xdgTarget": os.path.realpath(xdg_open) if xdg_open else "",
  }) + "\\n")

refresh_map = json.loads(os.environ.get("TEST_AGY_REFRESH", "{}"))
if probe_home != real_home and access in refresh_map and token_file.is_file():
  replacement = refresh_map[access]
  token_file.write_text(replacement if isinstance(replacement, str) else json.dumps(replacement))

payloads = json.loads(os.environ["TEST_AGY_PAYLOADS"])
key = "seated" if probe_home == real_home else access
print(json.dumps(payloads.get(key) or payloads["seated"]))
''')
agy_bin.chmod(0o755)
os.environ["PATH"] = str(stub.parent) + ":/usr/bin:/bin"

work_payload = {
  "status": "SUCCESS",
  "command": {"name": "usage", "data": {"groups": [
    {"name": "Gemini Models", "buckets": [
      {"id": "gemini-5h", "name": "Five Hour Limit Remaining", "window": "5h", "remaining_fraction": 0.65, "reset_time": reset_early},
    ]},
  ]}},
}
third_payload = {
  "status": "SUCCESS",
  "command": {"name": "usage", "data": {"groups": [
    {"name": "Gemini Models", "buckets": [
      {"id": "gemini-5h", "name": "Five Hour Limit Remaining", "window": "5h", "remaining_fraction": 0.38, "reset_time": reset_early},
    ]},
  ]}},
}
os.environ["TEST_AGY_LOG"] = str(probe_log)
os.environ["TEST_AGY_REAL_HOME"] = str(home())
os.environ["TEST_AGY_PAYLOADS"] = json.dumps({
  "seated": json.loads(agy_payload),
  "token-work": work_payload,
  "token-work-refreshed": work_payload,
  "token-third": third_payload,
})
os.environ["TEST_AGY_REFRESH"] = "{}"
os.environ["DBUS_SESSION_BUS_ADDRESS"] = "unix:path=/tmp/omarchy-test-dbus"

def read_probes():
  if not probe_log.exists():
    return []
  return [json.loads(line) for line in probe_log.read_text().splitlines() if line.strip()]

WORK = jwt({"sub": "sub-work", "email": "work@example.com"})
FRESH_PARKED = jwt({"sub": "sub-third", "email": "third@example.com"})
seated_dir = home() / ".gemini" / "antigravity-cli"
custom_agy_dir = home() / "custom-agy"
os.environ["AGY_DIR"] = str(custom_agy_dir)
seated_old_data = {
  "auth_method": "consumer", "id_token": ME, "user_tier": "Google AI Free",
  "token": {"access_token": "old-main", "refresh_token": "r-main", "expiry": iso_in(600)},
}
seated_new_data = {
  "auth_method": "consumer", "id_token": ME, "user_tier": "Google AI Ultra",
  "token": {"access_token": "fresh-main", "refresh_token": "r-main", "expiry": iso_in(3600)},
}
write_json(home() / "keyring.antigravity", seated_old_data)
write_json(home() / "keyring.antigravity-unified", seated_new_data)
write_json(seated_dir / "antigravity-oauth-token", seated_new_data)
(seated_dir / "antigravity-oauth-token").chmod(0o600)

accounts_dir = state_home() / "omarchy" / "agents" / "accounts"
work_token_path = accounts_dir / "agy" / "work" / "antigravity-oauth-token"
third_token_path = accounts_dir / "agy" / "third" / "antigravity-oauth-token"
write_json(work_token_path, {
  "auth_method": "consumer", "id_token": WORK, "user_tier": "Google AI Pro",
  "token": {"access_token": "token-work", "refresh_token": "r-work", "expiry": iso_in(-60)},
})
work_token_path.chmod(0o600)
write_json(third_token_path, {
  "auth_method": "consumer", "id_token": FRESH_PARKED, "user_tier": "Google AI Pro",
  "token": {"access_token": "token-third", "refresh_token": "r-third", "expiry": iso_in(3600)},
})
third_token_path.chmod(0o600)

# One-account registry leaves the record in single-account shape.
registry("agy", [{"id": "main", "label": "Main", "home": "", "primary": True, "email": "me@example.com"}], active="main", threshold=95)
single, http = agy({})
expect("single-account agy registry emits unchanged single-account record and prefers antigravity-unified",
       ("accounts" in single, single["tierLabel"], single["accountName"], http.requests),
       (False, "Ultra", "me@example.com", []), single)

# Seed Work's old limits cache to verify the live parked probe replaces it.
sys.path.insert(0, str(Path(os.environ["OMARCHY_PATH"]) / "shell" / "plugins" / "agents"))
from collectors import LimitsCache
LimitsCache("agy", "work@example.com").save(
  [{"label": "Session (5-hour)", "title": "Session", "percent": 0.75, "resetsAt": reset_early}],
  tierLabel="Pro",
)

# Multi-account registry: seated and parked accounts all probe live through
# `agy -p /usage` under lock without calling Google's private API; parked probes
# use an isolated temp HOME with only that account's token file (0600),
# AGY_CLI_FORCE_FILE_TOKEN_STORAGE=1, and no DBUS_SESSION_BUS_ADDRESS or AGY_DIR.
# A refreshed parked token is persisted atomically at 0600 without touching the
# seated token or keyring; an invalid token write is ignored.
probe_log.unlink(missing_ok=True)
work_refreshed_blob = {
  "auth_method": "consumer", "id_token": WORK, "user_tier": "Google AI Ultra",
  "token": {"access_token": "token-work-refreshed", "refresh_token": "r-work-2", "expiry": iso_in(7200)},
}
os.environ["TEST_AGY_REFRESH"] = json.dumps({
  "token-work": work_refreshed_blob,
  "token-third": "{}",
})
seated_keyring_before = (home() / "keyring.antigravity-unified").read_bytes()
seated_legacy_before = (home() / "keyring.antigravity").read_bytes()
seated_file_before = (seated_dir / "antigravity-oauth-token").read_bytes()
third_before = third_token_path.read_bytes()

registry("agy", [
  {"id": "main", "label": "Main", "home": "", "primary": True, "email": "me@example.com", "login": str(seated_dir)},
  {"id": "work", "label": "Work", "home": str(accounts_dir / "agy" / "work"), "primary": False, "email": "work@example.com", "login": str(accounts_dir / "agy" / "work")},
  {"id": "third", "label": "Third", "home": str(accounts_dir / "agy" / "third"), "primary": False, "email": "third@example.com", "login": str(accounts_dir / "agy" / "third")},
  {"id": "signedout", "label": "SignedOut", "home": str(accounts_dir / "agy" / "signedout"), "primary": False, "email": "out@example.com", "login": str(accounts_dir / "agy" / "signedout")},
], active="main", threshold=95)

multi, http = agy({
  TIER: {"paidTier": {"id": "g1-pro-tier", "name": "Google AI Pro"}},
  SUMMARY: {"groups": [{"displayName": "Gemini Models", "buckets": [{"window": "5h", "remainingFraction": 0.1, "resetTime": reset_early}]}]},
})
probes = read_probes()
expect("parked agy accounts never call Google's private API",
       http.requests, [], http.requests)
expect("seated and parked agy probes all hold the accounts lock and shim xdg-open",
       [(p["isRealHome"], p["lock"], p["xdgTarget"]) for p in probes],
       [(True, "locked", "/usr/bin/true"), (False, "locked", "/usr/bin/true"), (False, "locked", "/usr/bin/true")], probes)
expect("seated probe keeps normal env while parked probes isolate HOME, force file storage, disable D-Bus, and strip AGY_DIR",
       [(p["isRealHome"], p["forceFile"], p["dbus"], p["hasAgyDir"], p["filesInHome"], p["tokenMode"], p["access"]) for p in probes],
       [
         (True, None, "unix:path=/tmp/omarchy-test-dbus", True, [], "0o600", "fresh-main"),
         (False, "1", "disabled:", False, [".gemini/antigravity-cli/antigravity-oauth-token"], "0o600", "token-work"),
         (False, "1", "disabled:", False, [".gemini/antigravity-cli/antigravity-oauth-token"], "0o600", "token-third"),
       ], probes)
expect("multi-account agy probes seated and parked accounts live and keeps signed-out parked accounts waiting for auth",
       [(a["id"], a["active"], a["plan"], a["email"], a["stale"], a["usageStatusText"],
         round(a["limits"][0]["percent"], 2) if a["limits"] else None) for a in multi["accounts"]],
       [
         ("main", True, "Ultra", "me@example.com", False, "", 0.06),
         ("work", False, "Ultra", "work@example.com", False, "", 0.35),
         ("third", False, "Pro", "third@example.com", False, "", 0.62),
         ("signedout", False, "", "out@example.com", False, "Waiting for auth", None),
       ], multi)
expect("multi-account agy top-level fields describe active account and carry threshold",
       (multi["tierLabel"], multi["accountName"], round(multi["limits"][0]["percent"], 2), multi["accountSwitch"]["threshold"]),
       ("Ultra", "me@example.com", 0.06, 95), multi)
expect("refreshed parked token is persisted with mode 0600 and ignores invalid writes without touching seated credentials",
       (
         json.loads(work_token_path.read_text()),
         oct(work_token_path.stat().st_mode & 0o777),
         third_token_path.read_bytes() == third_before,
         (home() / "keyring.antigravity-unified").read_bytes() == seated_keyring_before,
         (home() / "keyring.antigravity").read_bytes() == seated_legacy_before,
         (seated_dir / "antigravity-oauth-token").read_bytes() == seated_file_before,
       ),
       (work_refreshed_blob, "0o600", True, True, True, True), work_token_path.read_text())

# Without --force, LimitsCache freshness skips re-probing seated and parked accounts.
os.environ["TEST_AGY_REFRESH"] = "{}"
probe_log.unlink(missing_ok=True)
cached = collect("agy")
expect("fresh LimitsCache skips agy CLI probes for seated and parked accounts when --force is absent",
       (read_probes(), [(a["id"], a["stale"], round(a["limits"][0]["percent"], 2) if a["limits"] else None) for a in cached["accounts"]]),
       ([], [("main", False, 0.06), ("work", False, 0.35), ("third", False, 0.62), ("signedout", False, None)]), cached)

# Multi-account mode ignores AGY_DIR even with file-only seated storage and a
# newer decoy token under AGY_DIR.
decoy_token_path = custom_agy_dir / "antigravity-oauth-token"
write_json(decoy_token_path, {
  "auth_method": "consumer",
  "id_token": jwt({"sub": "sub-wrong", "email": "wrong@example.com"}),
  "user_tier": "Google AI Free",
  "token": {"access_token": "token-wrong", "refresh_token": "r-wrong", "expiry": iso_in(86400)},
})
(home() / "keyring.antigravity-unified").unlink()
(home() / "keyring.antigravity").unlink()
probe_log.unlink(missing_ok=True)
multi_file, http = agy({})
main_file_row = next(a for a in multi_file["accounts"] if a["id"] == "main")
expect("multi-account file-only seated account reads ~/.gemini/antigravity-cli and ignores AGY_DIR",
       (
         http.requests,
         any(p["isRealHome"] for p in read_probes()),
         multi_file["accountName"],
         multi_file["tierLabel"],
         main_file_row["email"],
         main_file_row["plan"],
         main_file_row["stale"],
         round(main_file_row["limits"][0]["percent"], 2) if main_file_row["limits"] else None,
       ),
       ([], True, "me@example.com", "Ultra", "me@example.com", "Ultra", False, 0.06),
       multi_file)
decoy_token_path.unlink()
write_json(home() / "keyring.antigravity", seated_old_data)
write_json(home() / "keyring.antigravity-unified", seated_new_data)

# Keep three signed-in accounts for pending-login and update checks below.
registry("agy", [
  {"id": "main", "label": "Main", "home": "", "primary": True, "email": "me@example.com", "login": str(seated_dir)},
  {"id": "work", "label": "Work", "home": str(accounts_dir / "agy" / "work"), "primary": False, "email": "work@example.com", "login": str(accounts_dir / "agy" / "work")},
  {"id": "third", "label": "Third", "home": str(accounts_dir / "agy" / "third"), "primary": False, "email": "third@example.com", "login": str(accounts_dir / "agy" / "third")},
], active="main", threshold=95)

# While a login is parked mid-add with a live owner, the collector skips probing
# the seated account in the live slot and keeps its cached limits.
probe_log.unlink(missing_ok=True)
live_started = Path(f"/proc/{os.getpid()}/stat").read_text().rsplit(")", 1)[1].split()[19]
write_json(accounts_dir / "agy" / ".pending" / "login-mid" / ".omarchy-login.json", {
  "label": "Mid", "owner": os.getpid(), "started": live_started,
})
write_json(accounts_dir / "agy" / ".pending" / "login-mid" / ".omarchy-parked-login", {
  "blob": {"raw": "{}", "data": seated_new_data}
})
(home() / "keyring.antigravity-unified").unlink()
(home() / "keyring.antigravity").unlink()
(seated_dir / "antigravity-oauth-token").unlink()
mid, http = agy({})
mid_probes = read_probes()
expect("collector skips seated agy CLI probe while a login is parked by a live owner and keeps cached limits",
       (any(p["isRealHome"] for p in mid_probes), http.requests, mid["limitsStale"], round(mid["limits"][0]["percent"], 2), "another sign-in is in progress" in mid["authHelpText"]),
       (False, [], True, 0.06, True), mid)

# When the live slot already holds the newly signed-in account before capture()
# restores the previous seated account, the seated row still shows the parked
# account's email, tier, and cached limits instead of the new account.
probe_log.unlink(missing_ok=True)
NEW_SIGNIN = jwt({"sub": "sub-new", "email": "new@example.com"})
new_live_data = {
  "auth_method": "consumer", "id_token": NEW_SIGNIN, "user_tier": "Google AI Free",
  "token": {"access_token": "token-new", "refresh_token": "r-new", "expiry": iso_in(3600)},
}
LimitsCache("agy", "new@example.com").save(
  [{"label": "Session (5-hour)", "title": "Session", "percent": 0.88, "resetsAt": reset_early}],
  tierLabel="Free",
)
write_json(home() / "keyring.antigravity-unified", new_live_data)
write_json(seated_dir / "antigravity-oauth-token", new_live_data)
mid_overlap, http = agy({})
mid_overlap_probes = read_probes()
main_row = next(a for a in mid_overlap["accounts"] if a["id"] == "main")
expect("active parked login prefers parked_entry over new live entry during sign-in overlap",
       (
         any(p["isRealHome"] for p in mid_overlap_probes),
         http.requests,
         mid_overlap["accountName"],
         mid_overlap["tierLabel"],
         round(mid_overlap["limits"][0]["percent"], 2),
         main_row["email"],
         main_row["plan"],
         round(main_row["limits"][0]["percent"], 2),
         main_row["usageStatusText"],
         "another sign-in is in progress" in main_row["authHelpText"],
       ),
       (False, [], "me@example.com", "Ultra", 0.06, "me@example.com", "Ultra", 0.06, "Limits paused", True),
       mid_overlap)
(home() / "keyring.antigravity-unified").unlink()
(seated_dir / "antigravity-oauth-token").unlink()

# When the parked owner is dead and the live slot is still empty (e.g. a running
# session prevented reclaim), keep cached limits with a restore/quit message
# rather than claiming another sign-in is in progress.
probe_log.unlink(missing_ok=True)
dead_proc = subprocess.Popen(["/usr/bin/true"])
dead_proc.wait()
write_json(accounts_dir / "agy" / ".pending" / "login-mid" / ".omarchy-login.json", {
  "label": "Mid", "owner": dead_proc.pid, "started": "0",
})
dead_empty, http = agy({})
dead_empty_probes = read_probes()
expect("dead parked owner with empty live slot shows restore message instead of sign-in in progress",
       (any(p["isRealHome"] for p in dead_empty_probes), http.requests, dead_empty["limitsStale"], round(dead_empty["limits"][0]["percent"], 2),
        "another sign-in is in progress" in dead_empty["authHelpText"],
        "Quit running Gemini sessions" in dead_empty["authHelpText"]),
       (False, [], True, 0.06, False, True), dead_empty)

# When the parked owner is dead and a live login is present, the dead parked
# file must not hide live limits.
probe_log.unlink(missing_ok=True)
write_json(home() / "keyring.antigravity-unified", seated_new_data)
dead_live, http = agy({})
dead_live_probes = read_probes()
expect("dead parked owner does not hide live limits when the live slot is signed in",
       (any(p["isRealHome"] and p["lock"] == "locked" for p in dead_live_probes), http.requests, dead_live["limitsStale"], dead_live["authHelpText"], round(dead_live["limits"][0]["percent"], 2)),
       (True, [], False, "", 0.06), dead_live)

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
expect("omarchy-agent-usage-update emits one agy record per account with live limits",
       [(a["id"], a["email"], a["stale"], round(a["limits"][0]["percent"], 2)) for a in written["accounts"]],
       [("main", "me@example.com", False, 0.06), ("work", "work@example.com", False, 0.35), ("third", "third@example.com", False, 0.62)], written)
PY
