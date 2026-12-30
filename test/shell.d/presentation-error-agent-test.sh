#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command script

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

mock_bin="$tmp/bin"
mkdir -p "$mock_bin" "$tmp/tmp"

cat >"$mock_bin/setsid" <<'SH'
#!/bin/bash
exec "$@"
SH

cat >"$mock_bin/omarchy-launch-app" <<'SH'
#!/bin/bash
while (( $# > 0 )); do
  if [[ $1 == "--" ]]; then
    shift
    break
  fi
  shift
done
exec "$@"
SH

cat >"$mock_bin/xdg-terminal-exec" <<'SH'
#!/bin/bash
while (( $# > 0 )); do
  if [[ $1 == "-e" ]]; then
    shift
    break
  fi
  shift
done
exec "$@"
SH

cat >"$mock_bin/omarchy-show-logo" <<'SH'
#!/bin/bash
exit 0
SH

cat >"$mock_bin/omarchy-show-done" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >"$TEST_DONE_LOG"
SH

cat >"$mock_bin/omarchy-default-agent" <<'SH'
#!/bin/bash
printf '%s' "${TEST_DEFAULT_AGENT:-}"
SH

cat >"$mock_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$TEST_NOTIFY_LOG"
exit "${TEST_NOTIFY_EXIT:-0}"
SH

cat >"$mock_bin/omarchy-agent" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$TEST_AGENT_LOG"
SH

cat >"$mock_bin/omarchy-i18n" <<'SH'
#!/bin/bash
printf '%s' "$*"
SH

chmod +x "$mock_bin/"*

run_presentation() {
  local default_agent=$1
  local cmd=$2
  rm -f "$tmp/done.log" "$tmp/notify.log" "$tmp/tmp/"omarchy-presentation.*.log
  PATH="$mock_bin:$ROOT/bin:$PATH" \
    TMPDIR="$tmp/tmp" \
    TEST_DEFAULT_AGENT="$default_agent" \
    TEST_DONE_LOG="$tmp/done.log" \
    TEST_NOTIFY_LOG="$tmp/notify.log" \
    "$ROOT/bin/omarchy-launch-floating-terminal-with-presentation" "$cmd"
}

# 1. Success (0): shows done, no notification, cleans up log file.
run_presentation "grok" "echo all good"
[[ $(<"$tmp/done.log") == "0" ]] || fail "success calls omarchy-show-done 0"
[[ ! -e $tmp/notify.log ]] || fail "success must not notify default agent"
[[ -z $(find "$tmp/tmp" -name 'omarchy-presentation.*.log') ]] || fail "success cleans up presentation log"
pass "successful presentation command stays silent and cleans up log"

# 2. Ctrl-C (130): skips omarchy-show-done, no notification, cleans up log file.
if run_presentation "grok" "exit 130"; then
  fail "exit 130 should return 130"
else
  rc=$?
  (( rc == 130 )) || fail "exit 130 preserves exit code" "$rc"
fi
[[ ! -e $tmp/done.log ]] || fail "exit 130 must not call omarchy-show-done"
[[ ! -e $tmp/notify.log ]] || fail "exit 130 must not notify default agent"
[[ -z $(find "$tmp/tmp" -name 'omarchy-presentation.*.log') ]] || fail "exit 130 cleans up presentation log"
pass "Ctrl-C (130) stays silent and cleans up log"

# 3. Failure (1) with default agent configured: notifies default agent with log file and shows done.
run_presentation "grok" "printf 'error: conflict with omarchy-dev\n' >&2; exit 1"
[[ $(<"$tmp/done.log") == "1" ]] || fail "failure calls omarchy-show-done 1"
[[ -s $tmp/notify.log ]] || fail "failure with default agent sends notification"

notify_args=()
while IFS= read -r -d '' arg; do
  notify_args+=("$arg")
done <"$tmp/notify.log"

[[ ${notify_args[0]} == "--urgency" && ${notify_args[1]} == "critical" ]] || fail "notification uses critical urgency"
[[ ${notify_args[2]} == "presentation.commandFailed 1" ]] || fail "notification title uses localized key with exit code"
[[ ${notify_args[3]} == "presentation.commandFailedBody "* ]] || fail "notification body uses localized key with command"
[[ ${notify_args[4]} == "--exec" && ${notify_args[5]} == "omarchy-agent-error" ]] || fail "notification execs omarchy-agent-error"
[[ ${notify_args[6]} == "1" ]] || fail "notification passes exit code"
captured_log="${notify_args[7]}"
[[ -f $captured_log ]] || fail "captured log file is preserved on failure"
grep -Fq "error: conflict with omarchy-dev" "$captured_log" || fail "captured log contains command output"
pass "failed presentation command notifies default agent with captured output"

# 4. Failure (2) without default agent configured: no notification, cleans up log, still shows done.
run_presentation "" "exit 2"
[[ $(<"$tmp/done.log") == "2" ]] || fail "failure without agent still calls omarchy-show-done 2"
[[ ! -e $tmp/notify.log ]] || fail "failure without default agent must not send notification"
[[ -z $(find "$tmp/tmp" -name 'omarchy-presentation.*.log') ]] || fail "failure without default agent cleans up presentation log"
pass "failed presentation command without default agent skips notification and cleans up log"

# 5. Failure (3) when notification delivery fails: cleans up log, still shows done.
TEST_NOTIFY_EXIT=1 run_presentation "grok" "exit 3"
[[ $(<"$tmp/done.log") == "3" ]] || fail "failure with failed notification still calls omarchy-show-done 3"
[[ -s $tmp/notify.log ]] || fail "failure with default agent attempts notification"
[[ -z $(find "$tmp/tmp" -name 'omarchy-presentation.*.log') ]] || fail "failed notification delivery cleans up presentation log"
pass "failed presentation command cleans up log when notification delivery fails"

# 6. omarchy-agent-error builds prompt with command, exit code, log path, and stripped output.
ansi_log="$tmp/ansi.log"
printf '\033[31merror:\033[0m replace omarchy-dev?\r\n\033[2KERROR: foo\r\n' >"$ansi_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_AGENT_LOG="$tmp/agent.log" \
  "$ROOT/bin/omarchy-agent-error" 1 "$ansi_log" "omarchy-channel-set stable"

agent_args=()
while IFS= read -r -d '' arg; do
  agent_args+=("$arg")
done <"$tmp/agent.log"

[[ ${agent_args[0]} == "--pick" && ${agent_args[1]} == "--review" && ${agent_args[2]} == "--prompt" ]] || fail "omarchy-agent-error launches omarchy-agent --pick --review --prompt"
prompt="${agent_args[3]}"
[[ $prompt == *"Command:   omarchy-channel-set stable"* ]] || fail "prompt includes command"
[[ $prompt == *"Exit code: 1"* ]] || fail "prompt includes exit code"
[[ $prompt == *"Log file:  $ansi_log"* ]] || fail "prompt includes log file path"
[[ $prompt == *"error: replace omarchy-dev?"* ]] || fail "prompt includes stripped captured output"
[[ $prompt == *"ERROR: foo"* ]] || fail "prompt preserves text after CSI erase sequence"
pass "omarchy-agent-error hands off failed command and output to default agent"

# 7. omarchy-agent-error bounds captured output by bytes to avoid E2BIG.
huge_log="$tmp/huge.log"
LC_ALL=C printf '%020000d\n' 0 >"$huge_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_AGENT_LOG="$tmp/agent-huge.log" \
  "$ROOT/bin/omarchy-agent-error" 1 "$huge_log" "omarchy-update"
huge_args=()
while IFS= read -r -d '' arg; do
  huge_args+=("$arg")
done <"$tmp/agent-huge.log"
[[ ${huge_args[2]} == "--prompt" ]] || fail "huge launch still passes --prompt"
(( ${#huge_args[3]} > 16000 )) || fail "bounded prompt still carries the captured tail" "${#huge_args[3]}"
(( ${#huge_args[3]} < 17000 )) || fail "prompt is bounded by bytes" "${#huge_args[3]}"
pass "omarchy-agent-error bounds huge output by bytes"

# 8. omarchy-agent-error rejects non-numeric exit code.
if PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-agent-error" nope "$ansi_log" "cmd" >/dev/null 2>&1; then
  fail "omarchy-agent-error must reject non-numeric exit code"
fi
pass "omarchy-agent-error validates exit code"

# 9. A theme-install URL with an embedded token must not land in the saved log
# or the agent prompt when the repository name is refused.
token="ghp_TESTTOKENVALUE"
token_url="https://x-access-token:${token}@example.com/a b.git"
mkdir -p "$tmp/home"
HOME="$tmp/home" run_presentation "grok" "omarchy-theme-install $(printf '%q' "$token_url")"
[[ -s $tmp/notify.log ]] || fail "failed theme install notifies the default agent"
notify_args=()
while IFS= read -r -d '' arg; do
  notify_args+=("$arg")
done <"$tmp/notify.log"
captured_log="${notify_args[7]}"
[[ -f $captured_log ]] || fail "failed theme install keeps a presentation log"
grep -Fq "$token" "$captured_log" && fail "presentation log stores the theme install token"
grep -Fq "[redacted]@example.com/a b.git" "$captured_log" || fail "presentation log keeps the redacted theme URL"
[[ ${notify_args[3]} != *"$token"* ]] || fail "notification body includes the theme install token"
[[ ${notify_args[8]} != *"$token"* ]] || fail "notification exec command includes the theme install token"

PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_AGENT_LOG="$tmp/agent-token.log" \
  "$ROOT/bin/omarchy-agent-error" 1 "$captured_log" "omarchy-theme-install $token_url"
agent_args=()
while IFS= read -r -d '' arg; do
  agent_args+=("$arg")
done <"$tmp/agent-token.log"
[[ ${agent_args[3]} != *"$token"* ]] || fail "agent prompt includes the theme install token"
[[ ${agent_args[3]} == *"[redacted]@example.com/a b.git"* ]] || fail "agent prompt keeps the redacted theme URL"
pass "theme install errors redact embedded HTTPS tokens before agent review"

# 9b. If the redacted copy cannot be written, drop the transcript instead of
# handing the original token to the agent.
cat >"$mock_bin/mktemp" <<'SH'
#!/bin/bash
if [[ ${1-} == *.log.XXXXXX ]]; then
  exit 1
fi
exec /usr/bin/mktemp "$@"
SH
chmod +x "$mock_bin/mktemp"
HOME="$tmp/home" run_presentation "grok" "omarchy-theme-install $(printf '%q' "$token_url")"
[[ -s $tmp/notify.log ]] || fail "failed redaction still notifies the default agent"
notify_args=()
while IFS= read -r -d '' arg; do
  notify_args+=("$arg")
done <"$tmp/notify.log"
[[ ${notify_args[7]} == "-" ]] || fail "failed redaction must not pass the original transcript" "${notify_args[7]}"
[[ -z $(find "$tmp/tmp" -name 'omarchy-presentation.*.log') ]] || fail "failed redaction deletes the unredacted transcript"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_AGENT_LOG="$tmp/agent-nolog.log" \
  "$ROOT/bin/omarchy-agent-error" 1 "-" "omarchy-theme-install $(printf '%q' "$token_url")"
agent_args=()
while IFS= read -r -d '' arg; do
  agent_args+=("$arg")
done <"$tmp/agent-nolog.log"
[[ ${agent_args[0]} == "--pick" && ${agent_args[1]} == "--review" && ${agent_args[2]} == "--prompt" ]] || fail "missing transcript still opens the agent review"
[[ ${agent_args[3]} != *"$token"* ]] || fail "agent prompt includes the theme install token after a dropped transcript"
[[ ${agent_args[3]} == *"Exit code: 1"* ]] || fail "agent prompt keeps the exit code when the transcript is dropped"
rm -f "$mock_bin/mktemp"
pass "failed transcript redaction drops the unredacted log"

# 10. OpenCode review in CLI mode must ask before tools run.
rm -f "$mock_bin/omarchy-agent"
hash -r
mkdir -p "$tmp/home/.config/omarchy/defaults" "$tmp/state/omarchy/agents"
printf '%s\n' opencode >"$tmp/home/.config/omarchy/defaults/agent"
printf '%s\n' '{"opencode":"cli"}' >"$tmp/state/omarchy/agents/launch-modes.json"

cat >"$mock_bin/opencode" <<'SH'
#!/bin/bash
printf '%s\0' opencode "$@" >"$TEST_OPENCODE_LOG"
SH
cat >"$mock_bin/omarchy-launch-tui" <<'SH'
#!/bin/bash
printf '%s\0' "$@" >"$TEST_OPENCODE_LOG"
SH
chmod +x "$mock_bin/opencode" "$mock_bin/omarchy-launch-tui"

review_log="$tmp/opencode-review.log"
printf 'remote: permission denied\n' >"$review_log"
HOME="$tmp/home" \
  XDG_STATE_HOME="$tmp/state" \
  PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_DEFAULT_AGENT="opencode" \
  TEST_OPENCODE_LOG="$tmp/opencode-launch.log" \
  "$ROOT/bin/omarchy-agent-error" 1 "$review_log" "omarchy-theme-install"

opencode_args=()
while IFS= read -r -d '' arg; do
  opencode_args+=("$arg")
done <"$tmp/opencode-launch.log"
[[ ${opencode_args[*]} == *opencode* ]] || fail "review launch starts OpenCode" "${opencode_args[*]}"
[[ ${opencode_args[*]} != *"--auto"* ]] || fail "OpenCode review still auto-approves tools" "${opencode_args[*]}"
[[ ${opencode_args[*]} == *"--prompt"* ]] || fail "OpenCode review still receives the prompt" "${opencode_args[*]}"
pass "OpenCode review asks before running tools"
