#!/bin/bash

# Antigravity collector quota extraction, versioned CLI User-Agent, cache
# invalidation, and fallback to retrieveUserQuota when retrieveUserQuotaSummary
# omits the Gemini group (as Google AI Ultra can).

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
REAL_PATH = os.environ["PATH"]


def write_agy_stub(directory, body):
  path = directory / "agy"
  path.write_text(f"#!/bin/bash\n{body}\n")
  path.chmod(0o755)
  return path


def machine(agy_version="1.5.18"):
  sandbox()
  bin_dir = home() / "bin"
  bin_dir.mkdir(parents=True, exist_ok=True)
  secret = bin_dir / "secret-tool"
  secret.write_text('#!/bin/bash\ncat "$HOME/keyring.json" 2>/dev/null\n')
  secret.chmod(0o755)
  if agy_version is not None:
    write_agy_stub(bin_dir, f'echo "agy {agy_version}"')
  os.environ["PATH"] = f"{bin_dir}:{REAL_PATH}"
  os.environ["AGY_DIR"] = str(home() / "agy")
  write_json(home() / "keyring.json", {
    "auth_method": "consumer",
    "id_token": ME,
    "token": {"access_token": "token-main", "refresh_token": "refresh-main", "expiry": iso_in(3600)},
  })


def agy(routes):
  with FakeHttp(routes) as http:
    return collect("agy", "--force"), http


# Ultra summary has only Claude/GPT; fallback reads Gemini's 5-hour bucket from
# retrieveUserQuota and ignores Claude/GPT and tab_* entries. Both 5-hour
# windows stay titled by model family so Panel.qml renders each as its own row.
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
expect("Ultra falls back to retrieveUserQuota for Gemini and keeps both 5h rows separate",
       [(w["title"], round(w["percent"], 2), w["resetsAt"]) for w in record["limits"]],
       [("Gemini Session", 0.15, reset_early), ("Claude/GPT Session", 0.0, ""), ("Claude/GPT Weekly", 0.1, "")], record)
expect("fallback sends the project from loadCodeAssist",
       [json.loads(r["data"]) for r in http.requests if r["url"].endswith(QUOTA)],
       [{"project": "aicode-consumers"}], http.requests)
expect("loadCodeAssist carries ANTIGRAVITY ideType metadata",
       [json.loads(r["data"]) for r in http.requests if r["url"].endswith(TIER)],
       [{"metadata": {"ideType": "ANTIGRAVITY"}}], http.requests)
expect("requests carry versioned CLI User-Agent from installed agy",
       {r["headers"].get("user-agent") for r in http.requests},
       {"antigravity/cli/1.5.18 (aidev_client)"}, http.requests)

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
       [("Gemini Session", 0.0, ""), ("Claude/GPT Session", 0.0, "")], record)

# When retrieveUserQuotaSummary already carries a Gemini group, retrieveUserQuota
# is never called.
machine()
record, http = agy({
  TIER: {"paidTier": {"id": "g1-pro-tier", "name": "Google AI Pro"}},
  SUMMARY: {"groups": [{"displayName": "Gemini Models", "buckets": [{"window": "5h", "remainingFraction": 0.75, "resetTime": reset_early}]}]},
})
expect("single-group Gemini summary uses bare Session and skips retrieveUserQuota",
       ([(w["title"], w["percent"]) for w in record["limits"]], [r["url"] for r in http.requests if r["url"].endswith(QUOTA)]),
       ([("Session", 0.25)], []), record)

# A 404 on retrieveUserQuota degrades cleanly to the summary's limits instead of
# failing the whole check.
machine()
record, _ = agy({
  TIER: {"paidTier": {"id": "g1-ultra-tier", "name": "Google AI Ultra"}},
  SUMMARY: {"groups": [{"displayName": "Claude and GPT models", "buckets": [{"window": "5h", "remainingFraction": 1.0}]}]},
  QUOTA: 404,
})
expect("404 on retrieveUserQuota degrades cleanly to summary limits",
       [record["tierLabel"], [(w["title"], w["percent"]) for w in record["limits"]], record["usageStatusText"]],
       ["Ultra", [("Claude/GPT Session", 0.0)], ""], record)

# Full Pro response with Argon listed first and Claude/GPT weekly before 5h:
# Argon never stands in for Gemini Models, all five windows appear as separate
# peer rows with Session before Weekly inside each family, and retrieveUserQuota
# is not called.
machine()
record, http = agy({
  TIER: {"paidTier": {"id": "g1-pro-tier", "name": "Google AI Pro"}},
  SUMMARY: {"groups": [
    {"displayName": "Gemini 4 Argon", "buckets": [
      {"bucketId": "gemini-argon-wtu-weekly", "displayName": "Gemini 4 Argon Weekly Limit", "window": "weekly", "remainingFraction": 0.1, "resetTime": reset_late},
    ]},
    {"displayName": "Claude and GPT models", "buckets": [
      {"bucketId": "3p-weekly", "displayName": "Weekly Limit Remaining", "window": "weekly", "remainingFraction": 0.75, "resetTime": reset_late},
      {"bucketId": "3p-5h", "displayName": "Five Hour Limit Remaining", "window": "5h", "remainingFraction": 1.0},
    ]},
    {"displayName": "Gemini Models", "buckets": [
      {"bucketId": "gemini-weekly", "displayName": "Weekly Limit Remaining", "window": "weekly", "remainingFraction": 0.5, "resetTime": reset_late},
      {"bucketId": "gemini-5h", "displayName": "Five Hour Limit Remaining", "window": "5h", "remainingFraction": 0.9, "resetTime": reset_early},
    ]},
  ]},
})
expect("Pro summary separates Gemini, Argon, and Claude/GPT session and weekly rows without calling fallback",
       ([(w["title"], round(w["percent"], 2)) for w in record["limits"]], [r["url"] for r in http.requests if r["url"].endswith(QUOTA)]),
       ([("Gemini Session", 0.1), ("Gemini Weekly", 0.5), ("Argon Weekly", 0.9), ("Claude/GPT Session", 0.0), ("Claude/GPT Weekly", 0.25)], []), record)

# When 3p-5h is disabled (e.g. Claude/GPT weekly exhausted), it is omitted and
# Gemini's sole 5-hour window keeps the bare Session title.
machine()
record, _ = agy({
  TIER: {"paidTier": {"id": "g1-pro-tier", "name": "Google AI Pro"}},
  SUMMARY: {"groups": [
    {"displayName": "Gemini Models", "buckets": [
      {"bucketId": "gemini-5h", "window": "5h", "remainingFraction": 0.8},
      {"bucketId": "gemini-weekly", "window": "weekly", "remainingFraction": 0.6},
    ]},
    {"displayName": "Claude and GPT models", "buckets": [
      {"bucketId": "3p-5h", "window": "5h", "disabled": True, "remainingFraction": 0.0},
      {"bucketId": "3p-weekly", "window": "weekly", "remainingFraction": 0.0},
    ]},
  ]},
})
expect("disabled 3p-5h bucket is skipped and sole 5h window uses bare Session",
       [(w["title"], round(w["percent"], 2)) for w in record["limits"]],
       [("Session", 0.2), ("Gemini Weekly", 0.4), ("Claude/GPT Weekly", 1.0)], record)

# Versions below 1.2.8 lose Argon (or all Gemini windows below 1.2.0) and are
# floored to the default version; newer versions pass through.
machine(agy_version="1.2.7")
_, http = agy({TIER: {"paidTier": {"id": "g1-pro-tier"}}, SUMMARY: {"groups": []}})
expect("old agy below 1.2.8 is floored to DEFAULT_CLI_VERSION",
       {r["headers"].get("user-agent") for r in http.requests},
       {"antigravity/cli/1.5.18 (aidev_client)"}, http.requests)

machine(agy_version="1.6.2")
_, http = agy({TIER: {"paidTier": {"id": "g1-pro-tier"}}, SUMMARY: {"groups": []}})
expect("newer installed agy version passes through to User-Agent",
       {r["headers"].get("user-agent") for r in http.requests},
       {"antigravity/cli/1.6.2 (aidev_client)"}, http.requests)

# Lazy mise shims and wrapper launchers are never executed during background
# usage refreshes; an installed mise version is read from disk without running
# the binary.
machine(agy_version=None)
marker = home() / "launcher-ran"
lazy_dir = home() / "lazy-bin"
lazy_dir.mkdir()
write_agy_stub(lazy_dir, f'touch "{marker}"\nexec mise use -g antigravity-cli')
shim_dir = home() / ".local" / "share" / "mise" / "shims"
shim_dir.mkdir(parents=True)
write_agy_stub(shim_dir, f'touch "{marker}"\necho "1.9.0"')
install_dir = home() / ".local" / "share" / "mise" / "installs" / "antigravity-cli" / "1.5.19"
install_dir.mkdir(parents=True)
(install_dir.parent / "latest").symlink_to(install_dir)
safe_system_path = os.pathsep.join(d for d in REAL_PATH.split(os.pathsep) if d and not (Path(d) / "agy").exists())
os.environ["PATH"] = f"{home() / 'bin'}:{shim_dir}:{lazy_dir}:{safe_system_path}"
_, http = agy({TIER: {"paidTier": {"id": "g1-pro-tier"}}, SUMMARY: {"groups": []}})
check("lazy agy shims and wrappers are never executed", not marker.exists())
expect("mise install version is read from disk when only shims are on PATH",
       {r["headers"].get("user-agent") for r in http.requests},
       {"antigravity/cli/1.5.19 (aidev_client)"}, http.requests)

# Pre-fix caches (keyed without the v2 tag) are ignored so mislabeled
# Claude/GPT windows do not resurface when a refresh fails.
machine()
from collectors import LimitsCache
LimitsCache("agy", "me@example.com").save([{"label": "Session (5-hour)", "title": "Session", "percent": 0.0, "resetsAt": ""}], tierLabel="Pro")
record, _ = agy({TIER: 500})
expect("pre-fix cache entry is ignored on refresh failure",
       [record["limits"], record["limitsStale"], record["usageStatusText"]],
       [[], False, "Gemini limits unavailable"], record)
PY
