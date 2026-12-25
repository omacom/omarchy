#!/bin/bash

# The Amazon Bedrock collector: tokens and the costs opencode and pi wrote
# beside their Bedrock replies, with no AWS API call.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$SHELL_TEST_DIR/agent-usage-helpers.sh"

agent_sandbox

python3 - <<'PY'
from agent_usage_fixtures import *

sandbox()
row = json.loads(oc_v2("amazon-bedrock", {"input": 10, "output": 5, "reasoning": 2,
                                           "cache": {"read": 100, "write": 7}}, model="us.anthropic.claude-test"))
row["cost"] = 0.5
opencode_db(session_message=[("msg_bedrock", "ses_bedrock", "assistant", json.dumps(row))])
write_pi_session(home() / ".pi/agent/sessions/project/session.jsonl", [
  pi_reply("bedrock", tokens=20, model="anthropic.claude-test"),
])
record = collect("bedrock", "--force")

expect("Bedrock's opencode and pi usage is one record",
       [record["ready"], record["hasLocalStats"], record["hasPromptStats"],
        record["usageStatusText"], record["todayTotalTokens"]],
       [True, True, True, "", 144], record)
expect("the costs the stores wrote are estimated spend",
       [record["spend"]["amount"], record["spend"]["estimated"], record["spend"]["days"][-1]],
       [0.5, True, 0.5], record)
expect("both provider spellings name their models",
       sorted(record["modelUsage"]),
       ["anthropic.claude-test", "us.anthropic.claude-test"], record)

# An empty machine has no Bedrock record to show.
sandbox()
record = collect("bedrock", "--force")
expect("a machine with no Bedrock usage stays hidden",
       [record["ready"], record["hasLocalStats"], record["usageStatusText"], record["modelUsage"]],
       [False, False, "", {}], record)

# ---------------------------------------------------------------- contract

sandbox()
def grow():
  grow.count = getattr(grow, "count", 0) + 1
  write_pi_session(home() / f".pi/agent/sessions/grow-{grow.count}/session.jsonl",
                   [pi_reply("amazon-bedrock", tokens=10 * grow.count, id=f"bedrock-grow-{grow.count}")])

adapter = Adapter("bedrock", grow=grow, measure=lambda record: record["todayTotalTokens"],
                  pi_root=lambda: home() / ".pi/agent/sessions")
check_scan_cache(adapter)
PY