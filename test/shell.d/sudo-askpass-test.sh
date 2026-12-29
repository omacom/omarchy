#!/bin/bash

source "$(dirname "$0")/base-test.sh"

require_command python3
require_command script

out=$(printf 'ab\x7fc\n' | script -qefc "$ROOT/bin/omarchy-sudo-askpass 'PW: '" /dev/null)
if [[ $out == *"PW: ••"* && $out == *$'\r\nac'* ]]; then
  pass "sudo askpass echoes bullets and returns the edited password"
else
  fail "sudo askpass echoes bullets and returns the edited password" "${out//$'\r'/}"
fi

pass "omarchy-sudo-askpass"
