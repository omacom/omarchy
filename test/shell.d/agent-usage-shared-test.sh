#!/bin/bash

# Shared collector contract exercised end-to-end through the real CLI
# (bin/omarchy-agent-usage-* backed by omarchy-agents-core). White-box unit
# tests of the Go engine live in cmd/omarchy-agents/usage/*_test.go.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from hashlib import sha256
from agent_usage_fixtures import *

# ------------------------------------------------------ untrusted values & pi

sandbox()
now_iso = fixture_now().isoformat(timespec="milliseconds").replace("+00:00", "Z")
pi_dir = home() / ".pi" / "agent" / "sessions" / "proj"

write_pi_session(pi_dir / "mixed.jsonl", [
  # Valid reply
  pi_reply("anthropic", tokens=0, model="claude-sonnet-4-6", timestamp=now_iso,
           usage={"input": 100, "output": 25, "cacheRead": 50, "cacheWrite": 10}),
  # Out-of-range timestamps, bad token types, and malformed JSON must be skipped
  pi_reply("anthropic", tokens=999, model="claude-sonnet-4-6", timestamp="1999-12-31T12:00:00Z"),
  pi_reply("anthropic", tokens=999, model="claude-sonnet-4-6", timestamp="2102-06-01T00:00:00Z"),
  pi_reply("anthropic", tokens=0, model="claude-sonnet-4-6", timestamp=now_iso,
           usage={"input": True, "output": -5, "cacheRead": "bad"}),
  "{not valid json",
])

record = collect("claude", "--force")
expect("record carries schemaVersion 1, 7 recentDays, and skips untrusted rows",
       [record["schemaVersion"], record["id"], len(record["recentDays"]), record["todayTotalTokens"]],
       [1, "claude", 7, 185], record)

# Forked pi session copies parent turns; shared entry ids must count once.
parent = write_pi_session(pi_dir / "parent.jsonl", [
  pi_reply("anthropic", tokens=100, id="m1", model="claude-sonnet-4-6", timestamp=now_iso),
  pi_reply("anthropic", tokens=200, id="m2", model="claude-sonnet-4-6", timestamp=now_iso),
])
write_pi_session(pi_dir / "fork.jsonl", [
  pi_reply("anthropic", tokens=100, id="m1", model="claude-sonnet-4-6", timestamp=now_iso),
  pi_reply("anthropic", tokens=200, id="m2", model="claude-sonnet-4-6", timestamp=now_iso),
  pi_reply("anthropic", tokens=400, id="m3", model="claude-sonnet-4-6", timestamp=now_iso),
], parent=parent)

record = collect("claude", "--force")
expect("forked pi sessions deduplicate parent messages",
       record["todayTotalTokens"], 185 + 700, record)

# ------------------------------------------------------------------ opencode

sandbox()
opencode_db(
  message=[
    ("m1", "ses-1", oc_v1("deepseek", 300, model="deepseek-chat")),
    ("m2", "ses-1", oc_v1("deepseek", 200, model="deepseek-chat")),
  ],
  session_message=[
    ("m3", "ses-2", "assistant", oc_v2("deepseek", 500, model="deepseek-reasoner")),
  ],
)
record = collect("deepseek", "--force")
expect("opencode V1 and V2 stores are both counted",
       [record["ready"], record["totalSessions"], record["todayTotalTokens"]],
       [True, 2, 1000], record)

# ----------------------------------------------------------- Claude routing

sandbox()
claude_code_session("s-local", [("qwen3:32b", 400)], base_url="http://127.0.0.1:11434")
local_rec = collect("local", "--force")
claude_rec = collect("claude", "--force")
expect("Claude Code behind a self-hosted base URL bills non-Claude models to local",
       [local_rec["todayTotalTokens"], claude_rec["todayTotalTokens"]],
       [400, 0], {"local": local_rec, "claude": claude_rec})

# ---------------------------------------------------------------- scan cache

sandbox()
counter = [0]


def grow_deepseek():
  counter[0] += 1
  write_pi_session(home() / ".pi" / "agent" / "sessions" / f"g{counter[0]}.jsonl", [
    pi_reply("deepseek", tokens=50, model="deepseek-chat"),
  ])


adapter = Adapter(
  "deepseek",
  serve=lambda mode: contextlib.nullcontext(),
  grow=grow_deepseek,
)
check_scan_cache(adapter)

# -------------------------------------------------------------- limits cache

sandbox()
write_json(home() / ".claude" / ".credentials.json", {
  "claudeAiOauth": {
    "accessToken": "tok",
    "expiresAt": ms_in(3600),
    "rateLimitTier": "default_claude_max_5x",
    "subscriptionType": "max",
  }
})
fresh_ms = ms_in(0)
# Nobody has said whose login this is, so its limits are kept by its token.
write_json(cache_root() / f"claude-limits-token-{sha256(b'tok').hexdigest()}.json", {
  "fetchedAtMs": fresh_ms,
  "limits": [{"label": "Session (5-hour)", "percent": 0.65, "resetsAt": iso_in(3600)}],
})
reused = collect("claude")
expect("fresh limits cache is reused live without probing",
       [reused["limitsStale"], reused["limitsFetchedAt"], reused["limits"][0]["percent"]],
       [False, fresh_ms, 0.65], reused)

stale = collect("claude", "--force")
expect("unreachable probe keeps cached limits as stale and advises retry",
       [stale["limitsStale"], stale["retryAdvised"], stale["limits"][0]["percent"]],
       [True, True, 0.65], stale)

edit_limits_cache("claude", resets_past=True)
elapsed = collect("claude")
expect("elapsed cached limits window resets to 0% with empty resetsAt",
       [elapsed["limits"][0]["percent"], elapsed["limits"][0]["resetsAt"]],
       [0.0, ""], elapsed)
PY
