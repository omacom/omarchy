#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

fireworks = load_collector("fireworks")
os.environ.pop("TZ", None)
local = fireworks.timezone_name()
for zone, expected in (
  (":America/New_York", "America/New_York"),
  (":/usr/share/zoneinfo/Europe/Berlin", "Europe/Berlin"),
  ("/usr/share/zoneinfo/Europe/Berlin", "Europe/Berlin"),
  (":/etc/localtime", local),
  (":", local),
):
  os.environ["TZ"] = zone
  expect(f"Fireworks normalizes {zone}", fireworks.timezone_name(), expected)

os.environ.update(FIREWORKS_AUTH_PATH="", FIREWORKS_API_BASE_URL="")
with FakeHttp({"/v1/accounts/my-account": {}}) as http:
  record = run_main(fireworks)
  expect("an empty home stays signed out", (record["id"], record["ready"], record["usageStatusText"]), ("fireworks", False, ""))

  auth = home() / ".fireworks/auth.ini"
  auth.parent.mkdir()
  auth.write_text("""[default]\napi_key = "fw_quoted_key"\naccount_id = 'my-account'\n""")
  record = run_main(fireworks, "--check-key")
  check("empty overrides use the default auth file and endpoint", record["ready"] and http.count == 1)
  expect("the account is unquoted", http.requests[0]["url"], "https://api.fireworks.ai/v1/accounts/my-account")
  check("the key is unquoted", http.requests[0]["headers"]["authorization"] == "Bearer fw_quoted_key")
PY
