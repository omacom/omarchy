#!/bin/bash

# The Vibe collector's own sources: the credential the billing ask goes out
# with — an API key from the environment or Vibe's .env, or Vibe's own OIDC
# sign-in through Vibe's Python — and the billing answer it reads. How the
# session stores are read is held by the shared and partition tests, and the
# limits and scan caches by the contract checks.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
import subprocess
from unittest import mock

from agent_usage_fixtures import *

RESET = iso_in(20 * 86400)
BUDGET = "api.mistral.ai/v1/billing/budget"
ORIGINAL_PATH = os.environ["PATH"]


def pool(used, budget, reset=RESET, currency="EUR", payg=True):
  answer = {"usage_percentage": used, "initial_budget": budget, "reset_at": reset, "payg_enabled": payg}
  if currency is not None:
    answer["currency"] = currency
  return answer


def budget_answer(vibe_pool=None, api_pool=None):
  return {"vibe_budget": vibe_pool or pool(25.0, 510.0), "api_budget": api_pool or pool(0.0, 51.0)}


def pool_names(record):
  """The pool each meter belongs to, before the title's money and PAYG notes."""
  return [entry["title"].split(" · ")[0] for entry in record["limits"]]


def keyed(key="token"):
  os.environ["MISTRAL_API_KEY"] = key


def whoami(principal="oidc:v1:abc123", kind="chat", name="TEAM"):
  write_json(home() / ".vibe" / "whoami_cache.json", {
    principal: {"stored_at_timestamp": time.time(), "payload": {"plan_type": kind, "plan_name": name}}
  })


def plant_vibe():
  """A fake vibe install on PATH: the executable, and the python3 beside it
  that vibe_python() resolves. The helper run itself is mocked per case."""
  bin_dir = home() / "bin"
  bin_dir.mkdir(parents=True, exist_ok=True)
  for name in ("vibe", "python3"):
    stub = bin_dir / name
    stub.write_text("#!/bin/bash\nexit 0\n")
    stub.chmod(0o755)
  os.environ["PATH"] = f"{bin_dir}:{ORIGINAL_PATH}"


def helper_case(answer, exit_code=0, principal="oidc:v1:abc123", in_use=False):
  """A run with no API key, an OIDC sign-in in the whoami cache, and the
  billing helper mocked to answer `answer` (None: no stdout). `in_use` plants
  a Mistral-served pi session, so the agent has local usage."""
  sandbox()
  os.environ["PATH"] = ORIGINAL_PATH
  whoami(principal)
  plant_vibe()
  if in_use:
    # The planted vibe and python3, the sandbox's rg, and no real vibe.
    os.environ["PATH"] = f"{home() / 'bin'}:{os.environ['SANDBOX']}/tools"
    write_pi_session(home() / ".pi" / "agent" / "sessions" / "used.jsonl",
                     [pi_reply("mistral", 10, id="used", model="mistral-medium-3.5")])
  calls = []

  def run(cmd, **kwargs):
    calls.append(cmd)
    out = json.dumps(answer) + "\n" if answer is not None else ""
    return subprocess.CompletedProcess(cmd, exit_code, stdout=out, stderr="")

  with mock.patch("subprocess.run", run):
    record = collect("vibe", "--force")
  return record, calls


# ------------------------------------------------------------- key path

sandbox()
fresh = check_limits_contract(Adapter("vibe", plant=keyed, answer={BUDGET: budget_answer()}))
expect("Vibe meters both allowances from the billing API",
       [(name, entry["percent"], entry["resetsAt"]) for name, entry in zip(pool_names(fresh), fresh["limits"])],
       [("Vibe", 0.25, RESET), ("API", 0.0, RESET)], fresh)

sandbox()
keyed()
with FakeHttp({BUDGET: budget_answer()}) as http:
  record = collect("vibe", "--force")
expect("Vibe asks with the key in the environment", http.requests[-1]["headers"].get("authorization"), "Bearer token", record)

sandbox()
(home() / ".vibe").mkdir(parents=True, exist_ok=True)
(home() / ".vibe" / ".env").write_text("OTHER=1\nMISTRAL_API_KEY='from-dotenv'\n")
with FakeHttp({BUDGET: budget_answer()}) as http:
  record = collect("vibe", "--force")
expect("Vibe asks with the key in Vibe's .env", http.requests[-1]["headers"].get("authorization"), "Bearer from-dotenv", record)

sandbox()
with FakeHttp({BUDGET: budget_answer()}) as http:
  record = collect("vibe", "--force")
expect("Vibe asks nothing with no credential, and none isn't trouble",
       [http.count, record["limits"], record["usageStatusText"]], [0, [], ""], record)

sandbox()
keyed()
with FakeHttp({BUDGET: budget_answer(pool(12.0, 0.0), pool(50.0, 51.0))}):
  record = collect("vibe", "--force")
expect("Vibe leaves out an allowance the plan doesn't have", pool_names(record), ["API"], record)

with FakeHttp({BUDGET: budget_answer(pool(140.0, 510.0))}):
  record = collect("vibe", "--force")
expect("Vibe's meter stops at a full allowance", record["limits"][0]["percent"], 1.0, record)

with FakeHttp({BUDGET: budget_answer(pool(float("nan"), 510.0), pool("<b>9</b>", 51.0))}):
  record = collect("vibe", "--force")
expect("Vibe leaves out a meter whose percentage can't be trusted, never failing the record", record["limits"], [], record)

with FakeHttp({BUDGET: budget_answer(pool(10.0, 510.0, "<img src=x>"))}):
  record = collect("vibe", "--force")
expect("Vibe keeps a meter without a reset that isn't a time", record["limits"][0]["resetsAt"], "", record)

with FakeHttp({BUDGET: budget_answer()}):
  record = collect("vibe", "--force")
expect("A meter's title carries what's left in money and the PAYG note",
       [entry["title"] for entry in record["limits"]],
       ["Vibe · €382.50 left of €510.00 · PAYG", "API · €51.00 left of €51.00 · PAYG"], record)

with FakeHttp({BUDGET: budget_answer(pool(25.0, 510.0, currency=None))}):
  record = collect("vibe", "--force")
expect("A budget answer without a currency keeps its meter with a plain title",
       [entry["title"] for entry in record["limits"]],
       ["Vibe · PAYG", "API · €51.00 left of €51.00 · PAYG"], record)

with FakeHttp({BUDGET: budget_answer(pool(25.0, 510.0, payg=False))}):
  record = collect("vibe", "--force")
expect("A pool without pay-as-you-go says so in its title",
       record["limits"][0]["title"], "Vibe · €382.50 left of €510.00 · no PAYG", record)

sandbox()
whoami()
keyed()
with FakeHttp({BUDGET: budget_answer()}):
  record = collect("vibe", "--force")
expect("A plan with pay-as-you-go on the Vibe allowance says so", record["tierLabel"], "Team · PAYG", record)

sandbox()
whoami()
keyed()
with FakeHttp({BUDGET: budget_answer(pool(25.0, 510.0, payg=False))}):
  record = collect("vibe", "--force")
expect("A plan without pay-as-you-go keeps a plain label", record["tierLabel"], "Team", record)

sandbox()
keyed()
with FakeHttp({BUDGET: budget_answer()}):
  collect("vibe", "--force")
edit_limits_cache("vibe", resets_past=True)
with FakeHttp({BUDGET: 500}):
  record = collect("vibe", "--force")
expect("An elapsed allowance reads as renewed, not as a stale amount",
       [record["limits"][0]["percent"], record["limits"][0]["resetsAt"], record["limits"][0]["title"]],
       [0.0, "", "Vibe · €510.00 left of €510.00 · PAYG"], record)

sandbox()
# rg but no vibe on PATH: in use, with nothing to ask the limits with.
os.environ["PATH"] = os.path.join(os.environ["SANDBOX"], "tools")
write_pi_session(home() / ".pi" / "agent" / "sessions" / "used.jsonl",
                 [pi_reply("mistral", 10, id="used", model="mistral-medium-3.5")])
record = collect("vibe", "--force")
expect("In use with no credential to ask with says Waiting for auth",
       [record["ready"], record["usageStatusText"], "vibe --setup" in record["authHelpText"]],
       [True, "Waiting for auth", True], record)

sandbox()
keyed()
with FakeHttp({BUDGET: 403}):
  record = collect("vibe", "--force")
expect("Vibe shows no meters for a member without the usage permission, which is no trouble",
       [record["limits"], record["usageStatusText"], record["authHelpText"]], [[], "", ""], record)

# ------------------------------------------------------------- OIDC path

record, calls = helper_case({"budget": {"status": 200, "body": budget_answer()}})
expect("Vibe asks through its own sign-in when no key exists",
       [len(calls), pool_names(record), record["usageStatusText"]],
       [1, ["Vibe", "API"], ""], record)

record, calls = helper_case({"budget": {"status": 200, "body": budget_answer()}})
with mock.patch("subprocess.run", lambda cmd, **kwargs: (_ for _ in ()).throw(AssertionError("asked again inside the probe interval"))):
  reused = collect("vibe")
expect("Vibe reuses the sign-in's kept limits inside the probe interval",
       [reused["limits"] == record["limits"], reused["limitsStale"]], [True, False], reused)

sandbox()
os.environ["PATH"] = ORIGINAL_PATH
whoami("oidc:v1:abc123")
plant_vibe()
calls = []
def run(cmd, **kwargs):
  calls.append(cmd)
  return subprocess.CompletedProcess(cmd, 0, stdout=json.dumps({"budget": {"status": 200, "body": budget_answer()}}) + "\n", stderr="")
with mock.patch("subprocess.run", run):
  collect("vibe", "--force")
whoami("oidc:v1:def456")
with mock.patch("subprocess.run", run):
  switched = collect("vibe", "--force")
expect("A new sign-in principal asks again rather than reusing the old account's limits",
       [len(calls), switched["limitsStale"]], [2, False], switched)

record, _ = helper_case({"unavailable": "reauthentication_required"})
expect("A sign-in Vibe must renew says so",
       [record["usageStatusText"], "vibe --setup" in record["authHelpText"], record["limits"]],
       ["Sign-in expired", True, []], record)

record, _ = helper_case({"unavailable": "transient"})
expect("A transient sign-in failure advises a retry", record.get("retryAdvised"), True, record)

record, _ = helper_case({"unavailable": "missing"})
expect("No stored sign-in left reads as signed out, not as a failed check",
       [record["limits"], record["usageStatusText"], record["authHelpText"]], [[], "", ""], record)

record, _ = helper_case({"unavailable": "missing"}, in_use=True)
expect("In use with the sign-in gone says Waiting for auth",
       [record["ready"], record["usageStatusText"], "vibe --setup" in record["authHelpText"], record["limits"]],
       [True, "Waiting for auth", True, []], record)

record, _ = helper_case(None, exit_code=3)
expect("A Vibe without the helper's modules says the limits are unavailable",
       [record["limits"], record["usageStatusText"]], [[], "Mistral Vibe limits unavailable"], record)

sandbox()
os.environ["PATH"] = ORIGINAL_PATH
whoami()
plant_vibe()
def launch_fails(cmd, **kwargs):
  raise OSError("cannot start the helper")
with mock.patch("subprocess.run", launch_fails):
  record = collect("vibe", "--force")
expect("A helper that cannot be started says the limits are unavailable",
       [record["limits"], record["usageStatusText"]], [[], "Mistral Vibe limits unavailable"], record)

sandbox()
os.environ["PATH"] = ORIGINAL_PATH
whoami()
plant_vibe()
def good_answer(cmd, **kwargs):
  return subprocess.CompletedProcess(cmd, 0, stdout=json.dumps({"budget": {"status": 200, "body": budget_answer()}}) + "\n", stderr="")
with mock.patch("subprocess.run", good_answer):
  collect("vibe", "--force")
def unsupported(cmd, **kwargs):
  return subprocess.CompletedProcess(cmd, 3, stdout="", stderr="")
with mock.patch("subprocess.run", unsupported):
  record = collect("vibe", "--force")
expect("A Vibe that cannot be asked keeps the last good meters, stale",
       [pool_names(record), record["limitsStale"], record["usageStatusText"]],
       [["Vibe", "API"], True, ""], record)

record, _ = helper_case({"budget": {"status": 403, "body": None}})
expect("A sign-in without the usage permission shows no meters, no trouble",
       [record["limits"], record["usageStatusText"]], [[], ""], record)

record, _ = helper_case({"budget": {"status": 401, "body": None}})
expect("A refused sign-in says so", record["usageStatusText"], "Sign-in expired", record)

# ------------------------------------------------------- which account

sandbox()
keyed("automation-key")
write_json(home() / ".vibe" / "auth_mechanism.json",
           {"version": 1, "mechanism": "oidc", "source": "explicit", "ignore_shell_api_key": True})
whoami("oidc:v1:abc123")
plant_vibe()
calls = []


def run(cmd, **kwargs):
  calls.append(cmd)
  return subprocess.CompletedProcess(cmd, 0, stdout=json.dumps({"budget": {"status": 200, "body": budget_answer()}}) + "\n", stderr="")


with mock.patch("subprocess.run", run), FakeHttp({BUDGET: budget_answer()}) as http:
  record = collect("vibe", "--force")
expect("A persisted OIDC sign-in wins over an exported key, which is never sent",
       [len(calls), http.count, pool_names(record)],
       [1, 0, ["Vibe", "API"]], record)

sandbox()
keyed("automation-key")
os.environ["VIBE_AUTH_MECHANISM"] = "api_key"
write_json(home() / ".vibe" / "auth_mechanism.json",
           {"version": 1, "mechanism": "oidc", "source": "explicit", "ignore_shell_api_key": True})
whoami("oidc:v1:abc123")
with mock.patch("subprocess.run", side_effect=AssertionError("asked through Vibe's Python")):
  with FakeHttp({BUDGET: budget_answer()}) as http:
    record = collect("vibe", "--force")
expect("VIBE_AUTH_MECHANISM=api_key overrides the persisted sign-in for one run",
       [http.requests[-1]["headers"].get("authorization"), bool(record["limits"])],
       ["Bearer automation-key", True], record)

sandbox()
keyed("automation-key")
write_json(home() / ".vibe" / "auth_mechanism.json", {"version": 1, "mechanism": "api_key", "source": "explicit"})
whoami("oidc:v1:abc123")
plant_vibe()
with mock.patch("subprocess.run", side_effect=AssertionError("asked through Vibe's Python")):
  with FakeHttp({BUDGET: budget_answer()}) as http:
    record = collect("vibe", "--force")
expect("A persisted api_key mechanism asks with the key, not a lingering sign-in",
       [http.requests[-1]["headers"].get("authorization"), bool(record["limits"])],
       ["Bearer automation-key", True], record)

sandbox()
write_json(home() / ".vibe" / "auth_mechanism.json", {"version": 1, "mechanism": "api_key", "source": "explicit"})
whoami("oidc:v1:abc123")
plant_vibe()
with mock.patch("subprocess.run", side_effect=AssertionError("asked through Vibe's Python")):
  with FakeHttp({BUDGET: budget_answer()}) as http:
    record = collect("vibe", "--force")
expect("A persisted api_key mechanism with no key asks nothing, not the old sign-in",
       [http.count, record["limits"]], [0, []], record)

# ------------------------------------------------------------- scan cache

sandbox()


def add_pi_session():
  add_pi_session.count = getattr(add_pi_session, "count", 0) + 1
  n = add_pi_session.count
  write_pi_session(home() / ".pi" / "agent" / "sessions" / f"grown-{n}.jsonl",
                   [pi_reply("mistral", 10 * n, id=f"grown-{n}", model="mistral-medium-3.5")])


adapter = Adapter("vibe", plant=keyed, answer={BUDGET: budget_answer()}, grow=add_pi_session,
                  pi_root=lambda: home() / ".pi" / "agent" / "sessions")
check_scan_cache(adapter)

# ------------------------------------------------------------- the plan

sandbox()
# No vibe on PATH and none in the sandbox home: the plan read asks nothing.
os.environ["PATH"] = str(home() / "no-bin")
whoami("oidc:v1:abc123", kind="chat", name="MAX")
record = collect("vibe", "--force")
expect("Vibe names a Max plan as Vibe does", record["tierLabel"], "Max", record)
PY
