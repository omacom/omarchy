#!/bin/bash

# Command Code keeps reply usage in per-project session transcripts under its
# home. These fixtures hold the JSONL format and the copies a fork can make.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *


def commandcode(*args):
  return collect("commandcode", *args)


projects = home() / ".commandcode" / "projects"
record = commandcode()
expect("a machine without Command Code sessions has no local stats",
       [record["ready"], record["hasLocalStats"]], [False, False], record)


def write_session(project, session, entries):
  path = projects / project / f"{session}.jsonl"
  path.parent.mkdir(parents=True, exist_ok=True)
  path.write_text("".join(json.dumps(entry) + "\n" for entry in entries), encoding="utf-8")
  return path


def reply(entry_id, timestamp, model, usage):
  return {
    "type": "message",
    "id": entry_id,
    "parentId": None,
    "timestamp": timestamp,
    "message": {"role": "assistant", "content": []},
    "model": model,
    "usage": usage,
  }


def typed_prompt(entry_id, timestamp):
  return {
    "type": "message",
    "id": entry_id,
    "parentId": None,
    "timestamp": timestamp,
    "message": {"role": "user", "content": [], "meta": {"source": "user"}},
  }


first = reply(
  "entry-shared",
  iso_in(0),
  "model-one",
  {"inputTokens": 2, "outputTokens": 3, "cacheReadTokens": 5, "cacheWriteTokens": 7, "costUsd": 0.02},
)
tool_message = {
  "type": "message",
  "id": "tool-message",
  "timestamp": iso_in(0),
  "message": {"role": "user", "content": [], "meta": {"source": "tool"}},
}
second_reply = reply("entry-shared-step", iso_in(0), "model-one", {"outputTokens": 1})
second = reply("entry-yesterday", iso_in(-86400), "model-two", {"inputTokens": 1, "outputTokens": 2})
first_prompt = typed_prompt("user-one", iso_in(0))
second_prompt = typed_prompt("user-two", iso_in(-86400))
write_session("project-one", "session-one", [
  {"type": "session", "version": 3, "id": "session-one", "timestamp": "2026-03-10T11:00:00Z"},
  first_prompt,
  tool_message,
  first,
  second_reply,
])
write_session("project-one", "session-two", [second_prompt, second])

# A fork copies old transcript entries. Its copy must not count the same
# request a second time; the checkpoint sidecar is not a session transcript.
write_session("project-two", "session-fork", [first_prompt, first])
write_session("project-one", "session-one.checkpoints.jsonl", [first])

record = commandcode("--force")
expect("typed prompts and usage are deduplicated across forked transcripts",
       [record["ready"], record["hasLocalStats"], record["todayPrompts"], record["todaySessions"],
        record["todayTotalTokens"], record["totalPrompts"], record["totalSessions"]],
       [True, True, 1, 1, 18, 2, 2], record)
expect("tool messages and additional assistant replies do not add prompts",
       [record["todayPrompts"], record["totalPrompts"]], [1, 2], record)
expect("usage is grouped by model and includes Command Code's cached tokens",
       record["modelUsage"],
       {
         "model-one": {"inputTokens": 2, "outputTokens": 4, "cacheReadInputTokens": 5, "cacheCreationInputTokens": 7},
         "model-two": {"inputTokens": 1, "outputTokens": 2, "cacheReadInputTokens": 0, "cacheCreationInputTokens": 0},
       }, record)
expect("persisted cost is exposed as local estimated spend",
       record["spend"]["amount"], 0.02, record)

# A malformed line makes the scan incomplete; after the file is repaired,
# the next ordinary run must rescan rather than reuse an incomplete cache.
bad_file = write_session("project-three", "session-three", [
  {"type": "session", "version": 3, "id": "session-three"},
  typed_prompt("user-three", iso_in(0)),
])
with bad_file.open("a", encoding="utf-8") as handle:
  handle.write("{broken json\n")
# The earlier successful scan is unrelated to this incomplete-scan check;
# remove it so the ordinary run must rely on the incomplete scan not caching.
for cache_file in cache_root().glob("commandcode-scan-*.json"):
  cache_file.unlink()
commandcode("--force")
with bad_file.open("a", encoding="utf-8") as handle:
  handle.write(json.dumps(reply("entry-three", iso_in(0), "model-three", {"inputTokens": 4})) + "\n")
record = commandcode()
expect("an incomplete scan is not cached",
       [record["totalPrompts"], record["todayPrompts"], record["todayTotalTokens"]], [3, 2, 22], record)

# The shared cache contract grows local usage between normal, near-limit, and
# forced runs, and checks stale, future, and other-day scan timestamps.
sandbox()
projects = home() / ".commandcode" / "projects"
growth = [0]


def grow_commandcode_session():
  growth[0] += 1
  index = growth[0]
  write_session("cache-contract", f"session-{index}", [
    typed_prompt(f"prompt-{index}", today_stamp()),
    reply(f"reply-{index}", today_stamp(), "model-cache", {"inputTokens": index}),
  ])


adapter = Adapter(
  "commandcode",
  grow=grow_commandcode_session,
  measure=lambda usage: (usage["totalPrompts"], usage["totalSessions"], usage["todayTotalTokens"]),
)
check_scan_cache(adapter)
PY
