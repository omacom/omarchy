#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

script="$ROOT/bin/omarchy-update-legacy-mac-check"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
mkdir -p "$stub_bin"

cat >"$stub_bin/omarchy-hw-aarch64-apple" <<'SH'
#!/bin/bash
[[ ${TEST_APPLE:-0} == "1" ]]
SH

cat >"$stub_bin/pacman-conf" <<'SH'
#!/bin/bash
case "$*" in
  *"--repo-list")
    printf '%s\n' ${TEST_REPOS:-}
    ;;
  *"--repo omarchy Usage")
    printf '%s\n' ${TEST_USAGE:-}
    ;;
  *"--repo aur Server")
    printf '%s\n' ${TEST_AUR_SERVER:-}
    ;;
  *)
    exit 1
    ;;
esac
SH

cat >"$stub_bin/omarchy-pkg-present" <<'SH'
#!/bin/bash
[[ $* == "omarchy-mac" && ${TEST_HAS_OMARCHY_MAC:-0} == "1" ]]
SH

chmod +x "$stub_bin/"*

run_check() {
  OMARCHY_PATH="$ROOT" \
    OMARCHY_LANGUAGE_FILE="$test_tmp/no-language" \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    bash "$script" >"$test_tmp/out" 2>"$test_tmp/err"
}

# Non-Apple machine produces no warning even with legacy repos.
TEST_APPLE=0 TEST_REPOS="omarchy omarchy-aarch64 aur" TEST_USAGE="Sync" TEST_HAS_OMARCHY_MAC=0 run_check ||
  fail "non-Apple machine exits 0"
[[ ! -s $test_tmp/err ]] || fail "non-Apple machine prints no legacy Mac warning" "$(cat "$test_tmp/err")"
pass "non-Apple machines stay silent"

# Clean official Apple Silicon Mac (including local file:// aurutils repo) produces no warning.
TEST_APPLE=1 TEST_REPOS="omarchy core extra alarm aur" TEST_AUR_SERVER="file:///var/cache/pacman/custom" \
  TEST_USAGE="Sync Search Install Upgrade" TEST_HAS_OMARCHY_MAC=1 run_check ||
  fail "clean official Apple Silicon Mac exits 0"
[[ ! -s $test_tmp/err ]] || fail "clean official Mac with local aurutils repo prints no warning" "$(cat "$test_tmp/err")"
pass "official Apple Silicon installs and local file:// aurutils repos stay silent"

# Legacy omarchy-mac machine warns on all four conditions and stays non-fatal.
TEST_APPLE=1 TEST_REPOS="omarchy omarchy-aarch64 core extra alarm aur" \
  TEST_AUR_SERVER="https://mirror.archlinuxarm.org/aarch64/aur" \
  TEST_USAGE="Sync" TEST_HAS_OMARCHY_MAC=0 run_check ||
  fail "legacy omarchy-mac warning must remain non-fatal"
grep -Fq '[omarchy-aarch64]' "$test_tmp/err" &&
  grep -Fq '[aur]' "$test_tmp/err" &&
  grep -Fq 'Usage = Sync' "$test_tmp/err" &&
  grep -Fq 'omarchy-mac platform package is not installed' "$test_tmp/err" &&
  grep -Fq '44-mac-support.md#coming-from-omarchy-mac' "$test_tmp/err" ||
  fail "legacy omarchy-mac warning names every detected condition and links the manual" "$(cat "$test_tmp/err")"
pass "legacy omarchy-mac repo, Usage = Sync, and missing omarchy-mac warnings fire non-fatally"
