#!/bin/bash
# Event-driven XRING O3 power profile tuner and 120 Hz DPU DDR floor guard.
# Enforces ddr_devfreq/min_freq >= 4200000000 (26880 MB/s >> 3.72 GB/s DPU floor).
set -u

DDR_DIR="/sys/class/devfreq/ddr_devfreq"
L3_DIR="/sys/class/devfreq/l3_devfreq"
GPU_DIR="/sys/class/devfreq/gpufreq_core"
DDR_FLOOR=4200000000
DDR_BALANCED_FLOOR=4200000000
DDR_PERF_FLOOR=10667000000
DDR_MAX=10667000000

set_ddr_bounds() {
  local req_min="$1"
  local req_max="${2:-$DDR_MAX}"
  local safe_min="$req_min"

  (( safe_min >= DDR_FLOOR )) || safe_min="$DDR_FLOOR"
  [[ -d $DDR_DIR ]] || return 0

  # Raise max_freq before raising min_freq, or lower min_freq before lowering max_freq.
  if [[ -w $DDR_DIR/max_freq && -w $DDR_DIR/min_freq ]]; then
    printf '%s\n' "$req_max" > "$DDR_DIR/max_freq" 2>/dev/null || true
    printf '%s\n' "$safe_min" > "$DDR_DIR/min_freq" 2>/dev/null || true
  fi
}

tune_xres() {
  local pl="$1" hispeed_load="$2"
  local f0_hi="$3" f4_hi="$4" f8_hi="$5"
  local t0="$6" t4="$7" t8="$8"

  if [[ -d /sys/devices/system/cpu/cpufreq/policy0/xres ]]; then
    local p=/sys/devices/system/cpu/cpufreq/policy0/xres
    printf '%s\n' "$pl" > "$p/pl"
    printf '%s\n' "$hispeed_load" > "$p/hispeed_load"
    printf '%s\n' "$f0_hi" > "$p/hispeed_freq"
    printf '%s\n' "$t0" > "$p/target_loads"
  fi 2>/dev/null || true

  if [[ -d /sys/devices/system/cpu/cpufreq/policy4/xres ]]; then
    local p=/sys/devices/system/cpu/cpufreq/policy4/xres
    printf '%s\n' "$pl" > "$p/pl"
    printf '%s\n' "$hispeed_load" > "$p/hispeed_load"
    printf '%s\n' "$f4_hi" > "$p/hispeed_freq"
    printf '%s\n' "$t4" > "$p/target_loads"
  fi 2>/dev/null || true

  if [[ -d /sys/devices/system/cpu/cpufreq/policy8/xres ]]; then
    local p=/sys/devices/system/cpu/cpufreq/policy8/xres
    printf '%s\n' "$pl" > "$p/pl"
    printf '%s\n' "$hispeed_load" > "$p/hispeed_load"
    printf '%s\n' "$f8_hi" > "$p/hispeed_freq"
    printf '%s\n' "$t8" > "$p/target_loads"
  fi 2>/dev/null || true
}

apply_floor() {
  if [[ -x /usr/bin/omarchy-powerprofiles-floor ]]; then
    /usr/bin/omarchy-powerprofiles-floor apply >/dev/null 2>&1 || true
  fi
}

set_core_ctl() {
  local en="$1" c
  for c in 4 8; do
    [[ -w /sys/devices/system/cpu/cpu${c}/core_ctl/enable ]] && \
      printf '%s\n' "$en" > "/sys/devices/system/cpu/cpu${c}/core_ctl/enable" 2>/dev/null || true
  done
  if [[ $en == "0" ]]; then
    for c in 4 5 6 7 8 9; do
      [[ -w /sys/devices/system/cpu/cpu${c}/online ]] && \
        printf '1\n' > "/sys/devices/system/cpu/cpu${c}/online" 2>/dev/null || true
    done
  fi
}

set_wifi_ps() {
  local mode=$1 uuid powersave
  [[ -d /sys/class/net/wlan0 ]] || return 0

  uuid=$(nmcli -g GENERAL.CON-UUID dev show wlan0 2>/dev/null) || return 0
  [[ -n $uuid && $uuid != "--" ]] || return 0
  powersave=$(nmcli -g 802-11-wireless.powersave con show uuid "$uuid" 2>/dev/null) || return 0
  case "$powersave" in
    0 | "0 "* | default) iw dev wlan0 set power_save "$mode" >/dev/null 2>&1 || true ;;
  esac
}

set_dsi_refresh() {
  local target_hz="$1" runtime=/run/user/1000 sig="" d account
  for d in "$runtime"/hypr/*; do
    [[ -S $d/.socket.sock ]] && { sig="${d##*/}"; break; }
  done
  [[ -n $sig ]] || return 0
  account=$(getent passwd "${runtime##*/}") || return 0
  runuser -u "${account%%:*}" -- env XDG_RUNTIME_DIR="$runtime" HYPRLAND_INSTANCE_SIGNATURE="$sig" \
    python3 - "$target_hz" <<'PY' >/dev/null 2>&1 || true
import json, subprocess, sys
target = int(sys.argv[1])
mons = json.loads(subprocess.check_output(["hyprctl", "-j", "monitors"], text=True, timeout=3))
dsi = next((m for m in mons if m.get("name") == "DSI-1"), None)
if not dsi or not dsi.get("dpmsStatus", True):
    sys.exit(0)
cur_hz = float(dsi.get("refreshRate", 0))
if abs(cur_hz - target) <= 1.0:
    sys.exit(0)
tr = int(dsi.get("transform", 0))
scale = dsi.get("scale", 2)
pos = f"{int(dsi.get('x', 0))}x{int(dsi.get('y', 0))}"
lua = (
    f'hl.monitor({{ output = "DSI-1", mode = "3408x2272@{target}", '
    f'position = "{pos}", scale = {scale}, transform = {tr} }})'
)
subprocess.run(["hyprctl", "eval", lua], check=False, timeout=5)
PY
}

refresh_nonroot_users() {
  local f uid out=""
  for f in /run/systemd/users/*; do
    [[ -e $f ]] || continue
    uid=${f##*/}
    [[ $uid =~ ^[0-9]+$ ]] && (( uid >= 1000 )) && out+="$uid "
  done
  NONROOT_USERS=$out
}

apply_profile() {
  local profile
  profile=$(powerprofilesctl get 2>/dev/null || echo "balanced")

  case "$profile" in
    power-saver)
      set_ddr_bounds "$DDR_FLOOR" "$DDR_MAX"
      [[ -w $L3_DIR/governor ]] && printf 'powersave\n' > "$L3_DIR/governor" 2>/dev/null || true
      [[ -w $GPU_DIR/dynamic/policy_index ]] && printf '0\n' > "$GPU_DIR/dynamic/policy_index" 2>/dev/null || true
      set_core_ctl 1
      set_wifi_ps on
      set_dsi_refresh 60
      tune_xres 0 90 1209600 1968000 2371200 \
        "50 672000:60 1065600:85 1785600:90 3024000:95" \
        "60 835200:80 1296000:85 1468800:90 2668800:95" \
        "65 2044800:75 3024000:85 3772800:95"
      ;;
    performance)
      set_ddr_bounds "$DDR_PERF_FLOOR" "$DDR_MAX"
      [[ -w $L3_DIR/governor ]] && printf 'performance\n' > "$L3_DIR/governor" 2>/dev/null || true
      [[ -w $GPU_DIR/dynamic/policy_index ]] && printf '1\n' > "$GPU_DIR/dynamic/policy_index" 2>/dev/null || true
      set_core_ctl 0
      set_wifi_ps off
      set_dsi_refresh 120
      tune_xres 1 70 1939200 2544000 3024000 \
        "50 912000:65 1641600:75 2544000:85" \
        "55 1296000:70 2131200:75 2947200:85" \
        "60 2044800:70 3024000:80 3772800:85"
      ;;
    *)
      set_ddr_bounds "$DDR_BALANCED_FLOOR" "$DDR_MAX"
      [[ -w $L3_DIR/governor ]] && printf 'powersave\n' > "$L3_DIR/governor" 2>/dev/null || true
      [[ -w $GPU_DIR/dynamic/policy_index ]] && printf '1\n' > "$GPU_DIR/dynamic/policy_index" 2>/dev/null || true
      set_core_ctl 0
      set_wifi_ps on
      set_dsi_refresh 120
      tune_xres 1 75 1939200 2544000 3024000 \
        "50 912000:65 1641600:75 2544000:85" \
        "55 1296000:70 2131200:75 2947200:85" \
        "60 2044800:70 3024000:80 3772800:85"
      ;;
  esac

  apply_floor
}

monitor() {
  local line listening=0 last_users="" NONROOT_USERS=""

  while IFS= read -r line; do
    if (( ! listening )); then
      listening=1
      refresh_nonroot_users
      last_users=$NONROOT_USERS
      apply_profile
    elif [[ $line == signal* && ($line == *member=PropertiesChanged* || $line == *member=NameOwnerChanged*) ]]; then
      refresh_nonroot_users
      last_users=$NONROOT_USERS
      apply_profile
    elif [[ $line == signal* && $line == *member=SessionNew* ]]; then
      refresh_nonroot_users
      if [[ $NONROOT_USERS != "$last_users" ]]; then
        last_users=$NONROOT_USERS
        apply_floor
      fi
    elif [[ $line == signal* && $line == *member=SessionRemoved* ]]; then
      refresh_nonroot_users
      last_users=$NONROOT_USERS
    fi
  done < <(dbus-monitor --system \
    "type='signal',sender='org.freedesktop.DBus',interface='org.freedesktop.DBus',member='NameOwnerChanged',arg0='org.freedesktop.UPower.PowerProfiles'" \
    "type='signal',sender='org.freedesktop.UPower.PowerProfiles',path='/org/freedesktop/UPower/PowerProfiles',interface='org.freedesktop.DBus.Properties',member='PropertiesChanged'" \
    "type='signal',sender='org.freedesktop.login1',interface='org.freedesktop.login1.Manager',member='SessionNew'" \
    "type='signal',sender='org.freedesktop.login1',interface='org.freedesktop.login1.Manager',member='SessionRemoved'")

  echo "loa-power: D-Bus monitor exited" >&2
  return 1
}

status() {
  printf 'profile=%s\n' "$(powerprofilesctl get 2>/dev/null || echo unknown)"
  printf 'ddr_min=%s ddr_max=%s ddr_cur=%s\n' \
    "$(cat "$DDR_DIR/min_freq" 2>/dev/null || echo '?')" \
    "$(cat "$DDR_DIR/max_freq" 2>/dev/null || echo '?')" \
    "$(cat "$DDR_DIR/cur_freq" 2>/dev/null || echo '?')"
  printf 'l3_gov=%s l3_cur=%s\n' \
    "$(cat "$L3_DIR/governor" 2>/dev/null || echo '?')" \
    "$(cat "$L3_DIR/cur_freq" 2>/dev/null || echo '?')"
  printf 'gpu_policy=%s gpu_cur=%s\n' \
    "$(cat "$GPU_DIR/dynamic/policy_index" 2>/dev/null || echo '?')" \
    "$(cat "$GPU_DIR/cur_freq" 2>/dev/null || echo '?')"
  printf 'core_ctl=c4:%s,c8:%s wifi_ps=%s\n' \
    "$(cat /sys/devices/system/cpu/cpu4/core_ctl/enable 2>/dev/null || echo '?')" \
    "$(cat /sys/devices/system/cpu/cpu8/core_ctl/enable 2>/dev/null || echo '?')" \
    "$(iw dev wlan0 get power_save 2>/dev/null | awk '{print $NF}' || echo '?')"
}

case "${1:-apply}" in
  apply) apply_profile ;;
  monitor) monitor ;;
  status) status ;;
  *)
    echo "Usage: $(basename "$0") [apply|monitor|status]" >&2
    exit 1
    ;;
esac
