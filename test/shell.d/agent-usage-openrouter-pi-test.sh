#!/bin/bash

# The OpenRouter collector's reading of pi's auth.json. pi stores an OpenRouter
# PKCE sign-in as type "oauth" with the API key in `access`; a literal API key
# entry keeps `key`, and a `$VAR` or `!command` entry is pi's to resolve.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

collector = load_collector("openrouter")
KEY = "sk-or-v1-" + "a" * 64
auth = sandbox() / "auth.json"


def pi_key(entry):
  write_json(auth, {"openrouter": entry})
  return collector.read_pi_key(auth)


# The PKCE sign-in pi keeps: the key is in `access`, with no refresh token.
expect("pi OAuth sign-in reads the key from access",
       pi_key({"type": "oauth", "access": KEY, "refresh": "", "expires": 9007199254740991}), KEY)

# A literal API key entry is still read from `key`.
expect("literal pi API key reads from key", pi_key({"type": "api_key", "key": KEY}), KEY)

# A `$VAR` or `!command` entry is resolved by pi alone, for both shapes.
expect("pi $VAR key is left to pi", pi_key({"type": "api_key", "key": "$OPENROUTER_API_KEY"}), "")
expect("pi !command key is left to pi", pi_key({"type": "api_key", "key": "!pass show openrouter"}), "")
expect("pi OAuth $VAR access is left to pi", pi_key({"type": "oauth", "access": "$OPENROUTER_API_KEY", "refresh": ""}), "")

# No OpenRouter entry at all.
write_json(auth, {"anthropic": {"type": "oauth", "access": "x"}})
expect("no openrouter entry reads no key", collector.read_pi_key(auth), "")
PY

echo "agent-usage-openrouter-pi-test: ok"
