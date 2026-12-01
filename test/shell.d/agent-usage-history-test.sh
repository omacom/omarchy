#!/bin/bash

# Tokens by day and model: the `history` field the Claude collector keeps
# next to `recentDays`, from its transcripts and from the stats-cache fallback
# a machine without transcripts reads.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox
require_command rg

python3 - <<'PY'
from agent_usage_fixtures import *

STAMP = today_stamp()


def message(message_id, output, model):
  return {"timestamp": STAMP, "type": "assistant", "sessionId": "session-1", "uuid": f"event-{message_id}",
          "message": {"id": message_id, "role": "assistant", "model": model,
                      "usage": {"input_tokens": 0, "cache_creation_input_tokens": 0, "cache_read_input_tokens": 0, "output_tokens": output}}}


# Transcripts: each model's days add up to what the model used in all.
sandbox()
path = home() / ".claude" / "projects" / "example" / "session.jsonl"
path.parent.mkdir(parents=True)
path.write_text("".join(json.dumps(line) + "\n" for line in (
  message("m1", 100, "claude-opus"), message("m2", 40, "claude-haiku"), message("m3", 60, "claude-opus"))))
record = collect("claude", "--force")
today = record["activeDates"][0]
expect("Claude keeps each day's tokens by model", record["history"], {today: {"claude-opus": 160, "claude-haiku": 40}}, record)
expect("Claude's history adds up to its model totals",
       {model: sum(day.get(model, 0) for day in record["history"].values()) for model in record["modelUsage"]},
       {model: sum(usage.values()) for model, usage in record["modelUsage"].items()}, record)

# Without transcripts, the stats cache gives every day it knows, not the week.
sandbox()
write_json(home() / ".claude" / "stats-cache.json", {
  "version": 2,
  "dailyModelTokens": [
    {"date": "2026-01-02", "tokensByModel": {"claude-opus": 999}},
    {"date": today, "tokensByModel": {"claude-opus": 50, "claude-haiku": 7}},
  ],
  "modelUsage": {},
})
record = collect("claude", "--force")
expect("Claude's stats-cache fallback keeps every day's tokens by model, not just the week", record["history"], {
  "2026-01-02": {"claude-opus": 999},
  today: {"claude-opus": 50, "claude-haiku": 7},
}, record)
PY
