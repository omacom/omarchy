#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

mkdir -p "$tmp_dir/bin" "$tmp_dir/state"

cat >"$tmp_dir/bin/powerprofilesctl" <<'EOF'
#!/bin/bash

[[ ${POWERPROFILESCTL_FAIL:-0} == "0" ]] || exit 99

if [[ $1 == "list" ]]; then
  printf '  performance:\n* balanced:\n  power-saver:\n'
elif [[ $1 == "set" ]]; then
  [[ ${POWERPROFILES_SET_FAIL:-0} == "0" ]] || exit 1
  printf '%s\n' "$2" >>"$POWERPROFILES_LOG"
elif [[ $1 == "get" ]]; then
  # Each call reports the next profile in the queue
  head -n 1 "$POWERPROFILES_QUEUE"
  sed -i 1d "$POWERPROFILES_QUEUE"
fi
EOF
chmod +x "$tmp_dir/bin/powerprofilesctl"

cat >"$tmp_dir/bin/busctl" <<'EOF'
#!/bin/bash

args="$*"
if [[ $args == *"OnBattery"* ]]; then
  if [[ -n ${ON_BATTERY_QUEUE:-} && -s $ON_BATTERY_QUEUE ]]; then
    head -n 1 "$ON_BATTERY_QUEUE"
    sed -i 1d "$ON_BATTERY_QUEUE"
  elif [[ ${ON_BATTERY:-0} == "1" || -e $OMARCHY_POWERPROFILES_STATE_DIR/on-battery ]]; then
    echo "b true"
  else
    echo "b false"
  fi
  exit 0
fi

if [[ ${BUSCTL_FAIL:-0} == "1" ]]; then
  exit 1
fi

if [[ $args == *"GetAll"* ]]; then
  if [[ -n ${BUSCTL_GET_ALL:-} && $args != *"net.hadess"* ]]; then
    printf '%s\n' "$BUSCTL_GET_ALL"
    exit 0
  fi
  active="balanced"
  [[ -n ${POWERPROFILES_ACTIVE:-} && -r $POWERPROFILES_ACTIVE ]] && active=$(<"$POWERPROFILES_ACTIVE")
  if [[ ${POWERPROFILES_EMPTY:-0} == "1" ]]; then
    printf '{"type":"a{sv}","data":[{"ActiveProfile":{"type":"s","data":"%s"},"Profiles":{"type":"aa{sv}","data":[]}}]}\n' "$active"
  else
    printf '{"type":"a{sv}","data":[{"ActiveProfile":{"type":"s","data":"%s"},"Profiles":{"type":"aa{sv}","data":[{"Profile":{"type":"s","data":"power-saver"}},{"Profile":{"type":"s","data":"balanced"}},{"Profile":{"type":"s","data":"performance"}}]}}]}
' "$active"
  fi
elif [[ $args == *"get-property"* && $args == *" Profiles" ]]; then
  if [[ ${POWERPROFILES_EMPTY:-0} == "1" ]]; then
    printf '{"type":"aa{sv}","data":[]}\n'
  else
    printf '{"type":"aa{sv}","data":[{"Profile":{"type":"s","data":"power-saver"}},{"Profile":{"type":"s","data":"balanced"}},{"Profile":{"type":"s","data":"performance"}}]}\n'
  fi
elif [[ $args == *"set-property"* && $args == *"ActiveProfile"* ]]; then
  [[ ${POWERPROFILES_SET_FAIL:-0} == "0" ]] || exit 1
  if [[ -n ${POWERPROFILES_SET_ENTERED:-} && ! -e $POWERPROFILES_SET_ENTERED ]]; then
    touch "$POWERPROFILES_SET_ENTERED"
    while [[ -e $POWERPROFILES_SET_ENTERED && ! -e $POWERPROFILES_SET_RELEASE ]]; do
      sleep 0.01
    done
  fi
  [[ -n ${POWERPROFILES_ACTIVE:-} ]] && printf '%s\n' "${@: -1}" >"$POWERPROFILES_ACTIVE"
  printf '%s\n' "${@: -1}" >>"$POWERPROFILES_LOG"
else
  exit 1
fi
EOF
chmod +x "$tmp_dir/bin/busctl"

export PATH="$tmp_dir/bin:$ROOT/bin:$PATH"
export POWERPROFILES_LOG="$tmp_dir/calls"
export OMARCHY_POWERPROFILES_STATE_DIR="$tmp_dir/state"

expected_list=$'power-saver\nbalanced\nperformance'
[[ $(POWERPROFILESCTL_FAIL=1 "$ROOT/bin/omarchy-powerprofiles-list") == "$expected_list" ]] || fail "powerprofiles-list reads profiles via busctl without invoking powerprofilesctl"
expected_state=$'power-saver\t0\nbalanced\t1\nperformance\t0'
[[ $(POWERPROFILESCTL_FAIL=1 "$ROOT/bin/omarchy-powerprofiles-list" --active-state) == "$expected_state" ]] || fail "powerprofiles-list --active-state uses busctl without invoking powerprofilesctl"
[[ $(BUSCTL_FAIL=1 "$ROOT/bin/omarchy-powerprofiles-list") == "$expected_list" ]] || fail "powerprofiles-list fallback matches busctl output"
[[ $(BUSCTL_FAIL=1 "$ROOT/bin/omarchy-powerprofiles-list" --active-state) == "$expected_state" ]] || fail "powerprofiles-list --active-state fallback matches busctl output"
pass "powerprofiles-list uses busctl fast path and falls back cleanly"

# An incomplete primary reply lets the legacy service answer. When both services
# name an active profile that is not in their list, the CLI answers instead.
missing_active='{"type":"a{sv}","data":[{"Profiles":{"type":"aa{sv}","data":[{"Profile":{"type":"s","data":"balanced"}}]}}]}'
actual=$(BUSCTL_GET_ALL="$missing_active" POWERPROFILESCTL_FAIL=1 "$ROOT/bin/omarchy-powerprofiles-list" --active-state) || true
[[ $actual == "$expected_state" ]] ||
  fail "powerprofiles-list tries the legacy service when ActiveProfile is missing" "$actual"
pass "powerprofiles-list tries the legacy service when ActiveProfile is missing"

printf '%s\n' unknown >"$tmp_dir/unknown"
actual=$(POWERPROFILES_ACTIVE="$tmp_dir/unknown" "$ROOT/bin/omarchy-powerprofiles-list" --active-state) || true
[[ $actual == "$expected_state" ]] ||
  fail "powerprofiles-list falls back to the CLI when ActiveProfile is not in Profiles" "$actual"
pass "powerprofiles-list falls back to the CLI when ActiveProfile is not in Profiles"

POWERPROFILESCTL_FAIL=1 "$ROOT/bin/omarchy-powerprofiles-set" ac balanced
[[ $(tail -n 1 "$tmp_dir/calls") == "balanced" ]] || fail "powerprofiles-set applies profile via busctl without invoking powerprofilesctl"
BUSCTL_FAIL=1 "$ROOT/bin/omarchy-powerprofiles-set" ac performance
[[ $(tail -n 1 "$tmp_dir/calls") == "performance" ]] || fail "powerprofiles-set falls back to powerprofilesctl when busctl fails"
pass "powerprofiles-set uses busctl fast path and falls back cleanly"

"$ROOT/bin/omarchy-powerprofiles-set" ac balanced
[[ $(<"$tmp_dir/state/ac") == "balanced" ]] || fail "power profile stores AC preference"
[[ $(tail -n 1 "$tmp_dir/calls") == "balanced" ]] || fail "power profile applies selected AC preference"
pass "power profile stores and applies AC preference"

"$ROOT/bin/omarchy-powerprofiles-set" ac
[[ $(tail -n 1 "$tmp_dir/calls") == "balanced" ]] || fail "power profile restores AC preference"
pass "power profile restores AC preference"

if POWERPROFILES_SET_FAIL=1 "$ROOT/bin/omarchy-powerprofiles-set" ac performance; then
  fail "power profile reports a failed selection"
fi
[[ $(<"$tmp_dir/state/ac") == "balanced" ]] || fail "power profile preserves preference after failed selection"
pass "power profile persists only successful selections"

"$ROOT/bin/omarchy-powerprofiles-set" battery performance
[[ $(<"$tmp_dir/state/battery") == "performance" ]] || fail "power profile stores battery preference"
pass "power profile stores battery preference separately"

"$ROOT/bin/omarchy-powerprofiles-set" ac
[[ $(tail -n 1 "$tmp_dir/calls") == "balanced" ]] || fail "battery preference does not replace AC preference"
pass "power profile keeps AC and battery preferences separate"

ON_BATTERY=1 "$ROOT/bin/omarchy-powerprofiles-set"
[[ $(tail -n 1 "$tmp_dir/calls") == "performance" ]] || fail "autodetect restores battery preference"
pass "power profile autodetect restores battery preference"

rm "$tmp_dir/state/ac"
ON_BATTERY=0 "$ROOT/bin/omarchy-powerprofiles-set"
[[ $(tail -n 1 "$tmp_dir/calls") == "performance" ]] || fail "power profile uses performance as AC default"
pass "power profile retains performance as AC default"

"$ROOT/bin/omarchy-powerprofiles-set" ac power-saver
"$ROOT/bin/omarchy-powerprofiles-init"
[[ $(tail -n 1 "$tmp_dir/calls") == "power-saver" ]] || fail "init restores the autodetected preference"
pass "power profile init restores the autodetected preference"

cat >"$tmp_dir/bin/omarchy-osd" <<'EOF'
#!/bin/bash
printf '%s\n' "$*" >>"$OSD_LOG"
EOF
cat >"$tmp_dir/bin/omarchy-shell" <<'EOF'
#!/bin/bash
exit 0
EOF
cat >"$tmp_dir/bin/powerprofilesctl" <<'EOF'
#!/bin/bash

active=$(<"$POWERPROFILES_ACTIVE")
if [[ $1 == "list" ]]; then
  if [[ ${POWERPROFILES_EMPTY:-0} == "1" ]]; then
    exit 0
  fi
  for p in performance balanced power-saver; do
    if [[ $p == "$active" ]]; then
      printf '* %s:\n' "$p"
    else
      printf '  %s:\n' "$p"
    fi
  done
elif [[ $1 == "set" ]]; then
  [[ ${POWERPROFILES_SET_FAIL:-0} == "0" ]] || exit 1
  if [[ -n ${POWERPROFILES_SET_ENTERED:-} && ! -e $POWERPROFILES_SET_ENTERED ]]; then
    touch "$POWERPROFILES_SET_ENTERED"
    while [[ -e $POWERPROFILES_SET_ENTERED && ! -e $POWERPROFILES_SET_RELEASE ]]; do
      sleep 0.01
    done
  fi
  printf '%s\n' "$2" >"$POWERPROFILES_ACTIVE"
  printf '%s\n' "$2" >>"$POWERPROFILES_LOG"
elif [[ $1 == "get" ]]; then
  head -n 1 "$POWERPROFILES_QUEUE"
  sed -i 1d "$POWERPROFILES_QUEUE"
fi
EOF
chmod +x "$tmp_dir/bin/omarchy-osd" "$tmp_dir/bin/omarchy-shell" "$tmp_dir/bin/powerprofilesctl"

export OMARCHY_PATH="$ROOT"
export XDG_RUNTIME_DIR="$tmp_dir/runtime"
mkdir -p "$XDG_RUNTIME_DIR"
export POWERPROFILES_ACTIVE="$tmp_dir/active"
export OSD_LOG="$tmp_dir/osd"
printf '%s\n' balanced >"$POWERPROFILES_ACTIVE"

ON_BATTERY=0 "$ROOT/bin/omarchy-powerprofiles-cycle"
[[ $(<"$POWERPROFILES_ACTIVE") == "performance" && $(<"$tmp_dir/state/ac") == "performance" ]] ||
  fail "cycle moves from balanced to performance and saves AC preference"
[[ $(tail -n 1 "$OSD_LOG") == "-i power-profile-performance -m Performance" ]] ||
  fail "cycle shows performance OSD" "$(tail -n 1 "$OSD_LOG")"
pass "power profile cycle advances balanced to performance with OSD"

ON_BATTERY=0 "$ROOT/bin/omarchy-powerprofiles-cycle"
[[ $(<"$POWERPROFILES_ACTIVE") == "power-saver" ]] ||
  fail "cycle wraps from performance to power-saver"
[[ $(tail -n 1 "$OSD_LOG") == "-i power-profile-power-saver -m Power-saver" ]] ||
  fail "cycle shows power-saver OSD" "$(tail -n 1 "$OSD_LOG")"
pass "power profile cycle wraps performance to power-saver with OSD"

osd_lines=$(wc -l <"$OSD_LOG")
ON_BATTERY=1 "$ROOT/bin/omarchy-powerprofiles-cycle" --no-osd
[[ $(<"$POWERPROFILES_ACTIVE") == "balanced" && $(<"$tmp_dir/state/battery") == "balanced" ]] ||
  fail "cycle advances power-saver to balanced and saves battery preference"
(( $(wc -l <"$OSD_LOG") == osd_lines )) || fail "cycle --no-osd suppresses OSD"
pass "power profile cycle --no-osd advances and saves battery preference quietly"

if POWERPROFILES_EMPTY=1 "$ROOT/bin/omarchy-powerprofiles-cycle" 2>/dev/null; then
  fail "cycle fails when no profiles are available"
fi
pass "power profile cycle fails cleanly when no profiles are available"

mkdir -p "$tmp_dir/blocked/ac"
if OMARCHY_POWERPROFILES_STATE_DIR="$tmp_dir/blocked" "$ROOT/bin/omarchy-powerprofiles-set" ac balanced 2>/dev/null; then
  fail "setter reports a failed preference write"
fi
pass "setter reports a failed preference write"

wait_for_file() {
  local path=$1 deadline=$(( SECONDS + 5 ))
  while (( SECONDS < deadline )); do
    [[ -e $path ]] && return 0
    sleep 0.01
  done
  return 1
}

wait_for_flock() {
  local pid=$1 deadline=$(( SECONDS + 5 ))
  while (( SECONDS < deadline )); do
    if /usr/bin/pgrep -P "$pid" -x flock >/dev/null 2>&1; then
      return 0
    fi
    if ! kill -0 "$pid" 2>/dev/null; then
      return 1
    fi
    sleep 0.01
  done
  return 1
}

printf '%s\n' balanced >"$POWERPROFILES_ACTIVE"
ON_BATTERY=0 POWERPROFILES_SET_ENTERED="$tmp_dir/cycle1.entered" POWERPROFILES_SET_RELEASE="$tmp_dir/cycle1.release" \
  "$ROOT/bin/omarchy-powerprofiles-cycle" --no-osd &
cycle_pid1=$!
wait_for_file "$tmp_dir/cycle1.entered" || fail "first cycle enters setter under lock"
ON_BATTERY=0 "$ROOT/bin/omarchy-powerprofiles-cycle" --no-osd &
cycle_pid2=$!
wait_for_flock "$cycle_pid2" || fail "second cycle blocks on shared lock while first is active"
touch "$tmp_dir/cycle1.release"
wait "$cycle_pid1" "$cycle_pid2"
[[ $(<"$POWERPROFILES_ACTIVE") == "power-saver" ]] ||
  fail "overlapping cycle invocations serialize instead of collapsing into one step" "$(<"$POWERPROFILES_ACTIVE")"
pass "overlapping power profile cycle presses advance sequentially"

# A queued restore must read both the source and its preference after locking.
printf '%s\n' balanced >"$POWERPROFILES_ACTIVE"
printf '%s\n' balanced >"$tmp_dir/state/battery"
ON_BATTERY=1 POWERPROFILES_SET_ENTERED="$tmp_dir/cycle2.entered" POWERPROFILES_SET_RELEASE="$tmp_dir/cycle2.release" \
  "$ROOT/bin/omarchy-powerprofiles-cycle" --no-osd &
cycle_pid=$!
wait_for_file "$tmp_dir/cycle2.entered" || fail "cycle enters setter before automatic restore starts"
ON_BATTERY=0 "$ROOT/bin/omarchy-powerprofiles-set" autodetect &
restore_pid=$!
wait_for_flock "$restore_pid" || fail "automatic restore blocks on shared lock while cycle is active"
touch "$tmp_dir/state/on-battery"
touch "$tmp_dir/cycle2.release"
wait "$cycle_pid" "$restore_pid"
rm "$tmp_dir/state/on-battery"
[[ $(<"$POWERPROFILES_ACTIVE") == "performance" && $(<"$tmp_dir/state/battery") == "performance" ]] ||
  fail "cycle and automatic battery restore serialize cleanly" "active=$(<"$POWERPROFILES_ACTIVE") saved=$(<"$tmp_dir/state/battery")"
pass "power profile cycle serializes with automatic restore"

cat >"$tmp_dir/bin/loginctl" <<'EOF'
#!/bin/bash

# LOGINCTL_FAIL_ONCE holds how many calls succeed before the next one fails
if [[ -n ${LOGINCTL_FAIL_ONCE:-} && -r $LOGINCTL_FAIL_ONCE ]]; then
  remaining=$(<"$LOGINCTL_FAIL_ONCE")
  if (( remaining > 0 )); then
    printf '%s\n' "$(( remaining - 1 ))" >"$LOGINCTL_FAIL_ONCE"
  else
    rm -f "$LOGINCTL_FAIL_ONCE"
    exit 1
  fi
fi
echo "1000 dhh no active"
EOF
cat >"$tmp_dir/bin/pgrep" <<'EOF'
#!/bin/bash

if [[ -n ${PGREP_FAIL_ONCE:-} && -f $PGREP_FAIL_ONCE ]]; then
  remaining=$(<"$PGREP_FAIL_ONCE")
  if (( remaining > 0 )); then
    printf '%s\n' "$(( remaining - 1 ))" >"$PGREP_FAIL_ONCE"
  else
    rm -f "$PGREP_FAIL_ONCE"
    exit 3
  fi
fi
[[ $* == "-U 1000" ]] && echo 4242
EOF
cat >"$tmp_dir/bin/uclampset" <<'EOF'
#!/bin/bash

echo "$*" >>"$UCLAMP_LOG"
EOF
# The first line starts the monitor. Only profile changes, logins and
# the loss of the power daemon's name should affect the floor after that.
cat >"$tmp_dir/bin/dbus-monitor" <<'EOF'
#!/bin/bash

echo "signal time=1 sender=org.freedesktop.DBus -> destination=:1.9 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameAcquired"
echo '   string ":1.9"'
if [[ $* == *"member='NameOwnerChanged',arg0='org.freedesktop.UPower.PowerProfiles',arg2=''"* ]]; then
  echo "signal time=1.5 sender=org.freedesktop.DBus -> destination=(null destination) path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged"
fi
echo "signal time=2 sender=:1.5 -> destination=(null destination) path=/org/freedesktop/UPower/PowerProfiles; interface=org.freedesktop.DBus.Properties; member=PropertiesChanged"
echo '      string "ActiveProfile"'
echo "signal time=3 sender=:1.6 -> destination=(null destination) path=/org/freedesktop/login1; interface=org.freedesktop.login1.Manager; member=SessionNew"
EOF
chmod +x "$tmp_dir/bin/loginctl" "$tmp_dir/bin/pgrep" "$tmp_dir/bin/uclampset" "$tmp_dir/bin/dbus-monitor"

export POWERPROFILES_QUEUE="$tmp_dir/profiles" UCLAMP_LOG="$tmp_dir/uclamp"
printf '%s\n' balanced performance power-saver >"$POWERPROFILES_QUEUE"
# The mock monitor's stream ends, which must fail so the service restarts it
if "$ROOT/bin/omarchy-powerprofiles-floor" monitor 2>/dev/null; then
  fail "power profile floor fails when its D-Bus monitor stops"
fi
expected=$'-m 768 -a -p 4242\n-m 0 -a -p 4242\n-m 1024 -a -p 4242\n-m 0 -a -p 4242'
[[ $(<"$UCLAMP_LOG") == "$expected" ]] ||
  fail "power profile floor clears when the daemon exits and follows later profile changes and logins" "$(<"$UCLAMP_LOG")"
pass "power profile floor clears when the daemon exits and follows later profile changes and logins"

# A platform with small cores floors balanced at 75% of their capacity so tasks
# stay within the scheduler's 80% fits_capacity margin, and only when it asks
mkdir -p "$tmp_dir/cpu/cpu0" "$tmp_dir/cpu/cpu4"
echo 531 >"$tmp_dir/cpu/cpu0/cpu_capacity"
echo 1024 >"$tmp_dir/cpu/cpu4/cpu_capacity"
floor_with() {
  local balanced=$1 battery_balanced=${2:-} on_batt=${3:-0} profile=${4:-balanced}
  : >"$UCLAMP_LOG"
  echo "$profile" >"$POWERPROFILES_QUEUE"
  ON_BATTERY="$on_batt" OMARCHY_CPU_SYSFS_DIR="$tmp_dir/cpu" \
    OMARCHY_POWERPROFILES_FLOOR_BALANCED="$balanced" \
    OMARCHY_POWERPROFILES_FLOOR_BALANCED_ON_BATTERY="$battery_balanced" \
    "$ROOT/bin/omarchy-powerprofiles-floor" apply
  cat "$UCLAMP_LOG"
}
[[ $(floor_with smallest-core) == "-m 398 -a -p 4242" ]] ||
  fail "balanced floors at 75% of the smallest core's capacity when asked" "$(floor_with smallest-core)"
echo 459 >"$tmp_dir/cpu/cpu0/cpu_capacity"
[[ $(floor_with smallest-core) == "-m 344 -a -p 4242" ]] ||
  fail "smallest-core scales M1 459 capacity to 344 (75%)" "$(floor_with smallest-core)"
echo 531 >"$tmp_dir/cpu/cpu0/cpu_capacity"
[[ $(floor_with "") == "-m 768 -a -p 4242" ]] ||
  fail "balanced keeps 768 by default" "$(floor_with "")"
[[ $(floor_with 600) == "-m 600 -a -p 4242" && $(floor_with 2000) == "-m 768 -a -p 4242" ]] ||
  fail "balanced takes a number up to 1024" "$(floor_with 600) / $(floor_with 2000)"
[[ $(floor_with 0600) == "-m 600 -a -p 4242" && $(floor_with 02000) == "-m 768 -a -p 4242" ]] ||
  fail "balanced reads a number with leading zeros as decimal" "$(floor_with 0600) / $(floor_with 02000)"
[[ $(floor_with 18446744073709551617) == "-m 768 -a -p 4242" ]] ||
  fail "balanced falls back to 768 for a number too large for bash" "$(floor_with 18446744073709551617)"
mkdir -p "$tmp_dir/cpu/cpu1"
echo 0 >"$tmp_dir/cpu/cpu1/cpu_capacity"
[[ $(floor_with smallest-core) == "-m 398 -a -p 4242" ]] ||
  fail "smallest-core ignores a bogus zero cpu_capacity" "$(floor_with smallest-core)"
echo 0 >"$tmp_dir/cpu/cpu0/cpu_capacity"
echo 0 >"$tmp_dir/cpu/cpu4/cpu_capacity"
[[ $(floor_with smallest-core) == "-m 768 -a -p 4242" ]] ||
  fail "smallest-core falls back to 768 when every cpu_capacity is zero" "$(floor_with smallest-core)"
pass "smallest-core ignores zero cpu_capacity values"
echo 1024 >"$tmp_dir/cpu/cpu0/cpu_capacity"
echo 1024 >"$tmp_dir/cpu/cpu1/cpu_capacity"
echo 1024 >"$tmp_dir/cpu/cpu4/cpu_capacity"
[[ $(floor_with smallest-core) == "-m 768 -a -p 4242" ]] ||
  fail "smallest-core never raises the floor above 768" "$(floor_with smallest-core)"

# Battery-specific balanced floor is opt-in and leaves the default unchanged on battery
echo 531 >"$tmp_dir/cpu/cpu0/cpu_capacity"
[[ $(floor_with "" "" 1) == "-m 768 -a -p 4242" ]] ||
  fail "default balanced floor stays 768 on battery when battery override is unset" "$(floor_with "" "" 1)"
[[ $(floor_with smallest-core "" 1) == "-m 398 -a -p 4242" ]] ||
  fail "smallest-core keeps AC floor on battery when battery override is unset" "$(floor_with smallest-core "" 1)"
[[ $(floor_with smallest-core 0 0) == "-m 398 -a -p 4242" ]] ||
  fail "battery override leaves AC balanced floor intact" "$(floor_with smallest-core 0 0)"
[[ $(floor_with smallest-core 0 1) == "-m 0 -a -p 4242" ]] ||
  fail "battery override lowers balanced floor to 0 on battery" "$(floor_with smallest-core 0 1)"
[[ $(floor_with smallest-core 0 1 performance) == "-m 1024 -a -p 4242" ]] ||
  fail "battery override leaves explicit performance profile at 1024" "$(floor_with smallest-core 0 1 performance)"
[[ $(floor_with smallest-core 0250 1) == "-m 250 -a -p 4242" ]] ||
  fail "battery override reads decimal values with leading zeros" "$(floor_with smallest-core 0250 1)"
[[ $(floor_with smallest-core 2000 1) == "-m 398 -a -p 4242" ]] ||
  fail "invalid battery override falls back to the AC balanced floor" "$(floor_with smallest-core 2000 1)"

# monitor() subscribes to UPower only when a battery override is configured,
# reacts to AC/battery and late-start signals, skips unchanged property ticks
# and floor-zero SessionNew, and still clears the floor when PowerProfiles exits.
DBUS_ARGS_LOG="$tmp_dir/dbus-args"
ON_BATTERY_QUEUE="$tmp_dir/on-battery-queue"
export DBUS_ARGS_LOG ON_BATTERY_QUEUE
cat >"$tmp_dir/bin/dbus-monitor" <<'EOF'
#!/bin/bash

printf '%s\n' "$@" >"$DBUS_ARGS_LOG"
echo "signal time=1 sender=org.freedesktop.DBus -> destination=:1.9 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameAcquired"
echo "signal time=2 sender=:1.4 -> destination=(null destination) path=/org/freedesktop/UPower; interface=org.freedesktop.DBus.Properties; member=PropertiesChanged"
echo "signal time=3 sender=:1.4 -> destination=(null destination) path=/org/freedesktop/UPower; interface=org.freedesktop.DBus.Properties; member=PropertiesChanged"
echo "signal time=4 sender=:1.4 -> destination=(null destination) path=/org/freedesktop/UPower; interface=org.freedesktop.DBus.Properties; member=PropertiesChanged"
echo "signal time=5 sender=:1.6 -> destination=(null destination) path=/org/freedesktop/login1; interface=org.freedesktop.login1.Manager; member=SessionNew"
echo "signal time=6 sender=org.freedesktop.DBus -> destination=(null destination) path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged"
echo '   string "org.freedesktop.UPower"'
echo "signal time=7 sender=:1.6 -> destination=(null destination) path=/org/freedesktop/login1; interface=org.freedesktop.login1.Manager; member=SessionNew"
echo "signal time=8 sender=org.freedesktop.DBus -> destination=(null destination) path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameOwnerChanged"
echo '   string "org.freedesktop.UPower.PowerProfiles"'
EOF
chmod +x "$tmp_dir/bin/dbus-monitor"

: >"$UCLAMP_LOG"
printf '%s\n' balanced balanced balanced balanced balanced balanced balanced >"$POWERPROFILES_QUEUE"
printf '%s\n' "b false" "b false" "b true" "b true" "b true" "b false" "b false" >"$ON_BATTERY_QUEUE"
if OMARCHY_CPU_SYSFS_DIR="$tmp_dir/cpu" \
  OMARCHY_POWERPROFILES_FLOOR_BALANCED=smallest-core \
  OMARCHY_POWERPROFILES_FLOOR_BALANCED_ON_BATTERY=0 \
  "$ROOT/bin/omarchy-powerprofiles-floor" monitor 2>/dev/null; then
  fail "monitor with battery override fails when dbus-monitor stops"
fi
grep -q "sender='org.freedesktop.UPower'" "$DBUS_ARGS_LOG" ||
  fail "monitor subscribes to UPower PropertiesChanged when battery override is set" "$(<"$DBUS_ARGS_LOG")"
grep -q "member='NameOwnerChanged',arg0='org.freedesktop.UPower'" "$DBUS_ARGS_LOG" ||
  fail "monitor subscribes to UPower NameOwnerChanged when battery override is set" "$(<"$DBUS_ARGS_LOG")"
# Signal 1 (AC): 398; Signal 2 (AC unchanged): skipped; Signal 3 (battery): 0;
# Signal 4 (battery unchanged): skipped; Signal 5 (SessionNew at floor 0): skipped;
# Signal 6 (UPower NameOwnerChanged back on AC): 398;
# Signal 7 (SessionNew on AC): re-applied 398;
# Signal 8 (PowerProfiles NameOwnerChanged exit): cleared to 0.
expected=$'-m 398 -a -p 4242\n-m 0 -a -p 4242\n-m 398 -a -p 4242\n-m 398 -a -p 4242\n-m 0 -a -p 4242'
[[ $(<"$UCLAMP_LOG") == "$expected" ]] ||
  fail "monitor follows UPower battery transitions, skips unchanged property signals, and handles both NameOwnerChanged sources" "$(<"$UCLAMP_LOG")"
[[ ! -s $POWERPROFILES_QUEUE ]] ||
  fail "PowerProfiles NameOwnerChanged clears floor without querying the daemon" "$(<"$POWERPROFILES_QUEUE")"

: >"$UCLAMP_LOG"
: >"$ON_BATTERY_QUEUE"
printf '%s\n' balanced balanced balanced balanced balanced balanced >"$POWERPROFILES_QUEUE"
if OMARCHY_CPU_SYSFS_DIR="$tmp_dir/cpu" \
  OMARCHY_POWERPROFILES_FLOOR_BALANCED=smallest-core \
  "$ROOT/bin/omarchy-powerprofiles-floor" monitor 2>/dev/null; then
  fail "monitor without battery override fails when dbus-monitor stops"
fi
! grep -q "org.freedesktop.UPower'" "$DBUS_ARGS_LOG" ||
  fail "monitor skips UPower subscriptions when battery override is unset" "$(<"$DBUS_ARGS_LOG")"
unset ON_BATTERY_QUEUE

"$ROOT/bin/omarchy-powerprofiles-floor" supports smallest-core ||
  fail "supports smallest-core exits 0"
"$ROOT/bin/omarchy-powerprofiles-floor" supports battery-balanced ||
  fail "supports battery-balanced exits 0"
! "$ROOT/bin/omarchy-powerprofiles-floor" supports unknown &&
  ! "$ROOT/bin/omarchy-powerprofiles-floor" supports ||
  fail "supports exits non-zero for unknown or missing capabilities"
pass "the balanced floor scales smallest-core safely and supports opt-in battery overrides"

# The floor prefers busctl's ActiveProfile and deduplicates repeated signals
mkdir -p "$tmp_dir/floor-bin"
cat >"$tmp_dir/bin/busctl" <<'EOF'
#!/bin/bash

[[ -n ${BUSCTL_LOG:-} ]] && printf '%s\n' "$*" >>"$BUSCTL_LOG"
if [[ -z ${BUSCTL_FLOOR_MODE:-} ]]; then
  [[ $1 == "get-property" ]] || exit 1
  if [[ ${ON_BATTERY:-0} == "1" || -e $OMARCHY_POWERPROFILES_STATE_DIR/on-battery ]]; then
    echo "b true"
  else
    echo "b false"
  fi
  exit 0
fi

svc=$3
if [[ $svc == org.freedesktop.UPower.PowerProfiles ]]; then
  if [[ -n ${BUSCTL_QUEUE:-} ]]; then
    head -n 1 "$BUSCTL_QUEUE"
    sed -i 1d "$BUSCTL_QUEUE"
    exit 0
  fi
  if [[ -n ${BUSCTL_UPOWER_REPLY:-} ]]; then
    printf '%s\n' "$BUSCTL_UPOWER_REPLY"
    exit 0
  fi
fi
if [[ $svc == net.hadess.PowerProfiles && -n ${BUSCTL_HADESS_REPLY:-} ]]; then
  printf '%s\n' "$BUSCTL_HADESS_REPLY"
  exit 0
fi
exit 1
EOF
chmod +x "$tmp_dir/bin/busctl"

cat >"$tmp_dir/floor-bin/busctl" <<EOF
#!/bin/bash

exec "$tmp_dir/bin/busctl" "\$@"
EOF
cat >"$tmp_dir/floor-bin/powerprofilesctl" <<EOF
#!/bin/bash

if [[ \$1 == "get" && -n \${POWERPROFILES_GET_LOG:-} ]]; then
  printf '%s\n' get >>"\$POWERPROFILES_GET_LOG"
fi
exec "$tmp_dir/bin/powerprofilesctl" "\$@"
EOF
chmod +x "$tmp_dir/floor-bin/busctl" "$tmp_dir/floor-bin/powerprofilesctl"
floor_path="$tmp_dir/floor-bin:$PATH"
busctl_queue="$tmp_dir/busctl-queue"

# busctl fast path avoids powerprofilesctl entirely
printf '%s\n' power-saver >"$POWERPROFILES_QUEUE"
: >"$UCLAMP_LOG"
: >"$tmp_dir/busctl-calls"
: >"$tmp_dir/profiles-get"
PATH="$floor_path" BUSCTL_LOG="$tmp_dir/busctl-calls" POWERPROFILES_GET_LOG="$tmp_dir/profiles-get" \
  BUSCTL_FLOOR_MODE=1 BUSCTL_UPOWER_REPLY='v s "performance"' \
  "$ROOT/bin/omarchy-powerprofiles-floor" apply
[[ $(<"$UCLAMP_LOG") == "-m 1024 -a -p 4242" ]] ||
  fail "floor uses busctl ActiveProfile when available" "$(<"$UCLAMP_LOG")"
[[ ! -s $tmp_dir/profiles-get ]] ||
  fail "floor does not call powerprofilesctl when busctl succeeds" "$(<"$tmp_dir/profiles-get")"
[[ $(<"$tmp_dir/busctl-calls") == "--timeout=1 call org.freedesktop.UPower.PowerProfiles /org/freedesktop/UPower/PowerProfiles org.freedesktop.DBus.Properties Get ss org.freedesktop.UPower.PowerProfiles ActiveProfile" ]] ||
  fail "floor asks UPower for ActiveProfile with its matching path" "$(<"$tmp_dir/busctl-calls")"
pass "floor reads ActiveProfile from busctl without calling powerprofilesctl"

# A PATH-prepended powerprofilesctl stub without busctl (as used by external
# integration tests) must not be bypassed by a later busctl in PATH.
mkdir -p "$tmp_dir/ppctl-only"
cat >"$tmp_dir/ppctl-only/powerprofilesctl" <<'EOF'
#!/bin/bash
echo balanced
EOF
chmod +x "$tmp_dir/ppctl-only/powerprofilesctl"
: >"$UCLAMP_LOG"
: >"$tmp_dir/busctl-calls"
PATH="$tmp_dir/ppctl-only:$floor_path" BUSCTL_LOG="$tmp_dir/busctl-calls" \
  BUSCTL_FLOOR_MODE=1 BUSCTL_UPOWER_REPLY='v s "performance"' \
  "$ROOT/bin/omarchy-powerprofiles-floor" apply
[[ $(<"$UCLAMP_LOG") == "-m 768 -a -p 4242" ]] ||
  fail "floor honors a PATH-prepended powerprofilesctl stub over busctl" "$(<"$UCLAMP_LOG")"
[[ ! -s $tmp_dir/busctl-calls ]] ||
  fail "floor skips busctl when powerprofilesctl is shadowed earlier in PATH" "$(<"$tmp_dir/busctl-calls")"
pass "floor honors a PATH-prepended powerprofilesctl stub over busctl"

# busctl failure falls back to powerprofilesctl get
printf '%s\n' balanced >"$POWERPROFILES_QUEUE"
: >"$UCLAMP_LOG"
: >"$tmp_dir/profiles-get"
PATH="$floor_path" POWERPROFILES_GET_LOG="$tmp_dir/profiles-get" BUSCTL_FLOOR_MODE=1 \
  "$ROOT/bin/omarchy-powerprofiles-floor" apply
[[ $(<"$UCLAMP_LOG") == "-m 768 -a -p 4242" ]] ||
  fail "floor falls back to powerprofilesctl when busctl fails" "$(<"$UCLAMP_LOG")"
[[ $(<"$tmp_dir/profiles-get") == "get" ]] ||
  fail "floor calls powerprofilesctl get when busctl fails" "$(<"$tmp_dir/profiles-get")"
pass "floor falls back to powerprofilesctl get when busctl fails"

# busctl malformed output falls back to powerprofilesctl get
printf '%s\n' performance >"$POWERPROFILES_QUEUE"
: >"$UCLAMP_LOG"
: >"$tmp_dir/profiles-get"
PATH="$floor_path" POWERPROFILES_GET_LOG="$tmp_dir/profiles-get" BUSCTL_FLOOR_MODE=1 \
  BUSCTL_UPOWER_REPLY='b false' BUSCTL_HADESS_REPLY='b true' \
  "$ROOT/bin/omarchy-powerprofiles-floor" apply
[[ $(<"$UCLAMP_LOG") == "-m 1024 -a -p 4242" ]] ||
  fail "floor falls back to powerprofilesctl when busctl output is malformed" "$(<"$UCLAMP_LOG")"
[[ $(<"$tmp_dir/profiles-get") == "get" ]] ||
  fail "floor calls powerprofilesctl get after malformed busctl output" "$(<"$tmp_dir/profiles-get")"
pass "floor falls back to powerprofilesctl get for malformed busctl output"

# UPower property lookup falls back to net.hadess.PowerProfiles
printf '%s\n' power-saver >"$POWERPROFILES_QUEUE"
: >"$UCLAMP_LOG"
: >"$tmp_dir/busctl-calls"
: >"$tmp_dir/profiles-get"
PATH="$floor_path" BUSCTL_LOG="$tmp_dir/busctl-calls" POWERPROFILES_GET_LOG="$tmp_dir/profiles-get" \
  BUSCTL_FLOOR_MODE=1 BUSCTL_HADESS_REPLY='v s "performance"' \
  "$ROOT/bin/omarchy-powerprofiles-floor" apply
[[ $(<"$UCLAMP_LOG") == "-m 1024 -a -p 4242" ]] ||
  fail "floor falls back to net.hadess.PowerProfiles ActiveProfile" "$(<"$UCLAMP_LOG")"
[[ ! -s $tmp_dir/profiles-get ]] ||
  fail "floor does not call powerprofilesctl after hadess busctl response" "$(<"$tmp_dir/profiles-get")"
expected=$'--timeout=1 call org.freedesktop.UPower.PowerProfiles /org/freedesktop/UPower/PowerProfiles org.freedesktop.DBus.Properties Get ss org.freedesktop.UPower.PowerProfiles ActiveProfile\n--timeout=1 call net.hadess.PowerProfiles /net/hadess/PowerProfiles org.freedesktop.DBus.Properties Get ss net.hadess.PowerProfiles ActiveProfile'
[[ $(<"$tmp_dir/busctl-calls") == "$expected" ]] ||
  fail "floor tries UPower then hadess with matching paths" "$(<"$tmp_dir/busctl-calls")"
pass "floor falls back from UPower to net.hadess.PowerProfiles ActiveProfile"

cat >"$tmp_dir/bin/dbus-monitor" <<'EOF'
#!/bin/bash

cat "$DBUS_MONITOR_LINES"
EOF
chmod +x "$tmp_dir/bin/dbus-monitor"
monitor_lines="$tmp_dir/monitor-lines"
floor_first='signal time=1 sender=org.freedesktop.DBus -> destination=:1.9 path=/org/freedesktop/DBus; interface=org.freedesktop.DBus; member=NameAcquired'
floor_property='signal time=2 sender=:1.5 -> destination=(null destination) path=/org/freedesktop/UPower/PowerProfiles; interface=org.freedesktop.DBus.Properties; member=PropertiesChanged'
floor_argument='      string "ActiveProfile"'
floor_session='signal time=3 sender=:1.6 -> destination=(null destination) path=/org/freedesktop/login1; interface=org.freedesktop.login1.Manager; member=SessionNew'

run_floor_monitor() {
  local label=$1 expected=$2
  shift 2
  : >"$UCLAMP_LOG"
  : >"$tmp_dir/profiles-get"
  : >"$tmp_dir/busctl-calls"
  if env PATH="$floor_path" DBUS_MONITOR_LINES="$monitor_lines" BUSCTL_LOG="$tmp_dir/busctl-calls" \
     POWERPROFILES_GET_LOG="$tmp_dir/profiles-get" BUSCTL_FLOOR_MODE=1 BUSCTL_QUEUE="$busctl_queue" "$@" \
     "$ROOT/bin/omarchy-powerprofiles-floor" monitor 2>/dev/null; then
    fail "$label: monitor should fail when its stream ends"
  fi
  [[ ! -s $tmp_dir/profiles-get ]] ||
    fail "$label: monitor should not call powerprofilesctl" "$(<"$tmp_dir/profiles-get")"
  [[ ! -s $busctl_queue ]] ||
    fail "$label: monitor should consume every queued profile lookup" "$(<"$busctl_queue")"
  [[ $(<"$UCLAMP_LOG") == "$expected" ]] ||
    fail "$label" "$(<"$UCLAMP_LOG")"
  pass "$label"
}

printf '%s\n' 'v s "power-saver"' >"$busctl_queue"
printf '%s\n' "$floor_first" >"$monitor_lines"
run_floor_monitor "floor monitor applies the startup floor in power-saver" "-m 0 -a -p 4242"

printf '%s\n' 'v s "balanced"' 'v s "balanced"' >"$busctl_queue"
printf '%s\n' "$floor_first" "$floor_property" "$floor_argument" >"$monitor_lines"
run_floor_monitor "floor monitor skips unchanged balanced PropertiesChanged" "-m 768 -a -p 4242"

printf '%s\n' 'v s "power-saver"' 'v s "power-saver"' >"$busctl_queue"
printf '%s\n' "$floor_first" "$floor_property" >"$monitor_lines"
run_floor_monitor "floor monitor skips unchanged power-saver PropertiesChanged" "-m 0 -a -p 4242"

printf '%s\n' 'v s "power-saver"' 'v s "power-saver"' >"$busctl_queue"
printf '%s\n' "$floor_first" "$floor_session" >"$monitor_lines"
run_floor_monitor "floor monitor skips SessionNew while already at floor zero" "-m 0 -a -p 4242"

printf '%s\n' 'v s "balanced"' 'v s "balanced"' >"$busctl_queue"
printf '%s\n' "$floor_first" "$floor_session" >"$monitor_lines"
expected=$'-m 768 -a -p 4242\n-m 768 -a -p 4242'
run_floor_monitor "floor monitor applies SessionNew while balanced" "$expected"

printf '%s\n' 'v s "performance"' 'v s "performance"' >"$busctl_queue"
printf '%s\n' "$floor_first" "$floor_session" >"$monitor_lines"
expected=$'-m 1024 -a -p 4242\n-m 1024 -a -p 4242'
run_floor_monitor "floor monitor applies SessionNew while performance" "$expected"

printf '%s\n' 'v s "performance"' 'v s "power-saver"' >"$busctl_queue"
printf '%s\n' "$floor_first" "$floor_session" >"$monitor_lines"
expected=$'-m 1024 -a -p 4242\n-m 0 -a -p 4242'
run_floor_monitor "floor monitor applies SessionNew when the profile drops to power-saver" "$expected"

printf '%s\n' 'v s "balanced"' 'v s "balanced"' >"$busctl_queue"
printf '%s\n' "$floor_first" "$floor_session" >"$monitor_lines"
run_floor_monitor "floor monitor applies balanced floor zero and skips SessionNew" "-m 0 -a -p 4242" \
  OMARCHY_POWERPROFILES_FLOOR_BALANCED=0

printf '%s\n' 'v s "performance"' 'v s "power-saver"' 'v s "power-saver"' >"$busctl_queue"
printf '%s\n' "$floor_first" "$floor_property" "$floor_property" >"$monitor_lines"
printf '1\n' >"$tmp_dir/loginctl-fail"
expected=$'-m 1024 -a -p 4242\n-m 0 -a -p 4242'
run_floor_monitor "floor monitor retries a floor sweep after a transient loginctl failure" "$expected" \
  LOGINCTL_FAIL_ONCE="$tmp_dir/loginctl-fail"
[[ ! -e $tmp_dir/loginctl-fail ]] ||
  fail "floor monitor transient loginctl failure should be consumed"

printf '%s\n' 'v s "balanced"' 'v s "balanced"' 'v s "balanced"' 'v s "balanced"' >"$busctl_queue"
printf '%s\n' "$floor_first" "$floor_session" "$floor_property" "$floor_property" >"$monitor_lines"
printf '1\n' >"$tmp_dir/loginctl-fail"
expected=$'-m 768 -a -p 4242\n-m 768 -a -p 4242'
run_floor_monitor "floor monitor retries after a failed same-floor SessionNew sweep" "$expected" \
  LOGINCTL_FAIL_ONCE="$tmp_dir/loginctl-fail"
[[ ! -e $tmp_dir/loginctl-fail ]] ||
  fail "floor monitor same-floor SessionNew loginctl failure should be consumed"

printf '%s\n' 'v s "performance"' 'v s "power-saver"' 'v s "power-saver"' 'v s "power-saver"' >"$busctl_queue"
printf '%s\n' "$floor_first" "$floor_property" "$floor_property" "$floor_session" >"$monitor_lines"
printf '1\n' >"$tmp_dir/pgrep-fail"
expected=$'-m 1024 -a -p 4242\n-m 0 -a -p 4242'
run_floor_monitor "floor monitor retries after a fatal pgrep failure" "$expected" \
  PGREP_FAIL_ONCE="$tmp_dir/pgrep-fail"
[[ ! -e $tmp_dir/pgrep-fail ]] ||
  fail "floor monitor fatal pgrep failure should be consumed"

# A machine without a battery gets the AC profile once and no watcher.
mkdir -p "$tmp_dir/power_supply/AC"
echo Mains >"$tmp_dir/power_supply/AC/type"
export OMARCHY_POWER_SUPPLY_PATH="$tmp_dir/power_supply"
export GDBUS_STARTED="$tmp_dir/gdbus-started"
printf '#!/bin/bash\n\ntouch "$GDBUS_STARTED"\n' >"$tmp_dir/bin/gdbus"
chmod +x "$tmp_dir/bin/gdbus"
timeout 5 "$ROOT/bin/omarchy-powerprofiles-monitor" ||
  fail "Tiny power profile watcher exits without a battery"
[[ $(tail -n 1 "$tmp_dir/calls") == "power-saver" && ! -e $GDBUS_STARTED ]] ||
  fail "Tiny power profile watcher applies the remembered AC profile without a battery and starts no monitor"
pass "Tiny power profile watcher applies the AC profile once without a battery"

mkdir -p "$tmp_dir/power_supply/BAT0"
echo Battery >"$tmp_dir/power_supply/BAT0/type"
echo 1 >"$tmp_dir/power_supply/BAT0/present"

export MONITOR_PROBE="$tmp_dir/tiny-monitor"
cat >"$tmp_dir/bin/gdbus" <<'EOF'
#!/bin/bash

echo "Monitoring signals on UPower"
reconnected=0
if [[ -f $MONITOR_PROBE.source ]]; then
  reconnected=1
else
  echo "b true" >"$MONITOR_PROBE.source"
fi
echo "The name org.freedesktop.UPower is owned by :1.9"
if (( reconnected )); then
  exec sleep infinity
fi

until [[ -f $MONITOR_PROBE.applied ]]; do sleep 0.05; done
echo "b false" >"$MONITOR_PROBE.source"
echo "/org/freedesktop/UPower: org.freedesktop.DBus.Properties.PropertiesChanged ('org.freedesktop.UPower', {'OnBattery': <false>}, @as [])"
until [[ $(<"$MONITOR_PROBE.applied") == "ac" ]]; do sleep 0.05; done
EOF
cat >"$tmp_dir/bin/busctl" <<'EOF'
#!/bin/bash

if [[ ! -f $MONITOR_PROBE.read ]]; then
  touch "$MONITOR_PROBE.read"
  exit 1
fi
cat "$MONITOR_PROBE.source"
EOF
cat >"$tmp_dir/bin/omarchy-powerprofiles-set" <<'EOF'
#!/bin/bash

already_called=0
[[ -f $MONITOR_PROBE.calls ]] && already_called=1
echo "$1" >>"$MONITOR_PROBE.calls"
(( already_called )) || exit 1
echo "$1" >"$MONITOR_PROBE.applied"
EOF
chmod +x "$tmp_dir/bin/gdbus" "$tmp_dir/bin/omarchy-powerprofiles-set"

# Retry the failed read and set, follow the power signal, and reapply the
# profile when the monitor reconnects with the same power source.
expected=$'battery\nbattery\nac\nac'
timeout 10 "$ROOT/bin/omarchy-powerprofiles-monitor" &
watcher=$!
for attempt in {1..160}; do
  if [[ -f $MONITOR_PROBE.calls && $(<"$MONITOR_PROBE.calls") == "$expected" ]]; then
    break
  fi
  sleep 0.05
done
kill "$watcher" 2>/dev/null || true
wait "$watcher" 2>/dev/null || true
[[ -f $MONITOR_PROBE.calls && $(<"$MONITOR_PROBE.calls") == "$expected" ]] ||
  fail "Tiny power profile watcher retries failed reads and sets, then reconnects"
pass "Tiny power profile watcher retries failed reads and sets, then reconnects"
