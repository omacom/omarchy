#!/bin/bash

set -euo pipefail

# shellcheck source=test/shell.d/base-test.sh
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_quickshell "CommandRunner unit test"

qml_fixture_scratch

calls_file="$QML_FIXTURE_TMP/debounce-calls.log"
restart_calls_file="$QML_FIXTURE_TMP/restart-calls.log"
: >"$calls_file"
: >"$restart_calls_file"

cat >"$QML_FIXTURE_TMP/bin/cr-record" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_QML_TEST_CALLS"
printf '%s' "$*"
STUB
chmod +x "$QML_FIXTURE_TMP/bin/cr-record"

cat >"$QML_FIXTURE_TMP/bin/cr-restart" <<'STUB'
#!/bin/bash
printf '%s\n' "$*" >>"$OMARCHY_QML_TEST_RESTART_CALLS"
printf '%s' "$*"
STUB
chmod +x "$QML_FIXTURE_TMP/bin/cr-restart"

cat >"$QML_FIXTURE_TMP/bin/cr-slow" <<'STUB'
#!/bin/bash
exit_code="${1:-9}"
got_term=0
trap 'got_term=1' TERM
trap ':' INT HUP
printf 'stale-out-%s' "$exit_code"
printf 'stale-err-%s' "$exit_code" >&2
# Wait for SIGTERM from CommandRunner.cancel() so the process cannot exit
# prematurely before cancellation even if the QML event loop stalls under load.
waited=0
while (( got_term == 0 && waited < 160 )); do
  sleep 0.05 </dev/null >/dev/null 2>&1 &
  wait $! 2>/dev/null || true
  waited=$((waited + 1))
done
# Remain alive briefly after SIGTERM so cancel()+run()/trigger() queues behind
# the exiting process before it terminates non-zero. If SIGTERM never arrived,
# record a marker so the harness fails instead of mistaking a timeout for cancel.
if (( got_term == 0 )); then
  printf 'timed-out-without-sigterm-%s\n' "$exit_code" >>"${OMARCHY_QML_TEST_RESTART_CALLS:-/dev/null}"
  exit 99
fi
sleep 0.1 </dev/null >/dev/null 2>&1
exit "$exit_code"
STUB
chmod +x "$QML_FIXTURE_TMP/bin/cr-slow"

OMARCHY_QML_TEST_CALLS="$calls_file" \
OMARCHY_QML_TEST_RESTART_CALLS="$restart_calls_file" \
  run_qml_fixture command-runner "CommandRunner handles stdout, JSON, errors, debounce, cancel, cancel+restart, and re-trigger" Ui Commons

debounce_calls=$(wc -l <"$calls_file")
(( debounce_calls == 1 )) ||
  fail "CommandRunner debounceMs coalesced rapid calls into 1 execution (got $debounce_calls)" "$(cat "$calls_file")"
[[ $(<"$calls_file") == "third" ]] ||
  fail "CommandRunner debounceMs ran the latest command ('third')" "$(cat "$calls_file")"
pass "CommandRunner debounceMs coalesced 3 rapid calls into 1 execution with final arguments"

expected_restarts=$'fresh-run\nfresh-trigger'
[[ $(<"$restart_calls_file") == "$expected_restarts" ]] ||
  fail "CommandRunner cancel()+run()/trigger() launched queued commands after slow process exited" "$(cat "$restart_calls_file")"
pass "CommandRunner cancel()+run()/trigger() queued and launched new commands without stale results"

grep -q '\[CommandRunner\]' "$QML_FIXTURE_LOG" ||
  fail "CommandRunner emitted structured [CommandRunner] console.warn diagnostics" "$(cat "$QML_FIXTURE_LOG")"
pass "CommandRunner emitted structured [CommandRunner] console.warn diagnostics"
