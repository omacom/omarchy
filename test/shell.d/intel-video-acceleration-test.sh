#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

script="$ROOT/install/hardware/intel/video-acceleration.sh"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/omarchy-hw-pci" <<'SH'
#!/bin/bash
exit 0
SH
cat >"$test_tmp/bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf 'defer=%s %s\n' "${OMARCHY_PKG_DEFER:-}" "$*" >>"$PKG_LOG"
SH
chmod +x "$test_tmp/bin/omarchy-hw-pci" "$test_tmp/bin/omarchy-pkg-add"

run_with() {
  local lspci_line="$1"
  cat >"$test_tmp/bin/lspci" <<SH
#!/bin/bash
printf '%s\n' "$lspci_line"
SH
  chmod +x "$test_tmp/bin/lspci"
  : >"$test_tmp/pkg.log"
  PATH="$test_tmp/bin:$PATH" PKG_LOG="$test_tmp/pkg.log" bash "$script"
  cat "$test_tmp/pkg.log"
}

out=$(run_with "00:02.0 VGA compatible controller: Intel Corporation Alder Lake-P Integrated Graphics Controller")
[[ $out == "defer=1 intel-media-driver libvpl vpl-gpu-rt" ]] ||
  fail "Alder Lake-P queues the media driver" "$out"
pass "Alder Lake-P queues Intel media driver packages"

out=$(run_with "00:02.0 VGA compatible controller: NVIDIA Corporation GP107")
[[ -z $out ]] || fail "a non-Intel GPU does not queue Intel media packages" "$out"
pass "a non-Intel GPU does not queue Intel media packages"
