#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

detector="$ROOT/bin/omarchy-hw-platform"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

for platform in aarch64-apple aarch64 x86; do
  fake_platform "$test_tmp/$platform" "$platform"
done

# A privileged caller reads the live device tree and the system uname, never
# the fixture roots or PATH its environment names. Run it as root when the suite
# is root and as namespaced root otherwise.
root_runner=()
if (( EUID != 0 )); then
  root_runner=(unshare --user --map-root-user)
fi
if (( EUID == 0 )) || unshare --user --map-root-user true 2>/dev/null; then
  live=$("${root_runner[@]}" "$detector") || fail "root detects the live platform"
  [[ $live =~ ^(aarch64-apple|aarch64-qualcomm|aarch64-n1x|aarch64-gb10|aarch64|x86)$ ]] || fail "root detects the live platform" "live: $live"
  for platform in aarch64-apple aarch64 x86; do
    fixture="$test_tmp/$platform"
    if [[ -f $fixture/proc/device-tree/compatible ]]; then
      mkdir -p "$fixture/sys/firmware/devicetree/base"
      cp "$fixture/proc/device-tree/compatible" "$fixture/sys/firmware/devicetree/base/compatible"
    fi
    overridden=$(OMARCHY_PROC_ROOT="$fixture/proc" OMARCHY_SYS_ROOT="$fixture/sys" PATH="$fixture/bin:$ROOT/bin:$PATH" \
      "${root_runner[@]}" "$detector") || fail "root detects the live platform with a $platform fixture in its environment"
    [[ $overridden == "$live" ]] ||
      fail "root ignores a $platform fixture in its environment" "live: $live
with fixture: $overridden"
  done
  pass "root ignores fixture roots and PATH when detecting the platform"
else
  skip "no unprivileged user namespace; skipping the root override probe"
fi

# -p in the shebang is what keeps exported functions and BASH_ENV out, so an
# ordinary Bash launch with a decoy -p argument is refused before it reads anything.
for command in omarchy-hw-platform omarchy-hw-aarch64-apple omarchy-hw-apple-silicon omarchy-hw-aarch64-qualcomm omarchy-hw-aarch64-n1x omarchy-hw-n1x omarchy-hw-aarch64-gb10; do
  if /usr/bin/bash "$ROOT/bin/$command" -p >/dev/null 2>"$test_tmp/error"; then
    fail "$command refuses an ordinary Bash launch"
  fi
  grep -Fq "Refusing an unsafe Bash startup" "$test_tmp/error" || fail "$command explains the refusal" "$(cat "$test_tmp/error")"
done
pass "the detector and the family predicates refuse an ordinary Bash launch with a decoy -p"

require_platform_fixtures "the platform fixtures"

# The three platforms every caller is written against.
for platform in aarch64-apple aarch64 x86; do
  fixture="$test_tmp/$platform"
  actual=$(OMARCHY_PROC_ROOT="$fixture/proc" PATH="$fixture/bin:$ROOT/bin:$PATH" "$detector") ||
    fail "the $platform fixture is detected"
  [[ $actual == "$platform" ]] || fail "the $platform fixture is detected" "actual: $actual"

  apple_status=0
  OMARCHY_PROC_ROOT="$fixture/proc" PATH="$fixture/bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-hw-aarch64-apple" || apple_status=$?
  if [[ $platform == "aarch64-apple" ]]; then
    (( apple_status == 0 )) || fail "the Apple predicate accepts the Apple fixture"
  else
    (( apple_status != 0 )) || fail "the Apple predicate rejects the $platform fixture"
  fi
  pass "the $platform fixture is detected and the Apple predicate agrees"
done

# Systemd and the shell run the predicate by absolute path with whatever PATH
# they have; it must use the detector shipped beside it.
fixture="$test_tmp/aarch64-apple"
OMARCHY_PROC_ROOT="$fixture/proc" PATH="$fixture/bin:/usr/bin:/bin" "$ROOT/bin/omarchy-hw-aarch64-apple" ||
  fail "the Apple predicate finds its detector without Omarchy on PATH"
pass "the Apple predicate finds its detector without Omarchy on PATH"

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"
cat >"$stub_bin/uname" <<'SH'
#!/bin/bash
[[ ${1:-} == -m ]] && { printf '%s\n' "${TEST_ARCH:-aarch64}"; exit 0; }
exec /usr/bin/uname "$@"
SH
chmod +x "$stub_bin/uname"

# $1 names a case directory holding proc/ and sys/ roots; $2 is the CPU.
detect() {
  local case_dir="$test_tmp/cases/$1"
  TEST_ARCH="${2:-aarch64}" OMARCHY_PROC_ROOT="$case_dir/proc" OMARCHY_SYS_ROOT="$case_dir/sys" \
    PATH="$stub_bin:$ROOT/bin:$PATH" "$detector" 2>"$test_tmp/error"
}

# $1 case, $2 proc|sys, then the compatible tokens.
write_tree() {
  local case_dir="$test_tmp/cases/$1" tree="$2" file
  shift 2
  mkdir -p "$case_dir/proc" "$case_dir/sys"
  if [[ $tree == "proc" ]]; then
    file="$case_dir/proc/device-tree/compatible"
  else
    file="$case_dir/sys/firmware/devicetree/base/compatible"
  fi
  mkdir -p "$(dirname "$file")"
  printf '%s\0' "$@" >"$file"
}

# $1 case: the machine booted through UEFI, as every Snapdragon laptop does.
uefi() {
  mkdir -p "$test_tmp/cases/$1/sys/firmware/efi"
}

expect() {
  local name="$1" machine="$2" expected="$3" description="$4" actual
  actual=$(detect "$name" "$machine") || fail "$description" "$(cat "$test_tmp/error")"
  [[ $actual == "$expected" ]] || fail "$description" "expected: $expected
actual:   $actual"
}

expect_contradiction() {
  local name="$1" machine="$2" description="$3"
  if detect "$name" "$machine" >/dev/null; then
    fail "$description"
  fi
  grep -Fq "contradictory platform identity" "$test_tmp/error" || fail "$description explains itself" "$(cat "$test_tmp/error")"
}

# Real boards: the M1 Pro and M2 Max test Macs, an M1 Mac mini, and the
# Snapdragon X laptops Dragon supports.
write_tree m1-pro proc apple,j314s apple,t6000 apple,arm-platform
write_tree m2-max proc apple,j416c apple,t6021 apple,arm-platform
write_tree m1-mini proc apple,j274 apple,t8103 apple,arm-platform
write_tree yoga-slim7x proc lenovo,yoga-slim7x qcom,x1e80100
write_tree xps13-9345 proc dell,xps13-9345 qcom,x1e80100
write_tree t14s proc lenovo,thinkpad-t14s qcom,x1e78100 qcom,x1e80100
for board in yoga-slim7x xps13-9345 t14s; do uefi "$board"; done
for board in m1-pro m2-max m1-mini; do
  expect "$board" aarch64 aarch64-apple "the $board device tree is Apple Silicon"
done
for board in yoga-slim7x xps13-9345 t14s; do
  expect "$board" aarch64 aarch64-qualcomm "the $board device tree is Snapdragon, never Apple Silicon"
done
pass "real Apple and Snapdragon device trees are recognised"

# Snapdragon devices that start from the Android bootloader, with no UEFI and
# none of the laptop boot chain: the AYN Odin 2 Portal handheld and a phone.
write_tree odin2-portal proc ayn,odin2portal qcom,qcs8550 qcom,sm8550
write_tree pixel-phone proc google,sargo qcom,sdm670
expect odin2-portal aarch64 aarch64 "a Snapdragon handheld without UEFI is plain aarch64"
expect pixel-phone aarch64 aarch64 "a Snapdragon phone without UEFI is plain aarch64"
pass "only a Snapdragon device that boots through UEFI is a Snapdragon laptop"

write_tree qemu-virt proc linux,dummy-virt
write_tree raspberry-pi proc raspberrypi,5-model-b brcm,bcm2712
mkdir -p "$test_tmp/cases/acpi/proc" "$test_tmp/cases/acpi/sys"
expect qemu-virt aarch64 aarch64 "a QEMU virt board is plain aarch64"
expect raspberry-pi aarch64 aarch64 "a Raspberry Pi is plain aarch64"
expect acpi aarch64 aarch64 "an aarch64 machine without a device tree is plain aarch64"
expect acpi x86_64 x86 "an x86 machine without a device tree is x86"
pass "unknown aarch64 and x86 machines need no family"

# Only a token's vendor prefix identifies the board; the old detector matched
# "apple," anywhere in the file.
write_tree substring proc pineapple,board acmeqcom,soc vendor,apple,x vendor,qcom,y
expect substring aarch64 aarch64 "vendor names inside other tokens do not identify the board"
pass "only a token's vendor prefix identifies the board"

# /proc/device-tree is a link into sysfs; read sysfs when it is missing.
write_tree sysfs-qualcomm sys lenovo,yoga-slim7x qcom,x1e80100
uefi sysfs-qualcomm
write_tree sysfs-apple sys apple,j314s apple,t6000 apple,arm-platform
expect sysfs-qualcomm aarch64 aarch64-qualcomm "sysfs reads a Snapdragon tree without /proc/device-tree"
expect sysfs-apple aarch64 aarch64-apple "sysfs identifies Apple Silicon without /proc/device-tree"
write_tree agree proc apple,j314s apple,t6000 apple,arm-platform
write_tree agree sys apple,j314s apple,t6000 apple,arm-platform
expect agree aarch64 aarch64-apple "matching proc and sysfs trees agree"
pass "sysfs is the fallback for the device tree"

write_tree both-vendors proc apple,j314s qcom,x1e80100
expect_contradiction both-vendors aarch64 "a device tree naming Apple and Qualcomm fails"
write_tree sources-disagree proc apple,j314s apple,t6000 apple,arm-platform
write_tree sources-disagree sys lenovo,yoga-slim7x qcom,x1e80100
expect_contradiction sources-disagree aarch64 "proc and sysfs naming different vendors fails"
write_tree vendor-vs-none proc apple,j314s apple,t6000 apple,arm-platform
write_tree vendor-vs-none sys linux,dummy-virt
expect_contradiction vendor-vs-none aarch64 "proc naming Apple while sysfs names nobody fails"
expect_contradiction m1-pro x86_64 "an Apple device tree on an x86 CPU fails"
expect_contradiction yoga-slim7x x86_64 "a Qualcomm device tree on an x86 CPU fails"
if TEST_ARCH=x86_64 OMARCHY_PROC_ROOT="$test_tmp/cases/m1-pro/proc" PATH="$stub_bin:$ROOT/bin:$PATH" \
  "$ROOT/bin/omarchy-hw-aarch64-apple" 2>/dev/null; then
  fail "the Apple predicate fails closed on contradictory identity"
fi
pass "contradictory identity fails with an explanation"

# The NVIDIA N1x boots with ACPI and no device tree: its MediaTek I2C
# controllers (ACPI NVDA0200) or its GPU (PCI 10de:2e03 / 10de:2e06) name it, either alone.
n1x_acpi() { mkdir -p "$test_tmp/cases/$1/sys/bus/acpi/devices/NVDA0200:00" "$test_tmp/cases/$1/proc"; }
n1x_pci() {
  local device="$test_tmp/cases/$1/sys/bus/pci/devices/000${3:-1}:00:00.0"
  mkdir -p "$device" "$test_tmp/cases/$1/proc"
  printf '0x10de\n' >"$device/vendor"
  printf '%s\n' "${2:-0x2e06}" >"$device/device"
}
n1x_acpi n1x-acpi
n1x_pci n1x-gpu
n1x_pci n1x-gpu-2e03 0x2e03
n1x_acpi n1x-both
n1x_pci n1x-both
n1x_pci other-nvidia 0x2b85
expect n1x-acpi aarch64 aarch64-n1x "the N1x's ACPI I2C controllers name it"
expect n1x-gpu aarch64 aarch64-n1x "the N1x's GPU names it"
expect n1x-gpu-2e03 aarch64 aarch64-n1x "the 10de:2e03 N1x GPU names it"
expect n1x-both aarch64 aarch64-n1x "both N1x signatures agree"
expect other-nvidia aarch64 aarch64 "another NVIDIA GPU is not an N1x"
expect_contradiction n1x-acpi x86_64 "an N1x on an x86 CPU fails"
n1x_acpi n1x-apple
write_tree n1x-apple proc apple,j314s apple,t6000 apple,arm-platform
expect_contradiction n1x-apple aarch64 "an N1x with an Apple device tree fails"
n1x_acpi n1x-qcom
write_tree n1x-qcom proc lenovo,yoga-slim7x qcom,x1e80100
expect_contradiction n1x-qcom aarch64 "an N1x with a Qualcomm device tree fails"
# The NVIDIA GB10 desktops boot with ACPI too; their GPU (PCI 10de:2e12) names
# them.
gb10_pci() { n1x_pci "$1" 0x2e12; }
gb10_pci gb10
expect gb10 aarch64 aarch64-gb10 "the GB10's GPU names it"
expect_contradiction gb10 x86_64 "a GB10 on an x86 CPU fails"
gb10_pci gb10-apple
write_tree gb10-apple proc apple,j314s apple,t6000 apple,arm-platform
expect_contradiction gb10-apple aarch64 "a GB10 with an Apple device tree fails"
gb10_pci gb10-qcom
write_tree gb10-qcom proc lenovo,yoga-slim7x qcom,x1e80100
expect_contradiction gb10-qcom aarch64 "a GB10 with a Qualcomm device tree fails"
n1x_acpi gb10-n1x
gb10_pci gb10-n1x
expect_contradiction gb10-n1x aarch64 "a GB10 with the N1x's I2C controllers fails"
for family in n1x qualcomm gb10; do
  case $family in
    n1x) yes=n1x-acpi no=qemu-virt ;;
    qualcomm) yes=yoga-slim7x no=n1x-acpi ;;
    gb10) yes=gb10 no=n1x-gpu ;;
  esac
  for case_name in "$yes" "$no"; do
    status=0
    TEST_ARCH=aarch64 OMARCHY_PROC_ROOT="$test_tmp/cases/$case_name/proc" OMARCHY_SYS_ROOT="$test_tmp/cases/$case_name/sys" \
      PATH="$stub_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-hw-aarch64-$family" 2>/dev/null || status=$?
    if [[ $case_name == "$yes" ]]; then
      (( status == 0 )) || fail "omarchy-hw-aarch64-$family accepts $case_name"
    else
      (( status != 0 )) || fail "omarchy-hw-aarch64-$family rejects $case_name"
    fi
  done
done
TEST_ARCH=aarch64 OMARCHY_PROC_ROOT="$test_tmp/cases/n1x-gpu/proc" OMARCHY_SYS_ROOT="$test_tmp/cases/n1x-gpu/sys" \
  PATH="$stub_bin:$ROOT/bin:$PATH" "$ROOT/bin/omarchy-hw-n1x" || fail "the old omarchy-hw-n1x name still answers"
pass "the NVIDIA N1x and GB10 are platforms of their own, and Snapdragon, the N1x and the GB10 have predicates of their own"

failing_uname="$test_tmp/failing-uname"
mkdir -p "$failing_uname"
printf '#!/bin/bash\nexit 1\n' >"$failing_uname/uname"
chmod +x "$failing_uname/uname"
if OMARCHY_PROC_ROOT="$test_tmp/cases/acpi/proc" PATH="$failing_uname:$PATH" "$detector" 2>"$test_tmp/error"; then
  fail "an unreadable CPU architecture fails instead of guessing generic"
fi
grep -Fq "cannot read the CPU architecture" "$test_tmp/error" || fail "an unreadable CPU architecture explains itself" "$(cat "$test_tmp/error")"
pass "an unreadable CPU architecture fails instead of guessing generic"

# The architecture predicates answer from the CPU alone: aarch64 covers every
# ARM family, Apple Silicon included, and x86 none of them.
for platform in x86 aarch64 aarch64-apple; do
  fake_platform "$test_tmp/arch-$platform" "$platform"
  arch_path="$test_tmp/arch-$platform/bin:$ROOT/bin:$PATH"
  if [[ $platform == "x86" ]]; then
    PATH=$arch_path omarchy-hw-x86 || fail "x86: omarchy-hw-x86 accepts it"
    ! PATH=$arch_path omarchy-hw-aarch64 || fail "x86: omarchy-hw-aarch64 rejects it"
  else
    PATH=$arch_path omarchy-hw-aarch64 || fail "$platform: omarchy-hw-aarch64 accepts it"
    ! PATH=$arch_path omarchy-hw-x86 || fail "$platform: omarchy-hw-x86 rejects it"
  fi
done
pass "omarchy-hw-x86 and omarchy-hw-aarch64 split every platform by its CPU"

# omarchy-hw-pci matches sysfs PCI IDs and class prefixes without invoking lspci.
pci_root="$test_tmp/pci"
mkdir -p "$pci_root/0000:00:02.0" "$pci_root/0000:00:1f.3" "$pci_root/0000:01:00.0"
printf '0x8086\n' >"$pci_root/0000:00:02.0/vendor"
printf '0x7d55\n' >"$pci_root/0000:00:02.0/device"
printf '0x030000\n' >"$pci_root/0000:00:02.0/class"
printf '0x8086\n' >"$pci_root/0000:00:1f.3/vendor"
printf '0x7e28\n' >"$pci_root/0000:00:1f.3/device"
printf '0x040380\n' >"$pci_root/0000:00:1f.3/class"
printf '0x14e4\n' >"$pci_root/0000:01:00.0/vendor"
printf '0x1570\n' >"$pci_root/0000:01:00.0/device"
printf '0x048000\n' >"$pci_root/0000:01:00.0/class"

OMARCHY_PCI_DEVICES_PATH="$pci_root" "$ROOT/bin/omarchy-hw-pci" 14e4:1570 || fail "omarchy-hw-pci matches an exact vendor:device"
! OMARCHY_PCI_DEVICES_PATH="$pci_root" "$ROOT/bin/omarchy-hw-pci" 14e4:43a0 || fail "omarchy-hw-pci rejects a missing device"
OMARCHY_PCI_DEVICES_PATH="$pci_root" "$ROOT/bin/omarchy-hw-pci" --class 03 8086:* || fail "omarchy-hw-pci matches a vendor wildcard with class prefix"
! OMARCHY_PCI_DEVICES_PATH="$pci_root" "$ROOT/bin/omarchy-hw-pci" --class 03 1002:* || fail "omarchy-hw-pci rejects an absent GPU vendor"
OMARCHY_PCI_DEVICES_PATH="$pci_root" "$ROOT/bin/omarchy-hw-pci" --class 0401,0403 8086:* || fail "omarchy-hw-pci matches comma-separated class prefixes"
! OMARCHY_PCI_DEVICES_PATH="$pci_root" "$ROOT/bin/omarchy-hw-pci" --class 0401,0403 14e4:* || fail "omarchy-hw-pci enforces class prefix"
pass "omarchy-hw-pci matches PCI vendor/device IDs and classes from sysfs"

# omarchy-hw-intel-sof matches only Intel SOF DSP classes (0x040100, 0x040380)
# and skips legacy Intel HD Audio (0x040300) and non-Intel audio controllers.
sof_legacy="$test_tmp/pci-sof-legacy"
sof_dsp="$test_tmp/pci-sof-dsp"
sof_amd="$test_tmp/pci-sof-amd"
mkdir -p "$sof_legacy/0000:00:1b.0" "$sof_dsp/0000:00:1f.3" "$sof_amd/0000:00:08.1"
printf '0x8086\n' >"$sof_legacy/0000:00:1b.0/vendor"
printf '0x284b\n' >"$sof_legacy/0000:00:1b.0/device"
printf '0x040300\n' >"$sof_legacy/0000:00:1b.0/class"
printf '0x8086\n' >"$sof_dsp/0000:00:1f.3/vendor"
printf '0x51c8\n' >"$sof_dsp/0000:00:1f.3/device"
printf '0x040100\n' >"$sof_dsp/0000:00:1f.3/class"
printf '0x1022\n' >"$sof_amd/0000:00:08.1/vendor"
printf '0x15e2\n' >"$sof_amd/0000:00:08.1/device"
printf '0x040380\n' >"$sof_amd/0000:00:08.1/class"

PATH="$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$pci_root" "$ROOT/bin/omarchy-hw-intel-sof" ||
  fail "omarchy-hw-intel-sof matches Intel SOF audio (0x040380)"
PATH="$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$sof_dsp" "$ROOT/bin/omarchy-hw-intel-sof" ||
  fail "omarchy-hw-intel-sof matches Intel DSP-only audio (0x040100)"
! PATH="$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$sof_legacy" "$ROOT/bin/omarchy-hw-intel-sof" ||
  fail "omarchy-hw-intel-sof rejects legacy Intel HD Audio (0x040300)"
! PATH="$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$sof_amd" "$ROOT/bin/omarchy-hw-intel-sof" ||
  fail "omarchy-hw-intel-sof rejects non-Intel audio (0x040380)"
pass "omarchy-hw-intel-sof matches Intel SOF DSP classes and skips legacy HDA"

# omarchy-hw-dell-xps-haptic-touchpad matches both x86 (VEN_06CB:00) and
# NVIDIA N1x (DELL06CB:00) Synaptics haptic touchpads on Dell XPS laptops.
xps_bin="$test_tmp/xps-bin"
non_xps_bin="$test_tmp/non-xps-bin"
mkdir -p "$xps_bin" "$non_xps_bin" "$test_tmp/i2c-ven/i2c-VEN_06CB:00" "$test_tmp/i2c-dell/i2c-DELL06CB:00" "$test_tmp/i2c-empty"
printf '#!/bin/bash\n[[ ${1:-} == "XPS" ]]\n' >"$xps_bin/omarchy-hw-match"
printf '#!/bin/bash\nexit 1\n' >"$non_xps_bin/omarchy-hw-match"
chmod +x "$xps_bin/omarchy-hw-match" "$non_xps_bin/omarchy-hw-match"

PATH="$xps_bin:$ROOT/bin:$PATH" OMARCHY_I2C_DEVICES_PATH="$test_tmp/i2c-ven" "$ROOT/bin/omarchy-hw-dell-xps-haptic-touchpad" ||
  fail "omarchy-hw-dell-xps-haptic-touchpad matches i2c-VEN_06CB:00 on XPS"
PATH="$xps_bin:$ROOT/bin:$PATH" OMARCHY_I2C_DEVICES_PATH="$test_tmp/i2c-dell" "$ROOT/bin/omarchy-hw-dell-xps-haptic-touchpad" ||
  fail "omarchy-hw-dell-xps-haptic-touchpad matches i2c-DELL06CB:00 on XPS"
! PATH="$xps_bin:$ROOT/bin:$PATH" OMARCHY_I2C_DEVICES_PATH="$test_tmp/i2c-empty" "$ROOT/bin/omarchy-hw-dell-xps-haptic-touchpad" ||
  fail "omarchy-hw-dell-xps-haptic-touchpad rejects XPS without a Synaptics haptic touchpad"
! PATH="$non_xps_bin:$ROOT/bin:$PATH" OMARCHY_I2C_DEVICES_PATH="$test_tmp/i2c-dell" "$ROOT/bin/omarchy-hw-dell-xps-haptic-touchpad" ||
  fail "omarchy-hw-dell-xps-haptic-touchpad rejects non-XPS machines"
pass "omarchy-hw-dell-xps-haptic-touchpad matches x86 and N1x Dell XPS haptic touchpads"

# Dual-GPU Intel Macs use Apple gmux (ACPI APP000B) and vga_switcheroo rather
# than supergfxd, so omarchy-hw-hybrid-gpu rejects them even when two GPUs or
# supergfxctl are present, and omarchy-device-gpu-hybrid stops before installing.
gmux_pci="$test_tmp/pci-gmux"
gmux_acpi="$test_tmp/acpi-gmux"
gmux_empty_acpi="$test_tmp/acpi-empty"
gmux_no_sgfx_bin="$test_tmp/gmux-no-sgfx-bin"
gmux_sgfx_bin="$test_tmp/gmux-sgfx-bin"
gmux_calls="$test_tmp/gmux-calls"
gmux_conf="$test_tmp/supergfxd.conf"
for command in omarchy-hw-hybrid-gpu omarchy-device-gpu-hybrid; do
  sed "s|/etc/supergfxd.conf|$gmux_conf|g" "$ROOT/bin/$command" >"$test_tmp/$command"
  chmod +x "$test_tmp/$command"
done
mkdir -p "$gmux_pci/0000:00:02.0" "$gmux_pci/0000:01:00.0" "$gmux_acpi/APP000B:00" "$gmux_empty_acpi" \
  "$gmux_no_sgfx_bin" "$gmux_sgfx_bin"
printf '0x030000\n' >"$gmux_pci/0000:00:02.0/class"
printf '0x8086\n' >"$gmux_pci/0000:00:02.0/vendor"
printf '0x030000\n' >"$gmux_pci/0000:01:00.0/class"
printf '0x1002\n' >"$gmux_pci/0000:01:00.0/vendor"

printf '#!/bin/bash\nexit 1\n' >"$gmux_no_sgfx_bin/omarchy-cmd-present"
printf '#!/bin/bash\nexit 0\n' >"$gmux_no_sgfx_bin/omarchy-cmd-missing"
printf '#!/bin/bash\necho "pkg-add $*" >>"%s"\nexit 0\n' "$gmux_calls" >"$gmux_no_sgfx_bin/omarchy-pkg-add"
printf '#!/bin/bash\necho "sudo $*" >>"%s"\nexit 1\n' "$gmux_calls" >"$gmux_no_sgfx_bin/sudo"
printf '#!/bin/bash\nexit 0\n' >"$gmux_sgfx_bin/omarchy-cmd-present"
printf '#!/bin/bash\nexit 1\n' >"$gmux_sgfx_bin/omarchy-cmd-missing"
printf '#!/bin/bash\necho "sudo $*" >>"%s"\nexit 1\n' "$gmux_calls" >"$gmux_sgfx_bin/sudo"
cat >"$gmux_sgfx_bin/supergfxctl" <<EOF
#!/bin/bash
echo "supergfxctl \$*" >>"$gmux_calls"
echo "[Integrated, Hybrid]"
EOF
chmod +x "$gmux_no_sgfx_bin/omarchy-cmd-present" "$gmux_no_sgfx_bin/omarchy-cmd-missing" \
  "$gmux_no_sgfx_bin/omarchy-pkg-add" "$gmux_no_sgfx_bin/sudo" \
  "$gmux_sgfx_bin/omarchy-cmd-present" "$gmux_sgfx_bin/omarchy-cmd-missing" \
  "$gmux_sgfx_bin/sudo" "$gmux_sgfx_bin/supergfxctl"

PATH="$gmux_no_sgfx_bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$gmux_pci" OMARCHY_ACPI_DEVICES="$gmux_empty_acpi" \
  "$test_tmp/omarchy-hw-hybrid-gpu" || fail "dual-GPU system without Apple gmux is still detected as hybrid"

# APP000B without a status file defaults to present and enabled (ACPI _STA = 15).
! PATH="$gmux_no_sgfx_bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$gmux_pci" OMARCHY_ACPI_DEVICES="$gmux_acpi" \
  "$test_tmp/omarchy-hw-hybrid-gpu" || fail "Apple gmux without a status file is rejected as non-supergfxd"

printf '0\n' >"$gmux_acpi/APP000B:00/status"
PATH="$gmux_no_sgfx_bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$gmux_pci" OMARCHY_ACPI_DEVICES="$gmux_acpi" \
  "$test_tmp/omarchy-hw-hybrid-gpu" || fail "disabled ACPI APP000B device is ignored"

printf '' >"$gmux_acpi/APP000B:00/status"
PATH="$gmux_no_sgfx_bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$gmux_pci" OMARCHY_ACPI_DEVICES="$gmux_acpi" \
  "$test_tmp/omarchy-hw-hybrid-gpu" || fail "empty ACPI APP000B status file is ignored"

printf '11' >"$gmux_acpi/APP000B:00/status"
: >"$gmux_calls"
! PATH="$gmux_no_sgfx_bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$gmux_pci" OMARCHY_ACPI_DEVICES="$gmux_acpi" \
  "$test_tmp/omarchy-hw-hybrid-gpu" || fail "enabled Apple gmux hides the hybrid GPU switch"
! PATH="$gmux_sgfx_bin:$ROOT/bin:$PATH" OMARCHY_PCI_DEVICES_PATH="$gmux_pci" OMARCHY_ACPI_DEVICES="$gmux_acpi" \
  "$test_tmp/omarchy-hw-hybrid-gpu" || fail "enabled Apple gmux overrides supergfxctl Hybrid mode"
[[ ! -s $gmux_calls ]] || fail "enabled Apple gmux exits before querying supergfxctl" "$(cat "$gmux_calls")"

gmux_err="$test_tmp/gmux-device-err"
! PATH="$gmux_no_sgfx_bin:$ROOT/bin:$PATH" OMARCHY_ACPI_DEVICES="$gmux_acpi" \
  "$test_tmp/omarchy-device-gpu-hybrid" 2>"$gmux_err" ||
  fail "omarchy-device-gpu-hybrid refuses to run on Apple gmux Macs"
grep -Fq "Apple gmux" "$gmux_err" || fail "omarchy-device-gpu-hybrid explains why it refused on Apple gmux" "$(cat "$gmux_err")"
! PATH="$gmux_sgfx_bin:$ROOT/bin:$PATH" OMARCHY_ACPI_DEVICES="$gmux_acpi" \
  "$test_tmp/omarchy-device-gpu-hybrid" 2>"$gmux_err" ||
  fail "omarchy-device-gpu-hybrid refuses on Apple gmux even when supergfxctl is installed"
[[ ! -s $gmux_calls ]] || fail "omarchy-device-gpu-hybrid does not install or call supergfxctl on Apple gmux" "$(cat "$gmux_calls")"
pass "Apple gmux Macs are excluded from supergfxd hybrid GPU detection and switching"

# A Mac switched by an earlier release must still be able to undo it.
printf '{"mode":"Integrated","hotplug_type":"None"}\n' >"$gmux_conf"
printf '#!/bin/bash\nexit 0\n' >"$gmux_sgfx_bin/gum"
printf '#!/bin/bash\necho "omarchy-system $*" >>"%s"\n' "$gmux_calls" >"$gmux_sgfx_bin/omarchy-system"
cat >"$gmux_sgfx_bin/sudo" <<EOF
#!/bin/bash
echo "sudo \$*" >>"$gmux_calls"
if [[ \$1 == "sed" && \${!#} == "$gmux_conf" ]]; then
  sed "\${@:2}"
fi
EOF
chmod +x "$gmux_sgfx_bin/"{gum,omarchy-system}
PATH="$gmux_sgfx_bin:$ROOT/bin:$PATH" OMARCHY_ACPI_DEVICES="$gmux_acpi" "$test_tmp/omarchy-hw-hybrid-gpu" ||
  fail "the menu offers recovery from Integrated mode on Apple gmux"
PATH="$gmux_sgfx_bin:$ROOT/bin:$PATH" OMARCHY_ACPI_DEVICES="$gmux_acpi" "$test_tmp/omarchy-device-gpu-hybrid" ||
  fail "Apple gmux can return to Hybrid mode"
jq -e '.mode == "Hybrid" and .hotplug_type == "None"' "$gmux_conf" >/dev/null && grep -q 'sudo rm .*force-igpu' "$gmux_calls" &&
  grep -q 'sudo rm .*delay-start.conf' "$gmux_calls" && ! grep -q supergfxctl "$gmux_calls" || fail "recovery restores Hybrid without querying supergfxctl" "$(cat "$gmux_calls")"
pass "Apple gmux Macs can undo a previous switch to Integrated mode"
