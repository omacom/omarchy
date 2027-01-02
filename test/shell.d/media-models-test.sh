#!/bin/bash
set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
export OMARCHY_PCI_DEVICES_PATH=$test_tmp

omarchy-hw-nvidia() { [[ ${nvidia:-0} == 1 ]]; }
nvidia-smi() { return 1; }
omarchy-local-ai() {
  [[ $* == "list --json" ]] || return 1
  printf '%s\n' "$catalog"
  return "${probe_status:-0}"
}
omarchy-pkg-add() { printf '%s %s' "$OMARCHY_PKG_DEFER" "$*"; }

check_apps() {
  local catalog=$2 actual
  actual=$(source "$ROOT/install/hardware/media-models.sh")
  [[ $actual == "$3" ]] || fail "$1" "expected '$3', got '$actual'"
  pass "$1"
}

both="1 fantasi flowtunes"
check_apps "No fitting media model" '[{"kind":"image","available":false},{"kind":"text","available":true}]' ""
check_apps "Image only" '[{"kind":"image","available":true}]' "1 fantasi"
check_apps "Video only" '[{"kind":"video","available":true}]' "1 fantasi"
check_apps "Music works in both apps" '[{"kind":"music","available":true}]' "$both"
check_apps "Missing availability keeps both apps" '[{"kind":"music"}]' "$both"
check_apps "Empty catalog keeps both apps" '[]' "$both"
probe_status=1 check_apps "Failed probe keeps both apps" '[{"kind":"image","available":false}]' "$both"
nvidia=1 check_apps "NVIDIA driver pending" '[{"kind":"music","available":false}]' "$both"
OMARCHY_IMAGE_DEFERRED_HARDWARE=1 check_apps "No first-boot downloads" '[{"kind":"music","available":true}]' ""
mkdir "$test_tmp/display"
echo 0x030000 >"$test_tmp/display/class"
check_apps "Display driver not bound yet" '[{"kind":"image","available":false}]' "$both"
