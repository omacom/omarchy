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
  "xi_empty_quota": {
    "tier": "free",
    "character_count": 0,
    "character_limit": 0,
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
  os.environ["PATH"] = f"{stub.parent}:{os.environ.get('PATH', '')}"


def elevenlabs(*args):
  with FakeHttp(ROUTES):
    return collect("elevenlabs", *(args or ("--force",)))


# ---------------------------------------------------------------- unused

sandbox()
stub_secret_tool({})
record = elevenlabs()
expect("a machine without an ElevenLabs key stays unused",
       [record["ready"], record["hasLocalStats"], record["hasPromptStats"], record["limits"], record["usageStatusText"]],
       [False, False, False, [], ""], record)

# ---------------------------------------------------------------- contract

sandbox()
stub_secret_tool({})


def plant_key():
  os.environ["ELEVENLABS_API_KEY"] = "xi_creator"


adapter = Adapter("elevenlabs", plant=plant_key, answer=ROUTES)
fresh = check_limits_contract(adapter)
expect("ElevenLabs reads tier, monthly percent, reset time, and credit breakdown",
       [
         fresh["tierLabel"],
         fresh["limits"][0]["label"],
         fresh["limits"][0]["title"],
         fresh["limits"][0]["percent"],
         fresh["limits"][0]["resetsAt"],
         fresh["accountName"],
       ],
       [
         "Creator",
         "Monthly",
         "Monthly",
         0.1386,
         RESET_ISO,
         "86.1% left (94,757 / 110,000 credits) · 13.9% used",
       ],
       fresh)

# ---------------------------------------------------------------- keyring

sandbox()
stub_secret_tool({"api-key": "xi_creator"})
record = elevenlabs()
expect("ElevenLabs reads service=elevenlabs account=api-key from the keyring",
       [record["ready"], record["tierLabel"], record["limits"][0]["percent"]],
       [True, "Creator", 0.1386], record)

sandbox()
stub_secret_tool({"api": "xi_starter"})
record = elevenlabs()
expect("ElevenLabs falls back to account=api in the keyring and formats underscored tiers",
       [record["ready"], record["tierLabel"], record["limits"][0]["percent"]],
       [True, "Starter Plus", 0.1667], record)

# ELEVENLABS_API_KEY takes precedence over the keyring, and caches stay keyed per API key.
os.environ["ELEVENLABS_API_KEY"] = "xi_creator"
record = elevenlabs()
expect("ELEVENLABS_API_KEY overrides the keyring and never reuses another key's cache",
       [record["tierLabel"], record["limits"][0]["percent"]],
       ["Creator", 0.1386], record)

# ------------------------------------------------------------ error cases

sandbox()
stub_secret_tool({})
os.environ["ELEVENLABS_API_KEY"] = "xi_bad"
record = elevenlabs()
expect("a 401/403 refusal explains the user_read permission requirement",
       [record["ready"], record["usageStatusText"], "user_read" in record["authHelpText"], record["limits"]],
       [True, "Sign-in expired", True, []], record)

sandbox()
stub_secret_tool({})
os.environ["ELEVENLABS_API_KEY"] = "xi_empty_quota"
record = elevenlabs()
expect("a subscription payload with zero character_limit is rejected cleanly",
       [record["usageStatusText"], record["limits"]],
       ["ElevenLabs limits unavailable", []], record)

sandbox()
stub_secret_tool({})
os.environ["ELEVENLABS_API_KEY"] = "xi_creator"
os.environ["ELEVENLABS_API_BASE_URL"] = "http://api.elevenlabs.io"
record = elevenlabs()
expect("an untrusted plain HTTP base URL is refused without leaking the key",
       [record["usageStatusText"], "HTTPS" in record["authHelpText"], record["limits"]],
       ["ElevenLabs limits unavailable", True, []], record)

# When a cached window rolls over, accountName is cleared so stale remaining credits
# never contradict the zeroed window.
sandbox()
stub_secret_tool({})
os.environ["ELEVENLABS_API_KEY"] = "xi_creator"
elevenlabs()
edit_limits_cache("elevenlabs", resets_past=True)
with FakeHttp(ROUTES, mode=500):
  rolled = collect("elevenlabs", "--force")
expect("a rolled-over stale window zeroes percent and clears stale credit breakdown",
       [rolled["limits"][0]["percent"], rolled["limits"][0]["resetsAt"], rolled["accountName"], rolled["limitsStale"]],
       [0.0, "", "", True], rolled)
PY
