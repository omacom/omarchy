#!/bin/bash

source "$(dirname -- "${BASH_SOURCE[0]}")/core.sh"
if [[ -n ${OMARCHY_BOOT_UNPRIV_REEXEC:-} && -x ${OMARCHY_BOOT_CORE:-} ]]; then
  export PATH="${OMARCHY_BOOT_CORE%/*}:$ROOT/bin:$PATH"
else
  use_core omarchy-boot
  export OMARCHY_BOOT_CORE="$ROOT/cmd/omarchy-boot/build/omarchy-boot-core"
fi

# Boot wrappers intentionally ignore OMARCHY_BOOT_CORE and reset PATH when
# EUID == 0. Re-exec fixture tests unprivileged (or skip if nobody cannot read
# the checkout) so running the suite as root never skips fixtures or hits host tools.
require_unprivileged_boot_fixture() {
  (( EUID == 0 )) || return 0
  local script="$1"
  shift
  if [[ -z ${OMARCHY_BOOT_UNPRIV_REEXEC:-} ]] && command -v runuser >/dev/null && id -u nobody >/dev/null 2>&1 &&
    runuser -u nobody -- test -r "$script" && runuser -u nobody -- test -x "$OMARCHY_BOOT_CORE"; then
    exec runuser -u nobody -- env \
      HOME=/tmp TMPDIR=/tmp PATH="$PATH" \
      OMARCHY_BOOT_UNPRIV_REEXEC=1 \
      OMARCHY_BOOT_CORE="$OMARCHY_BOOT_CORE" \
      /bin/bash "$script" "$@"
  fi
  skip "running as root, where boot wrappers ignore test fixtures; skipping"
  exit 0
}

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
