#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

# etc/initcpio/hooks/omarchy-nvidia-resume reads the swap signature at resume=
# and, only when an image waits there, stops the splash and unloads the
# early-loaded NVIDIA driver before the resume hook. Its own code runs here,
# with the sysfs, /run, /dev/kmsg and splash paths pointed into a fixture and
# the commands that touch the kernel recording their calls instead.

test_tmp=$(mktemp -d)
trap 'rm -rf "$test_tmp"' EXIT

hook=$test_tmp/hook.sh
sed -e "s|/sys/module/|$test_tmp/sys/module/|g" \
  -e "s|/sys/module |$test_tmp/sys/module |g" \
  -e "s|/sys/class/vtconsole/|$test_tmp/sys/class/vtconsole/|g" \
  -e "s|/run/omarchy-nvidia-resume|$test_tmp/run/omarchy-nvidia-resume|g" \
  -e "s|/dev/kmsg|$test_tmp/kmsg|g" \
  -e "s|/proc/\[0-9\]|$test_tmp/proc/[0-9]|g" \
  -e "s|/usr/lib/omarchy-splash/stop|$test_tmp/splash-stop|g" \
  "$ROOT/etc/initcpio/hooks/omarchy-nvidia-resume" >"$hook"
for path in "$test_tmp/sys/module/" "$test_tmp/run/" "$test_tmp/kmsg" "$test_tmp/splash-stop"; do
  grep -qF "$path" "$hook" || fail "the hook's system paths point into the fixture" "missing: $path"
done
pass "the hook's system paths point into the fixture"

# A swap area whose first page ends in signature $2, at this machine's page
# size, which the hook reads too (16 KiB on Apple Silicon, 64 KiB on GB10).
page_size=$(getconf PAGESIZE)
swap() {
  head -c $((page_size - 10)) /dev/zero >"$1"
  printf '%s' "$2" >>"$1"
}

# Runs hook phase $1 (run_hook or run_latehook) on a machine with the NVIDIA
# modules loaded, the swap at $swap, and the splash $splash ("omarchy-splash",
# "plymouth" or "none"). $fail_module, when set, never unloads. Prints the
# commands the hook ran, one per line.
phase() {
  rm -f "$test_tmp/calls"
  RESUME_ARGS=${noresume:-} SWAP=$swap SPLASH=$splash FAIL=${fail_module:-} CALLS=$test_tmp/calls MODULES=$test_tmp/sys/module \
    sh -c '
      . "$1"
      getarg() {
        case $1 in
          noresume) echo "$RESUME_ARGS" ;;
          resume) echo /dev/mapper/root ;;
          resume_offset) echo 0 ;;
        esac
      }
      resolve_device() { echo "$SWAP"; }
      rmmod() {
        echo "rmmod $1" >>"$CALLS"
        [ "$1" != "$FAIL" ] && rm -rf "$MODULES/$1"
      }
      modprobe() { echo "modprobe $*" >>"$CALLS"; }
      sleep() { :; }
      if [ "$SPLASH" = plymouth ]; then
        plymouth() { echo "plymouth $*" >>"$CALLS"; }
      fi
      "$2"
    ' sh "$hook" "$1"
  cat "$test_tmp/calls" 2>/dev/null || true
}

reset() {
  rm -rf "$test_tmp/sys" "$test_tmp/run" "$test_tmp/splash-stop"
  mkdir -p "$test_tmp/run" "$test_tmp/sys/class/vtconsole"
  for module in nvidia nvidia_modeset nvidia_uvm nvidia_drm; do
    mkdir -p "$test_tmp/sys/module/$module"
  done
  if [[ $splash == "omarchy-splash" ]]; then
    printf '#!/bin/sh\necho splash-stop >>"%s"\n' "$test_tmp/calls" >"$test_tmp/splash-stop"
    chmod +x "$test_tmp/splash-stop"
  fi
}

image=$test_tmp/image
plain=$test_tmp/plain
swap "$image" "S1SUSPEND"
swap "$plain" "SWAPSPACE2"
unloads=$'rmmod nvidia_uvm\nrmmod nvidia_drm\nrmmod nvidia_modeset\nrmmod nvidia'

# A normal boot keeps the driver, and so early KMS.
swap=$plain splash=omarchy-splash
reset
calls=$(phase run_hook)
[[ -z $calls && -d $test_tmp/sys/module/nvidia_drm ]] || fail "a swap without an image leaves the NVIDIA driver loaded" "calls: $calls"
pass "a swap without an image leaves the NVIDIA driver loaded"

# An image waiting: the splash goes first, as it holds the DRM device, then the
# modules, dependants first.
swap=$image splash=omarchy-splash
reset
calls=$(phase run_hook)
[[ $calls == "splash-stop"$'\n'"$unloads" ]] || fail "an image unloads the driver after stopping Omarchy's splash" "calls: $calls"
[[ ! -d $test_tmp/sys/module/nvidia && -e $test_tmp/run/omarchy-nvidia-resume ]] ||
  fail "an image unloads the driver after stopping Omarchy's splash" "the modules or the pending marker are wrong"
pass "an image unloads the driver after stopping Omarchy's splash"

# Omarchy's splash stands in for Plymouth's client but only answers a bare
# quit; real Plymouth is asked to quit and wait.
swap=$image splash=plymouth
reset
calls=$(phase run_hook)
[[ $calls == $'plymouth --ping\nplymouth --wait quit\n'"$unloads" ]] || fail "with Plymouth, it quits Plymouth and waits before unloading" "calls: $calls"
pass "with Plymouth, it quits Plymouth and waits before unloading"

# The image was not restored after all: the boot gets its driver back.
calls=$(phase run_latehook)
[[ $calls == "modprobe -a nvidia nvidia_modeset nvidia_uvm nvidia_drm" && ! -e $test_tmp/run/omarchy-nvidia-resume ]] ||
  fail "a boot that goes on after an image reloads the driver" "calls: $calls"
pass "a boot that goes on after an image reloads the driver"

# A module that stays busy: give up, reload what was removed, and leave nothing
# for the late hook, as the restore will fail as it did before.
swap=$image splash=omarchy-splash fail_module=nvidia_drm
reset
calls=$(phase run_hook)
[[ $(grep -c '^rmmod nvidia_drm$' <<<"$calls") -eq 25 && $calls != *"rmmod nvidia_modeset"* &&
  $calls == *"modprobe -a nvidia nvidia_modeset nvidia_uvm nvidia_drm" && ! -e $test_tmp/run/omarchy-nvidia-resume ]] ||
  fail "a module that stays busy gives up and reloads the driver" "calls: $calls"
pass "a module that stays busy gives up and reloads the driver"
fail_module=""

# noresume skips the restore, so the driver stays.
swap=$image splash=omarchy-splash noresume=y
reset
calls=$(phase run_hook)
[[ -z $calls ]] || fail "noresume leaves the NVIDIA driver loaded" "calls: $calls"
pass "noresume leaves the NVIDIA driver loaded"
