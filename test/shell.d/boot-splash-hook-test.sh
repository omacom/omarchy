#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# etc/initcpio/install/omarchy-splash builds an image on Limine, on
# systemd-boot, and while switching between them.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT
mkdir -p "$test_tmp/bin"
cat >"$test_tmp/bin/omarchy-boot-backend" <<'SH'
#!/bin/bash
if [[ ${1:-} == --managed ]]; then
  cat "$TEST_BACKENDS"
else
  head -n 1 "$TEST_BACKENDS"
fi
SH
chmod +x "$test_tmp/bin/omarchy-boot-backend"

# Runs the hook's build() where omarchy-boot-backend --managed prints the
# arguments, one per line. Its first addition ends the run.
build_hook() {
  printf '%s\n' "$@" >"$test_tmp/backends"
  (
    export PATH="$test_tmp/bin:$PATH" TEST_BACKENDS="$test_tmp/backends"
    HOOKS=(base udev omarchy-splash)
    error() { echo "error: $*"; }
    map() { echo "added: $*"; exit 0; }
    source "$ROOT/etc/initcpio/install/omarchy-splash"
    omarchy_splash_icu_stub() { :; }
    build
  )
}

for backends in "limine" "systemd-boot" "limine systemd-boot"; do
  # shellcheck disable=SC2086 # one backend per word
  output=$(build_hook $backends) || fail "an image for $backends" "$output"
  [[ $output == "added: add_binary sway seatd seatd-launch quickshell" ]] ||
    fail "an image for $backends" "$output"
done
pass "builds an image on Limine, systemd-boot, and during a switch"

# Runs build() end-to-end with stubbed mkinitcpio helpers to verify that
# OMARCHY_SPLASH_NO_KMS=1 adds /usr/lib/omarchy-splash/no-kms via add_file /dev/null
# and leaves it absent by default.
sed "s|source=/usr/share/omarchy/default/splash|source=$ROOT/default/splash|" \
  "$ROOT/etc/initcpio/install/omarchy-splash" >"$test_tmp/omarchy-splash"

build_full_hook() {
  local no_kms=$1
  printf 'limine\n' >"$test_tmp/backends"
  (
    export PATH="$test_tmp/bin:$PATH" TEST_BACKENDS="$test_tmp/backends"
    OMARCHY_SPLASH_NO_KMS=$no_kms
    HOOKS=(base udev omarchy-splash)
    error() { echo "error: $*"; }
    warning() { :; }
    map() { :; }
    add_binary() { :; }
    add_checked_modules() { :; }
    add_full_dir() { :; }
    add_udev_rule() { :; }
    add_symlink() { :; }
    add_runscript() { :; }
    add_file() {
      local dst=${2:-$1}
      [[ $1 == - ]] && cat >/dev/null
      echo "file: $1 -> $dst (${3:-})"
    }
    source "$test_tmp/omarchy-splash"
    omarchy_splash_icu_stub() { :; }
    build
  )
}

output=$(build_full_hook 1)
grep -qx "file: /dev/null -> /usr/lib/omarchy-splash/no-kms (644)" <<<"$output" ||
  fail "OMARCHY_SPLASH_NO_KMS=1 must add /usr/lib/omarchy-splash/no-kms directly" "$output"
pass "adds no-kms marker when OMARCHY_SPLASH_NO_KMS=1 is set"

output=$(build_full_hook "")
if grep -Fq "/usr/lib/omarchy-splash/no-kms" <<<"$output"; then
  fail "no-kms marker must be omitted by default" "$output"
fi
pass "omits no-kms marker by default"

# The empty ICU data library stands in for the real one: Quickshell resolves
# ICU's data symbol from it, and starts.
if ! command -v quickshell >/dev/null || ! command -v gcc >/dev/null || ! command -v genccode >/dev/null; then
  skip "quickshell, gcc or ICU's tools are missing; skipping the empty ICU data library"
else
  mkdir -p "$test_tmp/image"
  output=$(
    warning() { echo "warning: $*"; }
    add_file() { cp "$1" "$test_tmp/image/${2##*/}"; }
    source "$test_tmp/omarchy-splash"
    omarchy_splash_icu_stub 2>&1
  ) || true
  stub=$(find "$test_tmp/image" -name 'libicudata.so.*')
  [[ -n $stub ]] || fail "builds an empty ICU data library" "$output"
  (( $(stat -c %s "$stub") < 65536 )) || fail "the ICU data library left out the data" "$(ls -l "$stub")"
  LD_LIBRARY_PATH="$test_tmp/image" ldd "$(command -v quickshell)" | grep -Fq "=> $stub " ||
    fail "Quickshell loads the empty ICU data library" "$(LD_LIBRARY_PATH="$test_tmp/image" ldd "$(command -v quickshell)")"
  output=$(LD_LIBRARY_PATH="$test_tmp/image" quickshell --version 2>&1) ||
    fail "Quickshell starts with the empty ICU data library" "$output"
  pass "builds an empty ICU data library Quickshell starts with"
fi
