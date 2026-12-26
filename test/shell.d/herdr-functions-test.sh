#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

HERDR_TAB_ID=""
source "$ROOT/default/bash/fns/herdr"

test_dir=$(mktemp -d)
trap 'rm -rf -- "$test_dir"' EXIT

mkdir -p "$test_dir/project-a" "$test_dir/project-b"
calls_log="$test_dir/herdr.log"

herdr() {
  printf '%s\n' "$*" >>"$calls_log"
  if [[ ${1:-} == "pane" && ${2:-} == "split" ]]; then
    case ${split_result:-} in
      missing) echo '{"result":{}}'; return ;;
      empty) return 0 ;;
    esac
    echo '{"result":{"pane":{"pane_id":"split-pane"}}}'
    [[ ${split_result:-} != "failed" ]]
  elif [[ $1 == "pane" && $2 == "run" ]]; then
    [[ $3 != "${fail_pane:-}" ]]
  elif [[ ${1:-} == "tab" && ${2:-} == "create" ]]; then
    echo '{"result":{"root_pane":{"pane_id":"new-pane"}}}'
  fi
}

check_extra_arg_rejected() {
  local fn="$1" mode="$2"
  local expected_usage="Usage: $fn <c|cx|codex|other_ai> [<second_ai>]"
  local output="" status=0

  : >"$calls_log"
  if [[ $mode == "inside" ]]; then
    output=$(
      cd "$test_dir"
      export HERDR_PANE_ID="pane-1" HERDR_TAB_ID="tab-1" HERDR_WORKSPACE_ID="ws-1" EDITOR="nvim"
      _herdr_tab_state="$test_dir/tab-state"
      "$fn" "codex" "claude" "extra" 2>&1
    ) || status=$?
  else
    output=$(
      cd "$test_dir"
      unset HERDR_PANE_ID HERDR_TAB_ID HERDR_WORKSPACE_ID
      export EDITOR="nvim"
      "$fn" "codex" "claude" "extra" 2>&1
    ) || status=$?
  fi

  (( status == 1 )) || fail "$fn rejects a third argument ($mode herdr)" "expected status 1, got $status; output: $output"
  [[ $output == "$expected_usage" ]] || fail "$fn prints usage for a third argument ($mode herdr)" "expected: $expected_usage; actual: $output"
  [[ ! -s $calls_log ]] || fail "$fn makes no herdr calls for a third argument ($mode herdr)" "$(cat "$calls_log")"
  pass "$fn rejects a third argument ($mode herdr)"
}

check_extra_arg_rejected hdl inside
check_extra_arg_rejected hdl outside
check_extra_arg_rejected hdlm inside
check_extra_arg_rejected hdlm outside

HERDR_TAB_ID=tab HERDR_PANE_ID=main EDITOR=nvim
_herdr_tab_state="$test_dir/tab-state"
omarchy-cmd-missing() { return 1; }
for split_result in failed missing empty; do
  : >"$calls_log"
  if [[ $split_result == "failed" ]]; then
    if hdl pi; then fail "hdl ignored a failed split"; fi
  else
    if (set +u; hds); then fail "hds accepted a split without a pane ID"; fi
  fi
  if grep -q '^pane run ' "$calls_log"; then fail "launched a command after an invalid split"; fi
done
pass "Herdr stops before launching commands on incomplete layouts"

unset split_result
(set +u; hds)
hdl pi
if fail_pane=main hsl 2 pi; then fail "a later pane masked the first launch failure"; fi
: >"$calls_log"
hsl 2 pi
grep -qx 'pane run main pi' "$calls_log"
grep -qx 'pane run split-pane pi' "$calls_log"
pass "Herdr reports launch failures and runs both commands on success"
