#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

export XDG_RUNTIME_DIR="$TMPDIR/run"
mkdir -m 700 "$XDG_RUNTIME_DIR"

# PreToolUse rewrites omarchy agent computer/browser/port commands for Claude subagents.
out=$("$ROOT/bin/omarchy-agent-helper-hook" <<'JSON'
{"hook_event_name":"PreToolUse","session_id":"abcdef1234567890","agent_id":"sub-987654321","permission_mode":"default","tool_input":{"command":"omarchy agent computer windows"}}
JSON
)
got_cmd=$(jq -r '.hookSpecificOutput.updatedInput.command' <<<"$out")
[[ $got_cmd == $'export OMARCHY_AGENT_SESSION=claude-abcdef1234567-sub9876\nomarchy agent computer windows' ]] ||
  fail "PreToolUse injects per-helper OMARCHY_AGENT_SESSION" "$out"
pass "omarchy-agent-helper-hook isolates Claude subagent computer commands"

# Non-subagent calls (no agent_id) and non-omarchy commands pass through untouched.
out=$("$ROOT/bin/omarchy-agent-helper-hook" <<'JSON'
{"hook_event_name":"PreToolUse","session_id":"abcdef1234567890","tool_input":{"command":"omarchy agent computer windows"}}
JSON
)
[[ -z $out ]] || fail "main session commands are not rewritten" "$out"

out=$("$ROOT/bin/omarchy-agent-helper-hook" <<'JSON'
{"hook_event_name":"PreToolUse","session_id":"abcdef1234567890","agent_id":"sub-987654321","permission_mode":"auto","tool_input":{"command":"omarchy agent computer windows"}}
JSON
)
[[ -n $out ]] || fail "CLI auto mode still rewrites subagent commands" "$out"

out=$(CLAUDE_CODE_ENTRYPOINT=sdk "$ROOT/bin/omarchy-agent-helper-hook" <<'JSON'
{"hook_event_name":"PreToolUse","session_id":"abcdef1234567890","agent_id":"sub-987654321","permission_mode":"auto","tool_input":{"command":"omarchy agent computer windows"}}
JSON
)
[[ -z $out ]] || fail "non-CLI auto mode skips command rewriting" "$out"
pass "omarchy-agent-helper-hook skips main sessions and non-CLI auto mode"

# SubagentStop tears down only the subagent's own browser and desktop if running.
mock_bin="$TMPDIR/bin"
mkdir -p "$mock_bin"
LOG="$TMPDIR/stop.log"
cat >"$mock_bin/omarchy-agent-browser" <<'SH'
#!/bin/bash
printf 'browser %s\n' "$*" >>"$LOG"
SH
cat >"$mock_bin/omarchy-agent-computer" <<'SH'
#!/bin/bash
printf 'computer %s\n' "$*" >>"$LOG"
SH
chmod +x "$mock_bin/omarchy-agent-browser" "$mock_bin/omarchy-agent-computer"

desktop="claude-abcdef1234567-sub9876"
mkdir -p "$XDG_RUNTIME_DIR/omarchy-browser/$desktop" "$XDG_RUNTIME_DIR/omarchy-computer/$desktop/desktop"
python3 -c 'import socket,sys; s=socket.socket(socket.AF_UNIX); s.bind(sys.argv[1])' "$XDG_RUNTIME_DIR/omarchy-browser/$desktop/socket"
touch "$XDG_RUNTIME_DIR/omarchy-computer/$desktop/desktop/up"

LOG="$LOG" PATH="$mock_bin:$PATH" "$ROOT/bin/omarchy-agent-helper-hook" <<'JSON'
{"hook_event_name":"SubagentStop","session_id":"abcdef1234567890","agent_id":"sub-987654321"}
JSON
grep -Fqx "browser --desktop $desktop quit" "$LOG" || fail "SubagentStop quits the helper's browser" "$(cat "$LOG")"
grep -Fqx "computer --desktop $desktop stop" "$LOG" || fail "SubagentStop stops the helper's desktop" "$(cat "$LOG")"
pass "omarchy-agent-helper-hook stops a subagent's desktop and browser on SubagentStop"
