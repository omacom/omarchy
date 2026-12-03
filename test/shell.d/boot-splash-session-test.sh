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
mkdir -p "$proc/1" "$proc/2" "$proc/3"
echo "0::/" >"$proc/1/cgroup"
echo "0::/init.scope" >"$proc/2/cgroup"
echo "0::/system.slice/seatd.service" >"$proc/3/cgroup"
signalled=$(sh -c '. "$1"; pidof() { echo 1 2 3; }; kill() { echo "$2"; }; signal_splash TERM seatd' sh "$test_tmp/signal-splash.sh" | tr '\n' ' ')
[[ $signalled == "1 2 " ]] ||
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

# internal_touch_output picks a connected internal panel (eDP/DSI/LVDS) on a
# card in $devices, and write_input_conf writes the keyboard block plus any
# touch mapping (clearing stale rules when no internal panel is connected).
touch_drm=$test_tmp/touch-drm
touch_run=$test_tmp/touch-run
mkdir -p "$touch_drm/card1-DP-3" "$touch_drm/card2-eDP-1" "$touch_drm/card3-eDP-1" "$touch_run"
printf 'connected\n' >"$touch_drm/card1-DP-3/status"
printf 'connected\n' >"$touch_drm/card2-eDP-1/status"
printf 'connected\n' >"$touch_drm/card3-eDP-1/status"
sed -n '/^internal_touch_output()/,/^}/p; /^write_input_conf()/,/^}/p' "$ROOT/default/splash/session" |
  sed "s|/sys/class/drm|$touch_drm|g" >"$test_tmp/touch-output.sh"
grep -qF "$touch_drm/" "$test_tmp/touch-output.sh" ||
  fail "internal_touch_output reads its DRM cards from the fixture"

run_write_input_conf() {
  sh -c '
    run="$1" devices="$2" layout="us"
    setting() { :; }
    lit() { return 1; }
    . "$3"
    write_input_conf
  ' sh "$touch_run" "$1" "$test_tmp/touch-output.sh"
}

expected_keyboard=$'input type:keyboard {\n  xkb_layout "us"\n  repeat_delay 250\n  repeat_rate 30\n}'
run_write_input_conf "/dev/dri/card1:/dev/dri/card2"
[[ $(cat "$touch_run/input.conf") == "$expected_keyboard"$'\n''input type:touch map_to_output "eDP-1"' ]] ||
  fail "write_input_conf writes keyboard config and maps touch to connected internal panel" "got: $(cat "$touch_run/input.conf")"

# Disconnecting the internal panel on $devices omits the touch rule (even if an
# off-device card has a connected eDP) and clears any previous touch rule.
printf 'disconnected\n' >"$touch_drm/card2-eDP-1/status"
run_write_input_conf "/dev/dri/card1:/dev/dri/card2"
[[ $(cat "$touch_run/input.conf") == "$expected_keyboard" ]] ||
  fail "write_input_conf omits touch mapping and clears stale rule when no on-device internal panel is connected" "got: $(cat "$touch_run/input.conf")"

# Disconnected eDP and non-internal connectors (DP-1, Unknown-1) are ignored,
# while connected DSI-1 and LVDS-1 are accepted.
if result=$(sh -c 'devices="/dev/dri/card1:/dev/dri/card2"; . "$1"; internal_touch_output' sh "$test_tmp/touch-output.sh"); then
  fail "internal_touch_output returns non-zero when no internal panel is connected" "got: $result"
fi
mkdir -p "$touch_drm/card1-DP-1" "$touch_drm/card1-Unknown-1"
printf 'connected\n' >"$touch_drm/card1-DP-1/status"
printf 'connected\n' >"$touch_drm/card1-Unknown-1/status"
if result=$(sh -c 'devices="/dev/dri/card1:/dev/dri/card2"; . "$1"; internal_touch_output' sh "$test_tmp/touch-output.sh"); then
  fail "internal_touch_output ignores DP-1 and Unknown-1 connectors" "got: $result"
fi
for panel in DSI-1 LVDS-1; do
  rm -rf "$touch_drm/card2-"*
  mkdir -p "$touch_drm/card2-$panel"
  printf 'connected\n' >"$touch_drm/card2-$panel/status"
  result=$(sh -c 'devices="/dev/dri/card1:/dev/dri/card2"; . "$1"; internal_touch_output' sh "$test_tmp/touch-output.sh")
  [[ $result == "$panel" ]] || fail "internal_touch_output accepts connected $panel" "got: $result"
done
pass "internal_touch_output maps touch only when an internal panel is connected"
