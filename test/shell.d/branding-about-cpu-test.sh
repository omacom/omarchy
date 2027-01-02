#!/bin/bash

set -euo pipefail

source "$(dirname "$0")/base-test.sh"

fastfetch() {
  echo '[{"result":{"cpu":"","cores":{"online":8},"frequency":{"max":3000}}}]'
}
export -f fastfetch

output=$("$ROOT/bin/omarchy-branding-about-cpu")
[[ -z $output ]] || fail "About hides the CPU row when fastfetch has no name" "$output"
pass "About hides the CPU row when fastfetch has no name"
