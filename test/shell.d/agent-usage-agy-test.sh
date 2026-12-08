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
import shlex
import signal
import subprocess
from unittest.mock import patch

def detached_child_script(pid_file, body):
  pid_tmp = pid_file.with_suffix(".tmp")
  code = (
    "import os, signal, time; "
    "signal.signal(signal.SIGTERM, signal.SIG_IGN); "
    "dn = os.open(os.devnull, os.O_RDWR); "
    "[os.dup2(dn, fd) for fd in (0, 1, 2)]; os.close(dn); "
    f"f = open({str(pid_tmp)!r}, 'w'); f.write(f'{{os.getpid()}}\\n'); f.close(); "
    f"os.replace({str(pid_tmp)!r}, {str(pid_file)!r}); "
    "time.sleep(60)"
  )
  return (
    f"#!/bin/bash\n"
    f"{shlex.quote(sys.executable)} -c {shlex.quote(code)} &\n"
    f"while [[ ! -s {shlex.quote(str(pid_file))} ]]; do /usr/bin/sleep 0.01; done\n"
    f"{body}"
  )

def coordinated_timeout(ready_file):
  orig_popen = subprocess.Popen
  def start(*args, **kwargs):
    proc = orig_popen(*args, **kwargs)
    cmd = args[0] if args else kwargs.get("args", ())
    if not cmd or Path(cmd[0]).name != "agy":
      return proc
    orig_communicate = proc.communicate
    waited = False
    def communicate(input=None, timeout=None):
      nonlocal waited
      if not waited and timeout is not None:
        waited = True
        deadline = time.monotonic() + 10
        while not ready_file.exists():
          if time.monotonic() >= deadline:
            raise AssertionError(f"probe did not signal readiness: {ready_file}")
          time.sleep(0.01)
        return orig_communicate(input=input, timeout=0.05)
      return orig_communicate(input=input, timeout=timeout)
    proc.communicate = communicate
    return proc
  return patch.object(subprocess, "Popen", side_effect=start)

def process_gone(pid_file):
  pid = int(pid_file.read_text().strip())
  stat_path = Path(f"/proc/{pid}/stat")
  try:
    for _ in range(500):
      try:
        os.kill(pid, 0)
      except ProcessLookupError:
        return True
      if stat_path.exists():
        fields = stat_path.read_text(errors="ignore").rsplit(")", 1)[-1].split()
        if fields and fields[0] == "Z":
          return True
      time.sleep(0.01)
    return False
  finally:
    try:
      os.kill(pid, signal.SIGKILL)
    except OSError:
      pass

browser = home() / "bin" / "xdg-open"
browser.write_text('#!/bin/bash\n: > "$HOME/browser-opened"\n')
browser.chmod(0o755)

auth_ready = home() / "auth-ready"
agy_bin.write_text(
  "#!/bin/bash\n"
  "xdg-open 'https://example.test/'\n"
  "printf 'Authentication required. Please visit the URL to log in:\\n' >&2\n"
  ": > \"$HOME/auth-ready.tmp\" && /usr/bin/mv \"$HOME/auth-ready.tmp\" \"$HOME/auth-ready\"\n"
  "exec /usr/bin/sleep 60\n"
)
agy_bin.chmod(0o755)
with coordinated_timeout(auth_ready), FakeHttp({}) as http:
  record = collect("agy", "--force")
check("the background agy probe does not hand the sign-in URL to the browser",
      not (home() / "browser-opened").exists())
expect("an agy sign-in prompt at the deadline keeps stale limits without scheduling a retry",
       (record["usageStatusText"], record["limitsStale"], len(record["limits"]), record["retryAdvised"], http.requests),
       ("Sign-in expired", True, 3, False, []), record)

timeout_pid = home() / "timeout-mcp.pid"
agy_bin.write_text(detached_child_script(timeout_pid, "exec /usr/bin/sleep 60\n"))
agy_bin.chmod(0o755)
with coordinated_timeout(timeout_pid), FakeHttp({}) as http:
  record = collect("agy", "--force")
expect("a silent agy timeout still schedules a retry and kills spawned descendants",
       (record["retryAdvised"], record["limitsStale"], http.requests, process_gone(timeout_pid)),
       (True, True, [], True), record)

# Detached grandchildren (e.g. agy MCP servers) must also be SIGKILLed when
# the probe finishes cleanly on exit 0.
exit_pid = home() / "exit-mcp.pid"
agy_bin.write_text(detached_child_script(exit_pid, f"printf '%s\\n' '{agy_payload}'\n"))
agy_bin.chmod(0o755)
record, http = agy({})
expect("agy probe kills detached SIGTERM-resistant descendants on clean exit",
       (len(record["limits"]), record["retryAdvised"], http.requests, process_gone(exit_pid)),
       (3, False, [], True), record)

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
omp_pid = home() / "omp-mcp.pid"
omp_bin.write_text(detached_child_script(omp_pid, f"printf '%s\\n' '{omp_payload}'\n"))
omp_bin.chmod(0o755)
agy_bin.write_text('#!/bin/bash\nprintf "garbage"\nexit 1\n')
agy_bin.chmod(0o755)
record, http = agy({})
expect("local agy failure falls back to omp usage and cleans up omp's descendants",
       ([(w["title"], round(w["percent"], 2), w["resetsAt"]) for w in record["limits"]], record["limitsStale"], process_gone(omp_pid)),
       ([("Weekly", 0.4, reset_week)], False, True), record)
PY
