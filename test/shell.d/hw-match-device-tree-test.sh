#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

match="$ROOT/bin/omarchy-hw-match-device-tree"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

bash -n "$match" || fail "hw-match-device-tree has valid syntax"

# Root reads only the live device tree, as omarchy-hw-platform does.
if (( EUID != 0 )) && unshare --user --map-root-user true 2>/dev/null; then
  mkdir -p "$test_tmp/root/proc/device-tree"
  printf '%s\0' omarchy,no-such-board >"$test_tmp/root/proc/device-tree/compatible"
  if OMARCHY_PROC_ROOT="$test_tmp/root/proc" unshare --user --map-root-user "$match" omarchy,no-such-board; then
    fail "root ignores a fixture device tree in its environment"
  fi
  pass "root ignores a fixture device tree in its environment"
else
  skip "no unprivileged user namespace; skipping the root override probe"
fi

require_platform_fixtures "device tree matching"

# The Surface Pro 11 models share a DMI name and differ in their first string.
surface="$test_tmp/surface"
mkdir -p "$surface/proc/device-tree"
printf '%s\0' microsoft,denali-oled microsoft,denali qcom,x1e80100 >"$surface/proc/device-tree/compatible"

on_surface() {
  OMARCHY_PROC_ROOT="$surface/proc" "$match" "$@"
}

on_surface microsoft,denali-oled || fail "hw-match-device-tree finds the first compatible string"
on_surface qcom,x1e80100 || fail "hw-match-device-tree finds a later compatible string"
on_surface MICROSOFT,Denali-OLED || fail "hw-match-device-tree ignores case"
on_surface asus,zenbook-a16-ux3607oa microsoft,denali-oled || fail "hw-match-device-tree accepts any of several strings"
pass "hw-match-device-tree finds a compatible string"

# A Turkish locale lowercases I to a dotless i, which matches nothing.
turkish=$(locale -a 2>/dev/null | grep -i -m1 -E '^tr_TR\.utf-?8$' || true)
if [[ -n $turkish ]]; then
  LC_ALL=$turkish on_surface MICROSOFT,DENALI-OLED ||
    fail "hw-match-device-tree ignores case in a Turkish locale"
  pass "hw-match-device-tree ignores case in a Turkish locale"
else
  skip "no Turkish locale installed; skipping the locale probe"
fi

for other in microsoft,denali-lcd microsoft,denali-ole denali-oled 'microsoft,denali.oled' 'microsoft,*' ''; do
  if on_surface "$other"; then
    fail "hw-match-device-tree matches whole strings only" "matched: '$other'"
  fi
done
if on_surface; then
  fail "hw-match-device-tree matches nothing without a string"
fi
if on_surface --help; then
  fail "hw-match-device-tree treats an option-shaped string literally"
fi
pass "hw-match-device-tree matches whole strings only"

# The sysfs path serves when only that fixture root is named, and a fixture
# without a device tree (an ACPI machine) never falls back to the live one.
sysfs="$test_tmp/sysfs"
mkdir -p "$sysfs/sys/firmware/devicetree/base" "$test_tmp/acpi/proc"
printf '%s\0' asus,zenbook-a16-ux3607oa qcom,glymur >"$sysfs/sys/firmware/devicetree/base/compatible"
OMARCHY_SYS_ROOT="$sysfs/sys" "$match" asus,zenbook-a16-ux3607oa ||
  fail "hw-match-device-tree reads the sysfs device tree fixture"
OMARCHY_PROC_ROOT="$test_tmp/acpi/proc" OMARCHY_SYS_ROOT="$sysfs/sys" "$match" asus,zenbook-a16-ux3607oa ||
  fail "hw-match-device-tree falls back to sysfs when procfs shows no device tree"
if OMARCHY_PROC_ROOT="$test_tmp/acpi/proc" "$match" asus,zenbook-a16-ux3607oa microsoft,denali-oled qcom,x1e80100; then
  fail "hw-match-device-tree finds nothing on a machine without a device tree"
fi
if OMARCHY_IMAGE_ROOT="$test_tmp/acpi" "$match" asus,zenbook-a16-ux3607oa microsoft,denali-oled qcom,x1e80100; then
  fail "hw-match-device-tree reads no live device tree when an image root is named"
fi
pass "hw-match-device-tree follows the fixture roots"

# A theme with a `hardware` file is offered, and is the starting theme, only on
# the machine that file names.
theme_command() {
  HOME="$test_tmp/home" OMARCHY_PATH="$ROOT" PATH="$ROOT/bin:$PATH" OMARCHY_PROC_ROOT="$1/proc" "$ROOT/bin/omarchy-theme-$2"
}
bluechip="$test_tmp/bluechip"
mkdir -p "$bluechip/proc/device-tree" "$test_tmp/home/.config/omarchy/themes"
printf '%s\0' anduril,bluechip qcom,glymur >"$bluechip/proc/device-tree/compatible"

[[ $(theme_command "$bluechip" list) == *"Anduril Bluechip"* ]] || fail "omarchy-theme-list offers a theme on the hardware it names"
[[ $(theme_command "$bluechip" default) == anduril-bluechip ]] || fail "omarchy-theme-default starts a machine on the theme made for it"
[[ $(theme_command "$surface" list) != *"Anduril Bluechip"* ]] || fail "omarchy-theme-list hides a theme made for other hardware"
[[ $(theme_command "$surface" list) == *"Tokyo Night"* ]] || fail "omarchy-theme-list still offers the themes for every machine"
[[ $(theme_command "$surface" list) == *"Omac OS 9"* ]] || fail "omarchy-theme-list writes OS in capitals"
[[ $(theme_command "$surface" default) != anduril-bluechip ]] || fail "omarchy-theme-default falls back to the region's theme on other hardware"
pass "a theme made for one machine is offered and seeded only there"

# --- omarchy-hw-match (DMI product_name / product_family) ---------------------

dmi_match="$ROOT/bin/omarchy-hw-match"
bash -n "$dmi_match" || fail "omarchy-hw-match has valid syntax"

if (( EUID != 0 )) && unshare --user --map-root-user true 2>/dev/null; then
  mkdir -p "$test_tmp/root-dmi/sys/class/dmi/id"
  printf 'Omarchy-Fixture-No-Such-DMI\n' >"$test_tmp/root-dmi/sys/class/dmi/id/product_name"
  if OMARCHY_SYS_ROOT="$test_tmp/root-dmi/sys" unshare --user --map-root-user "$dmi_match" "Omarchy-Fixture-No-Such-DMI"; then
    fail "root ignores OMARCHY_SYS_ROOT in omarchy-hw-match"
  fi
  pass "root ignores OMARCHY_SYS_ROOT in omarchy-hw-match"
else
  skip "no unprivileged user namespace; skipping omarchy-hw-match root override probe"
fi

dmi_fixture="$test_tmp/dmi-fixture"
mkdir -p "$dmi_fixture/sys/class/dmi/id"
printf 'Zenbook UX3607OA\n' >"$dmi_fixture/sys/class/dmi/id/product_name"
printf 'ASUS Zenbook Family\n' >"$dmi_fixture/sys/class/dmi/id/product_family"

OMARCHY_SYS_ROOT="$dmi_fixture/sys" "$dmi_match" "UX3607OA" ||
  fail "omarchy-hw-match matches DMI product_name via OMARCHY_SYS_ROOT"
OMARCHY_SYS_ROOT="$dmi_fixture/sys" "$dmi_match" "ux3607oa" ||
  fail "omarchy-hw-match matches DMI product_name case-insensitively"
OMARCHY_SYS_ROOT="$dmi_fixture/sys" "$dmi_match" "Zenbook Family" ||
  fail "omarchy-hw-match matches DMI product_family via OMARCHY_SYS_ROOT"
if OMARCHY_SYS_ROOT="$dmi_fixture/sys" "$dmi_match" "ThinkPad X1"; then
  fail "omarchy-hw-match rejects non-matching DMI pattern"
fi
if OMARCHY_SYS_ROOT="$dmi_fixture/sys" "$dmi_match" ""; then
  fail "omarchy-hw-match rejects empty pattern"
fi
if OMARCHY_SYS_ROOT="$dmi_fixture/sys" "$dmi_match"; then
  fail "omarchy-hw-match rejects missing pattern"
fi
if OMARCHY_SYS_ROOT="$dmi_fixture/sys" "$dmi_match" --help; then
  fail "omarchy-hw-match treats option-shaped pattern literally"
fi
if OMARCHY_IMAGE_ROOT="$test_tmp/acpi" "$dmi_match" "."; then
  fail "omarchy-hw-match reads no live DMI when only OMARCHY_IMAGE_ROOT is set"
fi
pass "omarchy-hw-match supports OMARCHY_SYS_ROOT fixtures and rejects non-matches"

# Verify grep receives exported LC_ALL=C when LC_ALL is unset and LANG=tr_TR.UTF-8.
printf 'IDEAPAD\n' >"$dmi_fixture/sys/class/dmi/id/product_name"
grep_probe_bin="$test_tmp/grep-probe-bin"
mkdir -p "$grep_probe_bin"
cat >"$grep_probe_bin/grep" <<'EOF'
#!/bin/bash
printf '%s\n' "${LC_ALL:-}" >"$TEST_GREP_LC_ALL"
exec /usr/bin/grep "$@"
EOF
chmod +x "$grep_probe_bin/grep"
env -u LC_ALL LANG=tr_TR.UTF-8 PATH="$grep_probe_bin:$PATH" TEST_GREP_LC_ALL="$test_tmp/grep-lc-all" \
  OMARCHY_SYS_ROOT="$dmi_fixture/sys" "$dmi_match" "ideapad" ||
  fail "omarchy-hw-match matches IDEAPAD against ideapad with LANG=tr_TR.UTF-8 and LC_ALL unset"
[[ $(<"$test_tmp/grep-lc-all") == "C" ]] ||
  fail "omarchy-hw-match must export LC_ALL=C to grep when LC_ALL is unset" "got: $(<"$test_tmp/grep-lc-all")"
pass "omarchy-hw-match exports LC_ALL=C to grep when LC_ALL is unset"

if [[ -n $turkish ]]; then
  env -u LC_ALL LANG="$turkish" OMARCHY_SYS_ROOT="$dmi_fixture/sys" "$dmi_match" "ideapad" ||
    fail "omarchy-hw-match ignores case in a Turkish locale with LC_ALL unset"
  pass "omarchy-hw-match ignores case in a Turkish locale with LC_ALL unset"
else
  skip "no Turkish locale installed; skipping omarchy-hw-match locale probe"
fi
