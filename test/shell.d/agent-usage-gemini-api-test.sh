#!/bin/bash

# Gemini API collector: which saved Gemini API key puts its line in use, and
# the check the panel asks Google for before saving one.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *


def line(record):
  return record["ready"], record["tierLabel"]


sandbox()
for name in ("GEMINI_API_KEY", "GOOGLE_GENERATIVE_AI_API_KEY"):
  os.environ.pop(name, None)
expect("no key and no usage leaves Gemini API out", line(collect("gemini-api")), (False, ""))

# pi resolves a `$VAR` or `!command` entry itself.
pi_auth(None, "google", "$GEMINI_KEY")
expect("a key pi resolves itself isn't read", line(collect("gemini-api")), (False, ""))

opencode_auth(None, "google", "AIza-saved")
expect("a key saved in opencode puts Gemini API in use", line(collect("gemini-api")), (True, "API"))

# Usage a key left keeps the line, still reading API, after the key is gone:
# a sandbox of its own, with no key to read.
sandbox()
write_pi_session(home() / ".pi/agent/sessions/--work--/s.jsonl", [pi_reply("google", model="gemini-pro-pt")])
expect("usage a key left keeps its line reading API", line(collect("gemini-api")), (True, "API"))

# The panel checks a key before saving it: Google lists a model for one it
# takes, in a header and never the URL, and refuses one it doesn't know.
os.environ["GEMINI_API_KEY"] = "AIza-check"
with FakeHttp({"/v1beta/models": {"models": []}}) as http:
  record = collect("gemini-api", "--check-key")
expect("a key Google takes checks clean",
       (record["usageStatusText"], [r["url"] for r in http.requests],
        [v for r in http.requests for k, v in r["headers"].items() if k.lower() == "x-goog-api-key"]),
       ("", ["https://generativelanguage.googleapis.com/v1beta/models?pageSize=1"], ["AIza-check"]), record)
with FakeHttp({"/v1beta/models": 400}):
  record = collect("gemini-api", "--check-key")
expect("a key Google doesn't know is refused", record["usageStatusText"], "Sign-in expired", record)
with FakeHttp(mode="down"):
  record = collect("gemini-api", "--check-key")
expect("a key Google couldn't be asked about is unchecked",
       (record["usageStatusText"], record["retryAdvised"]), ("Gemini API unavailable", True), record)
PY
