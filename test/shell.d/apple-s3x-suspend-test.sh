#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

scratch=$(mktemp -d)
trap 'rm -rf "$scratch"' EXIT

stubs=$scratch/bin
mkdir -p "$stubs"
sed 's|/sys/class/dmi/id|"$DMI_DIR"|g' "$ROOT/bin/omarchy-hw-match" >"$stubs/omarchy-hw-match"
printf '#!/bin/bash\necho limine\n' >"$stubs/omarchy-boot-backend"
chmod +x "$stubs/omarchy-hw-match" "$stubs/omarchy-boot-backend"
export PATH="$stubs:$ROOT/bin:$PATH"

cat() {
  if [[ $1 == "/sys/class/dmi/id/product_name" ]]; then
    shift
    command cat "$DMI_DIR/product_name" "$@"
  else
    command cat "$@"
  fi
}

sudo() {
  local command=$1
  shift

  case $command in
    mkdir) mkdir -p "$fixture$2" ;;
    tee) tee "$fixture$1" ;;
    systemctl) printf '%s\n' "$*" >>"$fixture/systemctl" ;;
    *) fail "unexpected privileged action: $command $*" ;;
  esac
}

check_model() (
  model=$1 vendor=$2 expected_rule=$3 expected_drop_in=$4 expected_unit=$5
  fixture=$(mktemp -d "$scratch/fixture.XXXXXX")
  export DMI_DIR=$fixture/dmi
  export OMARCHY_PCI_DEVICES=$fixture/pci
  export OMARCHY_BOOT_LIMINE_DROPINS=$fixture/etc/limine-entry-tool.d
  pci=$OMARCHY_PCI_DEVICES/0000:01:00.0
  mkdir -p "$DMI_DIR" "$pci"
  printf '%s\n' "$model" >"$DMI_DIR/product_name"
  printf '%s\n' "$vendor" >"$pci/vendor"
  : >"$pci/d3cold_allowed"

  source "$ROOT/install/hardware/apple/fix-suspend-nvme.sh" >/dev/null

  rule=$fixture/etc/udev/rules.d/99-omarchy-apple-nvme-d3cold.rules
  drop_in=$OMARCHY_BOOT_LIMINE_DROPINS/apple-s3x-suspend.conf
  unit=$fixture/etc/systemd/system/omarchy-nvme-suspend-fix.service
  if [[ $expected_rule == yes ]]; then
    grep -Fq 'ATTR{vendor}=="0x106b", ATTR{device}=="0x2003", ATTR{d3cold_allowed}="0"' "$rule" ||
      fail "$model ($vendor) gets an S3X-only D3cold rule"
  else
    [[ ! -e $rule ]] || fail "$model ($vendor) leaves PCI power management alone"
  fi

  if [[ $expected_drop_in == yes ]]; then
    [[ $(omarchy-boot-cmdline get apple-s3x-suspend) == "mem_sleep_default=s2idle nvme_core.default_ps_max_latency_us=0 intel_idle.max_cstate=1" ]] ||
      fail "$model ($vendor) gets the tested boot parameters"
  else
    [[ ! -e $drop_in ]] || fail "$model ($vendor) keeps its boot parameters"
  fi

  if [[ $expected_unit == yes ]]; then
    grep -Fq '0000:01:00.0/d3cold_allowed' "$unit" &&
      grep -Fxq 'enable omarchy-nvme-suspend-fix.service' "$fixture/systemctl" ||
      fail "$model ($vendor) enables the service at the Apple PCI address"
  else
    [[ ! -e $unit && ! -e $fixture/systemctl ]] || fail "$model ($vendor) keeps the service disabled"
  fi

  pass "$model ($vendor) receives only the intended suspend settings"
)

check_model MacBookPro14,1 0x106b yes yes yes
check_model MacBookPro14,1 0x144d yes yes no
check_model MacBookPro14,2 0x106b yes no yes
check_model MacBookPro13,2 ""     yes no no
check_model MacBookPro14,3 0x1002 no  no no
check_model MacBookPro14,10 0x106b no no no
check_model MacBook8,1 0x106b    no  no no
check_model MacBookPro15,1 0x106b no  no no
