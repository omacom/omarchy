#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

detector="$ROOT/bin/omarchy-hw-nvidia-display"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

check_case() {
  local description=$1 expected=$2
  shift 2

  local pci_dir="$test_tmp/pci" slot=0 actual=0
  rm -rf "$pci_dir"
  mkdir -p "$pci_dir"

  local spec vendor class boot_vga
  for spec in "$@"; do
    IFS=: read -r vendor class boot_vga <<<"$spec"
    local dev="$pci_dir/0000:00:0${slot}.0"
    mkdir -p "$dev"
    printf '%s\n' "$vendor" >"$dev/vendor"
    printf '%s\n' "$class" >"$dev/class"
    if [[ -n ${boot_vga:-} ]]; then
      printf '%s\n' "$boot_vga" >"$dev/boot_vga"
    fi
    (( ++slot ))
  done

  OMARCHY_PCI_DEVICES_PATH="$pci_dir" bash "$detector" || actual=$?
  (( actual == expected )) || fail "$description" "expected exit $expected, got $actual"
  pass "$description"
}

check_case "exits 1 when no PCI devices exist" 1
check_case "exits 1 when only non-display PCI devices exist (Apple Silicon / ARM64)" 1 \
  "0x106b:0x060400:" "0x14e4:0x028000:"
check_case "exits 1 for a non-NVIDIA GPU without boot_vga" 1 \
  "0x1002:0x038000:"
check_case "exits 1 for a non-NVIDIA GPU with boot_vga=1" 1 \
  "0x8086:0x030000:1"
check_case "exits 0 for an NVIDIA-only GPU with boot_vga=1" 0 \
  "0x10de:0x030000:1"
check_case "exits 0 for an NVIDIA-only GPU when boot_vga is missing" 0 \
  "0x10de:0x030000:"
check_case "exits 1 for hybrid iGPU (boot_vga=1) + NVIDIA (boot_vga=0)" 1 \
  "0x8086:0x030000:1" "0x10de:0x030200:0"
check_case "exits 0 for hybrid iGPU (boot_vga=0) + NVIDIA (boot_vga=1)" 0 \
  "0x8086:0x030000:0" "0x10de:0x030000:1"
check_case "exits 0 for hybrid iGPU + NVIDIA when boot_vga is missing on both" 0 \
  "0x8086:0x030000:" "0x10de:0x030000:"
