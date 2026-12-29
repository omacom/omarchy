#!/bin/bash

# Shared collector contract exercised end-to-end through the real CLI
# (bin/omarchy-agent-usage-* backed by omarchy-agents-core). White-box unit
# tests of the Go engine live in cmd/omarchy-agents/usage/*_test.go.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

freeze_today()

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

# A fork may sort before its parent, even across routes. Assign the copied
# reply once, before filtering by the collector's provider.
sandbox()
sessions = home() / ".pi/agent/sessions/project"
parent = write_pi_session(sessions / "z-parent.jsonl", [
  pi_reply("ollama", 71, "shared", timestamp=now_iso),
])
write_pi_session(sessions / "a-fork.jsonl", [
  pi_reply("unclaimed", 71, "shared", timestamp=now_iso),
  pi_reply("unclaimed", 13, "new", timestamp=now_iso),
], parent=parent)
question = {"type": "message", "id": "ask", "timestamp": now_iso, "message": {"role": "user"}}
write_pi_session(sessions / "z-signed.jsonl", [question, pi_reply("openai-codex", 23, "signed", timestamp=now_iso)])
write_pi_session(sessions / "a-copy.jsonl", [question, pi_reply("unclaimed", 23, "signed", timestamp=now_iso)])


def totals(*agents):
  records = [collect(agent, "--force") for agent in agents]
  return [(r["todayTotalTokens"], r["totalPrompts"]) for r in records]


expect("a renamed copy steals neither tokens nor prompts from the original",
       totals("local", "pi-other", "codex"), [(71, 1), (13, 1), (23, 1)])

# A harness can resume a sign-in response under another entry id. Only
# replies also present in Pi belong to Codex, not the entire harness.
sandbox()
bridge = "KIMCHI-DEV/bridge"
reply = pi_reply(bridge, 91, "original", timestamp=now_iso, api="openai-codex-responses")
reply["message"].update(responseId="resumed", timestamp=ms_in(-1))
write_pi_session(home() / ".pi/agent/sessions/original.jsonl", [question, reply])
write_pi_session(config_home() / "kimchi/harness/sessions/copy.jsonl", [
  question, {**reply, "id": "copy"}, {**question, "id": "new-ask"},
  pi_reply(bridge, 17, "new", timestamp=now_iso, api="openai-codex-responses"),
])
expect("a resumed sign-in response keeps one owner, independent harness work stays put",
       totals("codex", "kimchi", "pi-other"), [(91, 1), (17, 1), (0, 0)])

# Choose between stores before assigning a reply to a provider. A prompt
# without valid spend must not mask V1 spend or be booked a second time.
sandbox()
now_ms = ms_in(0)
opencode_db(
  message=[
    ("model", "move", oc_v1("google", 43, "gemini-pro")),
    ("provider", "move", oc_v1("openai", 47)),
    ("damaged", "move", oc_v1("openai", 53)),
    ("typed", "typed", oc_v1("openai", 59)),
  ],
  session_message=[
    ("model", "move", "assistant", oc_v2("google", 43, "antigravity-gemini-pro")),
    ("provider", "move", "assistant", oc_v2("google", 47)),
    ("damaged", "move", "assistant", oc_v2("google", {"input": False})),
    ("ask_typed", "typed", "user", "{}", now_ms - 1),
    ("typed", "typed", "assistant", oc_v2("google", {"input": False}), now_ms),
    ("ask_failed", "failed", "user", "{}", now_ms - 1),
    ("failed", "failed", "assistant", oc_v2("google", {}), now_ms),
  ],
)
expect("valid OpenCode migrations change owners; broken copies preserve spending and prompts",
       totals("agy", "opencode-other", "codex"), [(43, 1), (47, 2), (53 + 59, 2)])

sandbox()
yesterday_ms = ms_in(-86400)
opencode_db(session_message=[
  ("paid_u", "paid", "user", json.dumps({"time": {"created": yesterday_ms}}), yesterday_ms),
  ("paid_a", "paid", "assistant", oc_v2("demo", 31), now_ms),
  ("bad_u", "bad", "user", json.dumps({"time": {"created": 0}}), now_ms - 1),
  ("bad_a", "bad", "assistant", oc_v2("demo", 41), now_ms),
])
record = collect("opencode-other", "--force")
expect("OpenCode dates paid replies separately from trusted typed prompts",
       [record["todayTotalTokens"], record["totalPrompts"], record["todayPrompts"]], [31 + 41, 1, 0], record)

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
  # Exercise the age policy without changing a shared Pi or OpenCode store.
  claude_code_session(f"g{counter[0]}", [("deepseek-chat", 50)])


adapter = Adapter(
  "deepseek",
  serve=lambda mode: contextlib.nullcontext(),
  grow=grow_deepseek,
)
check_scan_cache(adapter)

# A new shared reply can change owners even while the scan is fresh.
base = collect("deepseek")["todayTotalTokens"]
write_pi_session(home() / ".pi/agent/sessions/new.jsonl", [pi_reply("deepseek", 50, model="deepseek-chat")])
expect("a changed Pi store invalidates a fresh scan even for --limits-only",
       collect("deepseek", "--limits-only")["todayTotalTokens"], base + 50)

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
write_json(cache_root() / "claude-limits.json", {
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
