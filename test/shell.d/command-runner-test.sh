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
