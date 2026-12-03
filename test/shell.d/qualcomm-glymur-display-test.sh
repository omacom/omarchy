#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

stub_bin="$tmp/bin"
mkinitcpio_dir="$tmp/mkinitcpio.conf.d"
mkdir -p "$stub_bin"

cat >"$stub_bin/omarchy-hw-aarch64-qualcomm" <<'STUB'
#!/bin/bash
exit 0
STUB
cat >"$stub_bin/omarchy-hw-match-device-tree" <<'STUB'
#!/bin/bash
for compat in "$@"; do
  [[ $compat == "$FAKE_DT" ]] && exit 0
done
exit 1
STUB
chmod +x "$stub_bin/omarchy-hw-aarch64-qualcomm" "$stub_bin/omarchy-hw-match-device-tree"

# On Kalambo / Mahua / Glymur, glymur-display.sh writes the drop-in with SQE, GMU, and AQE firmware.
FAKE_DT="qcom,kalambo" \
  PATH="$stub_bin:$PATH" \
  OMARCHY_QUALCOMM_MKINITCPIO_DIR="$mkinitcpio_dir" \
  bash -euo pipefail -c 'source "$1"' _ "$ROOT/install/hardware/qualcomm/glymur-display.sh"

conf="$mkinitcpio_dir/qualcomm-glymur-display.conf"
[[ -f $conf ]] || fail "qualcomm-glymur-display.conf created for qcom,kalambo"
grep -Fq "qcom/gen80100_sqe.fw" "$conf" || fail "includes gen80100_sqe.fw"
grep -Fq "qcom/gen80100_gmu.bin" "$conf" || fail "includes gen80100_gmu.bin"
grep -Fq "qcom/gen80100_aqe.fw" "$conf" || fail "includes gen80100_aqe.fw"
pass "glymur-display.sh includes SQE, GMU, and AQE microcode for Snapdragon X2"

# On non-X2 device trees (e.g. Hamoa), glymur-display.sh does not write the drop-in.
rm -rf "$mkinitcpio_dir"
FAKE_DT="qcom,x1e80100" \
  PATH="$stub_bin:$PATH" \
  OMARCHY_QUALCOMM_MKINITCPIO_DIR="$mkinitcpio_dir" \
  bash -euo pipefail -c 'source "$1"' _ "$ROOT/install/hardware/qualcomm/glymur-display.sh"

[[ ! -e $conf ]] || fail "qualcomm-glymur-display.conf skipped on non-X2 device tree"
pass "glymur-display.sh skips non-X2 device trees"
