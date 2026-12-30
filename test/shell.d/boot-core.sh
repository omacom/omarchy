#!/bin/bash

source "$(dirname -- "${BASH_SOURCE[0]}")/core.sh"
use_core omarchy-boot
export OMARCHY_BOOT_CORE="$ROOT/cmd/omarchy-boot/build/omarchy-boot-core"

run_boot_go_test() {
  local pattern="$1" label="$2"
  if ! command -v go >/dev/null; then
    skip "$label (no go; covered by CI Go core test step)"
    return 0
  fi
  local out
  out=$(cd "$ROOT/cmd/omarchy-boot" && go test -count=1 -run "$pattern" ./boot 2>&1) ||
    fail "$label" "$out"
  pass "$label"
}
