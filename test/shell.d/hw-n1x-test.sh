#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
monitor_pid=""
cleanup() {
  if [[ -n $monitor_pid ]]; then
    kill "$monitor_pid" 2>/dev/null || true
    wait "$monitor_pid" 2>/dev/null || true
  fi
  rm -rf "$tmp_dir"
}
trap cleanup EXIT

assert_fails() {
  local description="${@: -1}"
  if "${@:1:$#-1}" >/dev/null 2>&1; then fail "$description"; else pass "$description"; fi
}

# Without n1x_carveout_memmap in the kernel it boots, the Surface Laptop Ultra's
# GPU resets the SoC, so the helper has to fail and leave the stack unloaded.
gpu_modules() {
  local product=$1 shim="$tmp_dir/gpu-bin"
  mkdir -p "$shim"
  # omarchy-hw-match reads the fixed /sys/class/dmi/id.
  printf '#!/bin/bash\ngrep -qi -- "$1" <<<%q\n' "$product" >"$shim/omarchy-hw-match"
  chmod +x "$shim/omarchy-hw-match"
  PATH="$shim:$ROOT/bin:$PATH" OMARCHY_KERNEL_MODULES_DIR="$tmp_dir/modules" "$ROOT/bin/omarchy-n1x-gpu-modules" 2>/dev/null
}
write_kernel() {
  mkdir -p "$tmp_dir/modules/$1/updates/dkms"
  printf '%s\n' "$2" >"$tmp_dir/modules/$1/pkgbase"
}
surface="Microsoft Surface Laptop Ultra"
nvidia_stack="nvidia nvidia_modeset nvidia_uvm nvidia_drm"

write_kernel 7.3-omarchy linux-omarchy
write_kernel 7.3-other linux-other
touch "$tmp_dir/modules/7.3-other/updates/dkms/n1x_carveout_memmap.ko.zst"
assert_fails gpu_modules "$surface" "a Surface Laptop Ultra without n1x_carveout_memmap for linux-omarchy keeps the GPU off"

touch "$tmp_dir/modules/7.3-omarchy/updates/dkms/n1x_carveout_memmap.ko.old"
mkdir -p "$tmp_dir/modules/7.3-omarchy/updates/dkms/n1x_carveout_memmap.ko"
assert_fails gpu_modules "$surface" "a Surface Laptop Ultra ignores non-module files and directories named n1x_carveout_memmap.ko*"
rm -rf "$tmp_dir/modules/7.3-omarchy/updates/dkms/n1x_carveout_memmap.ko.old" "$tmp_dir/modules/7.3-omarchy/updates/dkms/n1x_carveout_memmap.ko"

[[ $(gpu_modules "XPS 16 DX16263") == "$nvidia_stack" ]] &&
  pass "other N1x laptops load the NVIDIA stack alone" ||
  fail "other N1x laptops load the NVIDIA stack alone"

mv "$tmp_dir/modules/7.3-other/updates/dkms/n1x_carveout_memmap.ko.zst" "$tmp_dir/modules/7.3-omarchy/updates/dkms/"
[[ $(gpu_modules "$surface") == "n1x_carveout_memmap $nvidia_stack" ]] &&
  pass "a Surface Laptop Ultra loads n1x_carveout_memmap before the NVIDIA stack" ||
  fail "a Surface Laptop Ultra loads n1x_carveout_memmap before the NVIDIA stack"

# --- omarchy-n1x-hw-tune tests ---
tune_root="$tmp_dir/tune"
tune_bin="$tune_root/bin"
proc_interrupts="$tune_root/interrupts"
proc_irq="$tune_root/irq"
cpu_root="$tune_root/cpu"
ps_root="$tune_root/power_supply"
state_dir="$tune_root/state"
mkdir -p "$tune_bin" "$proc_irq"/{42,77,99} "$state_dir" \
  "$cpu_root"/cpu{0,1}/cpuidle/state{0,1,2,3} \
  "$ps_root"/{BAT0,ADP1,hidpp_battery_0}

cat >"$proc_interrupts" <<'INT'
           CPU0       CPU1
 42:       1200          0   GICv3 100 Edge      mt7925e
 77:       4500          0   ITS-MSI 200 Edge    nvidia
 99:        300          0   ITS-MSI 300 Edge    nvme0q1
ERR:          0
INT

reset_sysfs() {
  printf '0-19\n' >"$proc_irq/42/smp_affinity_list"
  printf '0-19\n' >"$proc_irq/77/smp_affinity_list"
  printf '0-19\n' >"$proc_irq/99/smp_affinity_list"
  local c s
  for c in 0 1; do
    for s in 0 1 2 3; do
      printf '0\n' >"$cpu_root/cpu$c/cpuidle/state$s/disable"
    done
  done
}

set_state_file() {
  local name=$1 val=$2
  printf '%s\n' "$val" >"$state_dir/$name.tmp"
  mv -f "$state_dir/$name.tmp" "$state_dir/$name"
}

cat >"$tune_bin/busctl" <<'SH'
#!/bin/bash
if [[ -f $MOCK_STATE_DIR/busctl_fail ]]; then
  exit 1
fi
case "${*: -1}" in
  ActiveProfile)
    printf 's "%s"\n' "$(<"$MOCK_STATE_DIR/profile")"
    ;;
  OnBattery)
    printf '%s\n' "$(<"$MOCK_STATE_DIR/on_battery")"
    ;;
  *)
    exit 1
    ;;
esac
SH

cat >"$tune_bin/powerprofilesctl" <<'SH'
#!/bin/bash
if [[ -f $MOCK_STATE_DIR/ppctl_fail ]]; then
  exit 1
fi
cat "$MOCK_STATE_DIR/profile"
SH

cat >"$tune_bin/dbus-monitor" <<'SH'
#!/bin/bash
exec cat "$MOCK_DBUS_FIFO"
SH
chmod +x "$tune_bin"/*

# omarchy-n1x-hw-tune pins /proc, /sys, and PATH when EUID == 0 so a dev-linked
# checkout cannot redirect live hardware writes. Skip fixture-based invocations
# as root so tests never mutate the host's live IRQ or cpuidle state.
if (( EUID == 0 )); then
  pass "skipping omarchy-n1x-hw-tune fixture tests as root (production guard pins /proc and /sys)"
  exit 0
fi

run_tune() {
  PATH="$tune_bin:$PATH" \
    MOCK_STATE_DIR="$state_dir" \
    OMARCHY_N1X_PROC_INTERRUPTS="$proc_interrupts" \
    OMARCHY_N1X_PROC_IRQ_DIR="$proc_irq" \
    OMARCHY_N1X_CPU_ROOT="$cpu_root" \
    OMARCHY_N1X_POWER_SUPPLY_PATH="$ps_root" \
    "$ROOT/bin/omarchy-n1x-hw-tune" "$@"
}

assert_dsuoff_state() {
  local expected=$1 desc=$2 c s
  for c in 0 1; do
    for s in 0 1; do
      [[ $(<"$cpu_root/cpu$c/cpuidle/state$s/disable") == "0" ]] || fail "$desc (state$s changed unexpectedly)"
    done
    for s in 2 3; do
      [[ $(<"$cpu_root/cpu$c/cpuidle/state$s/disable") == "$expected" ]] || fail "$desc (cpu$c state$s != $expected)"
    done
  done
  pass "$desc"
}

wait_for_file_value() {
  local file=$1 expected=$2
  for _ in {1..500}; do
    [[ $(<"$file") == "$expected" ]] && return 0
    sleep 0.01
  done
  return 1
}

# 1. AC + performance pins IRQs and disables PlatIdle-DSUOFF (state2..3 only).
reset_sysfs
set_state_file profile performance
set_state_file on_battery "b false"
run_tune apply
[[ $(<"$proc_irq/42/smp_affinity_list") == "1-4" ]] || fail "mt7925e IRQ is pinned to 1-4"
[[ $(<"$proc_irq/77/smp_affinity_list") == "10-14" ]] || fail "nvidia IRQ is pinned to 10-14"
[[ $(<"$proc_irq/99/smp_affinity_list") == "0-19" ]] || fail "unrelated IRQ affinity is untouched"
pass "omarchy-n1x-hw-tune apply pins mt7925e to 1-4 and nvidia to 10-14"
assert_dsuoff_state 1 "AC + performance disables cpuidle state2..3 while keeping state0..1 enabled"

# 2. AC + balanced and AC + power-saver re-enable deep idle states.
set_state_file profile balanced
run_tune apply
assert_dsuoff_state 0 "AC + balanced re-enables deep idle states"

set_state_file profile performance
run_tune apply
set_state_file profile power-saver
run_tune apply
assert_dsuoff_state 0 "AC + power-saver re-enables deep idle states"

# 3. Battery + performance keeps deep idle states enabled.
set_state_file profile performance
set_state_file on_battery "b true"
run_tune apply
assert_dsuoff_state 0 "battery + performance keeps deep idle states enabled"

# 4. Sysfs fallback when busctl is unavailable ignores Device-scoped supplies and fails safe to balanced.
printf 'Battery\n' >"$ps_root/BAT0/type"
printf 'Mains\n' >"$ps_root/ADP1/type"
printf '1\n' >"$ps_root/ADP1/online"
printf 'Mains\n' >"$ps_root/hidpp_battery_0/type"
printf 'Device\n' >"$ps_root/hidpp_battery_0/scope"
printf '1\n' >"$ps_root/hidpp_battery_0/online"
touch "$state_dir/busctl_fail"
set_state_file profile performance
run_tune apply
assert_dsuoff_state 1 "sysfs fallback detects AC online when busctl is unavailable"

printf '0\n' >"$ps_root/ADP1/online"
run_tune apply
assert_dsuoff_state 0 "sysfs fallback ignores Device-scoped power supplies when AC is offline"

printf '1\n' >"$ps_root/ADP1/online"
touch "$state_dir/ppctl_fail"
run_tune apply
assert_dsuoff_state 0 "unavailable power-profiles-daemon fails safe to balanced"
rm -f "$state_dir/busctl_fail" "$state_dir/ppctl_fail"

# 5. release restores deep idle states unconditionally.
set_state_file profile performance
set_state_file on_battery "b false"
run_tune apply
run_tune release
assert_dsuoff_state 0 "omarchy-n1x-hw-tune release restores deep idle states"

# 6. Event-driven monitor reacts to profile changes, power changes, PrepareForSleep, and exits non-zero on stream close.
reset_sysfs
dbus_fifo="$tune_root/dbus.fifo"
mkfifo "$dbus_fifo"
set_state_file profile performance
set_state_file on_battery "b false"

exec 3<>"$dbus_fifo"
MOCK_DBUS_FIFO="$dbus_fifo" \
  PATH="$tune_bin:$PATH" \
  MOCK_STATE_DIR="$state_dir" \
  OMARCHY_N1X_PROC_INTERRUPTS="$proc_interrupts" \
  OMARCHY_N1X_PROC_IRQ_DIR="$proc_irq" \
  OMARCHY_N1X_CPU_ROOT="$cpu_root" \
  OMARCHY_N1X_POWER_SUPPLY_PATH="$ps_root" \
  "$ROOT/bin/omarchy-n1x-hw-tune" monitor 3>&- 2>"$tune_root/monitor.err" &
monitor_pid=$!

printf 'signal time=1 sender=org.freedesktop.DBus -> destination=:1.1 path=/org/freedesktop/DBus interface=org.freedesktop.DBus member=NameAcquired\n' >&3
wait_for_file_value "$cpu_root/cpu0/cpuidle/state2/disable" "1" || fail "monitor applies initial AC performance policy"
[[ $(<"$proc_irq/42/smp_affinity_list") == "1-4" && $(<"$proc_irq/77/smp_affinity_list") == "10-14" ]] ||
  fail "monitor applies initial IRQ affinity"
pass "monitor applies initial IRQ affinity and AC performance policy"

set_state_file profile balanced
printf 'signal time=2 sender=:1.2 -> destination=(null destination) path=/org/freedesktop/UPower/PowerProfiles interface=org.freedesktop.DBus.Properties member=PropertiesChanged\n' >&3
wait_for_file_value "$cpu_root/cpu0/cpuidle/state2/disable" "0" || fail "monitor re-enables deep idle on AC performance -> balanced"
pass "monitor updates idle policy on PowerProfiles PropertiesChanged"

set_state_file profile performance
printf 'signal time=3 sender=:1.2 -> destination=(null destination) path=/org/freedesktop/UPower/PowerProfiles interface=org.freedesktop.DBus.Properties member=PropertiesChanged\n' >&3
wait_for_file_value "$cpu_root/cpu0/cpuidle/state2/disable" "1" || fail "monitor disables deep idle on AC balanced -> performance"

set_state_file on_battery "b true"
printf 'signal time=4 sender=:1.3 -> destination=(null destination) path=/org/freedesktop/UPower interface=org.freedesktop.DBus.Properties member=PropertiesChanged\n' >&3
wait_for_file_value "$cpu_root/cpu0/cpuidle/state2/disable" "0" || fail "monitor re-enables deep idle on UPower OnBattery=true"
pass "monitor updates idle policy on UPower OnBattery transition"

set_state_file on_battery "b false"
printf '0-19\n' >"$proc_irq/42/smp_affinity_list"
printf '0-19\n' >"$proc_irq/77/smp_affinity_list"
printf 'signal time=5 sender=:1.4 -> destination=(null destination) path=/org/freedesktop/login1 interface=org.freedesktop.login1.Manager member=PrepareForSleep\n' >&3
wait_for_file_value "$cpu_root/cpu0/cpuidle/state2/disable" "1" || fail "monitor re-applies idle policy on PrepareForSleep"
wait_for_file_value "$proc_irq/42/smp_affinity_list" "1-4" || fail "monitor re-pins mt7925e IRQ on PrepareForSleep"
wait_for_file_value "$proc_irq/77/smp_affinity_list" "10-14" || fail "monitor re-pins nvidia IRQ on PrepareForSleep"
pass "monitor re-applies IRQ affinity and idle policy on PrepareForSleep"

exec 3>&-
monitor_status=0
wait "$monitor_pid" || monitor_status=$?
monitor_pid=""
(( monitor_status != 0 )) || fail "monitor exits non-zero when D-Bus stream closes"
pass "monitor exits non-zero when D-Bus stream closes"
