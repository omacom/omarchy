#!/bin/bash

source "$(dirname "$0")/base-test.sh"

require_command python3
require_command script

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Send keystrokes only after the prompt appears: the helper prints the prompt
# after switching the terminal to raw mode, so every key then reaches its own
# editing handlers instead of being edited by the terminal line discipline
# before the helper reads it.
run_askpass() {
  local keys=$1 pid i
  local fifo=$test_tmp/in out_file=$test_tmp/out
  rm -f "$fifo" "$out_file"
  mkfifo "$fifo"
  timeout 30 script -qefc "$ROOT/bin/omarchy-sudo-askpass 'PW: '" /dev/null <"$fifo" >"$out_file" 2>&1 &
  pid=$!
  exec 3>"$fifo"
  for (( i = 0; i < 200; i++ )); do
    [[ $(cat "$out_file") == *"PW: "* ]] && break
    sleep 0.05
  done
  printf '%s' "$keys" >&3
  exec 3>&-
  wait "$pid"
  cat "$out_file"
}

out=$(run_askpass $'ab\x7fc\n')
if [[ $out == *"PW: ••"$'\b \b'"•"* && $out == *$'\r\nac'* ]]; then
  pass "sudo askpass echoes bullets and returns the edited password"
else
  fail "sudo askpass echoes bullets and returns the edited password" "${out//$'\r'/}"
fi

out=$(run_askpass $'a\x1ab\n')
if [[ $out == *$'\r\nab'* && $out != *$'\x1a'* ]]; then
  pass "sudo askpass keeps Ctrl-Z out of the password"
else
  fail "sudo askpass keeps Ctrl-Z out of the password" "${out//$'\r'/}"
fi

pass "omarchy-sudo-askpass"
