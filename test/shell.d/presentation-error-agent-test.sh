#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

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

# Stub script(1) so the test works identically on Linux (util-linux) and macOS (BSD).
cat >"$mock_bin/script" <<'SH'
#!/bin/bash
cmd=""
log=""
while (( $# > 0 )); do
  case "$1" in
    -qefc)
      cmd="$2"
      log="$3"
      shift 3
      ;;
    *)
      shift
      ;;
  esac
done
set +e
bash -c "$cmd" >"$log" 2>&1
rc=$?
exit "$rc"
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

# 6. Fallback without script(1): still captures output, preserves exit code, and notifies default agent.
no_script_bin="$tmp/no-script-bin"
mkdir -p "$no_script_bin"
for tool in bash mktemp rm tee; do
  ln -s "$(command -v "$tool")" "$no_script_bin/$tool"
done
mock_bin_no_script="$tmp/mock-no-script"
mkdir -p "$mock_bin_no_script"
for tool in setsid omarchy-launch-app xdg-terminal-exec omarchy-show-logo omarchy-show-done omarchy-default-agent omarchy-notification-send omarchy-agent; do
  ln -s "$mock_bin/$tool" "$mock_bin_no_script/$tool"
done
rm -f "$tmp/done.log" "$tmp/notify.log" "$tmp/tmp/"omarchy-presentation.*.log
PATH="$mock_bin_no_script:$ROOT/bin:$no_script_bin" \
  TMPDIR="$tmp/tmp" \
  TEST_DEFAULT_AGENT="grok" \
  TEST_DONE_LOG="$tmp/done.log" \
  TEST_NOTIFY_LOG="$tmp/notify.log" \
  "$ROOT/bin/omarchy-launch-floating-terminal-with-presentation" "printf 'fallback stderr\n' >&2; exit 4" >/dev/null
[[ $(<"$tmp/done.log") == "4" ]] || fail "fallback without script calls omarchy-show-done 4"
[[ -s $tmp/notify.log ]] || fail "fallback without script sends notification"
fallback_notify_args=()
while IFS= read -r -d '' arg; do
  fallback_notify_args+=("$arg")
done <"$tmp/notify.log"
[[ ${fallback_notify_args[6]} == "4" ]] || fail "fallback without script passes exit code"
fallback_log="${fallback_notify_args[7]}"
[[ -f $fallback_log ]] || fail "fallback without script preserves log file"
grep -Fq "fallback stderr" "$fallback_log" || fail "fallback without script captures command output"
pass "fallback without script captures output and notifies default agent"

# 7. omarchy-agent-error builds prompt with command, exit code, log path, and stripped output.
ansi_log="$tmp/ansi.log"
printf '\033[31merror:\033[0m replace omarchy-dev?\r\n' >"$ansi_log"
PATH="$mock_bin:$ROOT/bin:$PATH" \
  TEST_AGENT_LOG="$tmp/agent.log" \
  "$ROOT/bin/omarchy-agent-error" 1 "$ansi_log" "omarchy-channel-set stable"

agent_args=()
while IFS= read -r -d '' arg; do
  agent_args+=("$arg")
done <"$tmp/agent.log"

[[ ${agent_args[0]} == "--pick" && ${agent_args[1]} == "--prompt" ]] || fail "omarchy-agent-error launches omarchy-agent --pick --prompt"
prompt="${agent_args[2]}"
[[ $prompt == *"Command:   omarchy-channel-set stable"* ]] || fail "prompt includes command"
[[ $prompt == *"Exit code: 1"* ]] || fail "prompt includes exit code"
[[ $prompt == *"Log file:  $ansi_log"* ]] || fail "prompt includes log file path"
[[ $prompt == *"error: replace omarchy-dev?"* ]] || fail "prompt includes stripped captured output"
pass "omarchy-agent-error hands off failed command and output to default agent"

# 8. omarchy-agent-error rejects non-numeric exit code.
if PATH="$mock_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-agent-error" nope "$ansi_log" "cmd" >/dev/null 2>&1; then
  fail "omarchy-agent-error must reject non-numeric exit code"
fi
pass "omarchy-agent-error validates exit code"
