#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

unset MINIMAX_API_KEY MINIMAX_BASE_URL MINIMAX_REGION MMX_CONFIG_DIR OPENCODE_DB PI_CODING_AGENT_DIR
HOME="$work" python3 - "$ROOT/bin/omarchy-agent-usage-minimax" <<'PY'
import os
import runpy
import sys
from pathlib import Path

mmx = runpy.run_path(sys.argv[1])
config = Path.home() / ".mmx" / "config.yaml"
config.parent.mkdir()
config.write_text("""# A uniformly indented root mapping
  api_key: 'test#key' # saved by mmx
  region: cn
  other:
    api_key: wrong-key
    base_url: https://wrong.example
""")
regional = mmx["credentials"]()

config.write_text("""api_key: test-key
notes: |
  ---
  base_url: https://wrong.example
base_url: "https://custom.example" # explicit host
---
base_url: https://other.example
""")
custom = mmx["credentials"]()

config.write_text("other:\n  api_key: unrelated\n")
nested = mmx["mmx_config"]()
for null in ("null", "Null", "NULL", "~"):
  config.write_text(f"api_key: test-key\nbase_url: {null} # unset\n")
  assert mmx["credentials"]() == ("test-key", mmx["DEFAULT_BASE_URL"])
os.environ["MMX_CONFIG_DIR"] = ""
assert regional == ("test#key", mmx["CN_BASE_URL"]), regional
assert custom == ("test-key", "https://custom.example"), custom
assert not mmx["config_key"](nested), nested
assert mmx["mmx_config_dir"]() == config.parent
PY

pass "MiniMax reads credentials and endpoint from the same YAML root mapping"
