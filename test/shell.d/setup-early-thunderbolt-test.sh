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
grep -Fq 'omarchy-setup-early-thunderbolt disable' "$conf_src" ||
  fail "shipped conf points at the opt-out command"

pass "default early thunderbolt conf documents the opt-out"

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
chmod +x "$test_tmp/bin"/*

run_setup() {
  PATH="$test_tmp/bin:$PATH" OMARCHY_THUNDERBOLT_OPT_OUT_CONF="$opt_out" TEST_TMP="$test_tmp" \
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

if bash "$script" 2>/dev/null; then
  fail "missing action exits nonzero"
fi
pass "missing action is rejected"
