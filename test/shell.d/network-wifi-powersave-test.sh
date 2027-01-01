#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if (( EUID == 0 )); then
  skip "running as root; skipping mocked sysfs checks because root ignores caller overrides"
  exit 0
fi

test_tmp=$(mktemp -d)
bg_pids=()
cleanup() {
  rm -rf "$test_tmp"
  if ((${#bg_pids[@]} > 0)); then
    kill "${bg_pids[@]}" 2>/dev/null || true
    wait "${bg_pids[@]}" 2>/dev/null || true
  fi
}
trap cleanup EXIT

mock_bin="$test_tmp/bin"
mkdir -p "$mock_bin"

iw_log="$test_tmp/iw.log"

cat >"$mock_bin/iw" <<'SH'
#!/bin/bash
if [[ $1 == "phy" && $3 == "info" ]]; then
  phy=$2
  if [[ -f "$TEST_PHY_INFO_DIR/$phy" ]]; then
    cat "$TEST_PHY_INFO_DIR/$phy"
    exit 0
  fi
  exit 1
fi
printf '%s\n' "$*" >>"$TEST_IW_LOG"
SH

cat >"$mock_bin/nmcli" <<'SH'
#!/bin/bash
if [[ $1 == "-g" && $2 == "GENERAL.CON-UUID" && $3 == "dev" && $4 == "show" ]]; then
  iface=$5
  if [[ -f "$TEST_NM_DIR/uuid-$iface" ]]; then
    cat "$TEST_NM_DIR/uuid-$iface"
  fi
  exit 0
fi
if [[ $1 == "-g" && $2 == "802-11-wireless.powersave" && $3 == "con" && $4 == "show" && $5 == "uuid" ]]; then
  uuid=$6
  if [[ -f "$TEST_NM_DIR/fail-$uuid" ]]; then
    exit 1
  fi
  if [[ -f "$TEST_NM_DIR/ps-$uuid" ]]; then
    cat "$TEST_NM_DIR/ps-$uuid"
  fi
  exit 0
fi
exit 0
SH

chmod +x "$mock_bin"/*

add_wifi_iface() {
  local root=$1 iface=$2 driver=$3 vendor=$4 device=$5 phy=${6:-phy0}
  local net_dir="$root/net/$iface"
  local dev_dir="$root/pci/$iface"
  local drv_dir="$root/drivers/$driver"
  mkdir -p "$net_dir/wireless" "$net_dir/phy80211" "$dev_dir" "$drv_dir"
  printf '%s\n' "$vendor" >"$dev_dir/vendor"
  printf '%s\n' "$device" >"$dev_dir/device"
  printf '%s\n' "$phy" >"$net_dir/phy80211/name"
  ln -s "$drv_dir" "$dev_dir/driver"
  ln -s "$dev_dir" "$net_dir/device"
}

add_power_supply() {
  local root=$1 name=$2 type=$3 online=${4:-} scope=${5:-}
  mkdir -p "$root/ps/$name"
  printf '%s\n' "$type" >"$root/ps/$name/type"
  [[ -z $online ]] || printf '%s\n' "$online" >"$root/ps/$name/online"
  [[ -z $scope ]] || printf '%s\n' "$scope" >"$root/ps/$name/scope"
}

run_wifi_ps() {
  local root=$1
  shift
  : >"$iw_log"
  PATH="$mock_bin:$PATH" \
    TEST_IW_LOG="$iw_log" \
    TEST_PHY_INFO_DIR="$root/phy" \
    TEST_NM_DIR="$root/nm" \
    OMARCHY_NET_PATH="$root/net" \
    OMARCHY_POWER_SUPPLY_PATH="$root/ps" \
    OMARCHY_SYS_MODULE_PATH="$root/modules" \
    OMARCHY_WIFI_POWERSAVE_LOCK="$root/lock" \
    "$ROOT/bin/omarchy-network-wifi-powersave" "$@"
}

# 1. Desktop (no system battery, only a Bluetooth mouse Device battery) stays off.
case_dir="$test_tmp/desktop"
mkdir -p "$case_dir/phy" "$case_dir/nm" "$case_dir/modules"
add_wifi_iface "$case_dir" wlp0s20f3 iwlwifi 0x8086 0x7e40
add_power_supply "$case_dir" hidpp_battery_0 Battery "" Device
run_wifi_ps "$case_dir" auto
[[ $(<"$iw_log") == "dev wlp0s20f3 set power_save off" ]] ||
  fail "desktop without a system battery keeps Wi-Fi power save off" "$(<"$iw_log")"
pass "desktop without a system battery keeps Wi-Fi power save off"

add_power_supply "$case_dir" BAT0 Battery
echo 0 >"$case_dir/ps/BAT0/present"
run_wifi_ps "$case_dir" auto
[[ $(<"$iw_log") == "dev wlp0s20f3 set power_save off" ]] ||
  fail "an empty battery bay keeps Wi-Fi power save off" "$(<"$iw_log")"
pass "an empty battery bay keeps Wi-Fi power save off"

# 2. Laptop on AC (including multi-port USB-C with one port offline, one online) stays off.
case_dir="$test_tmp/ac-usbc"
mkdir -p "$case_dir/phy" "$case_dir/nm" "$case_dir/modules"
add_wifi_iface "$case_dir" wlp0s20f3 iwlwifi 0x8086 0x7e40
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
add_power_supply "$case_dir" usbc1 USB 0 System
add_power_supply "$case_dir" usbc2 USB 1 System
run_wifi_ps "$case_dir" auto
[[ $(<"$iw_log") == "dev wlp0s20f3 set power_save off" ]] ||
  fail "laptop with any online USB-C/Mains supply keeps Wi-Fi power save off" "$(<"$iw_log")"
pass "laptop with any online USB-C or Mains supply keeps Wi-Fi power save off"

# 3. Laptop on battery enables power save strictly on verified radios and skips
# Intel Wi-Fi 7 (BE200/BE201/BE211), Qualcomm Wi-Fi 7 (QCC2072/WCN7850),
# Realtek, MediaTek, and unverified Broadcom parts.
case_dir="$test_tmp/battery-allowlist"
mkdir -p "$case_dir/phy" "$case_dir/nm" "$case_dir/modules"
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
add_wifi_iface "$case_dir" wlp_mtl iwlwifi 0x8086 0x7e40 phy0
add_wifi_iface "$case_dir" wlp_arl_ax211 iwlwifi 0x8086 0x7740 phy1
add_wifi_iface "$case_dir" wlp_arl_be201 iwlwifi 0x8086 0x7740 phy2
add_wifi_iface "$case_dir" wlp_ax210 iwlwifi 0x8086 0x2725 phy3
add_wifi_iface "$case_dir" wlp_be200 iwlwifi 0x8086 0x272b phy4
add_wifi_iface "$case_dir" wlp_be211 iwlwifi 0x8086 0xe440 phy5
add_wifi_iface "$case_dir" wlp_wcn6855 ath11k_pci 0x17cb 0x1103 phy6
add_wifi_iface "$case_dir" wlp_qcc2072 ath12k_wifi7_pci 0x17cb 0x1112 phy7
add_wifi_iface "$case_dir" wlp_wcn7850 ath12k_pci 0x17cb 0x1107 phy8
add_wifi_iface "$case_dir" wlp_rtw rtw89_pci 0x10ec 0xb852 phy9
add_wifi_iface "$case_dir" wlp_mtk mt7925e 0x14c3 0x7925 phy10
add_wifi_iface "$case_dir" wlan_bcm4388 brcmfmac 0x14e4 0x4434 phy11
add_wifi_iface "$case_dir" wlan_bcm4387 brcmfmac 0x14e4 0x4433 phy12
add_wifi_iface "$case_dir" wlan_bcm4378 brcmfmac 0x14e4 0x4425 phy13
printf 'HE Iftypes: managed\n' >"$case_dir/phy/phy1"
printf 'HE Iftypes: managed\nEHT Iftypes: managed\n' >"$case_dir/phy/phy2"

run_wifi_ps "$case_dir" auto
for expected_iface in wlp_mtl wlp_arl_ax211 wlp_ax210 wlp_wcn6855 wlan_bcm4388; do
  grep -qxF "dev $expected_iface set power_save on" "$iw_log" ||
    fail "verified radio $expected_iface enables power save on battery" "$(<"$iw_log")"
done
for blocked_iface in wlp_arl_be201 wlp_be200 wlp_be211 wlp_qcc2072 wlp_wcn7850 wlp_rtw wlp_mtk wlan_bcm4387 wlan_bcm4378; do
  grep -qxF "dev $blocked_iface set power_save off" "$iw_log" ||
    fail "unverified/Wi-Fi 7 radio $blocked_iface must be forced off in auto mode" "$(<"$iw_log")"
done
pass "battery mode enables power save only on verified low-latency radios and forces others off"

# 5. Arrow Lake CNVi (8086:7740) with iwlmld loaded stays off even when
# EHT is hidden (e.g. disable_11be=Y on BE201).
case_dir="$test_tmp/arl-iwlmld"
mkdir -p "$case_dir/phy" "$case_dir/nm" "$case_dir/modules/iwlmld"
add_power_supply "$case_dir" BAT0 Battery
add_wifi_iface "$case_dir" wlp0s20f3 iwlwifi 0x8086 0x7740 phy0
printf 'HE Iftypes: managed\n' >"$case_dir/phy/phy0"
run_wifi_ps "$case_dir" auto
[[ $(<"$iw_log") == "dev wlp0s20f3 set power_save off" ]] ||
  fail "Arrow Lake CNVi with iwlmld loaded must stay off" "$(<"$iw_log")"
pass "Arrow Lake CNVi with iwlmld loaded stays off even without EHT"

# 5b. Panther Lake CNVi BE211 (8086:e440) stays off on battery even when
# Wi-Fi 7 (EHT) is disabled via disable_11be=Y and absent from phy info.
case_dir="$test_tmp/ptl-be211-he"
mkdir -p "$case_dir/phy" "$case_dir/nm" "$case_dir/modules/iwlwifi/parameters" "$case_dir/modules/iwlmld"
printf 'Y\n' >"$case_dir/modules/iwlwifi/parameters/disable_11be"
add_power_supply "$case_dir" BAT0 Battery
add_wifi_iface "$case_dir" wlp_be211_he iwlwifi 0x8086 0xe440 phy0
add_wifi_iface "$case_dir" wlp_be211_eht iwlwifi 0x8086 0xe440 phy1
printf 'HE Iftypes: managed\n' >"$case_dir/phy/phy0"
printf 'HE Iftypes: managed\nEHT Iftypes: managed\n' >"$case_dir/phy/phy1"
run_wifi_ps "$case_dir" auto
grep -qxF "dev wlp_be211_he set power_save off" "$iw_log" ||
  fail "BE211 with disable_11be=Y and no EHT must stay off on battery" "$(<"$iw_log")"
grep -qxF "dev wlp_be211_eht set power_save off" "$iw_log" ||
  fail "BE211 advertising EHT must stay off even if disable_11be=Y" "$(<"$iw_log")"
pass "Panther Lake BE211 stays off on battery even with disable_11be=Y and no EHT"

# 6. Explicit per-connection NetworkManager powersave overrides (and lookup errors)
# are left untouched by auto mode.
case_dir="$test_tmp/nm-override"
mkdir -p "$case_dir/phy" "$case_dir/nm" "$case_dir/modules"
add_power_supply "$case_dir" BAT0 Battery
add_wifi_iface "$case_dir" wlp_default iwlwifi 0x8086 0x7e40 phy0
add_wifi_iface "$case_dir" wlp_disabled iwlwifi 0x8086 0x7e40 phy1
add_wifi_iface "$case_dir" wlp_ignored iwlwifi 0x8086 0x7e40 phy2
add_wifi_iface "$case_dir" wlp_enabled iwlwifi 0x8086 0x7e40 phy3
add_wifi_iface "$case_dir" wlp_err iwlwifi 0x8086 0x7e40 phy4
printf 'uuid-def\n' >"$case_dir/nm/uuid-wlp_default"
printf 'default\n' >"$case_dir/nm/ps-uuid-def"
printf 'uuid-dis\n' >"$case_dir/nm/uuid-wlp_disabled"
printf '2 (disable)\n' >"$case_dir/nm/ps-uuid-dis"
printf 'uuid-ign\n' >"$case_dir/nm/uuid-wlp_ignored"
printf '1 (ignore)\n' >"$case_dir/nm/ps-uuid-ign"
printf 'uuid-ena\n' >"$case_dir/nm/uuid-wlp_enabled"
printf '3 (enable)\n' >"$case_dir/nm/ps-uuid-ena"
printf 'uuid-err\n' >"$case_dir/nm/uuid-wlp_err"
: >"$case_dir/nm/fail-uuid-err"

run_wifi_ps "$case_dir" auto
[[ $(<"$iw_log") == "dev wlp_default set power_save on" ]] ||
  fail "auto mode skips connections with explicit powersave overrides or lookup failures" "$(<"$iw_log")"
pass "auto mode respects explicit NetworkManager per-connection powersave overrides"

# 7. Single-interface mode touches only the requested interface; bad args fail.
case_dir="$test_tmp/single-iface"
mkdir -p "$case_dir/phy" "$case_dir/nm" "$case_dir/modules"
add_power_supply "$case_dir" BAT0 Battery
add_wifi_iface "$case_dir" wlp0 iwlwifi 0x8086 0x7e40 phy0
add_wifi_iface "$case_dir" wlp1 iwlwifi 0x8086 0x7e40 phy1
run_wifi_ps "$case_dir" auto wlp1
[[ $(<"$iw_log") == "dev wlp1 set power_save on" ]] ||
  fail "single-interface mode touches only the named interface" "$(<"$iw_log")"
if run_wifi_ps "$case_dir" bogus 2>/dev/null || run_wifi_ps "$case_dir" auto ../wlp1 2>/dev/null; then
  fail "invalid mode or interface path must be rejected"
fi
pass "single-interface targeting and argument validation work"

# 8. NetworkManager dispatcher script is executable and parses cleanly.
[[ -x $ROOT/etc/NetworkManager/dispatcher.d/90-omarchy-wifi-powersave ]] ||
  fail "NM dispatcher script must be executable"
bash -n "$ROOT/etc/NetworkManager/dispatcher.d/90-omarchy-wifi-powersave" ||
  fail "NM dispatcher script must parse cleanly"
pass "NetworkManager dispatcher script is executable and parses cleanly"

# 9. Udev trigger coalesces rapid USB-C PD / multi-supply bursts into one
# systemd-run call per AC/battery transition and skips unchanged events.
systemd_run_log="$test_tmp/systemd-run.log"
cat >"$mock_bin/systemd-run" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$TEST_SYSTEMD_RUN_LOG"
[[ ${TEST_SYSTEMD_RUN_FAIL:-0} == "0" ]] || exit 1
while (($#)); do
  case "$1" in
    --no-block | --collect) shift ;;
    *) break ;;
  esac
done
if [[ ${TEST_SYSTEMD_RUN_DEFER:-0} == "1" ]]; then
  exit 0
fi
"$@"
SH
chmod +x "$mock_bin/systemd-run"

run_wifi_trigger() {
  local root=$1
  shift
  PATH="$mock_bin:$PATH" \
    TEST_IW_LOG="$iw_log" \
    TEST_SYSTEMD_RUN_LOG="$systemd_run_log" \
    TEST_PHY_INFO_DIR="$root/phy" \
    TEST_NM_DIR="$root/nm" \
    OMARCHY_NET_PATH="$root/net" \
    OMARCHY_POWER_SUPPLY_PATH="$root/ps" \
    OMARCHY_SYS_MODULE_PATH="$root/modules" \
    OMARCHY_WIFI_POWERSAVE_LOCK="$root/lock" \
    OMARCHY_WIFI_POWERSAVE_STATE="$root/state" \
    OMARCHY_WIFI_POWERSAVE_DIRTY="$root/dirty" \
    "$ROOT/bin/omarchy-network-wifi-powersave" "$@"
}

case_dir="$test_tmp/udev-coalesce"
mkdir -p "$case_dir/phy" "$case_dir/nm" "$case_dir/modules"
add_wifi_iface "$case_dir" wlp0 iwlwifi 0x8086 0x7e40
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 1
add_power_supply "$case_dir" usbc0 USB 1
: >"$iw_log"
: >"$systemd_run_log"

# Simulate 14 consecutive plug-in / USB-C PD negotiation events on AC.
for _ in $(seq 1 14); do
  run_wifi_trigger "$case_dir" trigger
done
[[ $(wc -l <"$systemd_run_log") == "1" ]] ||
  fail "14 unchanged AC udev events must schedule only 1 systemd-run worker" "$(<"$systemd_run_log")"
[[ $(<"$iw_log") == "dev wlp0 set power_save off" ]] ||
  fail "AC burst applies power_save off once" "$(<"$iw_log")"

# Unplug both AC and USB-C supplies: 6 events collapse into 1 battery transition.
: >"$iw_log"
: >"$systemd_run_log"
printf '0\n' >"$case_dir/ps/AC0/online"
printf '0\n' >"$case_dir/ps/usbc0/online"
for _ in $(seq 1 6); do
  run_wifi_trigger "$case_dir" trigger
done
[[ $(wc -l <"$systemd_run_log") == "1" ]] ||
  fail "6 battery udev events must schedule only 1 systemd-run worker" "$(<"$systemd_run_log")"
[[ $(<"$iw_log") == "dev wlp0 set power_save on" ]] ||
  fail "battery burst applies power_save on once" "$(<"$iw_log")"
pass "udev trigger coalesces unchanged AC and battery uevent bursts into one run"

# 10. Pre-worker fresh dirty stamp coalesces without duplicate systemd-run;
# stale dirty stamp (>5s) and failed systemd-run both self-heal cleanly.
case_dir="$test_tmp/udev-dirty"
mkdir -p "$case_dir/phy" "$case_dir/nm" "$case_dir/modules"
add_wifi_iface "$case_dir" wlp0 iwlwifi 0x8086 0x7e40
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
: >"$iw_log"
: >"$systemd_run_log"

TEST_SYSTEMD_RUN_DEFER=1 run_wifi_trigger "$case_dir" trigger
TEST_SYSTEMD_RUN_DEFER=1 run_wifi_trigger "$case_dir" trigger
TEST_SYSTEMD_RUN_DEFER=1 run_wifi_trigger "$case_dir" trigger
[[ $(wc -l <"$systemd_run_log") == "1" && -e $case_dir/dirty ]] ||
  fail "burst arriving before worker starts schedules only 1 systemd-run" "$(<"$systemd_run_log")"

touch -d '10 seconds ago' "$case_dir/dirty"
TEST_SYSTEMD_RUN_DEFER=1 run_wifi_trigger "$case_dir" trigger
[[ $(wc -l <"$systemd_run_log") == "2" ]] ||
  fail "stale dirty marker (>5s) allows a replacement worker to be scheduled" "$(<"$systemd_run_log")"

rm -f "$case_dir/dirty" "$case_dir/state"
: >"$systemd_run_log"
if TEST_SYSTEMD_RUN_FAIL=1 run_wifi_trigger "$case_dir" trigger; then
  fail "failed systemd-run must return non-zero"
fi
[[ ! -e $case_dir/dirty ]] || fail "failed systemd-run clears dirty marker for immediate retry"
run_wifi_trigger "$case_dir" trigger
[[ $(wc -l <"$systemd_run_log") == "2" && $(<"$iw_log") == "dev wlp0 set power_save on" ]] ||
  fail "next trigger succeeds immediately after a failed systemd-run" "$(<"$iw_log")"
pass "fresh dirty stamps coalesce, stale stamps recover, and failed schedules retry"

# 11. Mid-flight power flip while a worker holds the lock: trigger sets dirty
# without spawning a second systemd-run, and the active worker drains the new state.
case_dir="$test_tmp/udev-midflight"
mkdir -p "$case_dir/phy" "$case_dir/nm" "$case_dir/modules"
add_wifi_iface "$case_dir" wlp0 iwlwifi 0x8086 0x7e40
add_power_supply "$case_dir" BAT0 Battery
add_power_supply "$case_dir" AC0 Mains 0
: >"$iw_log"
: >"$systemd_run_log"

cat >"$mock_bin/iw" <<'SH'
#!/bin/bash
if [[ $1 == "phy" && $3 == "info" ]]; then
  phy=$2
  [[ -f "$TEST_PHY_INFO_DIR/$phy" ]] && { cat "$TEST_PHY_INFO_DIR/$phy"; exit 0; }
  exit 1
fi
printf '%s\n' "$*" >>"$TEST_IW_LOG"
if [[ -n ${TEST_IW_PAUSE_FILE:-} && ! -e $TEST_IW_PAUSE_FILE.done ]]; then
  : >"$TEST_IW_PAUSE_FILE.entered"
  pause_dir=$(dirname "$TEST_IW_PAUSE_FILE")
  while [[ ! -e $TEST_IW_PAUSE_FILE.release ]]; do
    [[ -d $pause_dir ]] || exit 1
    sleep 0.02
  done
  : >"$TEST_IW_PAUSE_FILE.done"
fi
SH
chmod +x "$mock_bin/iw"

TEST_IW_PAUSE_FILE="$case_dir/pause" run_wifi_trigger "$case_dir" auto &
worker_pid=$!
bg_pids+=("$worker_pid")
for _ in $(seq 1 100); do
  [[ -e $case_dir/pause.entered ]] && break
  sleep 0.02
done
[[ -e $case_dir/pause.entered ]] || fail "mid-flight worker entered iw under lock"

# Plug AC back in while the worker is still applying battery power_save on.
# Defer systemd-run in the stub so a buggy extra launch fails cleanly instead
# of deadlocking on the held lock.
printf '1\n' >"$case_dir/ps/AC0/online"
TEST_SYSTEMD_RUN_DEFER=1 run_wifi_trigger "$case_dir" trigger
TEST_SYSTEMD_RUN_DEFER=1 run_wifi_trigger "$case_dir" trigger
[[ ! -s $systemd_run_log ]] ||
  fail "mid-flight triggers must coalesce into the running worker instead of spawning systemd-run" "$(<"$systemd_run_log")"
: >"$case_dir/pause.release"
wait "$worker_pid"
bg_pids=()
expected_midflight=$'dev wlp0 set power_save on\ndev wlp0 set power_save off'
[[ $(<"$iw_log") == "$expected_midflight" && $(<"$case_dir/state") == "off" && ! -e $case_dir/dirty ]] ||
  fail "running worker drains mid-flight flip to final state" "iw=$(<"$iw_log") state=$(cat "$case_dir/state" 2>/dev/null)"
pass "mid-flight power flips coalesce into the running worker without dropping the final state"

# 11b. Unplug arriving while NetworkManager dispatcher's single-interface
# `auto <iface>` holds the lock must still be drained to battery power_save on.
rm -f "$case_dir/pause.entered" "$case_dir/pause.release" "$case_dir/pause.done" "$case_dir/dirty" "$case_dir/state"
: >"$iw_log"
: >"$systemd_run_log"
printf '1\n' >"$case_dir/ps/AC0/online"

TEST_IW_PAUSE_FILE="$case_dir/pause" run_wifi_trigger "$case_dir" auto wlp0 &
nm_worker_pid=$!
bg_pids+=("$nm_worker_pid")
for _ in $(seq 1 100); do
  [[ -e $case_dir/pause.entered ]] && break
  sleep 0.02
done
[[ -e $case_dir/pause.entered ]] || fail "single-interface auto worker entered iw under lock"

printf '0\n' >"$case_dir/ps/AC0/online"
TEST_SYSTEMD_RUN_DEFER=1 run_wifi_trigger "$case_dir" trigger
[[ ! -s $systemd_run_log ]] ||
  fail "trigger during single-interface auto coalesces without extra systemd-run" "$(<"$systemd_run_log")"
: >"$case_dir/pause.release"
wait "$nm_worker_pid"
bg_pids=()
expected_nm_flip=$'dev wlp0 set power_save off\ndev wlp0 set power_save on'
[[ $(<"$iw_log") == "$expected_nm_flip" && $(<"$case_dir/state") == "on" && ! -e $case_dir/dirty ]] ||
  fail "single-interface auto drains mid-flight unplug to battery power_save on" "iw=$(<"$iw_log") state=$(cat "$case_dir/state" 2>/dev/null)"
pass "unplug during NetworkManager single-interface auto drains to battery power save"

# 11c. Concurrent trigger arriving while another trigger holds the lock inside
# desired_state() must not lose a power transition when the first trigger sees
# an unchanged target, and an unchanged overlap must drain without launching.
run_overlapping_trigger_case() {
  local replacement_online=$1
  local fifo_path="$case_dir/ps/AC0/online"

  rm -f "$case_dir/dirty" "$case_dir/state" "$fifo_path" "$fifo_path.next"
  printf '1\n' >"$fifo_path"
  : >"$iw_log"
  : >"$systemd_run_log"
  run_wifi_trigger "$case_dir" trigger
  [[ $(<"$case_dir/state") == "off" ]] ||
    fail "prime AC state before overlapping trigger case ($replacement_online)"

  : >"$iw_log"
  : >"$systemd_run_log"
  rm -f "$fifo_path"
  mkfifo "$fifo_path"

  run_wifi_trigger "$case_dir" trigger &
  local trigger_a_pid=$!
  bg_pids+=("$trigger_a_pid")

  PATH="$mock_bin:$PATH" \
    TEST_IW_LOG="$iw_log" \
    TEST_SYSTEMD_RUN_LOG="$systemd_run_log" \
    TEST_PHY_INFO_DIR="$case_dir/phy" \
    TEST_NM_DIR="$case_dir/nm" \
    OMARCHY_NET_PATH="$case_dir/net" \
    OMARCHY_POWER_SUPPLY_PATH="$case_dir/ps" \
    OMARCHY_SYS_MODULE_PATH="$case_dir/modules" \
    OMARCHY_WIFI_POWERSAVE_LOCK="$case_dir/lock" \
    OMARCHY_WIFI_POWERSAVE_STATE="$case_dir/state" \
    OMARCHY_WIFI_POWERSAVE_DIRTY="$case_dir/dirty" \
    python3 - "$fifo_path" "$case_dir/lock" "$case_dir/dirty" "$systemd_run_log" \
      "$ROOT/bin/omarchy-network-wifi-powersave" "$trigger_a_pid" "$replacement_online" <<'PY' ||
import errno
import fcntl
import os
import subprocess
import sys
import time

fifo_path, lock_path, dirty_path, sr_log, script_path, pid_str, next_online = sys.argv[1:8]
trigger_a_pid = int(pid_str)

fifo_fd = None
lock_fd = None
try:
    deadline = time.monotonic() + 10.0
    while True:
        try:
            fifo_fd = os.open(fifo_path, os.O_WRONLY | os.O_NONBLOCK)
            break
        except OSError as exc:
            if exc.errno != errno.ENXIO:
                raise
            try:
                with open(f"/proc/{trigger_a_pid}/stat", encoding="utf-8") as st:
                    state = st.read().rsplit(")", 1)[1].split()[0]
                if state == "Z":
                    raise RuntimeError("trigger A exited before opening AC0/online FIFO")
            except FileNotFoundError:
                raise RuntimeError("trigger A exited before opening AC0/online FIFO")
            if time.monotonic() >= deadline:
                raise TimeoutError("timed out waiting for trigger A to enter desired_state()")
            time.sleep(0.01)

    lock_fd = os.open(lock_path, os.O_RDWR | os.O_CREAT, 0o600)
    try:
        fcntl.flock(lock_fd, fcntl.LOCK_EX | fcntl.LOCK_NB)
    except BlockingIOError:
        pass
    else:
        raise RuntimeError("trigger A must hold lock while blocked in desired_state()")

    next_path = fifo_path + ".next"
    with open(next_path, "w", encoding="utf-8") as fh:
        fh.write(f"{next_online}\n")
    os.replace(next_path, fifo_path)

    env = os.environ.copy()
    env["TEST_SYSTEMD_RUN_DEFER"] = "1"
    res = subprocess.run([script_path, "trigger"], env=env, check=False)
    if res.returncode != 0:
        raise RuntimeError(f"overlapping trigger B exited with {res.returncode}")

    if not os.path.exists(dirty_path):
        raise RuntimeError("overlapping trigger B did not create dirty marker")
    if os.path.getsize(sr_log) != 0:
        raise RuntimeError("overlapping trigger B must not launch systemd-run while trigger A holds the lock")

    os.write(fifo_fd, b"1\n")
finally:
    if lock_fd is not None:
        os.close(lock_fd)
    if fifo_fd is not None:
        os.close(fifo_fd)
PY
    fail "overlapping trigger synchronization failed (next_online=$replacement_online)"

  wait "$trigger_a_pid"
  bg_pids=()
}

run_overlapping_trigger_case 0
[[ $(wc -l <"$systemd_run_log") == "1" && $(<"$iw_log") == "dev wlp0 set power_save on" && $(<"$case_dir/state") == "on" && ! -e $case_dir/dirty ]] ||
  fail "overlapping trigger unplug during desired_state() must not be dropped" \
    "sr=$(wc -l <"$systemd_run_log") iw=$(<"$iw_log") state=$(cat "$case_dir/state" 2>/dev/null) dirty=$([[ -e $case_dir/dirty ]] && echo yes || echo no)"

run_overlapping_trigger_case 1
[[ ! -s $systemd_run_log && ! -s $iw_log && $(<"$case_dir/state") == "off" && ! -e $case_dir/dirty ]] ||
  fail "overlapping unchanged trigger during desired_state() must drain dirty without launching a worker" \
    "sr=$(wc -l <"$systemd_run_log") iw=$(<"$iw_log") state=$(cat "$case_dir/state" 2>/dev/null) dirty=$([[ -e $case_dir/dirty ]] && echo yes || echo no)"
pass "overlapping triggers during desired_state() preserve transitions and drain unchanged dirties cleanly"

# 12. Manual on/off (global or per-interface) clears cached auto state;
# trigger rejects interface arguments; udev rule parses cleanly with udevadm
# and evaluates active rules for Mains/USB vs Device-scoped/Battery supplies.
rm -f "$case_dir/pause.entered" "$case_dir/pause.release" "$case_dir/pause.done"
printf '1\n' >"$case_dir/ps/AC0/online"
: >"$iw_log"
: >"$systemd_run_log"
run_wifi_trigger "$case_dir" trigger
[[ $(<"$case_dir/state") == "off" ]] || fail "reset to AC off before manual override check"
: >"$systemd_run_log"
run_wifi_trigger "$case_dir" on
[[ ! -e $case_dir/state ]] || fail "manual override clears cached auto state"
run_wifi_trigger "$case_dir" trigger
[[ $(wc -l <"$systemd_run_log") == "1" && $(<"$case_dir/state") == "off" ]] ||
  fail "trigger reconciles after a manual override" "sr=$(wc -l <"$systemd_run_log") state=$(cat "$case_dir/state" 2>/dev/null)"
run_wifi_trigger "$case_dir" on wlp0
[[ ! -e $case_dir/state ]] || fail "per-interface manual override clears cached auto state"
run_wifi_trigger "$case_dir" trigger
[[ $(wc -l <"$systemd_run_log") == "2" && $(<"$case_dir/state") == "off" ]] ||
  fail "trigger reconciles after a per-interface manual override" "sr=$(wc -l <"$systemd_run_log") state=$(cat "$case_dir/state" 2>/dev/null)"

# Pre-existing dirty markers (e.g. from an unstarted worker or failed schedule)
# must not cause manual on/off overrides to immediately revert back to auto.
printf '0\n' >"$case_dir/ps/AC0/online"
for stale_marker in "queued" ""; do
  : >"$iw_log"
  if [[ -n $stale_marker ]]; then
    printf '%s\n' "$stale_marker" >"$case_dir/dirty"
  else
    : >"$case_dir/dirty"
  fi
  run_wifi_trigger "$case_dir" off
  [[ $(<"$iw_log") == "dev wlp0 set power_save off" && ! -e $case_dir/state && ! -e $case_dir/dirty ]] ||
    fail "manual off with stale dirty marker ($stale_marker) must not revert to auto" \
      "iw=$(<"$iw_log") state=$(cat "$case_dir/state" 2>/dev/null) dirty=$([[ -e $case_dir/dirty ]] && echo yes || echo no)"
done
: >"$iw_log"
printf 'queued\n' >"$case_dir/dirty"
run_wifi_trigger "$case_dir" off wlp0
[[ $(<"$iw_log") == "dev wlp0 set power_save off" && ! -e $case_dir/state && ! -e $case_dir/dirty ]] ||
  fail "per-interface manual off with stale dirty marker must not revert to auto" \
    "iw=$(<"$iw_log") state=$(cat "$case_dir/state" 2>/dev/null) dirty=$([[ -e $case_dir/dirty ]] && echo yes || echo no)"
printf '1\n' >"$case_dir/ps/AC0/online"
if run_wifi_trigger "$case_dir" trigger wlp0 2>/dev/null; then
  fail "trigger must reject an interface argument"
fi

rule_file="$ROOT/etc/udev/rules.d/99-omarchy-wifi-powersave.rules"
if command -v udevadm >/dev/null 2>&1; then
  udevadm verify --no-style "$rule_file" >/dev/null ||
    fail "udev rule must pass udevadm verify"
fi

python3 - "$rule_file" <<'PY' || fail "udev rule must match system Mains/USB supplies and reject Device/Battery supplies"
import fnmatch
import re
import sys

# Parse active udev rules (strip comments and join line continuations).
rules = []
buf = ""
with open(sys.argv[1], encoding="utf-8") as fh:
    for raw in fh:
        stripped = raw.strip()
        if not buf and (not stripped or stripped.startswith("#")):
            continue
        if stripped.endswith("\\"):
            buf += stripped[:-1] + " "
        else:
            buf += stripped
            rules.append(buf)
            buf = ""
assert not buf, "unterminated line continuation"
assert rules, "no active udev rules found"

token_re = re.compile(r'^([A-Z]+(?:\{[^}]+\})?)\s*(==|!=|\+=|=)\s*"([^"]*)"$')

def eval_rules(event):
    runs = []
    for rule in rules:
        parts = [part.strip() for part in rule.split(",") if part.strip()]
        assert parts, f"empty rule: {rule}"
        matched = True
        rule_runs = []
        for part in parts:
            m = token_re.fullmatch(part)
            assert m, f"unparseable udev token: {part}"
            key, op, val = m.groups()
            if op == "+=" and key == "RUN":
                rule_runs.append(val)
            elif op == "==":
                if key == "TEST":
                    matched = matched and (val == "/usr/bin/omarchy-network-wifi-powersave")
                else:
                    actual = event.get(key, "")
                    matched = matched and any(fnmatch.fnmatchcase(actual, pat) for pat in val.split("|"))
            elif op == "!=":
                actual = event.get(key, "")
                matched = matched and not any(fnmatch.fnmatchcase(actual, pat) for pat in val.split("|"))
            else:
                matched = False
        if matched:
            runs.extend(rule_runs)
    return runs

expected = ["/usr/bin/omarchy-network-wifi-powersave trigger"]
assert eval_rules({"ACTION": "change", "SUBSYSTEM": "power_supply", "ATTR{type}": "Mains"}) == expected
assert eval_rules({"ACTION": "change", "SUBSYSTEM": "power_supply", "ATTR{type}": "USB", "ENV{POWER_SUPPLY_SCOPE}": "System"}) == expected
assert eval_rules({"ACTION": "change", "SUBSYSTEM": "power_supply", "ATTR{type}": "USB_PD"}) == expected
assert eval_rules({"ACTION": "change", "SUBSYSTEM": "power_supply", "ATTR{type}": "USB", "ENV{POWER_SUPPLY_SCOPE}": "Device"}) == []
assert eval_rules({"ACTION": "change", "SUBSYSTEM": "power_supply", "ATTR{type}": "Battery", "ENV{POWER_SUPPLY_SCOPE}": "System"}) == []
assert eval_rules({"ACTION": "add", "SUBSYSTEM": "power_supply", "ATTR{type}": "Mains"}) == []
PY
pass "manual overrides reset cached state and udev rule evaluates system vs Device supplies"
