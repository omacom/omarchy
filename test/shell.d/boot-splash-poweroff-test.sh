#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# default/splash/plymouth powers off an unattended laptop in the initramfs when
# its ACPI lid stays closed or the unlock prompt sits unanswered, without
# affecting desktops, docked clamshell boots, external-power boots, active
# unlock attempts, or real-root systemd boots.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

# Syntax check under POSIX sh as well as bash.
sh -n "$ROOT/default/splash/plymouth" || fail "default/splash/plymouth is valid POSIX sh"
pass "default/splash/plymouth is valid POSIX sh"

run=$test_tmp/run
mapper=$test_tmp/mapper
fixture=$test_tmp/fixture
plymouth_copy=$test_tmp/plymouth
power_button=$test_tmp/power-button

sed -e "s|/run/omarchy-splash|$run|g" \
    -e "s|/usr/lib/omarchy-splash/stop|true|g" \
    -e "s|/dev/mapper|$mapper|g" "$ROOT/default/splash/plymouth" >"$plymouth_copy"

cat >"$power_button" <<SH
#!/bin/sh
touch "$test_tmp/powered-off"
SH
chmod +x "$power_button"

reset_fixture() {
  rm -rf "$run" "$mapper" "$fixture" "$test_tmp/powered-off"
  mkdir -p "$run" "$mapper" \
    "$fixture/acpi" "$fixture/input" "$fixture/dmi" "$fixture/dt" \
    "$fixture/drm" "$fixture/power"
  printf 'init\n' >"$fixture/init-comm"
  touch "$run/ready"
}

# Runs ask-for-password against the current fixture for up to $1 seconds and
# prints "status|powered_off".
run_prompt() {
  local limit=$1 lid_to=$2 idle_to=$3 answering_pid=${4:-}
  local session asking status=0

  sleep 30 &
  session=$!
  echo "$session" >"$run/session.pid"
  if [[ -n $answering_pid ]]; then
    printf '1 %s\n' "$answering_pid" >"$run/answering"
  fi

  OMARCHY_SPLASH_ACPI_LID="$fixture/acpi" \
  OMARCHY_SPLASH_INPUT_CLASS="$fixture/input" \
  OMARCHY_SPLASH_DMI_CHASSIS="$fixture/dmi/chassis_type" \
  OMARCHY_SPLASH_DT_CHASSIS="$fixture/dt/chassis-type" \
  OMARCHY_SPLASH_DRM="$fixture/drm" \
  OMARCHY_SPLASH_POWER_SUPPLY="$fixture/power" \
  OMARCHY_SPLASH_INIT_COMM="$fixture/init-comm" \
  OMARCHY_SPLASH_POWER_BUTTON="$power_button" \
  OMARCHY_SPLASH_LID_TIMEOUT="$lid_to" \
  OMARCHY_SPLASH_IDLE_TIMEOUT="$idle_to" \
    timeout "$limit" bash "$plymouth_copy" ask-for-password \
      --command="cryptsetup open --type luks --key-file=- /dev/sda2 root" >/dev/null 2>&1 &
  asking=$!

  wait "$asking" || status=$?
  kill "$session" 2>/dev/null || true
  wait "$session" 2>/dev/null || true

  if [[ -e $test_tmp/powered-off ]]; then
    printf '%s|1\n' "$status"
  else
    printf '%s|0\n' "$status"
  fi
}

# 1. Desktop (chassis_type=3, no lid) never auto-powers off.
reset_fixture
printf '3\n' >"$fixture/dmi/chassis_type"
got=$(run_prompt 3 1 1)
[[ $got == "124|0" ]] || fail "desktop never auto-powers off at the unlock prompt" "got: $got"
pass "desktop never auto-powers off at the unlock prompt"

# 2. Laptop with ACPI lid closed (no external monitor, on battery) powers off.
reset_fixture
mkdir -p "$fixture/acpi/LID0" "$fixture/drm/card1-eDP-1" "$fixture/drm/card0-Unknown-1"
printf 'state:      closed\n' >"$fixture/acpi/LID0/state"
printf 'connected\n' >"$fixture/drm/card1-eDP-1/status"
printf 'connected\n' >"$fixture/drm/card0-Unknown-1/status"
got=$(run_prompt 6 2 300)
[[ $got == "1|1" && ! -e $run/request ]] ||
  fail "closed ACPI lid with only internal or firmware outputs powers off" "got: $got"
pass "closed ACPI lid with only internal or firmware outputs powers off"

# 3. ARM64/DTB laptop (SW_LID + chassis_type=10, no ACPI lid, empty power_supply)
#    powers off after the idle timeout.
reset_fixture
mkdir -p "$fixture/input/input2/capabilities" "$fixture/drm/card1-eDP-1" "$fixture/drm/card1-DP-1"
printf '1\n' >"$fixture/input/input2/capabilities/sw"
printf '10\n' >"$fixture/dmi/chassis_type"
printf 'connected\n' >"$fixture/drm/card1-eDP-1/status"
printf 'disconnected\n' >"$fixture/drm/card1-DP-1/status"
got=$(run_prompt 6 15 2)
[[ $got == "1|1" && ! -e $run/request ]] ||
  fail "laptop without ACPI lid or power_supply powers off after idle timeout" "got: $got"
pass "laptop without ACPI lid or power_supply powers off after idle timeout"

# 4. Docked clamshell laptop (external DisplayPort connected) stays awake.
reset_fixture
mkdir -p "$fixture/acpi/LID0" "$fixture/drm/card1-DP-1"
printf 'state:      closed\n' >"$fixture/acpi/LID0/state"
printf 'connected\n' >"$fixture/drm/card1-DP-1/status"
got=$(run_prompt 3 1 1)
[[ $got == "124|0" ]] || fail "docked clamshell laptop with external display stays awake" "got: $got"
pass "docked clamshell laptop with external display stays awake"

# 5. Laptop on external USB-C or Mains power stays awake.
for supply_type in Mains USB; do
  reset_fixture
  mkdir -p "$fixture/acpi/LID0" "$fixture/power/ac0"
  printf 'state:      closed\n' >"$fixture/acpi/LID0/state"
  printf '%s\n' "$supply_type" >"$fixture/power/ac0/type"
  printf '1\n' >"$fixture/power/ac0/online"
  got=$(run_prompt 3 1 1)
  [[ $got == "124|0" ]] || fail "laptop on $supply_type external power stays awake" "got: $got"
done
pass "laptop on external Mains or USB power stays awake"

# 6. Active unlock attempt is never interrupted by lid or idle timeout.
reset_fixture
mkdir -p "$fixture/acpi/LID0"
printf 'state:      closed\n' >"$fixture/acpi/LID0/state"
sleep 30 &
answering_bg=$!
got=$(run_prompt 3 1 1 "$answering_bg")
kill "$answering_bg" 2>/dev/null || true
wait "$answering_bg" 2>/dev/null || true
[[ $got == "124|0" ]] || fail "active unlock attempt is never interrupted by auto-poweroff" "got: $got"
pass "active unlock attempt is never interrupted by auto-poweroff"

# 7. Never powers off outside the initramfs (PID 1 != init).
reset_fixture
mkdir -p "$fixture/acpi/LID0"
printf 'state:      closed\n' >"$fixture/acpi/LID0/state"
printf 'systemd\n' >"$fixture/init-comm"
got=$(run_prompt 3 1 1)
[[ $got == "124|0" ]] || fail "never powers off when PID 1 is not init" "got: $got"
pass "never powers off when PID 1 is not init"
