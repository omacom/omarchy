#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

test_tmp=$(mktemp -d)
smc="$test_tmp/smc"
core="$test_tmp/core"
mkdir -p "$smc" "$core"

# Fake applesmc with two fans: stock minimums 2160 and 2000, maxima 5000 and 6000.
printf '2160\n' >"$smc/fan1_min"
printf '5000\n' >"$smc/fan1_max"
printf '0\n' >"$smc/pwm1_enable"
printf '2000\n' >"$smc/fan2_min"
printf '6000\n' >"$smc/fan2_max"
printf '0\n' >"$smc/pwm2_enable"

printf 'Package id 0\n' >"$core/temp1_label"
printf '55000\n' >"$core/temp1_input"

cat >"$test_tmp/macbook-fand.conf" <<'CONF'
PROFILE=balanced
LOW=50
HIGH=60
INTERVAL=0.05
STOCK_MIN_1=2160
STOCK_MIN_2=2000
CONF

FAND_TEST_CONF="$test_tmp/macbook-fand.conf" \
FAND_TEST_SMC="$smc" FAND_TEST_CORE="$core" \
  "$ROOT/bin/omarchy-macbook-fand" >"$test_tmp/fand.log" 2>&1 &
fand_pid=$!

cleanup_fand() {
  if kill -0 "$fand_pid" 2>/dev/null; then
    kill -TERM "$fand_pid" 2>/dev/null || true
    wait "$fand_pid" 2>/dev/null || true
  fi
  rm -rf "$test_tmp"
}
trap cleanup_fand EXIT

wait_for_file() {
  local file=$1 expected=$2 attempt
  for attempt in {1..100}; do
    [[ $(<"$file") == "$expected" ]] && return 0
    sleep 0.02
  done
  return 1
}

wait_for_file "$smc/fan1_min" 3580 ||
  fail "balanced profile raises fan1 minimum to the curve value at 55C" "$(cat "$smc/fan1_min" 2>/dev/null)"
pass "balanced profile raises fan1 minimum to the curve value at 55C"

wait_for_file "$smc/fan2_min" 4000 ||
  fail "balanced profile raises fan2 minimum to the curve value at 55C" "$(cat "$smc/fan2_min" 2>/dev/null)"
pass "balanced profile raises fan2 minimum to the curve value at 55C"

[[ $(<"$smc/pwm1_enable") == 2 && $(<"$smc/pwm2_enable") == 2 ]] ||
  fail "daemon leaves both fans in SMC automatic mode" "$(cat "$smc/pwm1_enable") $(cat "$smc/pwm2_enable")"
pass "daemon leaves both fans in SMC automatic mode"

kill -TERM "$fand_pid"
wait "$fand_pid" || fail "daemon exits cleanly on SIGTERM"
[[ $(<"$smc/fan1_min") == 2160 && $(<"$smc/fan2_min") == 2000 ]] ||
  fail "daemon restores stock minimums when it stops" "$(cat "$smc/fan1_min") $(cat "$smc/fan2_min")"
pass "daemon restores stock minimums when it stops"

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"
cat >"$mock_bin/omarchy-hw-match" <<'SH'
#!/bin/bash
[[ ${1:-} == "MacBookPro14,3" && ${MATCH_MACBOOK:-1} == 1 ]]
SH
cat >"$mock_bin/systemctl" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$SYSTEMCTL_LOG"
SH
chmod +x "$mock_bin"/*

leaf_systemd_dir="$test_tmp/etc-systemd"
leaf_conf="$test_tmp/etc-macbook-fand.conf"
leaf_log="$test_tmp/systemctl.log"

run_leaf() {
  PATH="$mock_bin:$ROOT/bin:$PATH" OMARCHY_PATH="$ROOT" \
    OMARCHY_MACBOOK_FAND_SYSTEMD_DIR="$leaf_systemd_dir" \
    OMARCHY_MACBOOK_FAND_CONF="$leaf_conf" \
    SYSTEMCTL_LOG="$leaf_log" MATCH_MACBOOK="${1:-1}" \
    bash -eE -c 'source "$1"' bash "$ROOT/install/hardware/apple/fix-mbp14-3-fan-floor.sh"
}

run_leaf 0
[[ ! -e $leaf_systemd_dir && ! -e $leaf_conf && ! -e $leaf_log ]] ||
  fail "fan floor leaf leaves other MacBook models untouched"
pass "fan floor leaf leaves other MacBook models untouched"

run_leaf 1
[[ -f $leaf_systemd_dir/macbook-fand.service && -f $leaf_conf ]] ||
  fail "fan floor leaf installs the unit and default config"
grep -qx 'enable macbook-fand.service' "$leaf_log" ||
  fail "fan floor leaf enables the service" "$(cat "$leaf_log")"
pass "fan floor leaf installs the unit, default config, and enables the service"

printf '# user tuning\nPROFILE=cool\n' >"$leaf_conf"
: >"$leaf_log"
run_leaf 1
[[ $(cat "$leaf_conf") == $'# user tuning\nPROFILE=cool' ]] ||
  fail "fan floor leaf preserves an existing user config" "$(cat "$leaf_conf")"
pass "fan floor leaf preserves an existing user config"
