#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

fake_bin="$test_tmp/bin"
mkdir -p "$fake_bin"

cat >"$fake_bin/omarchy-boot-backend" <<'STUB'
#!/bin/bash
echo "${BOOT_BACKEND:-limine}"
STUB
chmod +x "$fake_bin/omarchy-boot-backend"

# Guard against mutating any host path outside $TEST_TMP on regression.
cat >"$fake_bin/sudo" <<'STUB'
#!/bin/bash
set -euo pipefail
printf 'sudo %s\n' "$*" >>"$TEST_LOG"
case "${1:-}" in
  mv|cp|rm)
    for arg in "${@:2}"; do
      [[ $arg == -* ]] && continue
      if [[ $1 == cp && $arg == "$TEST_ROOT/"* ]]; then
        continue
      fi
      if [[ $arg != "$TEST_TMP/"* ]]; then
        if [[ ${ALLOW_DEFAULT_BOOT_PROBE:-0} == 1 && $arg == /boot/* ]]; then
          exit 0
        fi
        printf 'REFUSED host path in test sudo stub: %s\n' "$arg" >&2
        exit 99
      fi
    done
    ;;
  test)
    for arg in "${@:2}"; do
      [[ $arg == -* ]] && continue
      if [[ $arg != "$TEST_TMP/"* ]]; then
        [[ ${ALLOW_DEFAULT_BOOT_PROBE:-0} == 1 ]] && exit 1
        printf 'REFUSED host path in test sudo stub: %s\n' "$arg" >&2
        exit 99
      fi
    done
    ;;
esac
exec "$@"
STUB
chmod +x "$fake_bin/sudo"

for cmd in limine-update limine-snapper-sync; do
  cat >"$fake_bin/$cmd" <<STUB
#!/bin/bash
printf '%s\n' "$cmd" >>"\$TEST_LOG"
STUB
  chmod +x "$fake_bin/$cmd"
done

run_refresh() {
  TEST_TMP="$test_tmp" \
  TEST_ROOT="$ROOT" \
  TEST_LOG="$test_tmp/calls.log" \
  PATH="$fake_bin:$PATH" \
  OMARCHY_PATH="$ROOT" \
  OMARCHY_LIMINE_DEFAULT="${OMARCHY_LIMINE_DEFAULT:-$test_tmp/missing-limine}" \
  OMARCHY_BOOT_MACHINE_ID="$test_tmp/machine-id" \
    bash "$ROOT/bin/omarchy-refresh-limine" >/dev/null
}

printf '0123456789abcdef0123456789abcdef\n' >"$test_tmp/machine-id"

# 1. Non-Limine backends (systemd-boot, none, arbitrary other) must do nothing.
for backend in systemd-boot none grub; do
  : >"$test_tmp/calls.log"
  BOOT_BACKEND=$backend run_refresh
  [[ ! -s $test_tmp/calls.log ]] || fail "backend $backend must not touch Limine" "$(cat "$test_tmp/calls.log")"
  pass "on $backend, omarchy-refresh-limine exits without touching boot files"
done

# 2. Double-quoted ESP_PATH with spaces + existing limine.conf + legacy UKI cleanup.
: >"$test_tmp/calls.log"
esp="$test_tmp/boot efi"
mkdir -p "$esp/EFI/Linux"
printf 'old menu\n' >"$esp/limine.conf"
printf 'new uki\n' >"$esp/EFI/Linux/omarchy_linux.efi"
printf 'legacy uki\n' >"$esp/EFI/Linux/0123456789abcdef0123456789abcdef_linux.efi"
printf 'ESP_PATH="%s/"\n' "$esp" >"$test_tmp/default-limine"

BOOT_BACKEND=limine OMARCHY_LIMINE_DEFAULT="$test_tmp/default-limine" run_refresh
cmp -s "$ROOT/default/limine/limine.conf" "$esp/limine.conf" || fail "refresh writes template to ESP_PATH/limine.conf"
grep -Fx 'old menu' "$esp/limine.conf.bak" >/dev/null || fail "refresh backs up previous ESP_PATH/limine.conf"
[[ ! -e "$esp/EFI/Linux/0123456789abcdef0123456789abcdef_linux.efi" ]] || fail "refresh cleans legacy UKI under ESP_PATH"
grep -Fx 'sudo limine-update' "$test_tmp/calls.log" >/dev/null || fail "refresh invokes limine-update"
grep -Fx 'sudo limine-snapper-sync' "$test_tmp/calls.log" >/dev/null || fail "refresh invokes limine-snapper-sync"
pass "on limine, omarchy-refresh-limine honors double-quoted ESP_PATH and cleans legacy UKI"

# 3. Single-quoted, unquoted + comment, commented line, duplicate last-wins, and missing limine.conf.
: >"$test_tmp/calls.log"
esp2="$test_tmp/efi2"
mkdir -p "$esp2"
cat >"$test_tmp/default-limine" <<CONF
ESP_PATH='/ignored/first' # inline comment
# ESP_PATH="/ignored/commented"
ESP_PATH=$esp2 # inline comment
ESP_PATH= "/ignored/malformed"
CONF

BOOT_BACKEND=limine OMARCHY_LIMINE_DEFAULT="$test_tmp/default-limine" run_refresh
cmp -s "$ROOT/default/limine/limine.conf" "$esp2/limine.conf" || fail "refresh uses last valid ESP_PATH even without pre-existing limine.conf"
[[ ! -e "$esp2/limine.conf.bak" ]] || fail "refresh skips .bak when limine.conf did not exist"
pass "on limine, ESP_PATH parsing handles quotes, comments, duplicates, malformed lines, and missing limine.conf"

# 4. Missing /etc/default/limine falls back to /boot/limine.conf.
: >"$test_tmp/calls.log"
ALLOW_DEFAULT_BOOT_PROBE=1 BOOT_BACKEND=limine run_refresh
grep -Fq '/boot/limine.conf' "$test_tmp/calls.log" || fail "missing /etc/default/limine falls back to /boot" "$(cat "$test_tmp/calls.log")"
pass "when /etc/default/limine is absent, omarchy-refresh-limine falls back to /boot"
