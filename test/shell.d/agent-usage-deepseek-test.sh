#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

HOME="$work/home" OMARCHY_PATH="$ROOT" python3 - "$ROOT/bin/omarchy-agent-usage-deepseek" "$work" <<'PY'
import importlib.machinery
import importlib.util
from pathlib import Path
import sys

script_path = Path(sys.argv[1])
work = Path(sys.argv[2])

loader = importlib.machinery.SourceFileLoader("deepseek_mod", str(script_path))
spec = importlib.util.spec_from_loader("deepseek_mod", loader)
mod = importlib.util.module_from_spec(spec)
loader.exec_module(mod)

# 1. Malformed top-level line without ':' must not raise IndexError, empty
#    top-level entry must not shadow refs:, and tab-prefixed comments strip cleanly.
creds = work / ".credentials.yaml"
creds.write_text(
  "DEEPSEEK_API_KEY\n"
  "DEEPSEEK_API_KEY: # empty top-level\n"
  "refs:\n"
  "  DEEPSEEK_API_KEY: sk-from-refs\t# trailing tab comment\n",
  encoding="utf-8",
)
got = mod.read_dsh_credentials_key(creds)
assert got == "sk-from-refs", f"expected sk-from-refs, got {got!r}"

# 2. Empty DEEPSEEK_API_KEY= in .env must not shadow a later non-empty assignment.
dotenv = work / ".env"
dotenv.write_text(
  "# comment\n"
  "DEEPSEEK_API_KEY=\n"
  "export DEEPSEEK_API_KEY=sk-from-dotenv\t# inline comment\n",
  encoding="utf-8",
)
got_env = mod.read_dotenv_key(dotenv)
assert got_env == "sk-from-dotenv", f"expected sk-from-dotenv, got {got_env!r}"
PY

pass "omarchy-agent-usage-deepseek handles colonless YAML lines, empty entries, and tab comments"
