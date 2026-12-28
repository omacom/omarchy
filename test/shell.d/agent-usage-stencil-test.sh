#!/bin/bash

# The Stencil collector asks omp for Stencil's omp pass limits and counts
# pi/omp and opencode usage on the stencil provider.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *
import contextlib
import shutil

BASE_PATH = os.environ.get("PATH", "")
STUB = r'''#!/usr/bin/python3
import json, sys, time
from pathlib import Path

args = sys.argv[1:]
with open(__CALLS__, "a") as log:
  log.write(" ".join(args) + "\n")
mode = Path(__MODE__).read_text().strip()

if "accounts" in args:
  if mode == "signed-out":
    print(json.dumps({"accounts": []}))
  else:
    print(json.dumps({"accounts": [{"provider": "stencil", "identityKey": "account:acc-1"}]}))
  sys.exit(0)

if mode == "up":
  now = int(time.time() * 1000)
  report = {
    "provider": "stencil",
    "fetchedAt": now,
    "limits": [
      {
        "id": "stencil:5h", "label": "omp pass",
        "scope": {"provider": "stencil", "windowId": "5h", "shared": True},
        "window": {"id": "5h", "label": "5 Hour", "durationMs": 18000000, "resetsAt": now + 3600000},
        "amount": {"usedFraction": 0.25, "unit": "percent"}, "status": "ok",
      },
      {
        "id": "stencil:7d", "label": "omp pass",
        "scope": {"provider": "stencil", "windowId": "7d", "shared": True},
        "window": {"id": "7d", "label": "Weekly", "durationMs": 604800000, "resetsAt": now + 2 * 86400000},
        "amount": {"usedFraction": 0.5, "unit": "percent"}, "status": "ok",
      },
    ],
    "metadata": {"accountId": "acc-1", "email": "me@example.com", "subscriptionPlan": "Max"},
  }
  print(json.dumps({"generatedAt": now, "reports": [report]}))
elif mode == "signed-out" or mode == "empty":
  print(json.dumps({"generatedAt": 1, "reports": []}))
elif mode == "500":
  print("usage failed", file=sys.stderr)
  sys.exit(1)
elif mode == "cut":
  print('{"reports": [')
elif mode == "garbage":
  print("<html>not json</html>")
elif mode == "401":
  print("unauthorized: sign in again", file=sys.stderr)
  sys.exit(1)
elif mode == "down":
  print("network unreachable", file=sys.stderr)
  sys.exit(1)
elif mode == "timeout":
  print("timed out", file=sys.stderr)
  sys.exit(1)
else:
  print(json.dumps({"generatedAt": 1, "reports": []}))
'''


def install_stub(mode="up"):
  bin_dir = home() / "bin"
  bin_dir.mkdir(parents=True, exist_ok=True)
  script = STUB.replace("__CALLS__", repr(str(home() / ".omp-calls"))).replace("__MODE__", repr(str(home() / ".omp-mode")))
  omp = bin_dir / "omp"
  omp.write_text(script)
  omp.chmod(0o755)
  write_mode(mode)
  os.environ["PATH"] = str(bin_dir) + os.pathsep + BASE_PATH


def write_mode(mode):
  (home() / ".omp-mode").write_text(str(mode))


def usage_calls():
  path = home() / ".omp-calls"
  if not path.exists():
    return 0
  return sum(1 for line in path.read_text().splitlines() if "accounts" not in line)


def plant():
  install_stub("up")


def serve(mode):
  @contextlib.contextmanager
  def control():
    write_mode(mode)
    yield
  return control()


def grow():
  root = home() / ".pi" / "agent" / "sessions" / "grow"
  root.mkdir(parents=True, exist_ok=True)
  count = len(list(root.glob("*.jsonl"))) + 1
  write_pi_session(root / f"session-{count}.jsonl", [
    pi_reply("stencil", tokens=100 * count, id=f"grow-{count}", model="deepseek/deepseek-v4.1-flash"),
  ])


def fresh_home(mode="up"):
  sandbox()
  install_stub(mode)
  return home()


# ---------------------------------------------------------------- contract

adapter = Adapter(
  "stencil",
  plant=plant,
  serve=serve,
  count=usage_calls,
  retry_modes=("down", "timeout"),
  grow=grow,
  measure=lambda record: record["totalSessions"],
  pi_root=lambda: home() / ".pi" / "agent" / "sessions",
)
fresh_home()
adapter.plant()
fresh = check_limits_contract(adapter)
expect(
  "Stencil limits and plan come from omp's stencil report",
  (fresh["name"], fresh["tierLabel"], fresh["accountName"], [(w["label"], w["percent"], bool(w["resetsAt"])) for w in fresh["limits"]]),
  ("Stencil", "Max", "me@example.com", [("Session (5-hour)", 0.25, True), ("Weekly (7-day)", 0.5, True)]),
  fresh,
)
check_scan_cache(adapter)

fresh_home("up")
collect("stencil", "--force")
write_mode("down")
record = collect("stencil", "--force")
expect(
  "a failed refresh keeps the last limits stale and still explains why",
  (bool(record["limits"]), record["limitsStale"], record["usageStatusText"], record["authHelpText"]),
  (True, True, "", "Couldn't reach Stencil's usage service. Retrying shortly."),
  record,
)

# ------------------------------------------------------------- local stats

fresh_home("up")
write_pi_session(home() / ".pi/agent/sessions/work/session.jsonl", [
  pi_reply("stencil", tokens=100, id="stencil-1", model="deepseek/deepseek-v4.1-flash"),
  pi_reply("anthropic", tokens=500, id="claude-1", model="claude-sonnet-5-5"),
])
opencode_db(message=(
  ("msg-stencil", "ses-1", oc_v1("stencil", 40, model="google/gemini-4-neon")),
  ("msg-synthetic", "ses-2", oc_v1("synthetic", 900, model="syn-large")),
))
record = collect("stencil", "--force")
expect(
  "local stats count stencil pi/omp and opencode turns once, under their models",
  (
    [(m, b["inputTokens"]) for m, b in sorted(record["modelUsage"].items())],
    record["todayTotalTokens"],
    record["hasLocalStats"],
    record["ready"],
  ),
  (
    [("deepseek/deepseek-v4.1-flash", 100), ("google/gemini-4-neon", 40)],
    140,
    True,
    True,
  ),
  record,
)

# ---------------------------------------------------------- signed out / absent

fresh_home("signed-out")
write_pi_session(home() / ".pi/agent/sessions/work/session.jsonl", [
  pi_reply("stencil", tokens=70, id="stencil-2", model="deepseek/deepseek-v4.1-flash"),
])
record = collect("stencil", "--force")
expect(
  "local stats without an omp sign-in wait for auth instead of hiding the usage",
  (record["ready"], record["hasLocalStats"], record["usageStatusText"], bool(record["authHelpText"]), record["limits"]),
  (True, True, "Waiting for auth", True, []),
  record,
)

fresh_home("signed-out")
record = collect("stencil", "--force")
expect(
  "an unused machine stays out of the panel",
  (record["ready"], record["usageStatusText"], record["authHelpText"], record["limits"], record["hasLocalStats"]),
  (False, "", "", [], False),
  record,
)

fresh_home("up")
write_pi_session(home() / ".pi/agent/sessions/work/session.jsonl", [
  pi_reply("stencil", tokens=70, id="stencil-3", model="deepseek/deepseek-v4.1-flash"),
])
# A PATH with rg but not omp: the latter lives outside system directories.
tools = home() / "tools"
tools.mkdir()
real_rg = Path("/usr/bin/rg") if Path("/usr/bin/rg").is_file() else Path(shutil.which("rg") or "rg")
(tools / "rg").symlink_to(real_rg)
os.environ["PATH"] = str(tools)
record = collect("stencil", "--force")
expect(
  "local stats without omp say Stencil limits are unavailable",
  (record["ready"], record["usageStatusText"], "Install omp" in record["authHelpText"], record["limits"]),
  (True, "Stencil limits unavailable", True, []),
  record,
)

fresh_home("down")
write_pi_session(home() / ".pi/agent/sessions/work/session.jsonl", [
  pi_reply("stencil", tokens=70, id="stencil-4", model="deepseek/deepseek-v4.1-flash"),
])
record = collect("stencil", "--force")
expect(
  "an unreachable service with nothing kept says limits are unavailable and advises a retry",
  (record["usageStatusText"], record["authHelpText"], record["retryAdvised"], record["limits"]),
  ("Stencil limits unavailable", "Couldn't reach Stencil's usage service. Retrying shortly.", True, []),
  record,
)

# omp's own timeout is reported as unreachable without waiting for the 30s guard.
import subprocess
from unittest.mock import patch

fresh_home("up")
real_run = subprocess.run

def timed_out(cmd, **kwargs):
  if cmd and str(cmd[0]).endswith("/omp"):
    raise subprocess.TimeoutExpired(cmd, 30)
  return real_run(cmd, **kwargs)

with patch.object(subprocess, "run", side_effect=timed_out):
  record = collect("stencil", "--force")
expect(
  "an omp timeout advises a retry",
  (record["retryAdvised"], record["limits"], record["usageStatusText"]),
  (True, [], ""),
  record,
)
PY
