#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  skip "running as root; skipping mocked sysfs checks because root ignores caller overrides"
  exit 0
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

setpci_log="$test_tmp/setpci.log"
logger_log="$test_tmp/logger.log"

cat >"$mock_bin/setpci" <<'SH'
#!/bin/bash
if [[ $1 != "-s" ]]; then
  exit 2
fi
dev=$2
expr=$3

if [[ $expr == *=* ]]; then
  printf '%s %s\n' "$dev" "$expr" >>"$TEST_SETPCI_LOG"
  exit 0
fi

case "$expr" in
  ECAP_DPC+8.w)
    seq_file="$TEST_REG_DIR/$dev.dpc_seq"
    if [[ -f $seq_file ]]; then
      line=$(head -n 1 "$seq_file")
      tail -n +2 "$seq_file" >"$seq_file.next"
      mv "$seq_file.next" "$seq_file"
      [[ -n $line ]] || exit 1
      printf '%s\n' "$line"
      exit 0
    fi
    [[ -f "$TEST_REG_DIR/$dev.dpc" ]] || exit 1
    cat "$TEST_REG_DIR/$dev.dpc"
    ;;
  CAP_EXP+0x12.w)
    [[ -f "$TEST_REG_DIR/$dev.lnk" ]] || exit 1
    cat "$TEST_REG_DIR/$dev.lnk"
    ;;
  *)
    exit 2
    ;;
esac
SH

cat >"$mock_bin/logger" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_LOGGER_LOG"
SH

chmod +x "$mock_bin"/*

add_usb4_topology() {
  local root=$1 nhi=$2 nhi_vendor=$3 rp=$4 rp_vendor=$5 tb_dev=$6 authorized=$7
  local nhi_real="$root/devices/$nhi"
  local rp_real="$root/devices/$rp"
  local drv_pcieport="$root/drivers/pcieport"
  local domain="${tb_dev%%-*}"
  local tb_real="$nhi_real/domain$domain/$domain-0/$tb_dev"

  mkdir -p "$root/pci" "$root/tb" "$root/regs" "$nhi_real" "$rp_real" "$drv_pcieport" "$tb_real"
  printf '%s\n' "$nhi_vendor" >"$nhi_real/vendor"
  printf '0x0c0340\n' >"$nhi_real/class"
  ln -s "$rp_real" "$nhi_real/consumer:pci:$rp"
  ln -s "$nhi_real" "$root/pci/$nhi"

  printf '%s\n' "$rp_vendor" >"$rp_real/vendor"
  printf '0x060400\n' >"$rp_real/class"
  ln -s "$drv_pcieport" "$rp_real/driver"
  ln -s "$rp_real" "$root/pci/$rp"

  printf '%s\n' "$authorized" >"$tb_real/authorized"
  ln -s "$tb_real" "$root/tb/$tb_dev"
  ln -s "$nhi_real/domain$domain" "$root/tb/domain$domain"
}

run_recover() {
  local root=$1
  shift
  : >"$setpci_log"
  : >"$logger_log"
  PATH="$mock_bin:$PATH" \
    TEST_SETPCI_LOG="$setpci_log" \
    TEST_LOGGER_LOG="$logger_log" \
    TEST_REG_DIR="$root/regs" \
    OMARCHY_PCI_DEVICES_PATH="$root/pci" \
    OMARCHY_TB_DEVICES_PATH="$root/tb" \
    OMARCHY_USB4_DPC_LOCK="$root/lock" \
    OMARCHY_USB4_DPC_SETTLE_DELAY=0 \
    "$ROOT/bin/omarchy-hw-usb4-dpc-recover" "$@"
}

# 1. Authorized device behind AMD USB4 NHI with latched DPC Trigger+ clears 0x0009.
case_dir="$test_tmp/latched"
add_usb4_topology "$case_dir" 0000:c7:00.5 0x1022 0000:00:01.1 0x1022 0-2 1
printf '1f09\n' >"$case_dir/regs/0000:00:01.1.dpc"
printf '1101\n' >"$case_dir/regs/0000:00:01.1.lnk"
run_recover "$case_dir" 0-2
[[ $(<"$setpci_log") == "0000:00:01.1 ECAP_DPC+8.w=0009" ]] ||
  fail "latched AMD USB4 DPC root port should be cleared" "$(<"$setpci_log")"

# 2. DPC that clears itself during the settle window is left untouched.
case_dir="$test_tmp/self-clearing"
add_usb4_topology "$case_dir" 0000:c7:00.5 0x1022 0000:00:01.1 0x1022 0-2 1
printf '1f09\n1f00\n' >"$case_dir/regs/0000:00:01.1.dpc_seq"
printf '1101\n' >"$case_dir/regs/0000:00:01.1.lnk"
run_recover "$case_dir" 0-2
[[ -z $(<"$setpci_log") ]] ||
  fail "DPC that cleared during settle window must not be written" "$(<"$setpci_log")"

# 3. DPC with RP Busy (bit 4) set is never cleared.
case_dir="$test_tmp/rp-busy"
add_usb4_topology "$case_dir" 0000:c7:00.5 0x1022 0000:00:01.1 0x1022 0-2 1
printf '1f19\n' >"$case_dir/regs/0000:00:01.1.dpc"
printf '1101\n' >"$case_dir/regs/0000:00:01.1.lnk"
run_recover "$case_dir" 0-2
[[ -z $(<"$setpci_log") ]] ||
  fail "DPC with RPBusy set must not be cleared" "$(<"$setpci_log")"

# 4. Active link (DLLLA bit 13) or enumerated child PCI device is never touched.
case_dir="$test_tmp/link-up"
add_usb4_topology "$case_dir" 0000:c7:00.5 0x1022 0000:00:01.1 0x1022 0-2 1
printf '1f09\n' >"$case_dir/regs/0000:00:01.1.dpc"
printf '3011\n' >"$case_dir/regs/0000:00:01.1.lnk"
run_recover "$case_dir" 0-2
[[ -z $(<"$setpci_log") ]] ||
  fail "root port with active PCIe link must not be touched" "$(<"$setpci_log")"

case_dir="$test_tmp/child-present"
add_usb4_topology "$case_dir" 0000:c7:00.5 0x1022 0000:00:01.1 0x1022 0-2 1
mkdir -p "$case_dir/devices/0000:00:01.1/0000:01:00.0"
printf '1f09\n' >"$case_dir/regs/0000:00:01.1.dpc"
printf '1101\n' >"$case_dir/regs/0000:00:01.1.lnk"
run_recover "$case_dir" 0-2
[[ -z $(<"$setpci_log") ]] ||
  fail "root port with downstream PCIe device must not be touched" "$(<"$setpci_log")"

# 5. All-ones config read (0xffff) is ignored.
case_dir="$test_tmp/ffff"
add_usb4_topology "$case_dir" 0000:c7:00.5 0x1022 0000:00:01.1 0x1022 0-2 1
printf 'ffff\n' >"$case_dir/regs/0000:00:01.1.dpc"
printf '1101\n' >"$case_dir/regs/0000:00:01.1.lnk"
run_recover "$case_dir" 0-2
[[ -z $(<"$setpci_log") ]] ||
  fail "0xffff PCI config read must be ignored" "$(<"$setpci_log")"

# 6. Non-AMD NHI, unauthorized device, and host router (0-0) are ignored.
case_dir="$test_tmp/non-amd"
add_usb4_topology "$case_dir" 0000:00:0d.2 0x8086 0000:00:07.0 0x8086 0-2 1
printf '1f09\n' >"$case_dir/regs/0000:00:07.0.dpc"
printf '1101\n' >"$case_dir/regs/0000:00:07.0.lnk"
run_recover "$case_dir" 0-2
[[ -z $(<"$setpci_log") ]] ||
  fail "non-AMD USB4 host router must be ignored" "$(<"$setpci_log")"

case_dir="$test_tmp/unauthorized"
add_usb4_topology "$case_dir" 0000:c7:00.5 0x1022 0000:00:01.1 0x1022 0-2 0
printf '1f09\n' >"$case_dir/regs/0000:00:01.1.dpc"
printf '1101\n' >"$case_dir/regs/0000:00:01.1.lnk"
run_recover "$case_dir" 0-2
[[ -z $(<"$setpci_log") ]] ||
  fail "unauthorized Thunderbolt device must be ignored" "$(<"$setpci_log")"

case_dir="$test_tmp/host-router"
add_usb4_topology "$case_dir" 0000:c7:00.5 0x1022 0000:00:01.1 0x1022 0-0 1
printf '1f09\n' >"$case_dir/regs/0000:00:01.1.dpc"
printf '1101\n' >"$case_dir/regs/0000:00:01.1.lnk"
run_recover "$case_dir" 0-0
[[ -z $(<"$setpci_log") ]] ||
  fail "host router argument 0-0 must be ignored" "$(<"$setpci_log")"

# 7. Full-scan mode (no args) clears only the latched AMD USB4 root port.
case_dir="$test_tmp/full-scan"
add_usb4_topology "$case_dir" 0000:c7:00.5 0x1022 0000:00:01.1 0x1022 0-2 1
add_usb4_topology "$case_dir" 0000:c7:00.6 0x1022 0000:00:01.2 0x1022 1-2 1
printf '1f09\n' >"$case_dir/regs/0000:00:01.1.dpc"
printf '1101\n' >"$case_dir/regs/0000:00:01.1.lnk"
printf '1f00\n' >"$case_dir/regs/0000:00:01.2.dpc"
printf '1101\n' >"$case_dir/regs/0000:00:01.2.lnk"
run_recover "$case_dir"
[[ $(<"$setpci_log") == "0000:00:01.1 ECAP_DPC+8.w=0009" ]] ||
  fail "full scan should clear only latched AMD USB4 root port" "$(<"$setpci_log")"

# 8. Removal with both ports latched only recovers the originating domain.
unlink "$case_dir/tb/0-2"
printf '1f09\n' >"$case_dir/regs/0000:00:01.2.dpc"
run_recover "$case_dir" --remove 0-2
[[ $(<"$setpci_log") == "0000:00:01.1 ECAP_DPC+8.w=0009" ]] ||
  fail "removal should recover only the AMD USB4 root port in the event's domain" "$(<"$setpci_log")"

# 9. Invalid device path arguments are rejected.
if run_recover "$case_dir" ../0-2 2>/dev/null; then
  fail "path traversal argument must fail"
fi

pass "hw-usb4-dpc-recover tests"
