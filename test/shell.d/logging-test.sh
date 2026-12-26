#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

work_dir=$(mktemp -d)
trap 'rm -rf "$work_dir"' EXIT

failing_script="$work_dir/fail.sh"
log_file="$work_dir/install.log"
console_out="$work_dir/console.out"
console_err="$work_dir/console.err"
unset OMARCHY_LOG_TO_STDOUT OMARCHY_INSTALL
cat >"$failing_script" <<'SCRIPT'
echo "about to fail"
false
SCRIPT

set +e
(
  set -euo pipefail
  export OMARCHY_INSTALL_LOG_FILE="$log_file"
  source "$ROOT/install/helpers/logging.sh"
  run_logged "$failing_script"
  echo "unreachable"
) >"$console_out" 2>"$console_err"
status=$?
set -e

(( status == 1 )) || fail "run_logged returns failing script status"
grep -qF "Starting: $failing_script" "$log_file" || fail "run_logged logs script start"
grep -qF "about to fail" "$log_file" || fail "run_logged captures script output"
grep -qF "Failed: $failing_script (exit code: 1)" "$log_file" || fail "run_logged logs failed script before errexit exits"
[[ $(<"$console_err") == "Error: setup failed in $failing_script (exit code: 1). See $log_file for details." ]] ||
  fail "file logging identifies the failed script, status, and log path on stderr" "$(<"$console_err")"
[[ ! -s $console_out ]] || fail "file logging keeps the failure report off stdout" "$(<"$console_out")"
if grep -qF "unreachable" "$log_file" "$console_out" "$console_err"; then
  fail "file logging stops the caller on non-zero exit"
fi

stdout_log="$work_dir/stdout.log"
set +e
(
  set -euo pipefail
  export OMARCHY_INSTALL_LOG_FILE="$work_dir/iso-owned.log"
  export OMARCHY_LOG_TO_STDOUT=1
  source "$ROOT/install/helpers/logging.sh"
  run_logged "$failing_script"
) >"$stdout_log" 2>&1
stdout_status=$?
set -e

(( stdout_status == 1 )) || fail "stdout run_logged returns failing script status"
[[ ! -e $work_dir/iso-owned.log ]] || fail "stdout logging mode does not write directly to install log"
grep -qF "Starting: $failing_script" "$stdout_log" || fail "stdout logging mode emits script start"
grep -qF "about to fail" "$stdout_log" || fail "stdout logging mode emits script output"
grep -qF "Failed: $failing_script (exit code: 1)" "$stdout_log" || fail "stdout logging mode emits failure marker"
if grep -qF "Error: setup failed" "$stdout_log"; then
  fail "stdout logging mode does not duplicate its failure report"
fi

pass "run_logged records failures under errexit"

# Reproduce the silent exit 127 from a missing setup command without running
# any real system setup. Its shell diagnostic stays in the log, while stderr
# identifies the failed leaf and points to the details.
missing_cmd="omarchy-missing-setup-command-$$"
cat >"$failing_script" <<SCRIPT
$missing_cmd
echo "unreachable"
SCRIPT

set +e
(
  set -euo pipefail
  export OMARCHY_INSTALL_LOG_FILE="$log_file"
  source "$ROOT/install/helpers/logging.sh"
  run_logged "$failing_script"
  echo "unreachable"
) >"$console_out" 2>"$console_err"
status=$?
set -e

(( status == 127 )) || fail "run_logged preserves missing-command status 127" "got $status"
[[ $(<"$console_err") == "Error: setup failed in $failing_script (exit code: 127). See $log_file for details." ]] ||
  fail "a missing setup command reports its failed leaf and log path on stderr" "$(<"$console_err")"
[[ ! -s $console_out ]] || fail "a missing setup command keeps its failure report off stdout" "$(<"$console_out")"
grep -qF "$missing_cmd" "$log_file" || fail "the log retains the original shell diagnostic"
if grep -qF "unreachable" "$log_file" "$console_out" "$console_err"; then
  fail "a missing setup command stops both the leaf and setup caller"
fi
pass "a missing setup command is visible on stderr and keeps exit 127"

printf 'echo "successful setup output"\n' >"$work_dir/success.sh"
(
  set -euo pipefail
  export OMARCHY_INSTALL_LOG_FILE="$log_file"
  source "$ROOT/install/helpers/logging.sh"
  run_logged "$work_dir/success.sh"
) >"$console_out" 2>"$console_err"
[[ ! -s $console_out && ! -s $console_err ]] || fail "successful file logging stays quiet on stdout and stderr"
grep -qF "Completed: $work_dir/success.sh" "$log_file" || fail "successful setup still records completion"
pass "successful file logging stays quiet"
