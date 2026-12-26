#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"
source "$ROOT/default/bash/fns/tmux"

test_dir=$(mktemp -d)
trap 'rm -rf -- "$test_dir"' EXIT

first_project="$test_dir/first \"project's\" \$HOME \`true\` files"
mkdir -p "$first_project" "$test_dir/second project"
log="$test_dir/tmux.log"
calls_log="$test_dir/calls.log"

tmux() {
  printf '%s\n' "$*" >>"$calls_log"
  if [[ $1 == "new-window" ]]; then
    echo "new-pane"
  elif [[ $1 == "split-window" && " $* " == *" -P "* ]]; then
    echo "split-pane"
  elif [[ $1 == "send-keys" ]]; then
    printf '%s\n' "$4" >>"$log"
  elif [[ $1 == "select-pane" ]]; then
    printf '%s\n' "$3" >>"$select_log"
  fi
}

select_log="$test_dir/select.log"

# Run a queued line the way the pane's shell would, with a tdl that prints where it ran and what it got
run_queued() {
  bash -c 'tdl() { printf "%s\n" "$PWD" "$#" "$@"; }; eval "$1"' _ "$1" 2>&1 || true
}

export TMUX="fake-tmux"
export TMUX_PANE="current-pane"

cd "$test_dir"
tdlm "codex --flag='value with spaces'" "claude --model sonnet"

mapfile -t commands <"$log"

expected_first=$(printf '%s\n' "$first_project" 2 "codex --flag='value with spaces'" "claude --model sonnet")
expected_second=$(printf '%s\n' "$test_dir" 2 "codex --flag='value with spaces'" "claude --model sonnet")

[[ $(run_queued "${commands[0]}") == "$expected_first" ]] || fail "tdlm runs tdl in a first folder named with quotes, \$ and backticks" "${commands[0]}"
pass "tdlm runs tdl in a first folder named with quotes, \$ and backticks"

[[ $(run_queued "${commands[1]}") == "$expected_second" ]] || fail "tdlm preserves agent argument boundaries" "${commands[1]}"
pass "tdlm preserves agent argument boundaries"

: >"$log"
tdlm "codex --quiet"
mapfile -t commands <"$log"

[[ $(run_queued "${commands[1]}") == "$(printf '%s\n' "$test_dir" 1 "codex --quiet")" ]] || fail "tdlm passes no second agent when none is given" "${commands[1]}"
pass "tdlm passes no second agent when none is given"

: >"$select_log"
EDITOR="nvim" tdl "codex"
[[ $(<"$select_log") == "current-pane" ]] || fail "tdl focuses the editor pane" "$(cat "$select_log")"
pass "tdl focuses the editor pane"

check_extra_arg_rejected() {
  local fn="$1" mode="$2"
  local expected_usage="Usage: $fn <c|cx|codex|other_ai> [<second_ai>]"
  local output="" status=0

  : >"$calls_log"
  if [[ $mode == "inside" ]]; then
    output=$(
      export TMUX="fake-tmux" TMUX_PANE="current-pane" EDITOR="nvim"
      "$fn" "codex" "claude" "extra" 2>&1
    ) || status=$?
  else
    output=$(
      unset TMUX TMUX_PANE
      export EDITOR="nvim"
      "$fn" "codex" "claude" "extra" 2>&1
    ) || status=$?
  fi

  (( status == 1 )) || fail "$fn rejects a third argument ($mode tmux)" "expected status 1, got $status; output: $output"
  [[ $output == "$expected_usage" ]] || fail "$fn prints usage for a third argument ($mode tmux)" "expected: $expected_usage; actual: $output"
  [[ ! -s $calls_log ]] || fail "$fn makes no tmux calls for a third argument ($mode tmux)" "$(cat "$calls_log")"
  pass "$fn rejects a third argument ($mode tmux)"
}

check_extra_arg_rejected tdl inside
check_extra_arg_rejected tdl outside
check_extra_arg_rejected tdlm inside
check_extra_arg_rejected tdlm outside

# Give the launcher a real terminal and a private server with only Other.
unset -f tmux
require_command tmux
require_command script
unset TMUX TMUX_PANE
export HOME=$test_dir TMUX_TMPDIR=$test_dir XDG_CONFIG_HOME=$test_dir TERM=xterm SHELL=/bin/bash
export PATH="$test_dir:$PATH"
printf '#!/bin/bash\nexec "$@"\n' >"$test_dir/omarchy-launch-terminal"
chmod +x "$test_dir/omarchy-launch-terminal"
tmux -f /dev/null new-session -d -s Other 'sleep 30'
trap 'tmux kill-server 2>/dev/null || true; rm -rf -- "$test_dir"' EXIT
tmux set-option -g default-command 'sleep 30'
timeout 10 script -qec '"$ROOT/bin/omarchy-launch-terminal-tmux"' /dev/null </dev/null >/dev/null &
launcher=$!
# Let the launcher's timeout bound the wait, even on a busy runner.
attached=""
while kill -0 "$launcher" 2>/dev/null; do
  attached=$(tmux list-clients -F '#{session_name}')
  if [[ -n $attached ]]; then
    tmux detach-client
    break
  fi
  sleep 0.05
done
wait "$launcher" || fail "tmux launcher failed or timed out"
[[ $attached == "Work" ]] || fail "launcher attaches to Work when Other exists" "attached to $attached"
pass "terminal launcher targets the Work tmux session"
