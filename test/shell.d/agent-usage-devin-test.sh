#!/bin/bash

# The Devin collector reads quota from the CLI's user_status cache and falls
# back to a one-shot `devin --process-model=in-process ls` refresh when signed
# in and the cache is missing or stale.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
import subprocess
from unittest.mock import patch

from agent_usage_fixtures import *

TOOLS_DIR = Path(os.environ["SANDBOX"]) / "tools"


def encode_varint(value):
  out = bytearray()
  while True:
    byte = value & 0x7F
    value >>= 7
    if value:
      out.append(byte | 0x80)
    else:
      out.append(byte)
      return bytes(out)


def proto_varint(field, value):
  return encode_varint((field << 3) | 0) + encode_varint(value)


def proto_bytes(field, data):
  if isinstance(data, str):
    data = data.encode("utf-8")
  return encode_varint((field << 3) | 2) + encode_varint(len(data)) + data


def user_status_payload(tier="Devin Pro", daily_remaining=80, weekly_remaining=60):
  now = int(time.time())
  plan = proto_bytes(2, tier) + proto_varint(35, 2)
  plan_status = (
    proto_bytes(1, plan)
    + proto_varint(14, daily_remaining)
    + proto_varint(15, weekly_remaining)
    + proto_varint(17, now + 3600)
    + proto_varint(18, now + 5 * 86400)
  )
  return base64.b64encode(proto_bytes(13, plan_status)).decode("ascii")


def write_status_cache(cache_dir, fetched_at_secs, daily_remaining=80, weekly_remaining=60, tier="Devin Pro"):
  return write_json(
    Path(cache_dir) / "user_status.account.bin",
    {
      "fetched_at_secs": fetched_at_secs,
      "payload": user_status_payload(tier=tier, daily_remaining=daily_remaining, weekly_remaining=weekly_remaining),
    },
  )


def machine(signed_in=True, cache_age=None, daily_remaining=80, weekly_remaining=60, use_cache_dir_env=False):
  sandbox()
  bin_dir = home() / "bin"
  bin_dir.mkdir(parents=True, exist_ok=True)
  os.environ["PATH"] = f"{bin_dir}:{TOOLS_DIR}"
  if signed_in:
    creds = data_home() / "devin" / "credentials.toml"
    creds.parent.mkdir(parents=True, exist_ok=True)
    creds.write_text('access_token = "tok"\n')
    old = time.time() - 7200
    os.utime(creds, (old, old))
  if use_cache_dir_env:
    target_dir = home() / "fixture-cache"
    os.environ["DEVIN_CACHE_DIR"] = str(target_dir)
  else:
    target_dir = Path(os.environ["XDG_CACHE_HOME"]) / "devin" / "cli"
  if cache_age is not None:
    write_status_cache(target_dir, time.time() - cache_age, daily_remaining=daily_remaining, weekly_remaining=weekly_remaining)


def plant_devin(mode="write", exit_code=0, daily_remaining=55, weekly_remaining=35, tier="Devin Pro"):
  devin = home() / "bin" / "devin"
  devin.parent.mkdir(parents=True, exist_ok=True)
  payload = user_status_payload(tier=tier, daily_remaining=daily_remaining, weekly_remaining=weekly_remaining)
  log = home() / "devin-calls.jsonl"
  devin.write_text(f"""#!{sys.executable}
import json, os, sys, time
from pathlib import Path

with open({str(log)!r}, "a") as handle:
  handle.write(json.dumps({{"argv": sys.argv[1:], "stdin_eof": sys.stdin.read() == ""}}) + "\\n")

if {mode!r} in ("write", "write_and_fail"):
  cache_dir = Path(os.environ["XDG_CACHE_HOME"]) / "devin" / "cli"
  cache_dir.mkdir(parents=True, exist_ok=True)
  (cache_dir / "user_status.account.bin").write_text(json.dumps({{
    "fetched_at_secs": time.time(),
    "payload": {payload!r},
  }}))
if {mode!r} == "write_and_fail":
  print("No session selected.", file=sys.stderr)

raise SystemExit({exit_code!r})
""")
  devin.chmod(0o755)
  return log


def read_calls(log):
  if not log.exists():
    return []
  return [json.loads(line) for line in log.read_text().splitlines() if line.strip()]


def limit_summary(record):
  return [(entry["label"], round(entry["percent"], 2)) for entry in record["limits"]]


# A fresh cache is used directly without spawning the Devin CLI.
machine(signed_in=True, cache_age=60, daily_remaining=80, weekly_remaining=60)
log = plant_devin(mode="write", exit_code=0, daily_remaining=10, weekly_remaining=10)
record = collect("devin", "--force")
expect(
  "fresh cache does not invoke devin and reports non-stale quota",
  (read_calls(log), record["limitsStale"], record["tierLabel"], limit_summary(record)),
  ([], False, "Devin Pro", [("Daily", 0.2), ("Weekly", 0.4)]),
  record,
)

# A stale cache with credentials.toml triggers a single CLI refresh and re-reads
# the newly written cache.
machine(signed_in=True, cache_age=1800, daily_remaining=80, weekly_remaining=60)
log = plant_devin(mode="write", exit_code=0, daily_remaining=55, weekly_remaining=35)
record = collect("devin", "--force")
expect(
  "stale cache invokes devin once and reports refreshed non-stale quota",
  (read_calls(log), record["limitsStale"], limit_summary(record)),
  ([{"argv": ["--process-model=in-process", "ls"], "stdin_eof": True}], False, [("Daily", 0.45), ("Weekly", 0.65)]),
  record,
)

# A missing cache with credentials.toml triggers a single CLI refresh and
# populates fresh quota.
machine(signed_in=True, cache_age=None)
log = plant_devin(mode="write", exit_code=0, daily_remaining=70, weekly_remaining=50)
record = collect("devin", "--force")
expect(
  "missing cache with credentials.toml invokes devin once and outputs fresh quota",
  (read_calls(log), record["ready"], record["limitsStale"], record["usageStatusText"], limit_summary(record)),
  ([{"argv": ["--process-model=in-process", "ls"], "stdin_eof": True}], True, False, "", [("Daily", 0.3), ("Weekly", 0.5)]),
  record,
)

# When devin exits non-zero without updating the cache, the old stale cache is
# preserved without crashing.
machine(signed_in=True, cache_age=1800, daily_remaining=80, weekly_remaining=60)
log = plant_devin(mode="fail", exit_code=1)
record = collect("devin", "--force")
expect(
  "failing devin keeps the old stale cache without crashing",
  (len(read_calls(log)), record["limitsStale"], limit_summary(record)),
  (1, True, [("Daily", 0.2), ("Weekly", 0.4)]),
  record,
)

# When devin ls refreshes user_status on startup and then exits non-zero (e.g.
# "No session selected." with closed stdin), the updated cache is still picked up.
machine(signed_in=True, cache_age=1800, daily_remaining=80, weekly_remaining=60)
log = plant_devin(mode="write_and_fail", exit_code=1, daily_remaining=25, weekly_remaining=10)
record = collect("devin", "--force")
expect(
  "devin exiting non-zero after writing a fresh cache still updates quota",
  (len(read_calls(log)), record["limitsStale"], limit_summary(record)),
  (1, False, [("Daily", 0.75), ("Weekly", 0.9)]),
  record,
)

# A timed-out devin refresh is non-fatal and keeps the old stale cache.
machine(signed_in=True, cache_age=1800, daily_remaining=80, weekly_remaining=60)
plant_devin(mode="fail", exit_code=0)
real_run = subprocess.run


def timeout_devin(cmd, **kwargs):
  if cmd and Path(cmd[0]).name == "devin":
    raise subprocess.TimeoutExpired(cmd, 10)
  return real_run(cmd, **kwargs)


with patch.object(subprocess, "run", side_effect=timeout_devin):
  record = collect("devin", "--force")
expect(
  "timed-out devin refresh keeps the old stale cache without crashing",
  (record["limitsStale"], limit_summary(record)),
  (True, [("Daily", 0.2), ("Weekly", 0.4)]),
  record,
)

# An explicit DEVIN_CACHE_DIR skips invoking devin even when the cache is stale.
machine(signed_in=True, cache_age=1800, daily_remaining=80, weekly_remaining=60, use_cache_dir_env=True)
log = plant_devin(mode="write", exit_code=0, daily_remaining=10, weekly_remaining=10)
record = collect("devin", "--force")
expect(
  "DEVIN_CACHE_DIR suppresses CLI refresh even when cache is stale",
  (read_calls(log), record["limitsStale"], limit_summary(record)),
  ([], True, [("Daily", 0.2), ("Weekly", 0.4)]),
  record,
)

# Without credentials.toml, devin is never invoked (stale cache or missing cache).
machine(signed_in=False, cache_age=1800, daily_remaining=80, weekly_remaining=60)
log = plant_devin(mode="write", exit_code=0, daily_remaining=10, weekly_remaining=10)
record = collect("devin", "--force")
expect(
  "stale cache without credentials.toml does not invoke devin",
  (read_calls(log), record["limitsStale"], limit_summary(record)),
  ([], True, [("Daily", 0.2), ("Weekly", 0.4)]),
  record,
)

machine(signed_in=False, cache_age=None)
log = plant_devin(mode="write", exit_code=0, daily_remaining=10, weekly_remaining=10)
record = collect("devin", "--force")
expect(
  "missing cache without credentials.toml does not invoke devin",
  (read_calls(log), record["ready"]),
  ([], False),
  record,
)

# Missing devin binary on PATH is non-fatal and keeps the old stale cache.
machine(signed_in=True, cache_age=1800, daily_remaining=80, weekly_remaining=60)
record = collect("devin", "--force")
expect(
  "missing devin binary keeps the old stale cache cleanly",
  (record["limitsStale"], limit_summary(record)),
  (True, [("Daily", 0.2), ("Weekly", 0.4)]),
  record,
)
PY
