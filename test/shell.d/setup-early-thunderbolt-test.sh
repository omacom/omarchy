#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

script="$ROOT/bin/omarchy-setup-early-thunderbolt"
conf_src="$ROOT/etc/mkinitcpio.conf.d/thunderbolt_module.conf"

[[ -x $script ]] || fail "setup-early-thunderbolt is executable"
(
  modinfo() { printf '/kernel/drivers/thunderbolt.ko\n'; }
  MODULES=()
  source "$conf_src"
  [[ ${MODULES[*]} == thunderbolt ]] || fail "shipped config loads Thunderbolt when the kernel has a module"
  modinfo() { printf '(builtin)\n'; }
  MODULES=()
  source "$conf_src"
  [[ ${#MODULES[@]} == 0 ]] || fail "shipped config leaves a built-in module alone"
)
pass "default early thunderbolt conf loads the module only when it exists"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"
opt_out="$test_tmp/zz-no-early-thunderbolt.conf"

cat >"$test_tmp/bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
cat >"$test_tmp/bin/omarchy-boot-rebuild" <<'STUB'
#!/bin/bash
printf 'rebuilt\n' >"$TEST_TMP/rebuilt"
STUB
cat >"$test_tmp/bin/omarchy-boot-backend" <<'STUB'
#!/bin/bash
printf '%s\n' "${TEST_BOOT_BACKEND:-limine}"
STUB
cat >"$test_tmp/bin/mkinitcpio" <<'STUB'
#!/bin/bash
printf 'mkinitcpio %s\n' "$*" >"$TEST_TMP/mkinitcpio"
STUB
chmod +x "$test_tmp/bin"/*

run_setup() {
  PATH="$test_tmp/bin:$PATH" OMARCHY_THUNDERBOLT_OPT_OUT_CONF="$opt_out" TEST_TMP="$test_tmp" \
    TEST_BOOT_BACKEND="${TEST_BOOT_BACKEND:-limine}" \
    bash "$script" "$1" >/dev/null
}

run_setup disable
[[ -f $test_tmp/rebuilt ]] || fail "disable rebuilds the boot images"
(
  modinfo() { printf '/kernel/drivers/thunderbolt.ko\n'; }
  MODULES=(btrfs)
  source "$conf_src"
  source "$opt_out"
  [[ ${MODULES[*]} == "btrfs" ]] || fail "the opt-out removes only thunderbolt after the packaged drop-in"
)
pass "disable keeps thunderbolt out even with the packaged drop-in present"

rm -f "$test_tmp/rebuilt"
run_setup enable
[[ ! -e $opt_out ]] || fail "enable removes the opt-out"
[[ -f $test_tmp/rebuilt ]] || fail "enable rebuilds the boot images"
pass "enable restores early thunderbolt and rebuilds"

rm -f "$test_tmp/rebuilt" "$test_tmp/mkinitcpio"
TEST_BOOT_BACKEND=none run_setup disable
[[ ! -e $test_tmp/rebuilt ]] || fail "a GRUB install does not call the Limine rebuild"
[[ $(cat "$test_tmp/mkinitcpio") == "mkinitcpio -P" ]] ||
  fail "a GRUB install rebuilds the initramfs with mkinitcpio" "$(cat "$test_tmp/mkinitcpio" 2>/dev/null)"
pass "disable rebuilds the initramfs when Omarchy does not manage the loader"

if bash "$script" 2>/dev/null; then
  fail "missing action exits nonzero"
fi
pass "missing action is rejected"
