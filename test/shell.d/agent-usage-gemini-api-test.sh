#!/bin/bash

# Gemini API collector: which saved Gemini API key puts its line in use.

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
PY
