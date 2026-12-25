#!/bin/bash

set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/base-test.sh"

work_dir=$(mktemp -d)
trap 'rm -rf "$work_dir"' EXIT

mode_log="$work_dir/mode.log"
touch "$mode_log"
chmod 666 "$mode_log"
(
  export OMARCHY_INSTALL_LOG_FILE="$mode_log"
  source "$ROOT/install/helpers/logging.sh"
  start_install_log
)
mode=$(stat -c %a "$mode_log" 2>/dev/null || stat -f %Lp "$mode_log")
[[ $mode == "644" ]] || fail "install log is not writable by other accounts" "mode=$mode"
pass "install log is readable without being world-writable"
