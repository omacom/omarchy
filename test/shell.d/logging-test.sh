#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"
source "$ROOT/install/helpers/logging.sh"

work_dir=$(mktemp -d)
trap 'rm -rf "$work_dir"' EXIT

failing_script="$work_dir/fail.sh"
log_file="$work_dir/install.log"
console_out="$work_dir/console.out"
console_err="$work_dir/console.err"
unset OMARCHY_LOG_TO_STDOUT OMARCHY_INSTALL
export OMARCHY_INSTALL_LOG_FILE="$log_file"

check_failure() {
  local expected=$1 output=$2
  local status

  # An if or || around run_logged would disable errexit inside it.
  set +e
  (
    set -e
    run_logged "$failing_script"
    echo "unreachable"
  ) >"$console_out" 2>"$console_err"
  status=$?
  set -e

  (( status == expected )) || fail "run_logged returns $expected" "got $status"
  grep -qF "Starting: $failing_script" "$output" || fail "run_logged logs script start"
  grep -qF "Failed: $failing_script (exit code: $expected)" "$output" || fail "run_logged logs failure before exiting"
  if grep -qF "unreachable" "$output" "$console_out" "$console_err"; then
    fail "a failure stops both the leaf and its caller"
  fi

  if [[ $output == "$log_file" ]]; then
    [[ $(<"$console_err") == "Error: setup failed in $failing_script (exit code: $expected). See $log_file for details." ]] ||
      fail "file logging identifies the failed script, status, and log path on stderr" "$(<"$console_err")"
    [[ ! -s $console_out ]] || fail "file logging keeps the failure report off stdout"
  fi
}

printf 'echo "about to fail"\nfalse\n' >"$failing_script"
check_failure 1 "$log_file"
grep -qF "about to fail" "$log_file" || fail "run_logged captures script output"

OMARCHY_INSTALL_LOG_FILE="$work_dir/iso-owned.log" OMARCHY_LOG_TO_STDOUT=1 check_failure 1 "$console_out"
[[ ! -e $work_dir/iso-owned.log ]] || fail "stdout logging mode does not write directly to install log"
grep -qF "about to fail" "$console_out" || fail "stdout logging mode emits script output"
if [[ -s $console_err ]] || grep -qF "Error: setup failed" "$console_out"; then
  fail "stdout logging mode does not duplicate its failure report"
fi
pass "run_logged records failures under errexit"

# Reproduce the silent exit 127 from a missing setup command without running
# any real system setup. Its shell diagnostic stays in the log, while stderr
# identifies the failed leaf and points to the details.
missing_cmd="omarchy-missing-setup-command-$$"
printf '%s\necho "unreachable"\n' "$missing_cmd" >"$failing_script"
check_failure 127 "$log_file"
grep -qF "$missing_cmd" "$log_file" || fail "the log retains the original shell diagnostic"
pass "a missing setup command is visible on stderr and keeps exit 127"

printf 'echo "successful setup output"\n' >"$work_dir/success.sh"
run_logged "$work_dir/success.sh" >"$console_out" 2>"$console_err"
[[ ! -s $console_out && ! -s $console_err ]] || fail "successful file logging stays quiet on stdout and stderr"
grep -qF "Completed: $work_dir/success.sh" "$log_file" || fail "successful setup still records completion"
pass "successful file logging stays quiet"
