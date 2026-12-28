#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

script="$ROOT/bin/omarchy-update-apple-graphics"
test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

stub_bin="$test_tmp/bin"
calls="$test_tmp/calls"
mkdir -p "$stub_bin"

cat >"$stub_bin/omarchy-hw-aarch64-apple" <<'SH'
#!/bin/bash
[[ ${TEST_APPLE:-0} == "1" ]]
SH

cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
if [[ $1 == "${TEST_FAIL_QUERY:-}" ]]; then
  echo "cannot read package database" >&2
  exit 1
fi
case "$*" in
  "-Q linux-aurora")
    [[ -n ${TEST_AURORA_VER:-} ]] || exit 1
    echo "linux-aurora $TEST_AURORA_VER"
    ;;
  "-Qi linux-aurora")
    [[ -n ${TEST_AURORA_VER:-} ]] || exit 1
    echo "Name            : linux-aurora"
    echo "Version         : $TEST_AURORA_VER"
    echo "Conflicts With  : ${TEST_KERNEL_CONFLICTS:-linux-asahi  mesa-aurora<1:26.3.0_devel.20261201.234660.a47a8a6766b-1  vulkan-aurora<1:26.3.0_devel.20261201.234660.a47a8a6766b-1}"
    echo "Optional Deps   : None"
    ;;
  "-Qq")
    printf '%s\n' ${TEST_INSTALLED:-}
    ;;
  "-Si "*)
    [[ ${TEST_SYNC_OK:-1} == "1" ]] || exit 1
    shift
    for target in "$@"; do
      if [[ -n ${TEST_SYNC_MISSING:-} && " $TEST_SYNC_MISSING " == *" $target "* ]]; then
        exit 1
      fi
      echo "Repository      : omarchy"
      echo "Name            : ${target#omarchy/}"
      echo "Version         : ${TEST_SYNC_VER:-1:26.3.0_devel.20261201.234660.a47a8a6766b-1}"
    done
    ;;
  *)
    exit 1
    ;;
esac
SH

cat >"$stub_bin/omarchy-update-pacman" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_CALLS"
[[ ${TEST_SWAP_OK:-1} == "1" ]]
SH

chmod +x "$stub_bin/"*

run_swap() {
  : >"$calls"
  TEST_CALLS="$calls" \
    OMARCHY_PATH="$ROOT" \
    OMARCHY_LANGUAGE_FILE="$test_tmp/no-language" \
    PATH="$stub_bin:$ROOT/bin:$PATH" \
    bash "$script" >"$test_tmp/out" 2>"$test_tmp/err"
}

# Non-Apple machines do nothing even if mesa is installed.
TEST_APPLE=0 TEST_AURORA_VER=7.3.0.aurora2-2 TEST_INSTALLED="linux-aurora mesa vulkan-asahi" run_swap ||
  fail "non-Apple machine exits 0"
[[ ! -s $calls ]] || fail "non-Apple machine runs no swap"
pass "non-Apple machines skip the Apple Silicon graphics swap"

# Apple Silicon on linux-aurora 7.2 does nothing.
TEST_APPLE=1 TEST_AURORA_VER=7.2.11.aurora10-1 TEST_INSTALLED="linux-aurora mesa vulkan-asahi" run_swap ||
  fail "linux-aurora 7.2 exits 0"
[[ ! -s $calls ]] || fail "linux-aurora 7.2 runs no swap"
pass "linux-aurora 7.2 does not trigger the 7.3 Mesa swap"

# Apple Silicon on linux-aurora 7.3 with mesa-aurora + vulkan-aurora does nothing.
TEST_APPLE=1 TEST_AURORA_VER=7.3.0.aurora2-2 TEST_INSTALLED="linux-aurora mesa-aurora vulkan-aurora" run_swap ||
  fail "already-paired Apple Silicon Mac exits 0"
[[ ! -s $calls ]] || fail "already-paired Mac runs no swap"
pass "Apple Silicon Mac already on mesa-aurora and vulkan-aurora skips the swap"

# Headless Apple Silicon Mac without Mesa or Vulkan does nothing.
TEST_APPLE=1 TEST_AURORA_VER=7.3.0.aurora2-2 TEST_INSTALLED="linux-aurora" run_swap ||
  fail "headless Apple Silicon Mac exits 0"
[[ ! -s $calls ]] || fail "headless Mac runs no swap"
pass "headless Apple Silicon Mac skips the swap"

for query in -Qi -Qq; do
  if TEST_APPLE=1 TEST_AURORA_VER=7.3.0.aurora2-2 TEST_INSTALLED="linux-aurora mesa" TEST_FAIL_QUERY=$query run_swap; then
    fail "a failed pacman $query stops the graphics update"
  fi
  [[ ! -s $calls ]] && grep -Fq 'cannot read package database' "$test_tmp/err" ||
    fail "pacman $query reports the query failure without attempting a swap" "$(cat "$test_tmp/err")"
done
pass "graphics updates stop and report local package query failures"

# Apple Silicon Mac on linux-aurora 7.3 with stock mesa + vulkan-asahi swaps repo-qualified packages with --ask=4.
TEST_APPLE=1 TEST_AURORA_VER=7.3.0.aurora2-2 TEST_INSTALLED="linux-aurora mesa vulkan-asahi" run_swap ||
  fail "stock mesa + vulkan-asahi swap succeeds"
[[ $(cat "$calls") == "-S --needed --noconfirm --ask=4 omarchy/mesa-aurora omarchy/vulkan-aurora" ]] ||
  fail "swap runs repo-qualified omarchy/mesa-aurora and omarchy/vulkan-aurora with --ask=4" "$(cat "$calls")"
pass "linux-aurora 7.3 with stock mesa and vulkan-asahi swaps cleanly"

# Apple Silicon Mac on linux-aurora 7.3 with stock mesa only swaps only mesa-aurora (never pulls vulkan-aurora).
TEST_APPLE=1 TEST_AURORA_VER=7.3.0.aurora2-2 TEST_INSTALLED="linux-aurora mesa" TEST_SYNC_MISSING="omarchy/vulkan-aurora" run_swap ||
  fail "stock mesa-only swap succeeds without vulkan-aurora"
[[ $(cat "$calls") == "-S --needed --noconfirm --ask=4 omarchy/mesa-aurora" ]] ||
  fail "stock mesa-only machine swaps only omarchy/mesa-aurora" "$(cat "$calls")"
pass "linux-aurora 7.3 with stock mesa alone swaps only omarchy/mesa-aurora"

# Unavailable [omarchy] packages fail closed with manual instructions before calling pacman.
if TEST_APPLE=1 TEST_AURORA_VER=7.3.0.aurora2-2 TEST_INSTALLED="linux-aurora mesa" TEST_SYNC_OK=0 run_swap; then
  fail "missing omarchy/mesa-aurora in sync DB must fail closed"
fi
[[ ! -s $calls ]] &&
  grep -Fq 'are unavailable in [omarchy]' "$test_tmp/err" &&
  grep -Fq 'Run omarchy update again before rebooting' "$test_tmp/err" &&
  ! grep -Fq 'sudo pacman' "$test_tmp/err" ||
  fail "missing sync target skips the swap and tells the user to retry the update" "$(cat "$test_tmp/err")"
pass "unavailable omarchy/mesa-aurora fails closed with guidance"

# Lagging [omarchy] packages that fall below linux-aurora's conflict floor must never run --ask=4.
if TEST_APPLE=1 TEST_AURORA_VER=7.3.0.aurora6-1 TEST_INSTALLED="linux-aurora mesa vulkan-asahi" \
  TEST_SYNC_VER=1:26.3.0_devel.20261031.231483.a1969111475-1 run_swap; then
  fail "outdated omarchy/mesa-aurora conflicting with linux-aurora must fail closed"
fi
[[ ! -s $calls ]] &&
  grep -Fq 'are unavailable in [omarchy]' "$test_tmp/err" ||
  fail "outdated mesa-aurora refuses swap before --ask=4 can remove linux-aurora" "$(cat "$test_tmp/err")"
pass "outdated omarchy/mesa-aurora refuses swap before --ask=4 can uninstall linux-aurora"

# Failed pacman swap exits non-zero and prints interactive manual swap guidance without --ask=4.
if TEST_APPLE=1 TEST_AURORA_VER=7.3.0.aurora2-2 TEST_INSTALLED="linux-aurora mesa" TEST_SWAP_OK=0 run_swap; then
  fail "failed pacman swap must exit non-zero"
fi
grep -Fq 'Failed to swap stock mesa' "$test_tmp/err" &&
  grep -Fq 'sudo pacman -S --needed omarchy/mesa-aurora' "$test_tmp/err" &&
  ! grep -Fq -- '--ask=4' "$test_tmp/err" ||
  fail "failed pacman swap reports interactive manual guidance without --ask=4" "$(cat "$test_tmp/err")"
pass "failed swap exits non-zero with interactive recovery instructions"
