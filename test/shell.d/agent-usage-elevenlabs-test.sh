#!/bin/bash

# The ElevenLabs collector's own sources: ELEVENLABS_API_KEY, the Secret
# Service keyring (service=elevenlabs, account=api-key then account=api), and
# GET /v1/user/subscription. The unused-machine record is held centrally by the
# partition test, and the limits cache by check_limits_contract.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

RESET_UNIX = int(time.time()) + 14 * 86400
RESET_ISO = datetime.fromtimestamp(RESET_UNIX, tz=timezone.utc).isoformat()

BASE_PATH = os.environ.get("PATH", "")

SUBSCRIPTIONS = {
  "xi_creator": {
    "tier": "creator",
    "character_count": 15243,
    "character_limit": 110000,
    "next_character_count_reset_unix": RESET_UNIX,
  },
  "xi_starter": {
    "tier": "starter_plus",
    "character_count": 5000,
    "character_limit": 30000,
    "next_character_count_reset_unix": RESET_UNIX,
  },
  "xi_overage": {
    "tier": {"unexpected": "object"},
    "character_count": 150000,
    "character_limit": 100000,
    "next_character_count_reset_unix": 0,
  },
  "xi_empty_quota": {
    "tier": "free",
    "character_count": 0,
    "character_limit": 0,
  },
  "xi_fractional_limit": {
    "tier": "free",
    "character_count": 0,
    "character_limit": 0.5,
  },
  "xi_huge_limit": {
    "tier": "enterprise",
    "character_count": 10,
    "character_limit": 10**20,
  },
}


def subscription(request):
  key = request.get_header("Xi-api-key") or ""
  if key not in SUBSCRIPTIONS:
    raise urllib.error.HTTPError(request.full_url, 401, "Unauthorized", email.message.Message(), io.BytesIO(b"{}"))
  return SUBSCRIPTIONS[key]


ROUTES = {"api.elevenlabs.io/v1/user/subscription": subscription}


def stub_secret_tool(entries):
  stub = home() / "bin" / "secret-tool"
  stub.parent.mkdir(parents=True, exist_ok=True)
  lines = ["#!/bin/bash", 'if [[ $1 == "lookup" && $2 == "service" && $3 == "elevenlabs" && $4 == "account" ]]; then', '  case "$5" in']
  for account, value in entries.items():
    lines.append(f'  "{account}") printf "%s" "{value}"; exit 0 ;;')
  lines.extend(["  esac", "fi", "exit 1"])
  stub.write_text("\n".join(lines) + "\n", encoding="utf-8")
  stub.chmod(0o755)
  os.environ["PATH"] = f"{stub.parent}:{BASE_PATH}"


def elevenlabs(*args):
  with FakeHttp(ROUTES):
    return collect("elevenlabs", *(args or ("--force",)))


sandbox()
stub_secret_tool({})


def plant_key():
  os.environ["ELEVENLABS_API_KEY"] = "xi_creator"


adapter = Adapter("elevenlabs", plant=plant_key, answer=ROUTES)
fresh = check_limits_contract(adapter)
expect("ElevenLabs reads tier, monthly percent, reset time, credit counts, and quota-only flags",
       [
         fresh["hasLocalStats"], fresh["hasPromptStats"], fresh["tierLabel"],
         fresh["limits"][0]["label"], fresh["limits"][0]["title"],
         fresh["limits"][0]["percent"], fresh["limits"][0]["resetsAt"],
         fresh["limits"][0]["used"], fresh["limits"][0]["limit"],
       ],
       [False, False, "Creator", "Monthly", "Monthly", 0.1386, RESET_ISO, 15243, 110000], fresh)

sandbox()
stub_secret_tool({"api-key": "xi_creator"})
record = elevenlabs()
expect("ElevenLabs reads service=elevenlabs account=api-key from the keyring",
       [record["ready"], record["tierLabel"], record["limits"][0]["percent"]],
       [True, "Creator", 0.1386], record)

sandbox()
stub_secret_tool({"api-key": "   ", "api": "xi_starter"})
record = elevenlabs()
expect("ElevenLabs falls back to account=api when api-key is blank and formats underscored tiers",
       [record["ready"], record["tierLabel"], record["limits"][0]["percent"]],
       [True, "Starter Plus", 0.1667], record)

os.environ["ELEVENLABS_API_KEY"] = "xi_creator"
record = elevenlabs()
expect("ELEVENLABS_API_KEY overrides the keyring and never reuses another key's cache",
       [record["tierLabel"], record["limits"][0]["percent"]],
       ["Creator", 0.1386], record)

os.environ["ELEVENLABS_API_KEY"] = "   "
record = elevenlabs()
expect("an explicit blank ELEVENLABS_API_KEY stays unused instead of reading the keyring",
       [record["ready"], record["limits"]],
       [False, []], record)

sandbox()
stub_secret_tool({})
os.environ["ELEVENLABS_API_KEY"] = "xi_overage"
record = elevenlabs()
expect("overage clamps percent to 1.0, drops non-string tiers, and omits zero reset times",
       [record["tierLabel"], record["limits"][0]["percent"], record["limits"][0]["resetsAt"]],
       ["", 1.0, ""], record)

sandbox()
stub_secret_tool({})
os.environ["ELEVENLABS_API_KEY"] = "xi_bad"
record = elevenlabs()
expect("a 401/403 refusal explains the user_read permission requirement",
       [record["ready"], record["usageStatusText"], "user_read" in record["authHelpText"], record["limits"]],
       [True, "Sign-in expired", True, []], record)

for key_name, desc in (
  ("xi_empty_quota", "zero character_limit"),
  ("xi_fractional_limit", "sub-1 fractional character_limit"),
  ("xi_huge_limit", "out-of-range character_limit"),
):
  sandbox()
  stub_secret_tool({})
  os.environ["ELEVENLABS_API_KEY"] = key_name
  record = elevenlabs()
  expect(f"a subscription payload with {desc} is rejected cleanly",
         [record["usageStatusText"], record["limits"]],
         ["ElevenLabs limits unavailable", []], record)

sandbox()
stub_secret_tool({})
os.environ["ELEVENLABS_API_KEY"] = "xi_creator"
elevenlabs()
with FakeHttp(ROUTES, mode=500):
  stale = collect("elevenlabs", "--force")
expect("a failed refresh keeping stale limits preserves authHelpText for the panel info mark",
       [stale["limitsStale"], stale["usageStatusText"], "500" in stale["authHelpText"]],
       [True, "", True], stale)

os.environ["ELEVENLABS_API_BASE_URL"] = "  http://api.elevenlabs.io  "
with FakeHttp(ROUTES) as http:
  record = collect("elevenlabs")
expect("an untrusted plain HTTP base URL makes no request and never reuses another endpoint's cache",
       [len(http.requests), record["usageStatusText"], "HTTPS" in record["authHelpText"], record["limits"]],
       [0, "ElevenLabs limits unavailable", True, []], record)

sandbox()
stub_secret_tool({})
os.environ["ELEVENLABS_API_KEY"] = "xi_creator"
module = load_collector("elevenlabs")
orig_lock = module.LimitsCache.lock


@contextlib.contextmanager
def write_before_lock(cache_self):
  with orig_lock(cache_self):
    # Write directly to disk as a concurrent process would, leaving in-memory cache stale.
    write_json(cache_self.path, {
      "fetchedAtMs": int(time.time() * 1000),
      "tierLabel": "Creator",
      "limits": [{"label": "Monthly", "title": "Monthly", "percent": 0.25, "resetsAt": RESET_ISO, "used": 27500, "limit": 110000}],
    })
    yield


module.LimitsCache.lock = write_before_lock
try:
  with FakeHttp(ROUTES, mode=500):
    reloaded = run_main(module, "--force")
finally:
  module.LimitsCache.lock = orig_lock
expect("a failing --force refresh reloads fresh credits saved while waiting on the lock",
       [reloaded["limitsStale"], reloaded["tierLabel"], reloaded["limits"][0]["percent"], reloaded["limits"][0]["used"]],
       [True, "Creator", 0.25, 27500], reloaded)
PY
