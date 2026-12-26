#!/bin/bash

# Puts this checkout's boot core on PATH, not the installed one. CI builds it beforehand,
# since its VM has no Go.
if command -v go >/dev/null; then
  mkdir -p "$ROOT/cmd/omarchy-boot/build"
  (
    flock 9
    cd "$ROOT/cmd/omarchy-boot" &&
      CGO_ENABLED=0 go build -trimpath -o build/omarchy-boot-core.tmp . &&
      mv -f build/omarchy-boot-core.tmp build/omarchy-boot-core
  ) 9>"$ROOT/cmd/omarchy-boot/build/.lock" || fail "boot core builds"
elif [[ ! -x $ROOT/cmd/omarchy-boot/build/omarchy-boot-core ]]; then
  fail "boot core needs Go to build: install it, or build cmd/omarchy-boot/build/omarchy-boot-core elsewhere"
fi
export PATH="$ROOT/cmd/omarchy-boot/build:$PATH"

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
