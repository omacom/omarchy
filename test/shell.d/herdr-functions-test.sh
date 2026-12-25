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
    echo '{"result":{"pane":{"pane_id":"split-pane"}}}'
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

check_editor_command() {
  local fn="$1" editor_env="$2" expected_cmd="$3"
  shift 3

  : >"$calls_log"
  (
    cd "$test_dir"
    export HERDR_PANE_ID="pane-1" HERDR_TAB_ID="tab-1" HERDR_WORKSPACE_ID="ws-1" EDITOR="$editor_env"
    _herdr_tab_state="$test_dir/tab-state"
    omarchy-cmd-missing() { return 1; }
    set +u
    "$fn" "$@"
  )

  grep -qxF "pane run pane-1 $expected_cmd" "$calls_log" ||
    fail "$fn with EDITOR=$editor_env runs $expected_cmd" "$(cat "$calls_log")"
  pass "$fn with EDITOR=$editor_env runs $expected_cmd"
}

check_editor_command hdl "omarchy-launch-editor --inline" "omarchy-launch-editor --terminal ." "codex"
check_editor_command hdl "hx" "hx ." "codex"
check_editor_command hds "omarchy-launch-editor --inline" "omarchy-launch-editor --terminal ."
check_editor_command hds "hx" "hx ."
