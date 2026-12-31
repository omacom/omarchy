#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

python3 - "$ROOT/default/android/xiaomi-yingtian/usr/lib/loa" <<'PY'
import subprocess
import sys
from pathlib import Path

child = """
import os
import runpy
import selectors
import signal
import socket
import sys
from types import SimpleNamespace

script = sys.argv[1]
sys.modules["evdev"] = SimpleNamespace(InputDevice=object, ecodes=None)
main = runpy.run_path(script)["main"]
helpers = main.__globals__

# Supply idle file descriptors so the real selector blocks without tablet hardware.
idle_read, idle_write = os.pipe()
uevent_read, uevent_write = socket.socketpair()
helpers.update(
    InotifyWatcher=lambda: SimpleNamespace(fd=idle_read, close=lambda: None),
    want_osk=lambda: True,
    enter_tablet_osk=lambda: None,
    open_uevent_socket=lambda: uevent_read,
    sync_touch_devices=lambda _, trackers: trackers.update({idle_read: None}),
)
class IdleSelector(selectors.DefaultSelector):
    def select(self, timeout=None):
        assert timeout is None
        os.kill(os.getpid(), signal.SIGTERM)
        return super().select(timeout)

selectors.DefaultSelector = IdleSelector
sys.exit(main())
"""

failures = []
for name in ("osk-supervisor.py", "touch-gestures.py"):
    path = Path(sys.argv[1]) / name
    try:
        subprocess.run([sys.executable, "-c", child, str(path)], check=True, timeout=5)
    except subprocess.TimeoutExpired:
        failures.append(f"{name} blocked in its idle selector after SIGTERM")
if failures:
    sys.exit("\n".join(failures))
PY

pass "Android tablet services stop while idle"

python3 - "$ROOT/default/android/xiaomi-yingtian/usr/lib/loa/touch-gestures.py" <<'PY'
import os
import runpy
import selectors
import sys
from types import SimpleNamespace

codes = SimpleNamespace(
    EV_SYN=0, EV_KEY=1, EV_ABS=3, SYN_REPORT=0, SYN_DROPPED=3,
    ABS_MT_SLOT=47, ABS_MT_POSITION_X=53, ABS_MT_POSITION_Y=54,
    ABS_MT_TRACKING_ID=57, BTN_TOUCH=330,
)

# python-evdev normally omits devices the caller cannot write.
reader, writer = os.pipe()

def open_device(path, readonly=False):
    assert readonly, "gesture helper requested write access"
    return SimpleNamespace(name="Xiaomi_Touch_Input_0", path=path, fd=reader,
                           absinfo=lambda code: None, close=lambda: os.close(reader))

sys.modules["evdev"] = SimpleNamespace(
    InputDevice=open_device, ecodes=codes,
    list_devices=lambda writable=True: [] if writable else ["/dev/input/event0"],
)
gestures = runpy.run_path(sys.argv[1])
with selectors.DefaultSelector() as sel:
    trackers = {}
    gestures["sync_touch_devices"](sel, trackers)
    assert reader in trackers, "read-only touchscreen was skipped"
    gestures["close_tracker"](sel, trackers, reader)
os.close(writer)

tracker_class = gestures["TouchTracker"]

def event(event_type, code, value=0):
    return SimpleNamespace(type=event_type, code=code, value=value)

frames = []
snapshots = []
kernel_slot = 1

def snapshot(tracker):
    snapshots.append(kernel_slot)
    tracker.slots = {
        0: {"tid": 5, "x": 10, "y": 20},
        1: {"tid": 6, "x": 30, "y": 40},
    }

tracker_class._sync_slots_from_kernel = snapshot
dev = SimpleNamespace(absinfo=lambda _: SimpleNamespace(max=1, value=kernel_slot, resolution=0))
tracker = tracker_class(dev)
tracker._handle_syn_report = lambda: frames.append(
    (tracker.slots[0]["x"], tracker.slots[1]["x"], tracker.btn_touch_released)
)
snapshots.clear()
tracker.gesture = {"last_eval": "left"}

batches = iter((
    [
        event(codes.EV_SYN, codes.SYN_DROPPED),
        event(codes.EV_ABS, codes.ABS_MT_SLOT, 0),
        event(codes.EV_ABS, codes.ABS_MT_POSITION_X, 999),
        event(codes.EV_KEY, codes.BTN_TOUCH),
    ],
    [],
    [
        event(codes.EV_SYN, codes.SYN_REPORT),
        event(codes.EV_ABS, codes.ABS_MT_POSITION_X, 50),
        event(codes.EV_SYN, codes.SYN_REPORT),
    ],
    [],
))
dev.read = lambda: next(batches)
tracker.process_events()
assert snapshots == [], "queried kernel state before the dropped frame ended"
assert tracker.current_slot == 1, tracker.current_slot
kernel_slot = 0
tracker.process_events()
assert snapshots == [0], snapshots
assert frames == [(50, 30, False)], frames
assert tracker.gesture is None, "kept a gesture from before the dropped frame"
PY

pass "Android touchscreen discards a dropped frame and resumes on the kernel's current slot"

python3 - "$ROOT/default/android/xiaomi-yingtian/usr/lib/loa/autorotate.py" <<'PY'
import json
import os
from pathlib import Path
import runpy
import socket
import sys
import tempfile

daemon_class = runpy.run_path(sys.argv[1])["AutoRotateDaemon"]
helpers = daemon_class.__init__.__globals__
hall_path = None
tablet_mode = True
with tempfile.TemporaryDirectory() as run_dir:
    state = Path(run_dir) / "state.json"
    helpers.update(
        RUN_DIR=run_dir,
        STATE_PATH=str(state),
        is_keyboard_attached=lambda: True,
        find_hall_event_path=lambda: hall_path,
        read_tablet_mode_fd=lambda _: tablet_mode,
        apply_hypr_orientation=lambda _: True,
    )
    daemon = daemon_class()
    daemon.update_bridge_for_mode = lambda: None
    daemon.sensor_transform = 1
    daemon.setup_hall()
    daemon.sync_orientation()
    assert json.loads(state.read_text())["mode"] == "keyboard-locked"

    reader, writer = os.pipe()
    hall_path = f"/proc/self/fd/{reader}"
    uevent, notify = socket.socketpair(socket.AF_UNIX, socket.SOCK_DGRAM)
    notify.send(b"add@/devices/platform/hall/input/input0/event0")
    daemon.on_uevent(uevent)
    assert daemon.hall_fd is not None, "late hall device was ignored"
    assert json.loads(state.read_text())["display_transform"] == 1
    os.close(reader)

    old_hall = daemon.hall_fd
    replacement, replacement_writer = os.pipe()
    hall_path = f"/proc/self/fd/{replacement}"
    tablet_mode = False
    notify.send(b"add@/devices/platform/hall/input/input1/event1")
    daemon.on_uevent(uevent)
    os.close(writer)
    daemon.on_hall_read(old_hall)
    assert daemon.hall_fd is not None, "hall device was not reopened after EOF"
    assert json.loads(state.read_text())["mode"] == "keyboard-locked"
    os.close(daemon.hall_fd)
    os.close(replacement)
    os.close(replacement_writer)
    daemon.sel.close()
    uevent.close()
    notify.close()
PY
pass "Yingtian rotation recovers a late or replaced hall sensor"

test_tmp=$(mktemp -d)
trap 'rm -rf -- "$test_tmp"' EXIT

(
  export OMARCHY_PATH="$test_tmp"
  export OMARCHY_IMAGE_DEFERRED_HARDWARE=1
  export OMARCHY_INSTALL_USER=""
  mkdir -p "$OMARCHY_PATH/default/android/xiaomi-yingtian" "$test_tmp/provisioning"
  echo video >"$test_tmp/provisioning/groups"
  sed "s|/var/lib/omarchy/provisioning|$test_tmp/provisioning|g" \
    "$ROOT/install/hardware/android/xiaomi-yingtian.sh" >"$test_tmp/yingtian.sh"
  omarchy-hw-aarch64-android() { return 0; }
  omarchy-hw-match-device-tree() { return 0; }
  groupadd() { created_group=$*; }
  usermod() { membership=$*; }
  systemd-detect-virt() { [[ ${in_chroot:-0} == "1" ]]; }
  systemd-hwdb() {
    [[ ${hwdb_fails:-0} == "0" ]] || return 2
    touch "$test_tmp/hwdb-updated"
  }
  timeout() {
    shift
    [[ ${trigger_times_out:-0} == "0" ]] || return 124
    "$@"
  }
  udevadm() {
    case $1 in
      control)
        [[ -f $test_tmp/hwdb-updated ]] && touch "$test_tmp/rules-reloaded"
        ;;
      trigger)
        [[ -f $test_tmp/rules-reloaded && $* == *--action=change* && $* == *--settle* ]] &&
          touch "$test_tmp/input-refreshed"
        ;;
    esac
  }
  systemctl() {
    if [[ $1 == "start" ]]; then
      [[ -f $test_tmp/input-refreshed || ${trigger_times_out:-0} == "1" ]] ||
        fail "Yingtian services started before existing input devices were refreshed"
      touch "$test_tmp/yingtian-started"
    fi
  }

  source "$test_tmp/yingtian.sh"
  [[ -f $test_tmp/yingtian-started ]] || fail "Yingtian services did not start during deferred hardware setup"
  pass "Yingtian first boot refreshes existing input devices before starting its services"

  rm "$test_tmp/input-refreshed" "$test_tmp/yingtian-started"
  trigger_times_out=1
  source "$test_tmp/yingtian.sh"
  [[ -f $test_tmp/yingtian-started && ! -e $test_tmp/input-refreshed ]] ||
    fail "Yingtian services did not proceed after the input refresh timed out"
  pass "Yingtian services start even when the input refresh times out"

  [[ ${created_group:-} == "-rf omarchy-touch" && -z ${membership:-} &&
     $(<"$test_tmp/provisioning/groups") == $'video\nomarchy-touch' ]] ||
    fail "Yingtian setup did not queue just the touchscreen group once for the future owner"

  rm "$test_tmp/rules-reloaded" "$test_tmp/yingtian-started"
  hwdb_fails=1
  if source "$test_tmp/yingtian.sh"; then
    fail "Yingtian setup succeeded after hwdb compilation failed"
  fi
  [[ ! -e $test_tmp/rules-reloaded && ! -e $test_tmp/yingtian-started ]] ||
    fail "Yingtian setup continued after hwdb compilation failed"
  pass "Yingtian hardware setup fails for retry when hwdb compilation fails"

  hwdb_fails=0
  trigger_times_out=0
  OMARCHY_INSTALL_USER=alice
  OMARCHY_IMAGE_DEFERRED_HARDWARE=0
  source "$test_tmp/yingtian.sh"
  [[ ${membership:-} == "-aG omarchy-touch alice" ]] ||
    fail "Yingtian setup did not add the existing owner to the touchscreen group"
  pass "Yingtian grants the touchscreen group to both new and existing owners"

  [[ -f $test_tmp/input-refreshed && ! -e $test_tmp/yingtian-started ]] ||
    fail "Live Yingtian setup must refresh existing input devices without starting first-boot services"
  rm "$test_tmp/input-refreshed"
  in_chroot=1
  source "$test_tmp/yingtian.sh"
  [[ ! -e $test_tmp/input-refreshed ]] || fail "Yingtian setup refreshed the installer's input devices"
  pass "Yingtian refreshes input on a live system and skips the install chroot"
)

importer="$test_tmp/import-vendor.sh"
mkdir -p "$test_tmp/block/other"
printf '%s\n' PARTNAME=other >"$test_tmp/block/other/uevent"
sed -e "s|/proc/cmdline|$test_tmp/cmdline|" \
    -e "s|/proc/bootconfig|$test_tmp/bootconfig|" \
    -e "s|/sys/class/block|$test_tmp/block|" \
    -e "s|/dev/\$(sed|$test_tmp/dev/\$(sed|" \
    -e 's/-b \$SUPER/-f $SUPER/' \
    -e "s|/dev/mapper|$test_tmp/dev/mapper|g" \
    -e "s|/android/|$test_tmp/android/|g" \
    -e "s|mkdir -p /android |mkdir -p $test_tmp/android |" \
    -e "s|/usr/lib/modules|$test_tmp/modules|g" \
    -e "s|/usr/lib/firmware|$test_tmp/firmware|g" \
    -e "s|/var/lib/loa|$test_tmp/state|" \
    "$ROOT/default/android/core/usr/lib/loa/import-vendor.sh" >"$importer"

# No super partition exists in this fixture, so the importer stops before mapping.
expect_importer_error() {
  local expected=$1 output
  if output=$(bash "$importer" 2>&1); then
    fail "Android importer unexpectedly succeeded"
  fi
  [[ $output == "$expected" ]] || fail "Expected '$expected', got '$output'"
}

printf '%s\n' 'rootwait androidboot.slot_suffix=_a' >"$test_tmp/cmdline"
expect_importer_error 'super partition not found for Android slot _a'

printf '%s\n' 'rootwait label="text androidboot.slot_suffix=_a trailing"' >"$test_tmp/cmdline"
printf '%s\n' 'androidboot.slot_suffix = "_b"' >"$test_tmp/bootconfig"
expect_importer_error 'super partition not found for Android slot _b'

: >"$test_tmp/bootconfig"
printf '%s\n' 'androidboot.slot_suffix="_b"' >"$test_tmp/cmdline"
expect_importer_error 'super partition not found for Android slot _b'

slot_error='Android slot suffix is missing, invalid, or conflicting'
printf '%s\n' 'androidboot.slot_suffix=_a' >"$test_tmp/cmdline"
printf '%s\n' 'androidboot.slot_suffix = "_b"' >"$test_tmp/bootconfig"
expect_importer_error "$slot_error (cmdline: _a; bootconfig: _b)"

printf '%s\n' rootwait >"$test_tmp/cmdline"
printf '%s\n' 'androidboot.slot_suffix = "_c"' >"$test_tmp/bootconfig"
expect_importer_error "$slot_error (cmdline: <missing>; bootconfig: _c)"

: >"$test_tmp/bootconfig"
expect_importer_error "$slot_error (cmdline: <missing>; bootconfig: <missing>)"
pass "Android importer only maps a known, unambiguous boot slot"

run_module_import() (
  # Supply the mounted trees directly and keep the kernel module index untouched.
  python3() { true; }
  depmod() { true; }
  sync() { true; }
  export -f python3 depmod sync
  bash "$importer"
)

mkdir -p "$test_tmp/block/super" "$test_tmp/dev" \
  "$test_tmp/android/vendor_dlkm/lib/modules" "$test_tmp/android/system_dlkm/lib/modules/16k-mode"
printf '%s\n' PARTNAME=super DEVNAME=super >"$test_tmp/block/super/uevent"
printf '%s\n' 'androidboot.slot_suffix=_a' >"$test_tmp/cmdline"
touch "$test_tmp/dev/super" "$test_tmp/android/system_dlkm/lib/modules/16k-mode/ignored.ko"
if output=$(run_module_import 2>&1); then
  fail "Android module importer unexpectedly accepted an empty import"
fi
[[ $output == *"No Android modules to import"* ]] || fail "Expected an empty module import error, got '$output'"
marker="$test_tmp/state/vendor-imported"
[[ ! -e $marker ]] || fail "An empty module import wrote its completion marker"
printf '%s\n' "fixture module" >"$test_tmp/android/vendor_dlkm/lib/modules/vendor.ko"
output=$(run_module_import 2>&1) || fail "Retrying a module import failed: $output"
kernel_release=$(uname -r)
cmp -s "$test_tmp/android/vendor_dlkm/lib/modules/vendor.ko" "$test_tmp/modules/$kernel_release/vendor/vendor.ko" ||
  fail "Retrying a module import did not install the vendor module"
[[ -f $marker && $(<"$marker") == "$kernel_release" ]] || fail "A successful module import omitted its completion marker"
pass "Android vendor import retries an empty module import and records the successful retry"

firmware_path="$test_tmp/firmware-path"
loader="$test_tmp/load-modules.sh"
sed "s|/sys/module/firmware_class/parameters/path|$firmware_path|" \
  "$ROOT/default/android/xring-o3/usr/lib/loa/load-modules.sh" >"$loader"

run_loader() {
  # Stop at the first module load so the test only exercises the firmware path.
  bash -c 'modprobe() { exit 0; }; source "$1"' bash "$loader"
}

printf '%s' /opt/vendor-firmware >"$firmware_path"
run_loader
cmp -s "$firmware_path" <(printf '%s' /opt/vendor-firmware) ||
  fail "XRING module loading preserves a custom firmware path"
pass "XRING module loading preserves a custom firmware path"

: >"$firmware_path"
run_loader
cmp -s "$firmware_path" <(printf '%s' /usr/lib/firmware) ||
  fail "XRING sets the default firmware path without a trailing newline"
pass "XRING sets the default firmware path without a trailing newline"

usb="$test_tmp/usb-gadget"
gadget="$test_tmp/usb-gadget.sh"
mkdir -p "$usb/config/loa" "$usb/etc" "$usb/sys/udc" "$usb/controller"
sed -e "s|/config/usb_gadget|$usb/config|g" \
    -e "s|/etc/loa|$usb/etc|g" \
    -e "s|/sys/devices/platform/soc/cc500000.xr_usb|$usb/controller|" \
    -e "s|/sys/class/|$usb/sys/|g" \
    "$ROOT/default/android/xring-o3/usr/lib/loa/usb-gadget.sh" >"$gadget"

run_gadget() {
  bash -c '
    config=$3/config/loa/configs/c.1
    echo() {
      if [[ ${1:-} == 02:00:00:79:00:0[12] && -L $config/ecm.usb0 ]]; then
        return 1
      fi
      builtin echo "$@"
    }
    systemctl() {
      [[ $1 == "stop" ]] || return 1
      return "${STOP_STATUS:-0}"
    }
    ip() { :; }
    sleep() { :; }
    modprobe() { :; }
    source "$@"
  ' bash "$gadget" "$1" "$usb"
}

printf '%s\n' fake-udc >"$usb/config/loa/UDC"
if run_gadget enable; then
  fail "USB gadget enable must fail when systemd refuses the start"
fi
[[ ! -e $usb/etc/usb-gadget.enabled ]] ||
  fail "USB gadget enable must not keep the opt-in after a failed start"
pass "XRING USB gadget respects a refused service start"

touch "$usb/etc/usb-gadget.enabled"
run_gadget disable
[[ ! -e $usb/etc/usb-gadget.enabled ]] &&
  cmp -s "$usb/config/loa/UDC" <(printf '\n') ||
  fail "XRING USB gadget disable must unbind even when the unit is inactive"
pass "XRING USB gadget disable unbinds an inactive unit's gadget"

printf '%s\n' fake-udc >"$usb/config/loa/UDC"
touch "$usb/etc/usb-gadget.enabled"
if STOP_STATUS=1 run_gadget disable; then
  fail "XRING USB gadget disable must report a failed service stop"
fi
[[ ! -e $usb/etc/usb-gadget.enabled ]] &&
  cmp -s "$usb/config/loa/UDC" <(printf '\n') ||
  fail "XRING USB gadget disable must unbind even when systemd refuses the stop"
pass "XRING USB gadget disable still attempts unbind after a refused service stop"

if run_gadget start; then
  fail "XRING USB gadget start must fail without a UDC"
fi
pass "XRING USB gadget start fails without a UDC"

touch "$usb/sys/udc/fake-udc"
mkdir -p "$usb/config/loa/configs/c.1/ecm.usb0"
if run_gadget start; then
  fail "XRING USB gadget start must reject a configuration without its ECM link"
fi
[[ -z $(<"$usb/config/loa/UDC") ]] ||
  fail "XRING USB gadget must stay unbound after an ECM link failure"
rmdir "$usb/config/loa/configs/c.1/ecm.usb0"
pass "XRING USB gadget start keeps the controller unbound if ECM setup fails"

rm "$usb/config/loa/UDC"
mkdir "$usb/config/loa/UDC"
if run_gadget start; then
  fail "XRING USB gadget start must fail when the UDC rejects the bind"
fi
rmdir "$usb/config/loa/UDC"
run_gadget start
[[ $(<"$usb/config/loa/UDC") == "fake-udc" ]] ||
  fail "XRING USB gadget start must retry an earlier failed bind"
pass "XRING USB gadget start retries a failed UDC bind"

power_profile="$test_tmp/power-profile.sh"
mkdir -p "$test_tmp/sys/class/net/wlan0"
sed -e "s|/sys/|$test_tmp/sys/|g" \
    -e "s|/run/user/|$test_tmp/run/user/|g" \
    -e "s|/usr/bin/omarchy-powerprofiles-floor|$test_tmp/omarchy-powerprofiles-floor|g" \
    "$ROOT/default/android/xring-o3/usr/lib/loa/power-profile.sh" >"$power_profile"

run_power_profile() {
  bash -c '
    wifi_override=$2
    iw_log=$3
    powerprofilesctl() { echo balanced; }
    nmcli() {
      case "$2" in
        GENERAL.CON-UUID) echo test-connection ;;
        802-11-wireless.powersave) echo "$wifi_override" ;;
      esac
    }
    iw() { printf "%s\n" "$*" >>"$iw_log"; }
    source "$1" apply
  ' bash "$power_profile" "$1" "$iw_log"
}

iw_log="$test_tmp/iw.log"
: >"$iw_log"
run_power_profile "2 (disable)"
[[ ! -s $iw_log ]] || fail "XRING must preserve an explicit Wi-Fi powersave setting"
run_power_profile "0 (default)"
[[ $(<"$iw_log") == "dev wlan0 set power_save on" ]] ||
  fail "XRING must apply the power profile to Wi-Fi connections using the default"
pass "XRING Wi-Fi power tuning respects per-connection settings"

thermal="$test_tmp/thermal"
thermal_script="$ROOT/default/android/xring-o3/usr/lib/loa/set-shell-thermal-policy.sh"
mkdir -p "$thermal/thermal_zone32" "$thermal/thermal_zone7"
printf '%s\n' cpu-thermal >"$thermal/thermal_zone32/type"
printf '%s\n' shell-thermal >"$thermal/thermal_zone7/type"
printf '%s\n' 'step_wise power_allocator' >"$thermal/thermal_zone32/available_policies"
printf '%s\n' step_wise >"$thermal/thermal_zone32/policy"
printf '%s\n' step_wise >"$thermal/thermal_zone7/policy"

run_thermal_policy() {
  bash <(sed "s|/sys/class/thermal|$thermal|g" "$thermal_script")
}

printf '%s\n' step_wise >"$thermal/thermal_zone7/available_policies"
run_thermal_policy
[[ $(<"$thermal/thermal_zone7/policy") == "step_wise" ]] ||
  fail "XRING thermal setup must keep the existing governor if power_allocator is unavailable"

printf '%s\n' 'step_wise power_allocator' >"$thermal/thermal_zone7/available_policies"
run_thermal_policy
[[ $(<"$thermal/thermal_zone7/policy") == "power_allocator" &&
   $(<"$thermal/thermal_zone32/policy") == "step_wise" ]] ||
  fail "XRING thermal setup must select shell-thermal by type"
pass "XRING thermal setup only applies a supported governor to shell-thermal"
