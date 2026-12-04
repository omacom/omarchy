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

# simpledrm has no EDID, so write_output_conf picks scale 2 for HiDPI laptop
# panels (shorter side >1440 px, from DMI or device-tree) and 5K/6K displays
# (shorter side >=2560 px) on firmware, records "W H SCALE" for the cover, and
# clears both on native KMS.
scale_root=$test_tmp/scale
mkdir -p "$scale_root/sys/class/drm/card0-Unknown-1" "$scale_root/sys/class/graphics/fb0" \
         "$scale_root/sys/class/dmi/id" "$scale_root/sys/firmware/devicetree/base" "$scale_root/run"
sed -n '/^write_output_conf() {/,/^}/p' "$ROOT/default/splash/session" |
  sed -e "s|/sys/class/drm|$scale_root/sys/class/drm|g" \
      -e "s|/sys/class/graphics/fb0/virtual_size|$scale_root/sys/class/graphics/fb0/virtual_size|g" \
      -e "s|/sys/class/dmi/id/chassis_type|$scale_root/sys/class/dmi/id/chassis_type|g" \
      -e "s|/sys/firmware/devicetree/base/chassis-type|$scale_root/sys/firmware/devicetree/base/chassis-type|g" \
      -e "s|/run/omarchy-splash-scale|$scale_root/omarchy-splash-scale|g" >"$test_tmp/output-conf.sh"
grep -qF "$scale_root/sys/class/drm" "$test_tmp/output-conf.sh" ||
  fail "write_output_conf reads sysfs from the fixture"

run_output_conf() {
  local dev=$1 mode=$2 chassis=$3 dt=${4:-} stderr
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
  stderr=$(sh -c 'run="$1"; devices="$2"; firmware=/dev/dri/card0; . "$3"; write_output_conf' \
    sh "$scale_root/run" "$dev" "$test_tmp/output-conf.sh" 2>&1 >/dev/null)
  [[ -z $stderr ]] || fail "write_output_conf writes no stderr on missing sysfs files" "$stderr"
  printf '%s|%s\n' "$(cat "$scale_root/run/output.conf")" "$(cat "$scale_root/omarchy-splash-scale" 2>/dev/null || true)"
}

for m in 2880x1920 2880x1800 2256x1504 2560x1600 1600x2560; do
  [[ $(run_output_conf /dev/dri/card0 "$m" 10) == "output * scale 2|${m/x/ } 2" ]] ||
    fail "laptop HiDPI mode $m scales to 2 and records W H 2"
done
for m in 1920x1080 1920x1200 2560x1440 1200x1920; do
  [[ $(run_output_conf /dev/dri/card0 "$m" 10) == "|${m/x/ } 1" ]] ||
    fail "laptop mode $m stays at scale 1 and records W H 1"
done
for m in 2560x1440 3840x2160 5120x1440 5120x2160 1440x2560; do
  [[ $(run_output_conf /dev/dri/card0 "$m" 3) == "|${m/x/ } 1" ]] ||
    fail "desktop mode $m stays at scale 1 and records W H 1"
done
for m in 5120x2880 6016x3384; do
  [[ $(run_output_conf /dev/dri/card0 "$m" 3) == "output * scale 2|${m/x/ } 2" ]] ||
    fail "desktop 5K/6K mode $m scales to 2 and records W H 2"
done
# Falls back to device-tree chassis-type when DMI is absent (ARM/Asahi/DTB).
[[ $(run_output_conf /dev/dri/card0 2880x1864 "" laptop) == "output * scale 2|2880 1864 2" ]] ||
  fail "write_output_conf falls back to device-tree chassis-type"
# Falls back to fb0/virtual_size when DRM connector modes is empty.
printf '2880,1920\n' >"$scale_root/sys/class/graphics/fb0/virtual_size"
[[ $(run_output_conf /dev/dri/card0 "" 10) == "output * scale 2|2880 1920 2" ]] ||
  fail "write_output_conf falls back to fb0 virtual_size"
# Clears output.conf and removes omarchy-splash-scale on native KMS.
[[ $(run_output_conf /dev/dri/card1 2880x1920 10) == "|" && ! -e "$scale_root/omarchy-splash-scale" ]] ||
  fail "write_output_conf clears output.conf and scale file on native KMS"
pass "write_output_conf scales HiDPI displays on simpledrm, records W H SCALE, and clears on native KMS"

# If stop writes $run/stopping while session is waiting for seatd to exit
# after simpledrm is unbound, session exits immediately instead of stalling
# omarchy-splash-stop.service for 3 seconds.
sed -n '/^  # seatd-launch returns before/,/^  devices=\$native/p' "$ROOT/default/splash/session" |
  sed '$d' >"$test_tmp/seatd-wait.sh"
grep -qF 'pidof seatd' "$test_tmp/seatd-wait.sh" || fail "extracted seatd wait loop from session"
seatd_run=$test_tmp/seatd-run
mkdir -p "$seatd_run"
result=$(sh -c '
  run="$1"; status=0; sleeps=0; killed=0
  pidof() { return 0; }
  killall() { killed=1; }
  sleep() { sleeps=$((sleeps + 1)); [ "$sleeps" -eq 1 ] && touch "$run/stopping"; }
  exited() { printf "%s|%s\n" "$sleeps" "$killed"; }
  trap exited EXIT
  . "$2"
' sh "$seatd_run" "$test_tmp/seatd-wait.sh")
[[ $result == "1|0" ]] || fail "seatd wait loop exits as soon as stopping is set" "got: $result"
pass "seatd wait loop exits immediately when stop sets stopping"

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

# The monitors the desktop turns and arranges come from an unauthenticated ESP
# credential, their quarter turns swapped, since sway's transform is the
# inverse of Hyprland's (Hyprland's 1 came up upside down as sway's 90 on
# hardware). Only a transform, a position and scale in digits, and a make,
# model and serial in a narrow character set become sway config; anything that
# could close the quotes, chain a command, open a comment or expand a variable
# is dropped. Run under the image's busybox ash where mkinitcpio's copy is
# installed.
ash=sh
[[ -x /usr/lib/initcpio/busybox ]] && ash="/usr/lib/initcpio/busybox ash"
sed -n '/^digits_up_to() {/,/^}/p;/^arrange_outputs() {/,/^}/p' "$ROOT/default/splash/session" >"$test_tmp/arrange-outputs.sh"
mkdir -p "$test_tmp/arrange"
printf '%s\n' $'1\t3280\t1760\t1\tLenovo Group Limited LEN T2454pA V1639907' \
  $'0\t2920\t3680\t1.333333\tChimei Innolux Corporation 0x1735 Unknown' $'5\t-1920\t0\t2\tASUSTek COMPUTER INC ROG PG248Q L8LMQS075392 ' \
  $'7\t0\t1080\t1\tRed Hat, Inc. QEMU Monitor Unknown' \
  $'8\t0\t0\t1\tNo Such Transform' $'1\t0\t0\t1\tOdd" transform 0' $'1\t0\t0\t1\tOdd* transform 90' \
  $'1\t0\t0\t1\tOdd; exec id' $'1\t0\t0\t1\t$HOME' $'1\t0\t0\t1\tOdd # comment' $'1\t0\t0\t1\tOdd\\' \
  $'1\t0\t0\t1\t Leading' $'1\t0\t0\t1\t' $'1\tNo Position' $'1\t0;id\t0\t1\tBad X' $'1\t0\t123456\t1\tFar Y' \
  $'1\t0\t0\t0\tZero Scale' $'1\t0\t0\t1.\tBare Point' $'1\t0\t0\t1.2.3\tTwo Points' $'1\t-\t0\t1\tBare Minus' \
  >"$test_tmp/arrange/monitors"
: >"$test_tmp/arrange/output.conf"
$ash -c '. "$1"; run=$2; splash_monitors=$3; arrange_outputs' sh "$test_tmp/arrange-outputs.sh" "$test_tmp/arrange" "$test_tmp/arrange/splash-monitors"
expected='output "Lenovo Group Limited LEN T2454pA V1639907" position 3280 1760 scale 1 transform 270
output "Chimei Innolux Corporation 0x1735 Unknown" position 2920 3680 scale 1.333333 transform normal
output "ASUSTek COMPUTER INC ROG PG248Q L8LMQS075392 " position -1920 0 scale 2 transform flipped-270
output "Red Hat, Inc. QEMU Monitor Unknown" position 0 1080 scale 1 transform flipped-90'
[[ $(<"$test_tmp/arrange/output.conf") == "$expected" ]] ||
  fail "the splash turns and places the desktop's monitors and drops anything out of shape" "$(<"$test_tmp/arrange/output.conf")"
expected_scales=$'1\tLenovo Group Limited LEN T2454pA V1639907\n1.333333\tChimei Innolux Corporation 0x1735 Unknown\n2\tASUSTek COMPUTER INC ROG PG248Q L8LMQS075392 \n1\tRed Hat, Inc. QEMU Monitor Unknown'
[[ -r $test_tmp/arrange/splash-monitors && $(<"$test_tmp/arrange/splash-monitors") == "$expected_scales" ]] ||
  fail "the splash records the scales it actually passed to sway for the startup cover" "$(cat "$test_tmp/arrange/splash-monitors" 2>/dev/null)"
pass "the splash turns and places the desktop's monitors and drops anything out of shape"
