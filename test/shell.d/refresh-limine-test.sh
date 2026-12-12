#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/omarchy-boot-backend" <<'STUB'
#!/bin/bash
echo "$BOOT_BACKEND"
STUB

# Stub privilege and rebuilds, but let the refresh command manage the fixture.
cat >"$test_tmp/bin/sudo" <<'STUB'
#!/bin/bash
set -euo pipefail
printf '%s\n' "$1" >>"$TEST_TMP/calls.log"
case $1 in
  /usr/bin/bash)
    [[ -n $TEST_ESP ]] || exit 1
    printf '%s\n' "$TEST_ESP"
    ;;
  limine-update|limine-snapper-sync) ;;
  test|mktemp|mv|cp|rm|rmdir)
    for arg in "${@:2}"; do
      [[ $arg == -* || $arg == "$TEST_TMP/"* || $arg == "$OMARCHY_PATH/default/limine/limine.conf" ]] ||
        { printf 'Unexpected file path: %s\n' "$arg" >&2; exit 1; }
    done
    target=${@: -1}
    if [[ $1 == "cp" && ${target##*/} == "${TEST_FAIL_COPY:-}" ]]; then
      printf 'incomplete copy\n' >"$target"
      exit 1
    fi
    if [[ $1 == "${TEST_FAIL_CLEANUP:-}" ]]; then
      exit 1
    fi
    exec "$@"
    ;;
  *) exit 1 ;;
esac
STUB
chmod +x "$test_tmp/bin/"*

run_refresh() {
  TEST_TMP="$test_tmp" TEST_ESP="$2" BOOT_BACKEND="$1" \
    PATH="$test_tmp/bin:$PATH" OMARCHY_PATH="${TEST_ROOT:-$ROOT}" \
    OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
    bash "$ROOT/bin/omarchy-refresh-limine" >/dev/null
}

for backend in systemd-boot none; do
  run_refresh "$backend" ""
  [[ ! -e $test_tmp/calls.log ]] || fail "refresh invoked sudo on $backend"
  pass "refresh skips Limine on $backend"
done

if run_refresh limine ""; then
  fail "refresh should fail when Limine cannot resolve a mounted ESP"
fi
(( $(wc -l <"$test_tmp/calls.log") == 1 )) || fail "refresh continued after ESP resolution failed"
pass "refresh leaves boot files alone when Limine cannot resolve its ESP"

esp="$test_tmp/boot efi"
mkdir -p "$esp/EFI/Linux"
printf 'test-machine\n' >"$test_tmp/machine-id"
touch "$esp/EFI/Linux/"{omarchy_linux,test-machine_linux}.efi

run_refresh limine "$esp"
cmp -s "$ROOT/default/limine/limine.conf" "$esp/limine.conf" || fail "refresh installs template on the resolved ESP"
[[ ! -e $esp/limine.conf.bak ]] || fail "refresh backed up a config that did not exist"
[[ ! -e $esp/EFI/Linux/test-machine_linux.efi ]] || fail "refresh did not remove legacy UKI on the resolved ESP"
[[ -f $esp/EFI/Linux/omarchy_linux.efi ]] || fail "refresh removed current UKI"
pass "refresh sets up a fresh config and removes the superseded UKI on the resolved ESP"

printf 'old menu\n' >"$esp/limine.conf"
: >"$test_tmp/calls.log"
run_refresh limine "$esp"
grep -qx 'old menu' "$esp/limine.conf.bak" || fail "refresh did not preserve the old menu"
grep -qx 'limine-update' "$test_tmp/calls.log" || fail "refresh did not rebuild Limine"
grep -qx 'limine-snapper-sync' "$test_tmp/calls.log" || fail "refresh did not sync snapshots"
pass "refresh backs up the old menu and rebuilds boot entries"

if TEST_ROOT="$test_tmp/missing-template" run_refresh limine "$esp"; then
  fail "refresh succeeded with a missing template"
fi
cmp -s "$ROOT/default/limine/limine.conf" "$esp/limine.conf" || fail "refresh removed the active config when the template was missing"

for copy in limine.conf limine.conf.bak; do
  if TEST_FAIL_COPY=$copy run_refresh limine "$esp"; then
    fail "refresh succeeded after copying $copy failed"
  fi
  cmp -s "$ROOT/default/limine/limine.conf" "$esp/limine.conf" || fail "a failed copy damaged the active config"
  grep -qx 'old menu' "$esp/limine.conf.bak" || fail "a failed copy damaged the previous backup"
  [[ -z $(find "$esp" -name '.limine-refresh.*' -print -quit) ]] || fail "refresh left an incomplete copy on the ESP"
done
pass "refresh preserves the active menu and backup when either copy fails"

for cleanup in rmdir rm; do
  touch "$esp/EFI/Linux/test-machine_linux.efi"
  printf 'menu before cleanup\n' >"$esp/limine.conf"
  : >"$test_tmp/calls.log"
  TEST_FAIL_CLEANUP=$cleanup run_refresh limine "$esp" || fail "$cleanup failure aborted the refresh"
  cmp -s "$ROOT/default/limine/limine.conf" "$esp/limine.conf" || fail "refresh did not install the template after $cleanup failed"
  grep -qx 'menu before cleanup' "$esp/limine.conf.bak" || fail "refresh did not preserve the backup after $cleanup failed"
  grep -qx "$cleanup" "$test_tmp/calls.log" || fail "refresh did not attempt $cleanup"
  grep -qx 'limine-update' "$test_tmp/calls.log" || fail "$cleanup failure aborted before limine-update"
  grep -qx 'limine-snapper-sync' "$test_tmp/calls.log" || fail "$cleanup failure aborted before limine-snapper-sync"
  pass "$cleanup failure does not abort before rebuilding Limine"
done
