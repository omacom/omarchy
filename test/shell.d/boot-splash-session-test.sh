#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# default/splash/session picks the display the splash draws on from sysfs. Its
# own find_cards runs here against a fixture DRM tree, with the session's
# sysfs and /dev paths pointed into it.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

drm=$test_tmp/sys/class/drm
dri=$test_tmp/dev/dri
drivers=$test_tmp/sys/bus/platform/drivers
sed -n '/^find_cards() {/,/^}/p; /^has_connectors() {/,/^}/p; /^has_connected_output() {/,/^}/p' "$ROOT/default/splash/session" |
  sed -e "s|/sys/class/drm|$drm|g" -e "s|/dev/dri|$dri|g" >"$test_tmp/find-cards.sh"
if ! grep -qF "$drm/card" "$test_tmp/find-cards.sh" || ! grep -qF "$dri/" "$test_tmp/find-cards.sh"; then
  fail "find_cards reads its DRM cards from the fixture"
fi

# A card with a display connector and a device node, bound to driver $2, or to
# none while its driver is being unbound. Optional $3 sets connector status.
card() {
  mkdir -p "$drm/$1/device" "$drm/$1-eDP-1" "$dri"
  touch "$dri/$1"
  if [[ $2 != "none" ]]; then
    mkdir -p "$drivers/$2"
    ln -s "$drivers/$2" "$drm/$1/device/driver"
  fi
  if [[ -n ${3:-} ]]; then
    printf '%s\n' "$3" >"$drm/$1-eDP-1/status"
  fi
}

# The displays find_cards finds, as native|native_connected|firmware.
cards() {
  sh -c '. "$1"; find_cards; printf "%s|%s|%s\n" "$native" "$native_connected" "$firmware"' sh "$test_tmp/find-cards.sh"
}

# The native driver binding takes the firmware framebuffer away: for a moment
# its card keeps a connector and a device node, but no driver.
card card0 none
found=$(cards)
[[ $found == "||" ]] || fail "a card whose driver is being unbound is not a display to draw on" "found: $found"
pass "a card whose driver is being unbound is not a display to draw on"

# simpledrm, efidrm and vesadrm.
for firmware in simple-framebuffer efi-framebuffer vesa-framebuffer; do
  rm -rf "$drm" "$dri"
  card card0 "$firmware"
  card card1 msm_dpu connected
  card card2 i915 disconnected
  found=$(cards)
  [[ $found == "$dri/card1:$dri/card2|1|$dri/card0" ]] || fail "the firmware framebuffer and the GPU's own driver are told apart" "$firmware found: $found"
done
pass "the firmware framebuffer and the GPU's own driver are told apart"

# Only connected native outputs mark native_connected; disconnected or unknown
# connectors keep waiting for a real display.
rm -rf "$drm" "$dri"
card card0 simple-framebuffer connected
card card1 i915 disconnected
found=$(cards)
[[ $found == "$dri/card1||$dri/card0" ]] || fail "disconnected native output is not marked connected" "found: $found"
printf '%s\n' unknown >"$drm/card1-eDP-1/status"
found=$(cards)
[[ $found == "$dri/card1||$dri/card0" ]] || fail "unknown native connector status is not marked connected" "found: $found"
pass "disconnected and unknown native connectors do not end the native wait"

# The late hook takes the splash down for a volume in the real root's crypttab
# that asks for its passphrase on the console, and only for one.
asks_passphrase() {
  printf '%s\n' "$@" >"$test_tmp/crypttab"
  sh -c '. "$1" && asks_passphrase "$2"' sh "$ROOT/etc/initcpio/hooks/omarchy-splash" "$test_tmp/crypttab"
}
if asks_passphrase '# home UUID=1 none' '' 'swap /dev/sda2 /dev/urandom swap' 'data UUID=2 /etc/data.key' 'later UUID=3 - luks,noauto'; then
  fail "comments, key files and noauto volumes ask for no passphrase"
fi
pass "comments, key files and noauto volumes ask for no passphrase"
for volume in 'home UUID=1' $'home\tUUID=1\tnone\tluks,discard' 'home UUID=1 - nofail'; do
  asks_passphrase "$volume" || fail "a volume without a key file asks for its passphrase" "$volume"
done
pass "a volume without a key file asks for its passphrase"

# stop signals only the splash's own processes, those systemd didn't start: in
# the root cgroup in the initramfs, and in init.scope in the real root, where
# systemd moves them. A unit's, such as a seatd.service, are left alone.
proc=$test_tmp/proc
sed -n '/^signal_splash() {/,/^}/p' "$ROOT/default/splash/stop" | sed "s|/proc/|$proc/|g" >"$test_tmp/signal-splash.sh"
grep -qF "$proc/" "$test_tmp/signal-splash.sh" || fail "signal_splash reads processes from the fixture"
mkdir -p "$proc/1" "$proc/2" "$proc/3" "$proc/4" "$proc/5"
echo "0::/" >"$proc/1/cgroup"
echo "0::/init.scope" >"$proc/2/cgroup"
echo "0::/system.slice/seatd.service" >"$proc/3/cgroup"
# A cgroup v1 hierarchy a service mounted, a VPN's net_cls say, adds a line.
printf '1:net_cls:/\n0::/init.scope\n' >"$proc/4/cgroup"
printf '1:net_cls:/\n0::/system.slice/seatd.service\n' >"$proc/5/cgroup"
signalled=$(sh -c '. "$1"; pidof() { echo 1 2 3 4 5; }; kill() { echo "$2"; }; signal_splash TERM seatd' sh "$test_tmp/signal-splash.sh" | tr '\n' ' ')
[[ $signalled == "1 2 4 " ]] ||
  fail "stop signals the splash's processes in the initramfs and the real root, and no unit's" "signalled: $signalled"
pass "stop signals the splash's processes in the initramfs and the real root, and no unit's"

# The late hook waits for a splash that has already picked a display to finish
# starting before switch_root deletes the initramfs under it, and takes down a
# splash that is still waiting for a GPU or died before coming up.
late_root=$test_tmp/late
late_hook=$test_tmp/late-hook.sh
sed -e "s|/run/omarchy-splash|$late_root/run/omarchy-splash|g" \
    -e "s|/run/systemd/system|$late_root/run/systemd/system|g" \
    -e "s|/sysroot/etc/crypttab|$late_root/sysroot/etc/crypttab|g" \
    -e "s|/usr/lib/omarchy-splash/stop|$late_root/stop|g" \
    -e "s|/etc/systemd/system/omarchy-splash-hold.service|$late_root/etc/omarchy-splash-hold.service|g" \
    "$ROOT/etc/initcpio/hooks/omarchy-splash" >"$late_hook"
grep -qF "$late_root/run/omarchy-splash" "$late_hook" || fail "late hook reads its state from the fixture"

reset_late() {
  rm -rf "$late_root"
  mkdir -p "$late_root/run/omarchy-splash" "$late_root/sysroot/etc" "$late_root/etc"
  cat >"$late_root/stop" <<SH
#!/bin/sh
touch "$late_root/stopped"
SH
  chmod +x "$late_root/stop"
}

# Case 1: splash already picked a display and writes ready shortly after.
reset_late
sleep 10 &
bg_pid=$!
echo "$bg_pid" >"$late_root/run/omarchy-splash/session.pid"
touch "$late_root/run/omarchy-splash/starting"
(sleep 0.2 && touch "$late_root/run/omarchy-splash/ready") &
ready_writer=$!
sh -c '. "$1" && run_latehook' sh "$late_hook"
wait "$ready_writer" 2>/dev/null || true
kill "$bg_pid" 2>/dev/null || true
wait "$bg_pid" 2>/dev/null || true
[[ ! -e "$late_root/stopped" && -L "$late_root/run/systemd/system/graphical.target.wants/omarchy-splash-hold.service" ]] ||
  fail "late hook waits for a starting splash to become ready and schedules hold"
pass "late hook waits for a starting splash to become ready and schedules hold"

# Case 2: splash is still waiting for a native GPU (no starting marker).
reset_late
sleep 10 &
bg_pid=$!
echo "$bg_pid" >"$late_root/run/omarchy-splash/session.pid"
sh -c '. "$1" && run_latehook' sh "$late_hook"
kill "$bg_pid" 2>/dev/null || true
wait "$bg_pid" 2>/dev/null || true
[[ -e "$late_root/stopped" && ! -e "$late_root/run/systemd/system/graphical.target.wants/omarchy-splash-hold.service" ]] ||
  fail "late hook stops a splash still waiting for a GPU instead of stalling boot"
pass "late hook stops a splash still waiting for a GPU instead of stalling boot"

# Case 3: splash picked a display, then died before writing ready.
reset_late
(sleep 0.15) &
bg_pid=$!
echo "$bg_pid" >"$late_root/run/omarchy-splash/session.pid"
touch "$late_root/run/omarchy-splash/starting"
sh -c '. "$1" && run_latehook' sh "$late_hook"
wait "$bg_pid" 2>/dev/null || true
[[ -e "$late_root/stopped" && ! -e "$late_root/run/systemd/system/graphical.target.wants/omarchy-splash-hold.service" ]] ||
  fail "late hook stops cleanly when a starting splash exits before ready"
pass "late hook stops cleanly when a starting splash exits before ready"

# With /usr/lib/omarchy-splash/no-kms present, wait_native settles on a
# firmware framebuffer immediately (zero sleep calls) instead of waiting 8 s.
rm -rf "$drm" "$dri"
card card0 simple-framebuffer
nokms_marker=$test_tmp/no-kms
touch "$nokms_marker"
sed -n '/^find_cards() {/,/^devices=/p' "$ROOT/default/splash/session" |
  sed -e "s|/sys/class/drm|$drm|g" \
      -e "s|/dev/dri|$dri|g" \
      -e "s|/usr/lib/omarchy-splash/no-kms|$nokms_marker|g" >"$test_tmp/wait-nokms.sh"
picked=$(sh -c '
  run="$1"; sleeps=0
  sleep() { sleeps=$((sleeps + 1)); }
  . "$2"
  printf "%s|%s\n" "$devices" "$sleeps"
' sh "$test_tmp" "$test_tmp/wait-nokms.sh")
[[ $picked == "$dri/card0|0" ]] || fail "no-kms marker selects simpledrm without sleeping" "got: $picked"
card card1 i915 disconnected
picked=$(sh -c '
  run="$1"; sleeps=0
  sleep() { sleeps=$((sleeps + 1)); }
  . "$2"
  printf "%s|%s\n" "$devices" "$sleeps"
' sh "$test_tmp" "$test_tmp/wait-nokms.sh")
[[ $picked == "$dri/card0|0" ]] || fail "no-kms keeps simpledrm immediately when native outputs are disconnected" "got: $picked"
pass "no-kms marker draws on the firmware framebuffer immediately without sleeping"

# When native outputs stay disconnected and firmware framebuffer exists, the
# wait falls back to firmware; when firmware is already unbound mid-probe on a
# hybrid laptop, wait_native keeps waiting until a connected native card appears.
rm -f "$nokms_marker"
rm -rf "$drm" "$dri"
card card0 simple-framebuffer connected
card card1 nvidia disconnected
picked=$(sh -c '
  run="$1"; sleeps=0
  sleep() { sleeps=$((sleeps + 1)); }
  . "$2"
  printf "%s|%s\n" "$devices" "$sleeps"
' sh "$test_tmp" "$test_tmp/wait-nokms.sh")
[[ $picked == "$dri/card0|80" ]] || fail "disconnected native card falls back to firmware after wait" "got: $picked"

rm -rf "$drm" "$dri"
card card1 nvidia disconnected
picked=$(sh -c '
  run="$1"; drm="$3"; dri="$4"; drivers="$5"; sleeps=0
  sleep() {
    sleeps=$((sleeps + 1))
    if [ "$sleeps" -eq 2 ]; then
      mkdir -p "$drm/card2/device" "$drm/card2-eDP-1" "$drivers/i915"
      touch "$dri/card2"
      ln -s "$drivers/i915" "$drm/card2/device/driver"
      printf "1\n" >"$drm/card2/device/boot_vga"
      printf "connected\n" >"$drm/card2-eDP-1/status"
    fi
  }
  . "$2"
  printf "%s|%s\n" "$devices" "$sleeps"
' sh "$test_tmp" "$test_tmp/wait-nokms.sh" "$drm" "$dri" "$drivers")
[[ $picked == "$dri/card2:$dri/card1|2" ]] || fail "wait_native waits past disconnected card when simpledrm is unbound mid-probe" "got: $picked"

rm -rf "$drm" "$dri"
card card1 i915 disconnected
picked=$(sh -c '
  run="$1"; sleeps=0
  sleep() { sleeps=$((sleeps + 1)); }
  . "$2"
  printf "%s|%s\n" "$devices" "$sleeps"
' sh "$test_tmp" "$test_tmp/wait-nokms.sh")
[[ $picked == "$dri/card1|80" ]] || fail "disconnected native card stays available for hotplug when no firmware remains" "got: $picked"
pass "wait_native waits for a connected native output and preserves firmware and hotplug fallbacks"

# The `plymouth` stand-in stops asking for a volume that another unlock agent
# (a remote SSH unlock, a key file helper) opened meanwhile, on the console
# and on the splash, since cryptsetup fails on it for good.
standin_run=$test_tmp/standin/run
mapper=$test_tmp/standin/mapper
mkdir -p "$standin_run" "$mapper" "$test_tmp/standin/bin"
sed -e "s|/run/omarchy-splash|$standin_run|g" \
    -e "s|/usr/lib/omarchy-splash/stop|true|g" \
    -e "s|/dev/mapper|$mapper|g" "$ROOT/default/splash/plymouth" >"$test_tmp/standin/plymouth"
cat >"$test_tmp/standin/bin/cryptsetup" <<SH
#!/bin/sh
echo "\$*" >>"$test_tmp/standin/attempts"
echo "Device already exists." >&2
exit 5
SH
chmod +x "$test_tmp/standin/bin/cryptsetup"
command="cryptsetup open --type luks --key-file=- /dev/sda2 root"
standin() {
  PATH="$test_tmp/standin/bin:$PATH" timeout 10 bash "$test_tmp/standin/plymouth" ask-for-password "$@"
}

# The console, with no splash up.
touch "$mapper/other"
status=0
standin --number-of-tries=1 --command="$command" 2>/dev/null || status=$?
[[ $status == 5 && $(wc -l <"$test_tmp/standin/attempts") == 1 ]] ||
  fail "the console still asks for a volume no one opened" "status: $status"
touch "$mapper/root"
rm -f "$test_tmp/standin/attempts"
status=0
standin --command="$command" 2>/dev/null || status=$?
[[ $status == 0 && ! -e $test_tmp/standin/attempts ]] ||
  fail "the console stops asking for a volume another agent opened" "status: $status"
pass "the console stops asking for a volume another agent opened"

# The splash, waiting for a password.
rm -f "$mapper/root"
sleep 30 &
session=$!
echo "$session" >"$standin_run/session.pid"
touch "$standin_run/ready"
standin --command="$command" &
asking=$!
for _ in $(seq 50); do
  [[ -e $standin_run/request ]] && break
  sleep 0.1
done
touch "$mapper/root"
status=0
wait "$asking" || status=$?
kill "$session" 2>/dev/null || true
wait "$session" 2>/dev/null || true
[[ $status == 0 && ! -e $standin_run/request && $(<"$standin_run/unlocked") == $(<"$standin_run/last-request") ]] ||
  fail "the splash stops asking for a volume another agent opened" "status: $status"
pass "the splash stops asking for a volume another agent opened"

# simpledrm has no EDID, so write_scale_hint picks scale 2 for HiDPI laptop
# panels (shorter side >1440 px, from DMI or device-tree) and 5K/6K displays
# (shorter side >=2560 px) on firmware, exports OMARCHY_SPLASH_SCALE, records
# "W H SCALE" for the cover, and clears both on native KMS.
scale_root=$test_tmp/scale
mkdir -p "$scale_root/sys/class/drm/card0-Unknown-1" "$scale_root/sys/class/graphics/fb0" \
         "$scale_root/sys/class/dmi/id" "$scale_root/sys/firmware/devicetree/base" "$scale_root/run"
sed -n '/^write_scale_hint() {/,/^}/p' "$ROOT/default/splash/session" |
  sed -e "s|/sys/class/drm|$scale_root/sys/class/drm|g" \
      -e "s|/sys/class/graphics/fb0/virtual_size|$scale_root/sys/class/graphics/fb0/virtual_size|g" \
      -e "s|/sys/class/dmi/id/chassis_type|$scale_root/sys/class/dmi/id/chassis_type|g" \
      -e "s|/sys/firmware/devicetree/base/chassis-type|$scale_root/sys/firmware/devicetree/base/chassis-type|g" \
      -e "s|/run/omarchy-splash-scale|$scale_root/omarchy-splash-scale|g" >"$test_tmp/scale-hint.sh"
grep -qF "$scale_root/sys/class/drm" "$test_tmp/scale-hint.sh" ||
  fail "write_scale_hint reads sysfs from the fixture"

run_scale_hint() {
  local dev=$1 mode=$2 chassis=$3 dt=${4:-} out errfile=$test_tmp/scale-hint.err
  printf '%s\n' "$mode" >"$scale_root/sys/class/drm/card0-Unknown-1/modes"
  if [[ -n $chassis ]]; then
    printf '%s\n' "$chassis" >"$scale_root/sys/class/dmi/id/chassis_type"
  else
    rm -f "$scale_root/sys/class/dmi/id/chassis_type"
  fi
  if [[ -n $dt ]]; then
    printf '%s\0' "$dt" >"$scale_root/sys/firmware/devicetree/base/chassis-type"
  else
    rm -f "$scale_root/sys/firmware/devicetree/base/chassis-type"
  fi
  out=$(sh -c 'run="$1"; devices="$2"; firmware=/dev/dri/card0; . "$3"; write_scale_hint; printf "%s\n" "${OMARCHY_SPLASH_SCALE:-}"' \
    sh "$scale_root/run" "$dev" "$test_tmp/scale-hint.sh" 2>"$errfile")
  [[ ! -s $errfile ]] || fail "write_scale_hint writes no stderr on missing sysfs files" "$(cat "$errfile")"
  printf '%s|%s\n' "$out" "$(cat "$scale_root/omarchy-splash-scale" 2>/dev/null || true)"
}

for m in 2880x1920 2880x1800 2256x1504 2560x1600 1600x2560; do
  [[ $(run_scale_hint /dev/dri/card0 "$m" 10) == "2|${m/x/ } 2" ]] ||
    fail "laptop HiDPI mode $m scales to 2 and records W H 2"
done
for m in 1920x1080 1920x1200 2560x1440 1200x1920; do
  [[ $(run_scale_hint /dev/dri/card0 "$m" 10) == "1|${m/x/ } 1" ]] ||
    fail "laptop mode $m stays at scale 1 and records W H 1"
done
for m in 2560x1440 3840x2160 5120x1440 5120x2160 1440x2560; do
  [[ $(run_scale_hint /dev/dri/card0 "$m" 3) == "1|${m/x/ } 1" ]] ||
    fail "desktop mode $m stays at scale 1 and records W H 1"
done
for m in 5120x2880 6016x3384; do
  [[ $(run_scale_hint /dev/dri/card0 "$m" 3) == "2|${m/x/ } 2" ]] ||
    fail "desktop 5K/6K mode $m scales to 2 and records W H 2"
done
# Falls back to device-tree chassis-type when DMI is absent (ARM/Asahi/DTB).
[[ $(run_scale_hint /dev/dri/card0 2880x1864 "" laptop) == "2|2880 1864 2" ]] ||
  fail "write_scale_hint falls back to device-tree chassis-type"
# Falls back to fb0/virtual_size when DRM connector modes is empty.
printf '2880,1920\n' >"$scale_root/sys/class/graphics/fb0/virtual_size"
[[ $(run_scale_hint /dev/dri/card0 "" 10) == "2|2880 1920 2" ]] ||
  fail "write_scale_hint falls back to fb0 virtual_size"
# Clears OMARCHY_SPLASH_SCALE and removes omarchy-splash-scale on native KMS.
[[ $(run_scale_hint /dev/dri/card1 2880x1920 10) == "|" && ! -e "$scale_root/omarchy-splash-scale" ]] ||
  fail "write_scale_hint clears OMARCHY_SPLASH_SCALE and scale file on native KMS"
pass "write_scale_hint scales HiDPI displays on simpledrm, records W H SCALE, and clears on native KMS"

# After switch_root the session's root is the emptied initramfs, where $run is
# gone and stopping can't be seen. It ends instead of waiting for a GPU, which
# holds omarchy-splash-stop.service until the stop kills it.
rm -rf "$drm" "$dri"
for gone_at in 0 1; do
  mkdir -p "$test_tmp/gone"
  result=$(sh -c '
    run="$1"; gone_at="$2"; sleeps=0
    sleep() { sleeps=$((sleeps + 1)); rm -rf "$run"; }
    . "$3"
    sleeps=0
    [ "$gone_at" != 0 ] || rm -rf "$run"
    wait_native 30
    echo "$sleeps"
  ' sh "$test_tmp/gone" "$gone_at" <(sed '/^if \[ -e/,$d' "$test_tmp/wait-nokms.sh"))
  [[ $result == "$gone_at" ]] || fail "the wait for a GPU ends once the session's /run is gone" "got: $result"
done
pass "the wait for a GPU ends once the session's /run is gone"

# console_keys detects KEYMAP-only vconsole.conf files (other than us and
# @kernel) directly from the image's vconsole.conf so ask-for-password hands
# off to the console immediately without waiting for the splash to start.
sed -n '/^console_keys() {/,/^}/p' "$ROOT/default/splash/plymouth" >"$test_tmp/console-keys.sh"
grep -qF 'console_keys()' "$test_tmp/console-keys.sh" || fail "console_keys extracted from plymouth"
ck_run=$test_tmp/console-keys-run
mkdir -p "$ck_run"
check_console_keys() {
  local vc=$1
  OMARCHY_SPLASH_VCONSOLE=$vc sh -c 'run=$1; . "$2"; console_keys' sh "$ck_run" "$test_tmp/console-keys.sh"
}

printf 'KEYMAP=azerty\n' >"$test_tmp/vc-azerty.conf"
check_console_keys "$test_tmp/vc-azerty.conf" || fail "KEYMAP=azerty triggers console_keys"
printf 'KEYMAP=azerty' >"$test_tmp/vc-azerty-nonl.conf"
check_console_keys "$test_tmp/vc-azerty-nonl.conf" || fail "KEYMAP=azerty without trailing newline triggers console_keys"
for vc_content in $'KEYMAP=us\n' $'KEYMAP=@kernel\n' $'XKBLAYOUT=fr,us\n' ""; do
  printf '%s' "$vc_content" >"$test_tmp/vc-splash.conf"
  if check_console_keys "$test_tmp/vc-splash.conf"; then
    fail "console_keys stays off for ${vc_content%$'\n'}"
  fi
done
if check_console_keys "$test_tmp/vc-missing.conf"; then
  fail "console_keys stays off when vconsole.conf is missing"
fi
touch "$ck_run/console-keys"
check_console_keys "$test_tmp/vc-missing.conf" || fail "existing console-keys marker triggers console_keys"
rm -f "$ck_run/console-keys"
pass "console_keys distinguishes KEYMAP-only configs from splash-handled layouts"

rm -f "$mapper/root" "$standin_run/ready" "$standin_run/console-keys" "$standin_run/stopped" "$test_tmp/standin/attempts"
cat >"$test_tmp/standin/stop" <<SH
#!/bin/sh
touch "$standin_run/stopped"
SH
chmod +x "$test_tmp/standin/stop"
sleep 30 &
session=$!
echo "$session" >"$standin_run/session.pid"
status=0
OMARCHY_SPLASH_VCONSOLE=$test_tmp/vc-azerty.conf \
  OMARCHY_SPLASH_STOP=$test_tmp/standin/stop \
  OMARCHY_SPLASH_ANSWER=/nonexistent \
  PATH="$test_tmp/standin/bin:$PATH" \
  timeout 2 bash "$test_tmp/standin/plymouth" ask-for-password --number-of-tries=1 --command="$command" 2>/dev/null || status=$?
kill "$session" 2>/dev/null || true
wait "$session" 2>/dev/null || true
(( status == 5 )) && [[ -e $standin_run/stopped ]] && (( $(wc -l <"$test_tmp/standin/attempts") == 1 )) ||
  fail "KEYMAP=azerty without XKBLAYOUT hands off to console immediately without waiting for ready" "status: $status"
pass "KEYMAP=azerty without XKBLAYOUT hands off to console immediately without waiting for ready"

# stop sends SIGTERM to an omarchy-splashd that finishes spawning after stop
# wrote stopping, so it restores the VT cleanly instead of timing out into
# SIGKILL after 3 seconds.
stop_run=$test_tmp/stop-race/run
stop_bin=$test_tmp/stop-race/bin
mkdir -p "$stop_run" "$stop_bin"
sed -e "s|/run/omarchy-splash-progress|$stop_run/progress|g" \
    -e "s|/run/omarchy-splash|$stop_run|g" \
    "$ROOT/default/splash/stop" >"$stop_bin/stop"
grep -qF "$stop_run" "$stop_bin/stop" || fail "stop reads its state from the fixture"
cat >"$stop_bin/pidof" <<'SH'
#!/bin/sh
if [ "$1" = omarchy-splashd ]; then
  if [ -e "$STOP_RUN/checked-daemon" ]; then
    touch "$STOP_RUN/initial-lookup-complete"
  else
    touch "$STOP_RUN/checked-daemon"
  fi
fi
exit 1
SH
cat >"$stop_bin/omarchy-splashd" <<'SH'
#!/bin/sh
sleep 10 &
sleeper=$!
trap 'kill "$sleeper" 2>/dev/null || true; touch "$STOP_RESTORED"; exit 0' TERM
echo "$$" >"$STOP_RUN/splashd.pid"
wait "$sleeper"
SH
cat >"$stop_bin/session" <<'SH'
#!/bin/sh
# The second daemon lookup is the initial TERM scan. It returns no PID.
while [ ! -e "$STOP_RUN/initial-lookup-complete" ]; do sleep 0.01; done
"$STOP_BIN/omarchy-splashd"
SH
chmod +x "$stop_bin/pidof" "$stop_bin/omarchy-splashd" "$stop_bin/session"
STOP_RUN=$stop_run STOP_BIN=$stop_bin STOP_RESTORED=$stop_run/restored "$stop_bin/session" &
race_session=$!
echo "$race_session" >"$stop_run/session.pid"
stop_sh=(sh)
if [[ -x /usr/lib/initcpio/busybox ]]; then
  stop_sh=(/usr/lib/initcpio/busybox ash)
fi
status=0
STOP_RUN=$stop_run PATH="$stop_bin:$PATH" timeout 10 "${stop_sh[@]}" "$stop_bin/stop" 2>/dev/null || status=$?
restored=false
[[ -e $stop_run/restored ]] && restored=true
if [[ -r $stop_run/splashd.pid ]]; then
  kill "$(<"$stop_run/splashd.pid")" 2>/dev/null || true
fi
kill "$race_session" 2>/dev/null || true
wait "$race_session" 2>/dev/null || true
(( status == 0 )) && $restored ||
  fail "stop sends SIGTERM to a late-starting omarchy-splashd instead of timing out into SIGKILL" "status: $status"
pass "stop sends SIGTERM to a late-starting omarchy-splashd instead of timing out into SIGKILL"
