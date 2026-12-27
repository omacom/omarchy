#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

HOME="$work/home" OMARCHY_PATH="$ROOT" python3 - "$ROOT/bin/omarchy-agent-usage-fireworks" "$work" <<'PY'
import importlib.machinery
import importlib.util
import os
from pathlib import Path
import sys

script_path = Path(sys.argv[1])
work = Path(sys.argv[2])

loader = importlib.machinery.SourceFileLoader("fireworks_mod", str(script_path))
spec = importlib.util.spec_from_loader("fireworks_mod", loader)
mod = importlib.util.module_from_spec(spec)
loader.exec_module(mod)

# 1. POSIX TZ values starting with ':' must normalize to IANA zone names.
os.environ["TZ"] = ":America/New_York"
assert mod.timezone_name() == "America/New_York", f"got {mod.timezone_name()!r}"

os.environ["TZ"] = ":/usr/share/zoneinfo/Europe/Berlin"
assert mod.timezone_name() == "Europe/Berlin", f"got {mod.timezone_name()!r}"

os.environ["TZ"] = ":"
assert not mod.timezone_name().startswith(":"), f"got {mod.timezone_name()!r}"

# 2. Quoted values in auth.ini must have surrounding quotes stripped.
auth = work / "auth.ini"
auth.write_text(
  "[default]\n"
  'api_key = "fw_quoted_key"\n'
  "account_id = 'my-account'\n",
  encoding="utf-8",
)
assert mod.read_auth_file(auth) == ("fw_quoted_key", "my-account"), mod.read_auth_file(auth)
PY

# 3. Empty env vars FIREWORKS_API_BASE_URL="" and FIREWORKS_AUTH_PATH="" fall back to defaults.
out=$(HOME="$work/home" OMARCHY_PATH="$ROOT" \
  FIREWORKS_API_KEY="" FIREWORKS_API_BASE_URL="" FIREWORKS_AUTH_PATH="" \
  "$ROOT/bin/omarchy-agent-usage-fireworks")
jq -e '.id == "fireworks" and .ready == false and .usageStatusText == ""' <<<"$out" >/dev/null ||
  fail "empty FIREWORKS env vars fall back to defaults cleanly" "$out"

# Verify empty FIREWORKS_AUTH_PATH="" still resolves ~/.fireworks/auth.ini via --check-key
# against a bad/unreachable base URL only if auth was actually loaded from ~/.fireworks/auth.ini.
mkdir -p "$work/home/.fireworks"
printf '[default]\napi_key = "fw_from_default_home"\n' >"$work/home/.fireworks/auth.ini"
out_home=$(HOME="$work/home" OMARCHY_PATH="$ROOT" \
  FIREWORKS_API_KEY="" FIREWORKS_AUTH_PATH="" FIREWORKS_API_BASE_URL="http://127.0.0.1:1" \
  "$ROOT/bin/omarchy-agent-usage-fireworks" --check-key)
jq -e '.id == "fireworks" and .ready == true' <<<"$out_home" >/dev/null ||
  fail "empty FIREWORKS_AUTH_PATH falls back to ~/.fireworks/auth.ini" "$out_home"

pass "omarchy-agent-usage-fireworks normalizes POSIX TZ, strips INI quotes, and handles empty env defaults"
