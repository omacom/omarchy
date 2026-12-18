#!/bin/bash
#
# omarchy-device-egpu-eject removes an NVIDIA eGPU from the PCI bus only once
# nothing holds it, so the cable can then be pulled without a surprise removal.
# When the compositor holds it, the eGPU is marked as leaving for a logout, and
# the next session starts without it. The real command runs against a fake
# sysfs and /proc; sudo, logout and notifications are stubbed.

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

tmp_dir=$(mktemp -d)
apps=()
cleanup() {
  local pid
  for pid in "${apps[@]}"; do kill "$pid" 2>/dev/null || true; done
  rm -rf "$tmp_dir"
}
trap cleanup EXIT

pci="$tmp_dir/pci"
drm="$tmp_dir/drm"
proc="$tmp_dir/proc"
nvproc="$tmp_dir/nvidia-gpus"
home="$tmp_dir/home"
stub_bin="$tmp_dir/bin"
calls="$tmp_dir/calls"
leaving="$home/.local/state/omarchy/toggles/egpu-leaving"
mkdir -p "$stub_bin"

cat >"$stub_bin/sudo" <<'STUB'
#!/bin/bash
exec "$@"
STUB
cat >"$stub_bin/omarchy-system" <<'STUB'
#!/bin/bash
echo "system $*" >>"${CALLS:?}"
STUB
cat >"$stub_bin/omarchy-notification-send" <<'STUB'
#!/bin/bash
echo "notify $*" >>"${CALLS:?}"
STUB
cat >"$stub_bin/omarchy-notification-wait" <<'STUB'
#!/bin/bash
exit 0
STUB
chmod +x "$stub_bin"/*

pci_function() {
  local address=$1 vendor=$2 class=$3 removable=$4
  mkdir -p "$pci/$address"
  echo "$vendor" >"$pci/$address/vendor"
  echo "$class" >"$pci/$address/class"
  echo "$removable" >"$pci/$address/removable"
  : >"$pci/$address/remove"
}

drm_node() {
  mkdir -p "$drm/$1"
  ln -s "$pci/$2" "$drm/$1/device"
}

# An X1 Carbon-like machine: Intel iGPU, NVIDIA eGPU with its HDMI audio.
reset_machine() {
  rm -rf "$pci" "$drm" "$proc" "$nvproc" "$home" "$calls"
  mkdir -p "$proc" "$home" "$tmp_dir/pci-bus"
  : >"$tmp_dir/pci-bus/rescan"
  pci_function 0000:00:02.0 0x8086 0x030000 fixed
  pci_function 0000:52:00.0 0x10de 0x030000 removable
  pci_function 0000:52:00.1 0x10de 0x040300 removable
  drm_node card1 0000:52:00.0
  drm_node renderD129 0000:52:00.0
  drm_node card2 0000:00:02.0
  drm_node renderD128 0000:00:02.0
  mkdir -p "$nvproc/0000:52:00.0"
  printf 'Model: \t\t NVIDIA GeForce RTX 3090\nDevice Minor: \t 0\n' >"$nvproc/0000:52:00.0/information"
}

# A process that has a device node open, as /proc shows it.
holds() {
  local pid=$1 name=$2 node=$3
  mkdir -p "$proc/$pid/fd"
  echo "$name" >"$proc/$pid/comm"
  ln -s "$node" "$proc/$pid/fd/$(ls "$proc/$pid/fd" | wc -l)"
}

eject() {
  HOME="$home" PATH="$stub_bin:$ROOT/bin:$PATH" CALLS="$calls" \
    OMARCHY_PCI_DEVICES_PATH="$pci" OMARCHY_PCI_RESCAN="$tmp_dir/pci-bus/rescan" \
    OMARCHY_DRM_CLASS_PATH="$drm" OMARCHY_PROC_PATH="$proc" OMARCHY_NVIDIA_PROC_PATH="$nvproc" \
    "$ROOT/bin/omarchy-device-egpu-eject" "$@" </dev/null
}

removed() {
  [[ $(<"$pci/$1/remove") == 1 ]]
}

notified() {
  grep -q "^notify .*$1" "$calls" 2>/dev/null
}

reset_machine
holds 4242 kitty /dev/dri/card2
eject >/dev/null || fail "eject succeeds when nothing holds the eGPU"
removed 0000:52:00.1 && removed 0000:52:00.0 || fail "eject removes the eGPU and its audio function"
! removed 0000:00:02.0 || fail "eject leaves the iGPU alone"
notified "Safe to unplug" || fail "eject says when it is safe to unplug"
pass "an eGPU nothing holds is removed from the bus, audio function first, iGPU untouched"

reset_machine
holds 3380 Hyprland /dev/dri/card2
holds 3380 Hyprland /dev/dri/card1
eject >/dev/null || fail "eject with the compositor holding the eGPU succeeds"
! removed 0000:52:00.0 || fail "an eGPU the compositor holds is never removed under it"
[[ -e $leaving ]] || fail "the eGPU is marked as leaving for the next login"
! grep -q '^system logout' "$calls" 2>/dev/null || fail "no logout without confirmation"
eject --yes >/dev/null
grep -q '^system logout' "$calls" || fail "--yes logs out"
pass "an eGPU the compositor holds is marked as leaving and the user logs out first"

reset_machine
holds 3573 Xwayland /dev/nvidia0
eject >/dev/null
! removed 0000:52:00.0 && [[ -e $leaving ]] || fail "Xwayland counts as the compositor"
pass "Xwayland holding the eGPU counts as the compositor"

# With nothing but the eGPU to draw the desktop, a logout would only bring it
# back, so it is refused before marking or offering one.
reset_machine
rm -rf "$drm/card2" "$drm/renderD128"
holds 3380 Hyprland /dev/dri/card1
! eject --yes >"$tmp_dir/out" 2>&1 || fail "eject refuses when no other GPU could draw the desktop"
[[ ! -e $leaving ]] || fail "the eGPU isn't marked as leaving when it can't be left out"
! grep -q '^system logout' "$calls" 2>/dev/null || fail "no logout is offered when it can't help"
grep -q "Shut down before unplugging" "$tmp_dir/out" || fail "the refusal says what to do instead" "$(<"$tmp_dir/out")"
! removed 0000:52:00.0 || fail "the eGPU isn't removed under the desktop"
pass "with no other GPU for the desktop, eject says to shut down instead of looping through logouts"

reset_machine
sleep 60 &
apps+=("$!")
holds "$!" blender /dev/nvidia0
# Like the real /proc, its entry goes when the process does.
(while kill -0 "${apps[-1]}" 2>/dev/null; do sleep 0.1; done; rm -rf "$proc/${apps[-1]}") &
status=0
eject >/dev/null 2>&1 || status=$?
((status != 0)) || fail "eject without confirmation fails while an app holds the eGPU"
! removed 0000:52:00.0 && kill -0 "${apps[-1]}" || fail "the app is left running and the eGPU in place"
eject --yes >/dev/null || fail "eject --yes succeeds after closing the app"
! kill -0 "${apps[-1]}" 2>/dev/null || fail "the app holding the eGPU is closed"
removed 0000:52:00.0 || fail "the eGPU is removed once the app is gone"
pass "apps using the eGPU are listed, and closed only when confirmed"

reset_machine
holds 777 nvidia-persistenced /dev/nvidia0
status=0
eject --remove-now 0000:52:00.0 >/dev/null 2>&1 || status=$?
((status != 0)) && ! removed 0000:52:00.0 || fail "the root step refuses while anything holds the eGPU"
pass "the root step checks again and refuses while anything holds the eGPU"

reset_machine
mkdir -p "${leaving%/*}" && : >"$leaving"
eject --resume
notified "Finish removing" || fail "login offers to finish a removal"
grep -q 'omarchy-device-egpu-eject' "$calls" || fail "the offer runs the removal"
rm -rf "$pci/0000:52:00.0" "$pci/0000:52:00.1" "$calls"
eject --resume
[[ ! -e $leaving && ! -e $calls ]] || fail "an eGPU unplugged meanwhile clears the mark quietly"
pass "the next login offers to finish, or forgets the mark once the eGPU is gone"

reset_machine
mkdir -p "${leaving%/*}" && : >"$leaving"
eject --cancel >/dev/null
[[ $(<"$tmp_dir/pci-bus/rescan") == 1 && ! -e $leaving ]] || fail "--cancel rescans the bus and clears the mark"
pass "--cancel brings a removed eGPU back"

reset_machine
rm -rf "$pci/0000:52:00.0" "$pci/0000:52:00.1"
mkdir -p "${leaving%/*}" && : >"$leaving"
eject >/dev/null
[[ ! -e $leaving ]] && notified "No NVIDIA eGPU" || fail "without an eGPU, eject says so and clears the mark"
pass "without an eGPU, eject says so"

# After the session restarted because the eGPU disappeared, the next login says so once.
reset_machine
mkdir -p "$tmp_dir/run" && echo card1 >"$tmp_dir/run/omarchy-egpu-lost"
XDG_RUNTIME_DIR="$tmp_dir/run" eject --lost
notified "eGPU disconnected" || fail "the restart after losing the eGPU is explained"
rm -f "$calls"
XDG_RUNTIME_DIR="$tmp_dir/run" eject --lost
[[ ! -e $calls ]] || fail "the explanation is shown once"
pass "a restart caused by losing the eGPU is explained once at login"

# `omarchy device egpu eject` runs the command bare; its flags are optional.
router="$tmp_dir/router"
mkdir -p "$router/bin"
for f in "$ROOT"/bin/*; do ln -s "$f" "$router/bin/"; done
rm "$router/bin/omarchy-device-egpu-eject"
sed '/^set -euo pipefail/q' "$ROOT/bin/omarchy-device-egpu-eject" >"$router/bin/omarchy-device-egpu-eject"
echo 'echo "ran [$*]"' >>"$router/bin/omarchy-device-egpu-eject"
chmod +x "$router/bin/omarchy-device-egpu-eject"
ln -s "$ROOT/default" "$router/default"
out=$(PATH="$router/bin:/usr/bin:/bin" OMARCHY_PATH="$router" HOME="$home" "$router/bin/omarchy" device egpu eject 2>&1) ||
  fail "omarchy device egpu eject runs without arguments" "$out"
[[ $out == "ran []" ]] || fail "omarchy device egpu eject runs the command, not its help" "$out"
pass "omarchy device egpu eject runs without arguments"
