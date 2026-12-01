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
  return collect("commandcode", *(args or ("--force",)))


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


first = reply(
  "entry-shared",
  iso_in(0),
  "model-one",
  {"inputTokens": 2, "outputTokens": 3, "cacheReadTokens": 5, "cacheWriteTokens": 7, "costUsd": 0.02},
)
second = reply("entry-yesterday", iso_in(-86400), "model-two", {"inputTokens": 1, "outputTokens": 2})
write_session("project-one", "session-one", [
  {"type": "session", "version": 3, "id": "session-one", "timestamp": "2026-03-10T11:00:00Z"},
  {"type": "message", "id": "user-one", "timestamp": "2026-03-10T11:01:00Z", "message": {"role": "user", "content": []}},
  first,
])
write_session("project-one", "session-two", [second])

# A fork copies old transcript entries. Its copy must not count the same
# request a second time; the checkpoint sidecar is not a session transcript.
write_session("project-two", "session-fork", [first])
write_session("project-one", "session-one.checkpoints", [first])

record = commandcode("--force")
expect("assistant usage is counted once across forked transcript copies",
       [record["ready"], record["hasLocalStats"], record["todayPrompts"], record["todaySessions"],
        record["todayTotalTokens"], record["totalPrompts"], record["totalSessions"]],
       [True, True, 1, 1, 17, 2, 2], record)
expect("usage is grouped by model and includes Command Code's cached tokens",
       record["modelUsage"],
       {
         "model-one": {"inputTokens": 2, "outputTokens": 3, "cacheReadInputTokens": 5, "cacheCreationInputTokens": 7},
         "model-two": {"inputTokens": 1, "outputTokens": 2, "cacheReadInputTokens": 0, "cacheCreationInputTokens": 0},
       }, record)
expect("persisted cost is exposed as local estimated spend",
       record["spend"]["amount"], 0.02, record)

# A malformed line makes the scan incomplete; after the file is repaired,
# the next ordinary run must rescan rather than reuse an incomplete cache.
bad_file = write_session("project-three", "session-three", [
  {"type": "session", "version": 3, "id": "session-three"},
])
with bad_file.open("a", encoding="utf-8") as handle:
  handle.write("{broken json\n")
commandcode("--force")
with bad_file.open("a", encoding="utf-8") as handle:
  handle.write(json.dumps(reply("entry-three", iso_in(0), "model-three", {"inputTokens": 4})) + "\n")
record = commandcode()
expect("an incomplete scan is not cached",
       [record["totalPrompts"], record["todayTotalTokens"]], [3, 21], record)
PY
