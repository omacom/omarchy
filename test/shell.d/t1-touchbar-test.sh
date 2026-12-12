#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if find_omarchy_pkgs && [[ -f $OMARCHY_PKGS_ROOT/apple-ib-drv-dkms/PKGBUILD ]]; then
  package_dir="$OMARCHY_PKGS_ROOT/apple-ib-drv-dkms"
  grep -Fq "conflicts=('macbook12-spi-driver-dkms')" "$package_dir/PKGBUILD" ||
    fail "T1 package replaces the legacy conflicting DKMS source"
  grep -Fq 'apple-touchbar.modprobe.conf' "$package_dir/PKGBUILD" ||
    fail "T1 package owns its freeze-safe module configuration"
  grep -Fq 'ACTION=="add|change|bind"' "$package_dir/99-ibridge.rules" ||
    fail "T1 package keeps iBridge autosuspend disabled after configuration changes"
  pass "T1 driver and safety configuration are package-owned"
else
  skip "package ownership requires the companion apple-ib-drv-dkms recipe"
fi

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
calls="$test_tmp/calls.log"
dmi_product="$test_tmp/product_name"
usb_devices="$test_tmp/usb"
mkdir -p "$stub_bin" "$usb_devices/1-3"
: >"$calls"

cat >"$stub_bin/omarchy-pkg-add" <<'SH'
#!/bin/bash
printf 'omarchy-pkg-add\t%s\n' "$*" >>"$TEST_LOG"
SH

cat >"$stub_bin/omarchy-pkg-missing" <<'SH'
#!/bin/bash
(( ${PACKAGE_MISSING:-1} == 1 ))
SH

cat >"$stub_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
[[ $1 == "${INSTALLED_T1_PACKAGE:-}" ]]
SH

cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
[[ $* == "-Si apple-ib-drv-dkms" && ${REPO_AVAILABLE:-1} == 1 ]]
SH

chmod +x "$stub_bin"/*

invoke_leaf() {
  PATH="$stub_bin:$PATH" TEST_LOG="$calls" \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_INSTALL="$ROOT/install" \
    OMARCHY_T1_DMI_PRODUCT="$dmi_product" \
    OMARCHY_T1_USB_DEVICES="$usb_devices" \
    bash -euo pipefail -c '
      run_logged() {
        if [[ $1 == "$OMARCHY_INSTALL/hardware/apple/fix-t1-touchbar.sh" ]]; then
          source "$1"
        fi
      }
      source "$OMARCHY_INSTALL/hardware/all.sh"
    ' >/dev/null
}

printf '05ac\n' >"$usb_devices/1-3/idVendor"
printf '8600\n' >"$usb_devices/1-3/idProduct"
printf 'MacBookPro13,3\n' >"$dmi_product"
invoke_leaf
grep -Fqx $'omarchy-pkg-add\tapple-ib-drv-dkms' "$calls" ||
  fail "MacBookPro13,3 with production iBridge gets the T1 package"
pass "MacBookPro13,3 with production iBridge gets Touch Bar support"

: >"$calls"
printf 'MacBookPro14,3\n' >"$dmi_product"
invoke_leaf
[[ ! -s $calls ]] || fail "unvalidated T1 models are left unchanged"
pass "automatic T1 support remains limited to the validated model"

: >"$calls"
printf 'MacBookPro13,3\n' >"$dmi_product"
printf '1281\n' >"$usb_devices/1-3/idProduct"
invoke_leaf
[[ ! -s $calls ]] || fail "recovery-mode iBridge is left unchanged"
pass "recovery-mode iBridge does not receive the Touch Bar driver"

printf '8600\n' >"$usb_devices/1-3/idProduct"
: >"$calls"
for package in t1bridge t1bridge-dkms t1bridge-omarchy t1bridge-git t1bridge-dkms-git; do
  INSTALLED_T1_PACKAGE=$package invoke_leaf
  [[ ! -s $calls ]] || fail "setup tried to stack the keyboard driver on $package"
done
pass "existing T1Bridge packages retain control of iBridge"

REPO_AVAILABLE=0 invoke_leaf
[[ ! -s $calls ]] || fail "setup requested a missing package"
PACKAGE_MISSING=0 invoke_leaf
[[ ! -s $calls ]] || fail "setup reinstalled the current T1 package"
pass "unpublished and already installed T1 packages are left alone"
