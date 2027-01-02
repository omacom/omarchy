#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

if grep -rlE '^(Path[A-Za-z]+|DirectoryNotEmpty)=.*/usr/share/omarchy/migrations' "$ROOT/default/systemd/user" >/dev/null 2>&1; then
  fail "a user unit watches the migration directory again; the notifier must stay login-only"
fi
pass "no unit watches the migration directory, so package updates cannot trigger the notifier"

# Hyprland lives in session.slice/wayland-wm@hyprland.desktop.service. Marking
# any ancestor of that as a kill candidate puts the compositor back in the
# victim pool, which is the crash this whole thing exists to prevent.
oomd_slice="$ROOT/default/systemd/user/app.slice.d/10-oomd.conf"
candidates=$(grep -rlE '^ManagedOOM(MemoryPressure|Swap)=kill' "$ROOT/default/systemd" "$ROOT/etc/systemd" 2>/dev/null || true)
[[ $candidates == "$oomd_slice" ]] ||
  fail "systemd-oomd kill candidacy must be set on app.slice and nowhere else: $candidates"
pass "only user app scopes are systemd-oomd kill candidates"

recover="$ROOT/bin/omarchy-system-login-recover"
tmpdir=$(mktemp -d)
trap 'rm -rf "$tmpdir"' EXIT

mock_bin="$tmpdir/bin"
call_log="$tmpdir/systemctl-calls"
mkdir -p "$mock_bin"

# DM_STATE is the display manager's: active, failed or inactive.
cat >"$mock_bin/systemctl" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$call_log"
case \$1 in
  is-active) [[ \${DM_STATE:-active} == "active" ]] ;;
  is-failed) [[ \${DM_STATE:-active} == "failed" ]] ;;
esac
SH

cat >"$mock_bin/loginctl" <<'SH'
#!/bin/bash
if [[ ${LOGINCTL_FAIL:-0} == "1" ]]; then
  exit 1
fi
printf '%s' "${LOGINCTL_SESSIONS:-}"
SH

chmod +x "$mock_bin/systemctl" "$mock_bin/loginctl"

run_recover() {
  : >"$call_log"
  PATH="$mock_bin:$PATH" "$@" "$recover"
}

run_recover env DM_STATE=active LOGINCTL_SESSIONS=""
grep -Fxq "restart --no-block display-manager.service" "$call_log" ||
  fail "an active display manager with no sessions restarts" "$(<"$call_log")"
pass "an active display manager with no sessions restarts"

run_recover env DM_STATE=failed LOGINCTL_SESSIONS=""
[[ $(grep -v '^is-' "$call_log") == $'reset-failed display-manager.service\nstart --no-block display-manager.service' ]] ||
  fail "a display manager that systemd gave up restarting starts again" "$(<"$call_log")"
pass "a display manager that systemd gave up restarting starts again"

seatless=$'4 1000 viktor - 2199 manager - no -\n'
run_recover env DM_STATE=active LOGINCTL_SESSIONS="$seatless"
grep -Fxq "restart --no-block display-manager.service" "$call_log" ||
  fail "seatless background sessions do not block recovery" "$(<"$call_log")"
pass "seatless background sessions do not block recovery"

seat_session=$'3 1000 viktor seat0 1234 user tty1 no -\n4 1000 viktor - 2199 manager - no -\n'
run_recover env DM_STATE=failed LOGINCTL_SESSIONS="$seat_session"
if grep -q "start" "$call_log"; then
  fail "local seat session skips recovery" "$(<"$call_log")"
fi
pass "local seat session skips recovery"

run_recover env DM_STATE=inactive LOGINCTL_SESSIONS=""
if grep -q "start" "$call_log"; then
  fail "a stopped display manager is left alone" "$(<"$call_log")"
fi
pass "a stopped display manager is left alone"

run_recover env DM_STATE=active LOGINCTL_FAIL=1
if grep -q "start" "$call_log"; then
  fail "failed loginctl query fails closed without restarting" "$(<"$call_log")"
fi
pass "failed loginctl query fails closed without restarting"

btusb_dir="$tmpdir/btusb"
bluetooth_shutdown="$tmpdir/bluetooth-shutdown"
controller_info="$tmpdir/controller-info"
unload_log="$tmpdir/unload-log"
sed "s|/sys/bus/usb/drivers/btusb/|$btusb_dir/|" \
  "$ROOT/bin/omarchy-hw-mt7925-bluetooth-shutdown" >"$bluetooth_shutdown"

printf '#!/bin/bash\ncat "%s"\n' "$controller_info" >"$mock_bin/btmgmt"
printf '#!/bin/bash\nprintf "%%s\\n" "$*" >>"%s"\n' "$unload_log" >"$mock_bin/modprobe"
chmod +x "$mock_bin/btmgmt" "$mock_bin/modprobe"

mkdir -p "$btusb_dir/1-1:1.0/bluetooth/hci0" "$btusb_dir/1-2:1.0/bluetooth/hci1"
printf 'Index list with 1 item\nhci1:\tPrimary controller\n' >"$controller_info"
PATH="$mock_bin:$PATH" bash "$bluetooth_shutdown"
[[ ! -e $unload_log ]] || fail "a second controller must not trigger module removal while hci0 is missing from MGMT"
pass "an uninitialized btusb controller prevents module removal even when another is initialized"

printf 'Index list with 2 items\nhci0:\tPrimary controller\nhci1:\tPrimary controller\n' >"$controller_info"
PATH="$mock_bin:$PATH" bash "$bluetooth_shutdown"
[[ $(<"$unload_log") == "-r btusb btmtk" ]] || fail "initialized controllers still get the normal teardown"
pass "the shutdown hook unloads both modules when all btusb controllers are initialized"

wait_drm_src="$ROOT/bin/omarchy-system-wait-drm"
wait_drm="$tmpdir/omarchy-system-wait-drm"
simplefb_dir="$tmpdir/simple-framebuffer"
dri_dir="$tmpdir/dri"
udev_log="$tmpdir/udevadm-calls"
udev_on_removed="$tmpdir/udev-on-removed"
udev_on_monitor="$tmpdir/udev-on-monitor"

sed \
  -e "s|^SIMPLEFB_DIR=.*|SIMPLEFB_DIR=$simplefb_dir|" \
  -e "s|^DRI_DIR=.*|DRI_DIR=$dri_dir|" \
  "$wait_drm_src" >"$wait_drm"
chmod +x "$wait_drm"

cat >"$mock_bin/udevadm" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$UDEV_LOG"
if [[ $1 == "wait" && $* == *" --removed "* && -x ${UDEV_ON_REMOVED:-} ]]; then
  "$UDEV_ON_REMOVED"
fi
if [[ $1 == "monitor" ]]; then
  if [[ -x ${UDEV_ON_MONITOR:-} ]]; then
    "$UDEV_ON_MONITOR"
  fi
  printf 'UDEV - the event which udev sends out after rule processing\n'
fi
SH
chmod +x "$mock_bin/udevadm"

run_wait_drm() {
  local on_removed="${1:-}"
  : >"$udev_log"
  rm -f "$udev_on_removed"
  if [[ -n $on_removed ]]; then
    cat >"$udev_on_removed" <<SH
#!/bin/bash
$on_removed
SH
    chmod +x "$udev_on_removed"
  fi
  PATH="$mock_bin:$PATH" UDEV_LOG="$udev_log" UDEV_ON_REMOVED="$udev_on_removed" UDEV_ON_MONITOR="$udev_on_monitor" "$wait_drm"
}

# Early KMS: no simpledrm bound, waits directly for existing /dev/dri/card0.
rm -rf "$simplefb_dir" "$dri_dir"
mkdir -p "$simplefb_dir" "$dri_dir"
: >"$dri_dir/card0"
run_wait_drm
[[ $(<"$udev_log") == "wait --timeout=10 --initialized=true $dri_dir/card0" ]] ||
  fail "early-KMS boot waits only for /dev/dri/card0" "$(<"$udev_log")"
pass "early-KMS boot waits only for /dev/dri/card0"

# Late KMS: simpledrm bound, then unbound before real card1 is registered.
rm -rf "$simplefb_dir" "$dri_dir"
mkdir -p "$simplefb_dir/simple-framebuffer.0" "$dri_dir"
: >"$dri_dir/card0"
cat >"$udev_on_monitor" <<SH
#!/bin/bash
: >"$dri_dir/card1"
SH
chmod +x "$udev_on_monitor"
run_wait_drm "rm -rf '$simplefb_dir/simple-framebuffer.0' '$dri_dir/card0'"
expected_handoff=$(printf '%s\n%s\n%s' \
  "wait --timeout=5 --removed $simplefb_dir/simple-framebuffer.0" \
  "monitor --udev --subsystem-match=drm" \
  "wait --timeout=10 --initialized=true $dri_dir/card1")
[[ $(<"$udev_log") == "$expected_handoff" ]] ||
  fail "late-KMS handoff waits for simpledrm removal then card1 initialization" "$(<"$udev_log")"
pass "late-KMS handoff waits for simpledrm removal then card1 initialization"

# Mid-handoff: card1 appears after the initial empty scan.
rm -rf "$simplefb_dir" "$dri_dir"
mkdir -p "$simplefb_dir" "$dri_dir"
run_wait_drm
expected_mid_handoff=$(printf '%s\n%s' \
  "monitor --udev --subsystem-match=drm" \
  "wait --timeout=10 --initialized=true $dri_dir/card1")
[[ $(<"$udev_log") == "$expected_mid_handoff" ]] ||
  fail "mid-handoff empty /dev/dri waits for the card that appears" "$(<"$udev_log")"
pass "mid-handoff empty /dev/dri waits for the card that appears"

# Non-card0 device: waits on the existing card1 instead of timing out on card0.
rm -rf "$simplefb_dir" "$dri_dir"
mkdir -p "$simplefb_dir" "$dri_dir"
: >"$dri_dir/card1"
run_wait_drm
[[ $(<"$udev_log") == "wait --timeout=10 --initialized=true $dri_dir/card1" ]] ||
  fail "waits on existing card1 when card0 is absent" "$(<"$udev_log")"
pass "waits on existing card1 when card0 is absent"

wait_soundwire="$ROOT/bin/omarchy-hw-wait-soundwire"
sdw_dir="$tmpdir/soundwire"
sleep_log="$tmpdir/sleep-calls"

cat >"$mock_bin/sleep" <<SH
#!/bin/bash
printf '%s\n' "\$*" >>"$sleep_log"
/usr/bin/sleep "\$@"
SH
chmod +x "$mock_bin/sleep"

make_sdw_device() {
  local name="$1" status="$2" dev_num="$3" bound="${4:-1}"
  mkdir -p "$sdw_dir/$name"
  printf '%s\n' "$status" >"$sdw_dir/$name/status"
  printf '%s\n' "$dev_num" >"$sdw_dir/$name/device_number"
  if (( bound )); then
    mkdir -p "$sdw_dir/$name/driver"
  else
    rm -rf "$sdw_dir/$name/driver"
  fi
}

: >"$sleep_log"
PATH="$mock_bin:$PATH" OMARCHY_SOUNDWIRE_DEVICES_PATH="$tmpdir/no-soundwire" OMARCHY_SOUNDWIRE_TRIES=5 OMARCHY_SOUNDWIRE_DELAY=0.01 "$wait_soundwire"
[[ ! -s $sleep_log ]] || fail "missing SoundWire bus exits without waiting" "$(<"$sleep_log")"
pass "missing SoundWire bus exits without waiting"

rm -rf "$sdw_dir"
make_sdw_device "sdw:0:0:025d:1321:01:0" "Unattached" "0" 0
: >"$sleep_log"
PATH="$mock_bin:$PATH" OMARCHY_SOUNDWIRE_DEVICES_PATH="$sdw_dir" OMARCHY_SOUNDWIRE_TRIES=5 OMARCHY_SOUNDWIRE_DELAY=0.01 "$wait_soundwire"
[[ ! -s $sleep_log ]] || fail "unbound SoundWire peripheral is skipped without waiting" "$(<"$sleep_log")"
pass "unbound SoundWire peripheral is skipped without waiting"

rm -rf "$sdw_dir"
make_sdw_device "sdw:0:0:025d:1321:01:0" "Attached" "2" 1
make_sdw_device "sdw:0:1:025d:0713:01" "Alert" "1" 1
: >"$sleep_log"
PATH="$mock_bin:$PATH" OMARCHY_SOUNDWIRE_DEVICES_PATH="$sdw_dir" OMARCHY_SOUNDWIRE_TRIES=5 OMARCHY_SOUNDWIRE_DELAY=0.01 "$wait_soundwire"
[[ ! -s $sleep_log ]] || fail "attached and alerting SoundWire peripherals with device numbers return immediately" "$(<"$sleep_log")"
pass "attached and alerting SoundWire peripherals with device numbers return immediately"

rm -rf "$sdw_dir"
make_sdw_device "sdw:0:0:025d:1321:01:1" "Attached" "1" 1
make_sdw_device "sdw:0:0:025d:1321:01:0" "Unattached" "0" 1
: >"$sleep_log"
(
  /usr/bin/sleep 0.05
  printf 'Attached\n' >"$sdw_dir/sdw:0:0:025d:1321:01:0/status"
  printf '2\n' >"$sdw_dir/sdw:0:0:025d:1321:01:0/device_number"
) &
updater_pid=$!
PATH="$mock_bin:$PATH" OMARCHY_SOUNDWIRE_DEVICES_PATH="$sdw_dir" OMARCHY_SOUNDWIRE_TRIES=50 OMARCHY_SOUNDWIRE_DELAY=0.01 "$wait_soundwire"
wait "$updater_pid"
sleeps=$(wc -l <"$sleep_log")
(( sleeps > 0 && sleeps < 49 )) || fail "waits for unattached SoundWire peripheral to enumerate and stops once ready" "sleeps=$sleeps"
pass "waits for unattached SoundWire peripheral to enumerate and stops once ready"

rm -rf "$sdw_dir"
make_sdw_device "sdw:0:0:025d:1321:01:0" "Attached" "0" 1
: >"$sleep_log"
PATH="$mock_bin:$PATH" OMARCHY_SOUNDWIRE_DEVICES_PATH="$sdw_dir" OMARCHY_SOUNDWIRE_TRIES=4 OMARCHY_SOUNDWIRE_DELAY=0.01 "$wait_soundwire"
sleeps=$(wc -l <"$sleep_log")
(( sleeps == 3 )) || fail "attached peripheral without a device number times out cleanly" "sleeps=$sleeps"
pass "attached peripheral without a device number times out cleanly"

wait_camera="$ROOT/bin/omarchy-hw-wait-camera-access"
camera_dt="$tmpdir/camera-dt"
camera_i2c="$tmpdir/camera-i2c"
mkdir -p "$tmpdir/no-media"

cat >"$mock_bin/omarchy-hw-aarch64-qualcomm" <<'SH'
#!/bin/bash
exit 0
SH
chmod +x "$mock_bin/omarchy-hw-aarch64-qualcomm"

make_i2c_client() {
  local client="$1" node="$2" port="$3"
  mkdir -p "$camera_i2c/$client" "$camera_dt/$node"
  if (( port )); then
    mkdir -p "$camera_dt/$node/port"
  fi
  ln -s "$camera_dt/$node" "$camera_i2c/$client/of_node"
}

run_wait_camera() {
  : >"$sleep_log"
  PATH="$mock_bin:$PATH" OMARCHY_MEDIA_DEVICES_PATH="$tmpdir/no-media" OMARCHY_I2C_DEVICES_PATH="$camera_i2c" OMARCHY_CAMERA_ACCESS_TRIES="$1" "$wait_camera"
  sleeps=$(wc -l <"$sleep_log")
}

# Only CCI clients with a port are cameras: a bound camera, a CCI client without
# a port, and a typec mux with ports elsewhere all return without waiting.
rm -rf "$camera_dt" "$camera_i2c"
make_i2c_client 8-0010 soc/cci@ac15000/i2c-bus@1/camera@10 1
mkdir -p "$camera_i2c/8-0010/video4linux/v4l-subdev27"
make_i2c_client 9-0050 soc/cci@ac16000/i2c-bus@0/eeprom@50 0
make_i2c_client 3-0008 soc/geniqup@bc0000/i2c@b8c000/typec-mux@8 1
run_wait_camera 4
(( sleeps == 0 )) || fail "bound CCI camera and non-camera I2C clients return without waiting" "sleeps=$sleeps"
pass "bound CCI camera and non-camera I2C clients return without waiting"

rm -rf "$camera_dt" "$camera_i2c"
make_i2c_client 10-001a soc/cci@ac16000/i2c-bus@1/camera@1a 1
run_wait_camera 4
(( sleeps == 4 )) || fail "CCI camera that never binds times out cleanly" "sleeps=$sleeps"
pass "CCI camera that never binds times out cleanly"

rm -rf "$camera_dt" "$camera_i2c"
make_i2c_client 10-001a soc/cci@ac16000/i2c-bus@1/camera@1a 1
(
  /usr/bin/sleep 0.3
  mkdir -p "$camera_i2c/10-001a/video4linux/v4l-subdev29"
) &
updater_pid=$!
run_wait_camera 50
wait "$updater_pid"
(( sleeps > 0 && sleeps < 49 )) || fail "waits for a CCI camera to get its subdevice and stops once it does" "sleeps=$sleeps"
pass "waits for a CCI camera to get its subdevice and stops once it does"

# NetworkManager-dispatcher must persist and stop after NetworkManager so
# shutdown events do not fail D-Bus activation (NetworkManager #1643).
nm_dropin="$ROOT/etc/systemd/system/NetworkManager-dispatcher.service.d/10-omarchy-persist.conf"
[[ -f $nm_dropin ]] || fail "missing NetworkManager-dispatcher persist drop-in"
nm_root="$tmpdir/nm-dispatcher-root"
mkdir -p "$nm_root/usr/lib/systemd/system" \
  "$nm_root/etc/systemd/system/NetworkManager-dispatcher.service.d" \
  "$nm_root/usr/bin" "$nm_root/usr/lib"
install -m 644 "$nm_dropin" "$nm_root/etc/systemd/system/NetworkManager-dispatcher.service.d/10-omarchy-persist.conf"
printf '#!/bin/sh\nexit 0\n' >"$nm_root/usr/bin/NetworkManager"
printf '#!/bin/sh\nexit 0\n' >"$nm_root/usr/lib/nm-dispatcher"
printf '#!/bin/sh\nexit 0\n' >"$nm_root/usr/bin/dbus-broker-launch"
chmod +x "$nm_root/usr/bin/NetworkManager" "$nm_root/usr/lib/nm-dispatcher" "$nm_root/usr/bin/dbus-broker-launch"
for target in sysinit.target basic.target network.target network-pre.target shutdown.target; do
  printf '[Unit]\nDescription=Fixture %s\nDefaultDependencies=no\n' "$target" >"$nm_root/usr/lib/systemd/system/$target"
done
printf '[Unit]\nDescription=Fixture D-Bus socket\nDefaultDependencies=no\n[Socket]\nListenStream=/run/dbus/system_bus_socket\n' \
  >"$nm_root/usr/lib/systemd/system/dbus.socket"
printf '[Unit]\nDescription=Fixture D-Bus service\nDefaultDependencies=no\n[Service]\nExecStart=/usr/bin/dbus-broker-launch\n' \
  >"$nm_root/usr/lib/systemd/system/dbus.service"
cat >"$nm_root/usr/lib/systemd/system/NetworkManager.service" <<'UNIT'
[Unit]
Description=Network Manager
Wants=network.target
After=network-pre.target dbus.service
Before=network.target
BindsTo=dbus.service

[Service]
Type=dbus
BusName=org.freedesktop.NetworkManager
ExecStart=/usr/bin/NetworkManager --no-daemon
UNIT
cat >"$nm_root/usr/lib/systemd/system/NetworkManager-dispatcher.service" <<'UNIT'
[Unit]
Description=Network Manager Script Dispatcher Service

[Service]
Type=dbus
BusName=org.freedesktop.nm_dispatcher
ExecStart=/usr/lib/nm-dispatcher
NotifyAccess=main
KillMode=process
UNIT
if command -v systemd-analyze >/dev/null; then
  systemd-analyze --root="$nm_root" verify --man=no \
    /usr/lib/systemd/system/NetworkManager-dispatcher.service \
    /usr/lib/systemd/system/NetworkManager.service ||
    fail "systemd-analyze rejected NetworkManager-dispatcher persist drop-in"
fi
grep -Fxq "Before=NetworkManager.service" "$nm_dropin" ||
  fail "NetworkManager-dispatcher drop-in must order before NetworkManager.service"
grep -Fxq "ExecStart=" "$nm_dropin" ||
  fail "NetworkManager-dispatcher drop-in must clear upstream ExecStart before overriding"
grep -Fxq "ExecStart=/usr/lib/nm-dispatcher --persist" "$nm_dropin" ||
  fail "NetworkManager-dispatcher drop-in must run nm-dispatcher with --persist"
pass "NetworkManager-dispatcher persist drop-in passes systemd-analyze verify without ordering cycles"
