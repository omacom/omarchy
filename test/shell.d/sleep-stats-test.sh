#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

SCRIPT="$ROOT/default/systemd/system-sleep/omarchy-sleep-stats"
tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

run_case() {
  local name=$1 pre_e=$2 post_e=$3 full_e=$4 pre_u=$5 post_u=$6 ac=$7 seed=${8:-0} amd_res=${9:-}
  local base="$tmp_dir/$name"
  local rdir="$base/run" sdir="$base/state" ps="$base/ps"
  mkdir -p "$rdir" "$sdir" "$ps/BAT0" "$ps/AC0"
  printf 'Battery\n' >"$ps/BAT0/type"
  printf '%s\n' "$full_e" >"$ps/BAT0/energy_full"
  printf '%s\n' "$pre_e" >"$ps/BAT0/energy_now"
  printf 'Mains\n' >"$ps/AC0/type"
  printf '%s\n' "$ac" >"$ps/AC0/online"
  printf '%s 10.00\n' "$pre_u" >"$base/uptime"
  printf 'deep [s2idle]\n' >"$base/mem_sleep"

  if (( seed > 0 )); then
    for (( i = 0; i < seed; i++ )); do
      printf '1700000%03d\ts2idle\t3600\t0\t1.0\t0.50\t1.0\t0.5\t99\n' "$i" >>"$sdir/sleep-history.tsv"
    done
  fi

  local amd_dir="$base/amd_pmc"
  if [[ -n $amd_res ]]; then
    mkdir -p "$amd_dir"
    printf '=== S0ix statistics ===\nS0ix Entry Time: 1\nS0ix Exit Time: 2\nResidency Time: 1000000\n' >"$amd_dir/s0ix_stats"
  fi

  local -a env_vars=(
    "OMARCHY_SLEEP_RUN_DIR=$rdir"
    "OMARCHY_SLEEP_STATE_DIR=$sdir"
    "OMARCHY_POWER_SUPPLY_PATH=$ps"
    "OMARCHY_UPTIME_PATH=$base/uptime"
    "OMARCHY_MEM_SLEEP_PATH=$base/mem_sleep"
    "OMARCHY_SUSPEND_STATS_PATH=$base/none"
    "OMARCHY_CPUIDLE_PATH=$base/none"
    "OMARCHY_PMC_DEBUG_PATH=$base/none"
    "OMARCHY_AMD_PMC_DEBUG_PATH=$amd_dir"
  )

  env "${env_vars[@]}" "$SCRIPT" pre suspend
  printf '%s\n' "$post_e" >"$ps/BAT0/energy_now"
  printf '%s 10.00\n' "$post_u" >"$base/uptime"
  if [[ -n $amd_res ]]; then
    printf '=== S0ix statistics ===\nS0ix Entry Time: 1\nS0ix Exit Time: 2\nResidency Time: %s\n' "$amd_res" >"$amd_dir/s0ix_stats"
  fi
  env "${env_vars[@]}" "$SCRIPT" post suspend
}

field() {
  awk -F'\t' -v k="$2" '$1 == k { print $2 }' "$1"
}

run_case normal 50000000 48750000 60000000 100.00 7300.00 0 52
last="$tmp_dir/normal/run/last-sleep"
hist="$tmp_dir/normal/state/sleep-history.tsv"
[[ $(field "$last" mode) == "s2idle" ]] || fail "sleep-stats parses active mem_sleep mode"
[[ $(field "$last" duration_s) == "7200" ]] || fail "sleep-stats computes suspend duration"
[[ $(field "$last" delta_pct) == "2.1" ]] || fail "sleep-stats computes delta_pct"
[[ $(field "$last" delta_wh) == "1.25" ]] || fail "sleep-stats computes delta_wh"
[[ $(field "$last" drain_pct_hr) == "1.0" ]] || fail "sleep-stats computes drain_pct_hr"
[[ $(field "$last" drain_w) == "0.6" ]] || fail "sleep-stats computes drain_w"
[[ $(wc -l <"$hist") -eq 50 ]] || fail "sleep-stats caps sleep-history.tsv to 50 lines"
[[ $(stat -c '%a' "$last") == "644" ]] || fail "sleep-stats writes last-sleep with mode 0644"
pass "sleep-stats records battery drain, mode 0644, and 50-line history cap"

run_case short 50000000 49900000 60000000 100.00 220.00 0 0
last="$tmp_dir/short/run/last-sleep"
[[ $(field "$last" duration_s) == "120" ]] || fail "short suspend duration matches"
[[ $(field "$last" delta_pct) == "0.2" ]] || fail "short suspend delta_pct matches"
[[ $(field "$last" delta_wh) == "0.10" ]] || fail "short suspend delta_wh matches"
[[ -z $(field "$last" drain_pct_hr) && -z $(field "$last" drain_w) ]] || fail "short suspend leaves drain rates empty"
pass "sleep-stats omits hourly rates under 300s"

run_case ac 50000000 49000000 60000000 100.00 3700.00 1 0
last="$tmp_dir/ac/run/last-sleep"
[[ $(field "$last" ac_plugged) == "1" ]] || fail "AC sleep records ac_plugged=1"
[[ $(field "$last" delta_pct) == "0" && $(field "$last" delta_wh) == "0" ]] || fail "AC sleep reports zero drain"
pass "sleep-stats zeros drain metrics while on AC"

run_case amd 50000000 49500000 60000000 100.00 1100.00 0 0 951000000
last="$tmp_dir/amd/run/last-sleep"
[[ $(field "$last" s0ix_pct) == "95" ]] || fail "sleep-stats computes AMD PMC S0ix residency percentage" "$(cat "$last")"
pass "sleep-stats parses amd_pmc s0ix_stats residency"

# 5. Distinguish changed behavior from base hook:
#    (a) hook succeeds with awk/sed/date/dirname/mktemp/chmod/cat/tail blocked on PATH
#    (b) exact 0.25% midpoint rounds half-up to 0.3% (base awk rounds half-to-even to 0.2%)
block_bin="$tmp_dir/blocked_bin"
mkdir -p "$block_bin"
for cmd in awk sed date dirname mktemp chmod cat tail; do
  printf '#!/bin/bash\necho "unexpected %s call" >&2\nexit 99\n' "$cmd" >"$block_bin/$cmd"
  chmod +x "$block_bin/$cmd"
done
PATH="$block_bin:$PATH" run_case lowfork 50000000 49850000 60000000 100.00 3700.00 0 52
last="$tmp_dir/lowfork/run/last-sleep"
hist="$tmp_dir/lowfork/state/sleep-history.tsv"
[[ $(field "$last" delta_pct) == "0.3" ]] || fail "sleep-stats rounds 0.25% half-up without external awk" "$(cat "$last")"
[[ $(field "$last" delta_wh) == "0.15" ]] || fail "sleep-stats computes delta_wh without external helpers"
[[ $(wc -l <"$hist") -eq 50 ]] || fail "sleep-stats trims history to 50 lines without tail"
pass "sleep-stats runs without awk/sed/date/dirname/mktemp/chmod/cat/tail and rounds half-up"
