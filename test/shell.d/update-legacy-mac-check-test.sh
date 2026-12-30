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

chmod +x "$stub_bin/"*

run_check() {
  OMARCHY_PATH="$ROOT" \
    OMARCHY_LANGUAGE_FILE="$test_tmp/no-language" \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    bash "$script" >"$test_tmp/out" 2>"$test_tmp/err"
}

# Non-Apple machine produces no warning even with legacy repos.
TEST_APPLE=0 TEST_REPOS="omarchy omarchy-aarch64 aur" TEST_USAGE="Sync" run_check ||
  fail "non-Apple machine exits 0"
[[ ! -s $test_tmp/err ]] || fail "non-Apple machine prints no legacy Mac warning" "$(cat "$test_tmp/err")"
pass "non-Apple machines stay silent"

# Clean official Apple Silicon Mac (pacman-conf prints All for default/full Usage,
# and accepts explicit Sync+Install+Upgrade and custom HTTPS [aur]) stays silent.
TEST_APPLE=1 TEST_REPOS="omarchy core extra alarm" TEST_USAGE="All" run_check ||
  fail "clean official Apple Silicon Mac with Usage = All exits 0"
[[ ! -s $test_tmp/err ]] || fail "Usage = All from pacman-conf must not warn" "$(cat "$test_tmp/err")"

TEST_APPLE=1 TEST_REPOS="omarchy core extra alarm aur" TEST_AUR_SERVER="https://pkg.example.com/aarch64" \
  TEST_USAGE="Sync Search Install Upgrade" run_check ||
  fail "clean official Apple Silicon Mac with custom HTTPS [aur] exits 0"
[[ ! -s $test_tmp/err ]] || fail "custom HTTPS [aur] repo must not trigger ALARM warning" "$(cat "$test_tmp/err")"
pass "official Apple Silicon installs and user-hosted [aur] repos stay silent"

# Usage = Install Upgrade (missing Sync) still warns.
TEST_APPLE=1 TEST_REPOS="omarchy core extra alarm" TEST_USAGE="Install Upgrade" run_check ||
  fail "Usage = Install Upgrade warning stays non-fatal"
grep -Fq 'Usage = Install Upgrade' "$test_tmp/err" ||
  fail "Usage = Install Upgrade without Sync must warn" "$(cat "$test_tmp/err")"
pass "restricted [omarchy] Usage missing Sync warns"

# Legacy omarchy-mac machine warns on all three repo conditions and links the published manual.
TEST_APPLE=1 TEST_REPOS="omarchy omarchy-aarch64 core extra alarm aur" \
  TEST_AUR_SERVER="https://mirror.archlinuxarm.org/aarch64/aur" \
  TEST_USAGE="Sync" run_check ||
  fail "legacy omarchy-mac warning must remain non-fatal"
grep -Fq '[omarchy-aarch64]' "$test_tmp/err" &&
  grep -Fq '[aur]' "$test_tmp/err" &&
  grep -Fq 'Usage = Sync' "$test_tmp/err" &&
  grep -Fq 'https://omarchy.org/manual/mac-support/#coming-from-omarchy-mac' "$test_tmp/err" ||
  fail "legacy omarchy-mac warning names every detected condition and links the published manual" "$(cat "$test_tmp/err")"
pass "legacy omarchy-mac repo and Usage = Sync warnings fire non-fatally"

for server in https://myarchlinuxarm.org/aur https://archlinuxarm.org.example.net/aur https://example.net/archlinuxarm.org/aur; do
  TEST_APPLE=1 TEST_REPOS=aur TEST_AUR_SERVER=$server run_check
  [[ ! -s $test_tmp/err ]] || fail "only the retired mirror host triggers a warning" "$server"
done
TEST_APPLE=1 TEST_REPOS=aur TEST_AUR_SERVER="https://example.net/aur https://mirror.archlinuxarm.org:443/aur" run_check
grep -Fq '[aur]' "$test_tmp/err" || fail "a later mirror with an explicit port still warns"
pass "legacy Mac detection matches the server host"
