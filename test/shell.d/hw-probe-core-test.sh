#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  skip "hw-probe-core parity tests use non-root fixture overrides; skipping as root"
  exit 0
fi

core_bin="$ROOT/cmd/omarchy-hw-probe/build/omarchy-hw-probe-core"
if [[ ! -x $core_bin && -x $ROOT/bin/omarchy-hw-probe-core ]]; then
  core_bin="$ROOT/bin/omarchy-hw-probe-core"
fi
if [[ ! -x $core_bin && -x $ROOT/cmd/omarchy-hw-probe/target/release/omarchy-hw-probe-core ]]; then
  core_bin="$ROOT/cmd/omarchy-hw-probe/target/release/omarchy-hw-probe-core"
fi
if [[ ! -x $core_bin ]]; then
  if command -v cargo >/dev/null 2>&1; then
    mkdir -p "$ROOT/cmd/omarchy-hw-probe/build"
    (cd "$ROOT/cmd/omarchy-hw-probe" && cargo build --release --locked --target-dir "$ROOT/cmd/omarchy-hw-probe/target" >/dev/null)
    cp -f "$ROOT/cmd/omarchy-hw-probe/target/release/omarchy-hw-probe-core" "$ROOT/cmd/omarchy-hw-probe/build/omarchy-hw-probe-core"
    core_bin="$ROOT/cmd/omarchy-hw-probe/build/omarchy-hw-probe-core"
  else
    skip "omarchy-hw-probe-core binary not built and cargo unavailable"
    exit 0
  fi
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Compare stdout and exit code of Rust fast-path (OMARCHY_HW_PROBE_DISABLE_RUST=0)
# against Bash fallback (OMARCHY_HW_PROBE_DISABLE_RUST=1).
assert_parity() {
  local label="$1"
  local cmd="$2"
  shift 2

  local rust_out="" bash_out=""
  local rust_rc=0 bash_rc=0

  rust_out=$(OMARCHY_PATH="$ROOT" OMARCHY_HW_PROBE_DISABLE_RUST=0 "$ROOT/bin/$cmd" "$@") || rust_rc=$?
  bash_out=$(OMARCHY_PATH="$ROOT" OMARCHY_HW_PROBE_DISABLE_RUST=1 "$ROOT/bin/$cmd" "$@") || bash_rc=$?

  if (( rust_rc != bash_rc )) || [[ $rust_out != "$bash_out" ]]; then
    fail "$label" "rust=(rc=$rust_rc out=${rust_out@Q}) bash=(rc=$bash_rc out=${bash_out@Q})"
  fi
}

# 1. omarchy-hw-match + omarchy-hw-asus-rog
dmi="$test_tmp/dmi"
mkdir -p "$dmi"
printf 'MacBookPro12,1\n' >"$dmi/product_name"
printf '21N2 ROG Flow Z13\n' >"$dmi/product_family"
printf 'ASUSTeK COMPUTER INC.\n' >"$dmi/sys_vendor"

OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match literal" omarchy-hw-match "macbookpro"
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match anchored exact" omarchy-hw-match '^MacBookPro12,1$'
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match anchored miss" omarchy-hw-match '^MacBookPro12,2$'
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match bracket class" omarchy-hw-match '^21N[12]'
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match bracket miss" omarchy-hw-match '^21N[34]'
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match wildcard" omarchy-hw-match 'rog.*z13'
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match exotic BRE fallback" omarchy-hw-match '\(MacBook\|XPS\)'
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match option-shaped --help" omarchy-hw-match --help
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match option-shaped -e" omarchy-hw-match -e
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match option-shaped --" omarchy-hw-match --
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match option-shaped exotic BRE" omarchy-hw-match '--\(MacBook\|XPS\)'
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-match miss" omarchy-hw-match "Surface"
OMARCHY_DMI_ID_PATH="$test_tmp/no-dmi" assert_parity "hw-match missing dmi dir" omarchy-hw-match "anything"
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-asus-rog hit" omarchy-hw-asus-rog
printf 'Zenbook\n' >"$dmi/product_family"
OMARCHY_DMI_ID_PATH="$dmi" assert_parity "hw-asus-rog miss" omarchy-hw-asus-rog
pass "Rust/Bash parity: omarchy-hw-match and omarchy-hw-asus-rog"

# 2. omarchy-hw-match-device-tree
dt="$test_tmp/dt"
mkdir -p "$dt/proc/device-tree"
printf '%s\0' microsoft,denali-oled microsoft,denali qcom,x1e80100 >"$dt/proc/device-tree/compatible"
OMARCHY_PROC_ROOT="$dt/proc" assert_parity "hw-match-device-tree hit" omarchy-hw-match-device-tree MICROSOFT,Denali-OLED
OMARCHY_PROC_ROOT="$dt/proc" assert_parity "hw-match-device-tree miss" omarchy-hw-match-device-tree denali-oled
OMARCHY_PROC_ROOT="$dt/proc" assert_parity "hw-match-device-tree empty" omarchy-hw-match-device-tree ""
OMARCHY_PROC_ROOT="$dt/proc" assert_parity "hw-match-device-tree option-shaped" omarchy-hw-match-device-tree --help
OMARCHY_IMAGE_ROOT="$test_tmp/empty-img" assert_parity "hw-match-device-tree image-root isolation" omarchy-hw-match-device-tree qcom,x1e80100
pass "Rust/Bash parity: omarchy-hw-match-device-tree"

# 3. omarchy-hw-pci, nvidia*, amd-gfx6-8, intel-vaapi-driver
pci="$test_tmp/pci"
mkdir -p "$pci/0000:00:02.0" "$pci/0000:00:1f.3" "$pci/0000:01:00.0" "$pci/0000:03:00.0" "$pci/0000:04:00.0" "$test_tmp/drivers/amdgpu"

# Intel Haswell iGPU + Arc dGPU
printf '0x8086\n' >"$pci/0000:00:02.0/vendor"
printf '0x0416\n' >"$pci/0000:00:02.0/device"
printf '0x030000\n' >"$pci/0000:00:02.0/class"

printf '0x8086\n' >"$pci/0000:04:00.0/vendor"
printf '0x56a5\n' >"$pci/0000:04:00.0/device"
printf '0x030000\n' >"$pci/0000:04:00.0/class"

# Intel SOF audio DSP
printf '0x8086\n' >"$pci/0000:00:1f.3/vendor"
printf '0x51c8\n' >"$pci/0000:00:1f.3/device"
printf '0x040380\n' >"$pci/0000:00:1f.3/class"

# NVIDIA RTX 4090 (GSP)
printf '0x10de\n' >"$pci/0000:01:00.0/vendor"
printf '0x2684\n' >"$pci/0000:01:00.0/device"
printf '0x030000\n' >"$pci/0000:01:00.0/class"

# AMD Polaris 10 on amdgpu
printf '0x1002\n' >"$pci/0000:03:00.0/vendor"
printf '0x67df\n' >"$pci/0000:03:00.0/device"
printf '0x030000\n' >"$pci/0000:03:00.0/class"
ln -s "$test_tmp/drivers/amdgpu" "$pci/0000:03:00.0/driver"

OMARCHY_PCI_DEVICES_PATH="$pci" assert_parity "hw-pci class+wildcard hit" omarchy-hw-pci --class 040100,040380 8086:*
OMARCHY_PCI_DEVICES_PATH="$pci" assert_parity "hw-pci exact hex case" omarchy-hw-pci 8086:51C8
OMARCHY_PCI_DEVICES_PATH="$pci" assert_parity "hw-pci miss" omarchy-hw-pci --class 0200 14e4:*
OMARCHY_PCI_DEVICES_PATH="$pci" assert_parity "hw-pci bad args" omarchy-hw-pci --class
OMARCHY_PCI_DEVICES_PATH="$pci" assert_parity "hw-nvidia hit" omarchy-hw-nvidia
OMARCHY_PCI_DEVICES_PATH="$pci" assert_parity "hw-nvidia-gsp hit" omarchy-hw-nvidia-gsp
OMARCHY_PCI_DEVICES_PATH="$pci" assert_parity "hw-nvidia-without-gsp miss" omarchy-hw-nvidia-without-gsp
OMARCHY_PCI_DEVICES_PATH="$pci" assert_parity "hw-amd-gfx6-8 hit" omarchy-hw-amd-gfx6-8
OMARCHY_PCI_DEVICES_PATH="$pci" assert_parity "hw-intel-vaapi-driver dual" omarchy-hw-intel-vaapi-driver

# Swap NVIDIA to Maxwell (without GSP)
printf '0x13d8\n' >"$pci/0000:01:00.0/device"
OMARCHY_PCI_DEVICES_PATH="$pci" assert_parity "hw-nvidia-gsp miss on Maxwell" omarchy-hw-nvidia-gsp
OMARCHY_PCI_DEVICES_PATH="$pci" assert_parity "hw-nvidia-without-gsp hit on Maxwell" omarchy-hw-nvidia-without-gsp
pass "Rust/Bash parity: PCI/GPU probes (pci, nvidia*, amd-gfx6-8, intel-vaapi-driver)"

# 4. omarchy-hw-laptop
lid="$test_tmp/lid"
inp="$test_tmp/input"
chassis="$test_tmp/chassis"
mkdir -p "$lid" "$inp"
printf '3\n' >"$chassis"
OMARCHY_ACPI_LID_PATH="$lid" OMARCHY_INPUT_CLASS_PATH="$inp" OMARCHY_DMI_CHASSIS_TYPE_PATH="$chassis" \
  assert_parity "hw-laptop desktop" omarchy-hw-laptop
printf '10\n' >"$chassis"
OMARCHY_ACPI_LID_PATH="$lid" OMARCHY_INPUT_CLASS_PATH="$inp" OMARCHY_DMI_CHASSIS_TYPE_PATH="$chassis" \
  assert_parity "hw-laptop notebook chassis" omarchy-hw-laptop
printf '3\n' >"$chassis"
mkdir -p "$inp/input0/capabilities"
printf '0 1\n' >"$inp/input0/capabilities/sw"
OMARCHY_ACPI_LID_PATH="$lid" OMARCHY_INPUT_CLASS_PATH="$inp" OMARCHY_DMI_CHASSIS_TYPE_PATH="$chassis" \
  assert_parity "hw-laptop SW_LID bit" omarchy-hw-laptop
pass "Rust/Bash parity: omarchy-hw-laptop"

# 5. omarchy-hw-intel
cpu="$test_tmp/cpuinfo"
printf 'processor\t: 0\nvendor_id\t: GenuineIntel\n' >"$cpu"
OMARCHY_CPUINFO_PATH="$cpu" assert_parity "hw-intel hit" omarchy-hw-intel
printf 'processor\t: 0\nvendor_id\t: AuthenticAMD\n' >"$cpu"
OMARCHY_CPUINFO_PATH="$cpu" assert_parity "hw-intel miss" omarchy-hw-intel
pass "Rust/Bash parity: omarchy-hw-intel"

# 6. omarchy-hw-tpm2
tpm_sys="$test_tmp/tpm-sys"
tpm_dev="$test_tmp/tpm-dev"
mkdir -p "$tpm_sys" "$tpm_dev"
OMARCHY_TPMRM_CLASS_PATH="$tpm_sys" OMARCHY_DEV_PATH="$tpm_dev" assert_parity "hw-tpm2 absent" omarchy-hw-tpm2
touch "$tpm_dev/tpmrm0"
OMARCHY_TPMRM_CLASS_PATH="$tpm_sys" OMARCHY_DEV_PATH="$tpm_dev" assert_parity "hw-tpm2 present" omarchy-hw-tpm2
pass "Rust/Bash parity: omarchy-hw-tpm2"

# 7. Prove external tools (lspci, grep, cat, cut, tr) are never invoked on the Rust fast-path.
poison="$test_tmp/poison"
mkdir -p "$poison"
for tool in lspci grep cat cut tr; do
  printf '#!/bin/bash\necho "POISON_INVOKED:%s" >&2\nexit 99\n' "$tool" >"$poison/$tool"
  chmod +x "$poison/$tool"
done

printf '21N2 ROG Flow Z13\n' >"$dmi/product_family"
printf 'processor\t: 0\nvendor_id\t: GenuineIntel\n' >"$cpu"

PATH="$poison:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_HW_PROBE_DISABLE_RUST=0 \
  OMARCHY_DMI_ID_PATH="$dmi" "$ROOT/bin/omarchy-hw-match" '^21N[12]' || fail "hw-match fast-path invokes no external tools"
PATH="$poison:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_HW_PROBE_DISABLE_RUST=0 \
  OMARCHY_DMI_ID_PATH="$dmi" "$ROOT/bin/omarchy-hw-asus-rog" || fail "hw-asus-rog fast-path invokes no external tools"
PATH="$poison:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_HW_PROBE_DISABLE_RUST=0 \
  OMARCHY_CPUINFO_PATH="$cpu" "$ROOT/bin/omarchy-hw-intel" || fail "hw-intel fast-path invokes no external tools"
PATH="$poison:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_HW_PROBE_DISABLE_RUST=0 \
  OMARCHY_PCI_DEVICES_PATH="$pci" "$ROOT/bin/omarchy-hw-pci" --class 040380 8086:* || fail "hw-pci fast-path invokes no external tools"
PATH="$poison:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_HW_PROBE_DISABLE_RUST=0 \
  OMARCHY_PCI_DEVICES_PATH="$pci" "$ROOT/bin/omarchy-hw-nvidia" || fail "hw-nvidia fast-path invokes no external tools"
PATH="$poison:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_HW_PROBE_DISABLE_RUST=0 \
  OMARCHY_PCI_DEVICES_PATH="$pci" "$ROOT/bin/omarchy-hw-amd-gfx6-8" || fail "hw-amd-gfx6-8 fast-path invokes no external tools"
PATH="$poison:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_HW_PROBE_DISABLE_RUST=0 \
  OMARCHY_PCI_DEVICES_PATH="$pci" "$ROOT/bin/omarchy-hw-intel-vaapi-driver" >/dev/null || fail "hw-intel-vaapi-driver fast-path invokes no external tools"
PATH="$poison:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_HW_PROBE_DISABLE_RUST=0 \
  OMARCHY_ACPI_LID_PATH="$lid" OMARCHY_INPUT_CLASS_PATH="$inp" OMARCHY_DMI_CHASSIS_TYPE_PATH="$chassis" \
  "$ROOT/bin/omarchy-hw-laptop" || fail "hw-laptop fast-path invokes no external tools"
PATH="$poison:$PATH" OMARCHY_PATH="$ROOT" OMARCHY_HW_PROBE_DISABLE_RUST=0 \
  OMARCHY_TPMRM_CLASS_PATH="$tpm_sys" OMARCHY_DEV_PATH="$tpm_dev" \
  "$ROOT/bin/omarchy-hw-tpm2" || fail "hw-tpm2 fast-path invokes no external tools"
pass "Rust fast-path invokes zero external tools (lspci, grep, cat, cut, tr)"
