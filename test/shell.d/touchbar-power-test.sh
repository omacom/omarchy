#!/bin/bash
set -euo pipefail

source "$(dirname -- "${BASH_SOURCE[0]}")/base-test.sh"
helper="$(cd "$(dirname -- "${BASH_SOURCE[0]}")/../.." && pwd)/bin/omarchy-brightness-touchbar"
[[ -x $helper ]] || fail "Touch Bar helper exists and is executable"
/bin/bash -n "$helper" || fail "Touch Bar helper parses"

# Exercise entry-point rejection without root or Touch Bar hardware.
if /bin/bash "$helper" off; then
  fail "ordinary Bash accepted a valid action without privileged mode"
fi
if /bin/bash "$helper" off -p; then
  echo "Ordinary Bash with a decoy -p argument bypassed the privileged shell guard" >&2
  exit 1
fi
if /bin/bash -p "$helper" off extra; then
  echo "Unexpected extra argument accepted" >&2
  exit 1
fi
if /bin/bash -p "$helper" 4; then
  echo "Raw backlight value accepted" >&2
  exit 1
fi
pass "Touch Bar helper rejects ordinary Bash and invalid arguments"
