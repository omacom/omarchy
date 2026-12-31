#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

TMPDIR=$(mktemp -d)
trap 'kill ${pids[*]:-} 2>/dev/null || true; rm -rf "$TMPDIR"' EXIT

TOOLS="$ROOT/default/agents/bin"
pids=()

# Unique marker so we never match unrelated host processes.
tag="omarchy-pkill-test-$$"

# Start three sleeper processes: agent A, agent B, and a human process (no agent env).
(
  unset CLAUDE_CODE_SESSION_ID CODEX_THREAD_ID OPENCODE_SESSION_ID PI_SESSION_ID OMARCHY_AGENT_SESSION
  exec -a "$tag" sleep 30
) &
pid_person=$!
pids+=($pid_person)

(
  unset CLAUDE_CODE_SESSION_ID CODEX_THREAD_ID OPENCODE_SESSION_ID PI_SESSION_ID OMARCHY_AGENT_SESSION
  export CLAUDE_CODE_SESSION_ID="session-alpha-12345"
  exec -a "$tag" sleep 30
) &
pid_a=$!
pids+=($pid_a)

(
  unset CLAUDE_CODE_SESSION_ID CODEX_THREAD_ID OPENCODE_SESSION_ID PI_SESSION_ID OMARCHY_AGENT_SESSION
  export CODEX_THREAD_ID="session-beta-67890"
  exec -a "$tag" sleep 30
) &
pid_b=$!
pids+=($pid_b)

sleep 0.2

# Agent A runs pkill -f "$tag": only pid_a should end; pid_b and pid_person must survive.
err=$(
  unset CLAUDE_CODE_SESSION_ID CODEX_THREAD_ID OPENCODE_SESSION_ID PI_SESSION_ID OMARCHY_AGENT_SESSION
  CLAUDE_CODE_SESSION_ID="session-alpha-12345" PATH="$TOOLS:$PATH" pkill -f "$tag" 2>&1
)
sleep 0.2
! kill -0 "$pid_a" 2>/dev/null || fail "agent A's pkill ends its own process"
kill -0 "$pid_b" 2>/dev/null || fail "agent A's pkill leaves agent B's process running"
kill -0 "$pid_person" 2>/dev/null || fail "agent A's pkill leaves the person's process running"
grep -Fq "another agent's" <<<"$err" || fail "pkill notes another agent's process was left running" "$err"
grep -Fq "the person's" <<<"$err" || fail "pkill notes the person's process was left running" "$err"
pass "agent pkill ends only the calling agent's processes and explains what it left running"

# Agent A running pkill again finds no owned process and exits 1.
status=0
(
  unset CLAUDE_CODE_SESSION_ID CODEX_THREAD_ID OPENCODE_SESSION_ID PI_SESSION_ID OMARCHY_AGENT_SESSION
  CLAUDE_CODE_SESSION_ID="session-alpha-12345" PATH="$TOOLS:$PATH" pkill -f "$tag" >/dev/null 2>&1
) || status=$?
(( status == 1 )) || fail "agent pkill exits 1 when only other owners match" "exit $status"
kill -0 "$pid_b" 2>/dev/null && kill -0 "$pid_person" 2>/dev/null ||
  fail "other processes stay alive after unmatched agent pkill"
pass "agent pkill exits 1 when no matching process belongs to the caller"

# killall (symlink to pkill) applies the same per-agent ownership boundary.
comm_tag="omka$$"
comm_tag="${comm_tag:0:15}"
(
  unset CLAUDE_CODE_SESSION_ID CODEX_THREAD_ID OPENCODE_SESSION_ID PI_SESSION_ID OMARCHY_AGENT_SESSION
  export CLAUDE_CODE_SESSION_ID="session-alpha-12345"
  ln -sf "$(command -v sleep)" "$TMPDIR/$comm_tag"
  exec "$TMPDIR/$comm_tag" 30
) &
pid_ka_a=$!
pids+=($pid_ka_a)
(
  unset CLAUDE_CODE_SESSION_ID CODEX_THREAD_ID OPENCODE_SESSION_ID PI_SESSION_ID OMARCHY_AGENT_SESSION
  export CODEX_THREAD_ID="session-beta-67890"
  ln -sf "$(command -v sleep)" "$TMPDIR/$comm_tag"
  exec "$TMPDIR/$comm_tag" 30
) &
pid_ka_b=$!
pids+=($pid_ka_b)
sleep 0.2
(
  unset CLAUDE_CODE_SESSION_ID CODEX_THREAD_ID OPENCODE_SESSION_ID PI_SESSION_ID OMARCHY_AGENT_SESSION
  CLAUDE_CODE_SESSION_ID="session-alpha-12345" PATH="$TOOLS:$PATH" killall "$comm_tag" 2>/dev/null
)
sleep 0.2
! kill -0 "$pid_ka_a" 2>/dev/null || fail "agent A's killall ends its own process"
kill -0 "$pid_ka_b" 2>/dev/null || fail "agent A's killall leaves agent B's process running"
pass "agent killall ends only the calling agent's processes"

# xdg-open wrapper routes URLs and local HTML to omarchy-agent-browser in agent shells,
# and passes non-URLs and non-agent calls through to system xdg-open.
mock_bin="$TMPDIR/mock-bin"
mkdir -p "$mock_bin"
BROWSER_LOG="$TMPDIR/browser.log"
SYSTEM_OPEN_LOG="$TMPDIR/system-open.log"

cat >"$mock_bin/omarchy-agent-browser" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$BROWSER_LOG"
SH
cat >"$mock_bin/xdg-open" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$SYSTEM_OPEN_LOG"
SH
chmod +x "$mock_bin/omarchy-agent-browser" "$mock_bin/xdg-open"

printf '<h1>hi</h1>\n' >"$TMPDIR/page.html"
printf 'plain\n' >"$TMPDIR/notes.txt"

: >"$BROWSER_LOG"
: >"$SYSTEM_OPEN_LOG"
(
  unset CLAUDE_CODE_SESSION_ID CODEX_THREAD_ID OPENCODE_SESSION_ID PI_SESSION_ID OMARCHY_AGENT_SESSION
  export CLAUDE_CODE_SESSION_ID="session-alpha-12345"
  export BROWSER_LOG SYSTEM_OPEN_LOG
  PATH="$TOOLS:$mock_bin:$PATH" xdg-open "https://example.com" 2>/dev/null
  PATH="$TOOLS:$mock_bin:$PATH" xdg-open "$TMPDIR/page.html" 2>/dev/null
  PATH="$TOOLS:$mock_bin:$PATH" xdg-open "$TMPDIR/notes.txt" 2>/dev/null
)
grep -Fqx "open https://example.com" "$BROWSER_LOG" ||
  fail "agent xdg-open sends https URLs to omarchy-agent-browser" "$(cat "$BROWSER_LOG")"
grep -Fqx "open file://$TMPDIR/page.html" "$BROWSER_LOG" ||
  fail "agent xdg-open sends local HTML files to omarchy-agent-browser" "$(cat "$BROWSER_LOG")"
grep -Fqx "$TMPDIR/notes.txt" "$SYSTEM_OPEN_LOG" ||
  fail "agent xdg-open passes non-HTML files to system xdg-open" "$(cat "$SYSTEM_OPEN_LOG")"

: >"$BROWSER_LOG"
: >"$SYSTEM_OPEN_LOG"
(
  unset CLAUDE_CODE_SESSION_ID CODEX_THREAD_ID OPENCODE_SESSION_ID PI_SESSION_ID OMARCHY_AGENT_SESSION
  export BROWSER_LOG SYSTEM_OPEN_LOG
  PATH="$TOOLS:$mock_bin:$PATH" xdg-open "https://example.com"
)
[[ ! -s $BROWSER_LOG ]] || fail "non-agent xdg-open never calls omarchy-agent-browser"
grep -Fqx "https://example.com" "$SYSTEM_OPEN_LOG" ||
  fail "non-agent xdg-open passes URLs straight to system xdg-open"
pass "agent xdg-open routes web pages to omarchy-agent-browser without affecting other opens"

# omarchy-agent-account-exec puts default/agents/bin on PATH without duplicating it
fake_home="$TMPDIR/home"
fake_cli="$TMPDIR/cli"
mkdir -p "$fake_home/.local/state/omarchy/agent-accounts/bin" "$fake_cli"
cat >"$fake_cli/claude" <<'SH'
#!/bin/bash
printf '%s\n' "$PATH"
SH
cat >"$fake_cli/omarchy-agent-account-home" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$fake_cli/claude" "$fake_cli/omarchy-agent-account-home"

out_path=$(HOME="$fake_home" OMARCHY_PATH="$ROOT" PATH="$TOOLS:$fake_cli:$PATH" \
  "$ROOT/bin/omarchy-agent-account-exec" claude)
[[ $out_path == "$fake_home/.local/state/omarchy/agent-accounts/bin:$TOOLS:"* ]] ||
  fail "omarchy-agent-account-exec places default/agents/bin right after dispatchers" "$out_path"
count=$(tr ':' '\n' <<<"$out_path" | grep -Fxc "$TOOLS")
(( count == 1 )) || fail "omarchy-agent-account-exec does not duplicate default/agents/bin on PATH" "$out_path"
pass "omarchy-agent-account-exec adds default/agents/bin to agent PATH without duplication"
