#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command node

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

# Each argument is a PCI device as "vendor:device:class", in sysfs's own format.
write_pci_devices() {
  rm -rf "$tmp_dir/devices"
  mkdir -p "$tmp_dir/devices"

  local index=0
  local spec
  for spec in "$@"; do
    local slot
    slot=$(printf '0000:%02x:00.0' "$index")
    mkdir -p "$tmp_dir/devices/$slot"
    printf '%s\n' "${spec%%:*}" >"$tmp_dir/devices/$slot/vendor"
    printf '%s\n' "$(cut -d: -f2 <<<"$spec")" >"$tmp_dir/devices/$slot/device"
    printf '%s\n' "${spec##*:}" >"$tmp_dir/devices/$slot/class"
    index=$((index + 1))
  done
}

# Run the shipped action the way the menu does, with the real detectors on PATH,
# the installer stubbed to report the package it was handed, and uname stubbed
# to the architecture under test.
ollama_action=$(node -e '
  const fs = require("fs")
  const path = require("path")
  const menu = require(path.join(process.env.ROOT, "shell/plugins/menu/MenuModel.js"))
  const items = menu.parseMenuJsonc(fs.readFileSync(path.join(process.env.ROOT, "default/omarchy/omarchy-menu.jsonc"), "utf8"))
  process.stdout.write(items.find(item => item.id === "install.ai.cli.ollama").action)
')

mkdir -p "$tmp_dir/bin"
cat >"$tmp_dir/bin/omarchy-install-app" <<'SCRIPT'
#!/bin/bash
printf '%s\n' "$2"
SCRIPT
cat >"$tmp_dir/bin/uname" <<'SCRIPT'
#!/bin/bash
printf '%s\n' "$TEST_ARCH"
SCRIPT
chmod +x "$tmp_dir/bin/omarchy-install-app" "$tmp_dir/bin/uname"

assert_ollama_package() {
  local description="$1" expected="$2" arch="${3:-x86_64}"

  local actual
  actual=$(TEST_ARCH="$arch" OMARCHY_PCI_DEVICES_PATH="$tmp_dir/devices" PATH="$tmp_dir/bin:$ROOT/bin:$PATH" bash -c "$ollama_action")

  [[ $actual == "$expected" ]] ||
    fail "$description" "install.ai.cli.ollama: expected $expected, got $actual"

  pass "$description"
}

# NVIDIA AD104 [RTX 4070].
write_pci_devices 0x10de:0x2786:0x030000
assert_ollama_package "Ollama installs the CUDA build on a Turing-or-newer NVIDIA GPU" ollama-cuda

# NVIDIA TU117 [GTX 1650], the oldest generation CUDA 13 builds for.
write_pci_devices 0x10de:0x1f82:0x030000
assert_ollama_package "Ollama installs the CUDA build on a Turing NVIDIA GPU" ollama-cuda

# AMD Navi 31 [Radeon RX 7900 XT], the card from issue #10380.
write_pci_devices 0x1002:0x744c:0x030000
assert_ollama_package "Ollama installs the ROCm build on an AMD GPU" ollama-rocm

# AMD Strix Halo [Radeon 8060S] integrated graphics.
write_pci_devices 0x1002:0x1586:0x038000
assert_ollama_package "Ollama installs the ROCm build on an AMD iGPU" ollama-rocm

# NVIDIA GA106M [RTX 3060 Mobile] alongside AMD Barcelo.
write_pci_devices 0x1002:0x15e7:0x030000 0x10de:0x2560:0x030200
assert_ollama_package "Ollama installs the CUDA build on a hybrid laptop with an AMD iGPU" ollama-cuda

# AMD Navi 31 alongside Intel Raptor Lake-S integrated graphics.
write_pci_devices 0x8086:0xa780:0x030000 0x1002:0x744c:0x030000
assert_ollama_package "Ollama installs the ROCm build on an AMD dGPU beside an Intel iGPU" ollama-rocm

require_platform_fixtures "Ollama cases that can reach Apple platform detection"

# NVIDIA GP104 [GTX 1080]: CUDA 13 builds nothing older than Turing.
write_pci_devices 0x10de:0x1b80:0x030000
assert_ollama_package "Ollama installs the CPU build on a pre-Turing NVIDIA GPU" ollama

# ROCm does not exist on aarch64, so ollama-rocm doesn't either.
write_pci_devices 0x1002:0x744c:0x030000
fake_platform "$tmp_dir/arm" aarch64
OMARCHY_PROC_ROOT="$tmp_dir/arm/proc" assert_ollama_package "Ollama installs the CPU build on an aarch64 machine with an AMD GPU" ollama aarch64

# An Apple Silicon Mac has no PCI GPU: its GPU runs Ollama through Vulkan, on Mesa's driver.
write_pci_devices
fake_platform "$tmp_dir/apple" aarch64-apple
OMARCHY_PROC_ROOT="$tmp_dir/apple/proc" assert_ollama_package "Ollama installs the Vulkan build on an Apple Silicon Mac" ollama-vulkan aarch64

# A Snapdragon laptop is ARM too, but ollama-vulkan is only known to run on Apple's GPU.
fake_platform "$tmp_dir/qualcomm" aarch64-qualcomm
OMARCHY_PROC_ROOT="$tmp_dir/qualcomm/proc" assert_ollama_package "Ollama installs the CPU build on a Snapdragon laptop" ollama aarch64

# The Navi 31 HDMI audio function carries the AMD vendor ID but is not a GPU.
write_pci_devices 0x1002:0xab30:0x040300
assert_ollama_package "Ollama ignores a non-display AMD function" ollama

# Intel Alder Lake-P integrated graphics.
write_pci_devices 0x8086:0x46a6:0x030000
assert_ollama_package "Ollama installs the CPU build on an Intel-only machine" ollama

write_pci_devices
assert_ollama_package "Ollama installs the CPU build on a machine with no PCI GPU" ollama
