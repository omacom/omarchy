#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

source "$SHELL_TEST_DIR/agent-usage-helpers.sh"
agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

sandbox()
mmx = load_collector("minimax")
config = Path.home() / ".mmx" / "config.yaml"
config.parent.mkdir()
config.write_text("""# A uniformly indented root mapping
  api_key: 'test#key' # saved by mmx
  region: cn
  other:
    api_key: wrong-key
    base_url: https://wrong.example
""")
regional = mmx.credentials()

config.write_text("""api_key: test-key
notes: |
  ---
  base_url: https://wrong.example
base_url: "https://custom.example" # explicit host
---
base_url: https://other.example
""")
custom = mmx.credentials()

config.write_text("other:\n  api_key: unrelated\n")
nested = mmx.mmx_config()
for null in ("null", "Null", "NULL", "~"):
  config.write_text(f"api_key: test-key\nbase_url: {null} # unset\n")
  assert mmx.credentials() == ("test-key", mmx.DEFAULT_BASE_URL)
os.environ["MMX_CONFIG_DIR"] = ""
assert regional == ("test#key", mmx.CN_BASE_URL), regional
assert custom == ("test-key", "https://custom.example"), custom
assert not mmx.config_key(nested), nested
assert mmx.mmx_config_dir() == config.parent

def sign_in():
  config.write_text("api_key: test-key\nregion: cn\n")


def add_session():
  sessions = home() / ".pi/agent/sessions"
  write_pi_session(sessions / f"{len(list(sessions.glob('*.jsonl')))}.jsonl", [pi_reply("minimax-cn")])


def quota(request):
  assert request.get_header("Authorization") == "Bearer test-key"
  return {"model_remains": [{"model_name": "general", "current_interval_remaining_percent": 75, "end_time": ms_in(3600)}]}


adapter = Adapter("minimax", plant=sign_in, answer={"api.minimaxi.com/v1/token_plan/remains": quota}, grow=add_session)
fresh = check_limits_contract(adapter)
assert fresh["limits"][0]["percent"] == 0.25
check_scan_cache(adapter)
PY

pass "MiniMax reads credentials and endpoint from the same YAML root mapping"
