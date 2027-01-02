#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command jq

TMPDIR=$(mktemp -d)
trap 'rm -rf "$TMPDIR"' EXIT

# Dismissed devices and locks are user state, so every command here runs on a
# scratch home, never the one of whoever runs the test.
export HOME="$TMPDIR/home"
export XDG_STATE_HOME="$HOME/.local/state"
mkdir -p "$XDG_STATE_HOME"

catalog="$ROOT/default/omarchy/devices.json"
sys="$TMPDIR/sys"
drivers="$TMPDIR/drivers"
stub_bin="$TMPDIR/bin"
mkdir -p "$sys" "$drivers" "$stub_bin"

# pacman answers from a list of installed packages, lpstat from a list of
# queues, so readiness is decided by the test rather than the machine.
INSTALLED="$TMPDIR/installed"
QUEUES="$TMPDIR/queues"
: >"$INSTALLED"
: >"$QUEUES"

cat >"$stub_bin/pacman" <<'SH'
#!/bin/bash
[[ $1 == "-Q" ]] || exit 1
shift
[[ ${1:-} == "--" ]] && shift
for pkg in "$@"; do
  grep -Fxq -- "$pkg" "$INSTALLED" || exit 1
done
SH

cat >"$stub_bin/lpstat" <<'SH'
#!/bin/bash
cat "$QUEUES"
SH

# systemctl answers from lists of enabled and active units.
UNITS_ENABLED="$TMPDIR/units-enabled"
UNITS_ACTIVE="$TMPDIR/units-active"
: >"$UNITS_ENABLED"
: >"$UNITS_ACTIVE"
cat >"$stub_bin/systemctl" <<'SH'
#!/bin/bash
case $1 in
is-enabled) list=$UNITS_ENABLED ;;
is-active) list=$UNITS_ACTIVE ;;
*) exit 1 ;;
esac
grep -Fxq -- "${!#}" "$list"
SH
chmod +x "$stub_bin/systemctl"
export UNITS_ENABLED UNITS_ACTIVE

X86_ARCH="$TMPDIR/x86-arch"
touch "$X86_ARCH"
cat >"$stub_bin/omarchy-hw-x86" <<'SH'
#!/bin/bash
[[ -e $X86_ARCH ]]
SH
# Apps start detached, so only the call that sets LAUNCH_LOG records one: a late
# launch from another case must not land in it.
cat >"$stub_bin/omarchy-launch-app" <<'SH'
#!/bin/bash
if [[ -n ${LAUNCH_LOG:-} ]]; then
  printf '%s\n' "$*" >"$LAUNCH_LOG.tmp"
  mv "$LAUNCH_LOG.tmp" "$LAUNCH_LOG"
fi
SH
FLOCK_LOG="$TMPDIR/flock-log"
CUPS_TEST_LOCK="$TMPDIR/cups.lock"
: >"$FLOCK_LOG"
cat >"$stub_bin/flock" <<'SH'
#!/bin/bash
printf '%s\n' "$*" >>"$FLOCK_LOG"
args=()
for arg in "$@"; do
  if [[ $arg == "/run/lock/omarchy-cups.lock" ]]; then
    args+=("$CUPS_TEST_LOCK")
  else
    args+=("$arg")
  fi
done
exec /usr/bin/flock "${args[@]}"
SH
export X86_ARCH FLOCK_LOG CUPS_TEST_LOCK

chmod +x "$stub_bin/pacman" "$stub_bin/lpstat" "$stub_bin/omarchy-hw-x86" "$stub_bin/omarchy-launch-app" "$stub_bin/flock"

# make_device <name> <vendor> <product> <manufacturer> <product-name> <serial>
#   then interfaces as "class/sub/proto:driver[:interface-name]" (driver - for none)
make_device() {
  local name=$1 vendor=$2 product=$3 manufacturer=$4 product_name=$5 serial=$6 n=0 spec
  shift 6
  local dev="$sys/$name"
  mkdir -p "$dev"
  echo "$vendor" >"$dev/idVendor"
  echo "$product" >"$dev/idProduct"
  echo "00" >"$dev/bDeviceClass"
  [[ -n $manufacturer ]] && echo "$manufacturer" >"$dev/manufacturer"
  [[ -n $product_name ]] && echo "$product_name" >"$dev/product"
  [[ -n $serial ]] && echo "$serial" >"$dev/serial"

  for spec in "$@"; do
    local class=${spec%%:*} rest=${spec#*:} driver intf_name=""
    driver=${rest%%:*}
    [[ $rest == *:* ]] && intf_name=${rest#*:}
    local intf="$dev/$name:1.$((n++))"
    mkdir -p "$intf"
    IFS=/ read -r c s p <<<"$class"
    echo "$c" >"$intf/bInterfaceClass"
    echo "$s" >"$intf/bInterfaceSubClass"
    echo "$p" >"$intf/bInterfaceProtocol"
    [[ -n $intf_name ]] && echo "$intf_name" >"$intf/interface"
    if [[ $driver != "-" ]]; then
      mkdir -p "$drivers/$driver"
      ln -s "$drivers/$driver" "$intf/driver"
    fi
  done
}

detect() {
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$sys" \
  OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$@"
}

device_json() {
  detect "$sys/$1"
}

# The catalog is what every guide reads, so it has to parse and every guide has
# to say something and offer some way forward.
jq -e 'type == "object"' "$catalog" >/dev/null || fail "devices.json parses as an object"
problems=$(jq -r '
  to_entries[]
  | select((.value.title | type) != "string"
      or (.value.summary | type) != "string"
      or ((.value.steps // []) | length) == 0
      or ((.value.url // "https://") | startswith("https://") | not)
      or ((.value.download // "https://") | startswith("https://") | not))
  | .key' "$catalog")
[[ -z $problems ]] || fail "every device guide has a title, summary and steps, and only https links" "$problems"
pass "every device guide has a title, summary and steps, and only https links"

roles_without_guide=$(for role in printer scanner camera iphone smartcard serial displaylink unknown; do
  jq -e --arg role "$role" 'has($role)' "$catalog" >/dev/null || echo "$role"
done)
[[ -z $roles_without_guide ]] || fail "every role the detector reports has a general guide" "$roles_without_guide"
pass "every role the detector reports has a general guide"

# The case behind this: an Epson L380 is not driverless. Its printer interface
# lacks IPP-USB and its scanner sits on a vendor-specific interface no kernel
# driver binds.
make_device 1-1 04b8 1120 EPSON "L380 Series" X33Q "ff/ff/ff:-" "07/01/02:usblp"
epson=$(device_json 1-1)
[[ $(jq -c .roles <<<"$epson") == '["printer","scanner"]' ]] ||
  fail "an Epson multifunction printer is a printer and a scanner" "$epson"
[[ $(jq -c .guides <<<"$epson") == '["printer.04b8","scanner.04b8"]' ]] ||
  fail "an Epson multifunction printer gets the Epson guides" "$epson"
[[ $(jq -r .name <<<"$epson") == "EPSON L380 Series" && $(jq -r .id <<<"$epson") == "04b8:1120" && $(jq -r .key <<<"$epson") == "04b8:1120:X33Q" ]] ||
  fail "a device is named and keyed by what it reports" "$epson"
[[ $(jq -r .ready <<<"$epson") == "false" ]] || fail "a printer with nothing installed is not ready" "$epson"
pass "an Epson multifunction printer is a printer and a scanner with the Epson guides"

printf '%s\n' epson-inkjet-printer-escpr sane simple-scan >"$INSTALLED"
[[ $(device_json 1-1 | jq -r .ready) == "false" ]] ||
  fail "a printer with its driver but no queue is not ready yet"
echo "device for L380: usb://EPSON/L380%20Series?serial=X33Q" >"$QUEUES"
[[ $(device_json 1-1 | jq -r .ready) == "true" ]] ||
  fail "a printer with its driver and a queue for its serial is ready"
echo "device for Other: usb://EPSON/L380%20Series?serial=SOMEONE-ELSE" >"$QUEUES"
[[ $(device_json 1-1 | jq -r .ready) == "false" ]] ||
  fail "a queue for another printer of the same model does not make this one ready"
: >"$INSTALLED"
: >"$QUEUES"
pass "a printer is ready only once its driver is installed and it has a queue of its own"

make_device 1-2 03f0 0001 HP "LaserJet MFP" S1 "07/01/04:-" "ff/ff/ff:-"
hp=$(device_json 1-2)
[[ $(jq -c .guides <<<"$hp") == '["printer.ipp"]' ]] ||
  fail "an IPP-USB printer gets the driverless guide ahead of its vendor's" "$hp"
pass "an IPP-USB printer gets the driverless guide ahead of its vendor's"

make_device 1-3 04f9 0002 Brother "MFC" S2 "07/01/04:-" "ff/ff/ff:-"
[[ $(device_json 1-3 | jq -c .guides) == '["printer.ipp","scanner.ipp"]' ]] ||
  fail "an IPP-USB multifunction printer scans driverless too"
pass "an IPP-USB multifunction printer scans driverless too"

make_device 1-4 046d c52b Logitech "USB Receiver" "" "03/01/01:usbhid" "03/01/02:usbhid"
make_device 1-5 0781 5581 SanDisk Ultra S3 "08/06/50:usb-storage"
make_device 1-6 046d 085c Logitech "C922 Webcam" "" "0e/01/00:uvcvideo" "0e/02/00:uvcvideo" "ff/ff/ff:-"
make_device 1-7 18d1 4ee1 Google Pixel S4 "ff/ff/00:-:MTP"
# WCH also makes keyboard controllers, so its vendor ID alone is not a serial port.
make_device 1-31 1a86 e010 WCH "USB Keyboard" "" "03/01/01:usbhid"
mkdir -p "$sys/usb1"
echo 1d6b >"$sys/usb1/idVendor"
echo 0002 >"$sys/usb1/idProduct"
echo 09 >"$sys/usb1/bDeviceClass"
for quiet in 1-4 1-5 1-6 1-7 1-31 usb1; do
  [[ -z $(device_json "$quiet") ]] || fail "a device that works out of the box is not reported: $quiet" "$(device_json "$quiet")"
done
pass "keyboards, storage, webcams, phones in file-transfer mode and hubs are not reported"

make_device 1-8 05ac 12a8 Apple iPhone S5 "06/01/01:-" "ff/fe/02:-"
[[ $(device_json 1-8 | jq -c .roles) == '["iphone"]' ]] || fail "an iPhone is an iPhone, not a camera"
make_device 1-9 04a9 3218 Canon "EOS" S6 "06/01/01:-"
[[ $(device_json 1-9 | jq -c .roles) == '["camera"]' ]] || fail "a PTP camera is a camera"
make_device 1-10 1a86 7523 "" "USB Serial" "" "ff/01/02:ch341"
[[ $(device_json 1-10 | jq -c .roles) == '["serial"]' ]] || fail "a CH340 adapter is a serial device"
make_device 1-11 2341 0043 Arduino Uno S7 "02/02/01:cdc_acm" "0a/00/00:cdc_acm"
[[ $(device_json 1-11 | jq -c .roles) == '["serial"]' ]] || fail "a CDC ACM board is a serial device"
make_device 1-12 08e6 3437 Gemalto "Card Reader" "" "0b/00/00:-"
[[ $(device_json 1-12 | jq -c .roles) == '["smartcard"]' ]] || fail "a CCID reader is a smart card reader"
make_device 1-13 17e9 6000 DisplayLink Dock S8 "ff/00/00:-" "ff/00/00:-"
[[ $(device_json 1-13 | jq -c .roles) == '["displaylink"]' ]] || fail "a DisplayLink dock is a DisplayLink device"
# The driver alone shows nothing until its service runs, now or from the next boot.
echo displaylink >"$INSTALLED"
[[ $(device_json 1-13 | jq -r .ready) == "false" ]] || fail "a DisplayLink dock whose service is disabled is not ready"
echo displaylink.service >"$UNITS_ENABLED"
[[ $(device_json 1-13 | jq -r .ready) == "true" ]] || fail "a DisplayLink dock with its driver and an enabled service is ready"
: >"$INSTALLED"
[[ $(device_json 1-13 | jq -r .ready) == "false" ]] || fail "a DisplayLink dock without its driver is not ready, whatever its service says"
echo displaylink >"$INSTALLED"
: >"$UNITS_ENABLED"
echo displaylink.service >"$UNITS_ACTIVE"
[[ $(device_json 1-13 | jq -r .ready) == "true" ]] || fail "a DisplayLink service running without being enabled counts"
: >"$INSTALLED"
: >"$UNITS_ACTIVE"
pass "a DisplayLink dock is ready only with its driver installed and its service enabled or running"
make_device 1-14 27c6 538d Goodix "" "" "ff/00/00:-"
[[ -z $(device_json 1-14) ]] || fail "a Goodix fingerprint reader is skipped, not reported as a device without a driver" "$(device_json 1-14)"
make_device 1-29 04f3 0c4b "" "ELAN:ARM-M4" "" "ff/00/00:-"
[[ -z $(device_json 1-29) ]] || fail "an Elan match-on-chip fingerprint reader is skipped" "$(device_json 1-29)"
make_device 1-30 10a5 9800 "" "FPC Sensor Controller" "" "ff/00/00:-"
[[ -z $(device_json 1-30) ]] || fail "a Fingerprint Cards reader is skipped" "$(device_json 1-30)"
make_device 1-27 2808 1234 FocalTech "FT9365 ESS" "" "ff/00/00:-"
[[ -z $(device_json 1-27) ]] || fail "a FocalTech fingerprint reader is skipped" "$(device_json 1-27)"
make_device 1-15 04b8 0142 EPSON "Perfection V600" S9 "ff/ff/ff:-"
[[ $(device_json 1-15 | jq -c .guides) == '["scanner.04b8"]' ]] || fail "a standalone Epson scanner gets the Epson scanner guide"
make_device 1-16 abcd 1234 Acme Widget S10 "ff/00/00:-"
widget=$(device_json 1-16)
[[ $(jq -c .roles <<<"$widget") == '["unknown"]' ]] || fail "a device the kernel bound nothing to is reported as needing a driver" "$widget"
make_device 1-17 abcd 5678 Acme Gadget S11 "ff/00/00:usbfs"
[[ $(device_json 1-17 | jq -c .roles) == '["unknown"]' ]] ||
  fail "an app holding a device through usbfs is not a kernel driver"
pass "phones, cameras, serial boards, smart cards, docks, scanners and driverless devices get their guides while USB fingerprint readers are skipped"

make_device 1-18 2109 0103 VIA "USB Billboard Device" S12 "11/00/00:-"
make_device 1-19 18d1 4ee7 Google Pixel S13 "ff/42/01:-"
make_device 1-20 04e8 6860 SAMSUNG "SAMSUNG_Android" S14 "06/01/01:-:MTP" "ff/42/01:-"
make_device 1-21 1050 0407 Yubico "YubiKey OTP+FIDO+CCID" "" "03/01/01:usbhid" "03/00/00:usbhid" "0b/00/00:-"
make_device 1-22 05ac 8600 Apple iBridge "" "0e/01/01:uvcvideo" "ff/fe/02:-"
make_device 1-23 8087 095a Intel "L850-GL" "" "02/0e/00:cdc_mbim" "0a/00/02:cdc_mbim" "02/02/01:cdc_acm"
for quiet in 1-18 1-19 1-20 1-21 1-22 1-23; do
  [[ -z $(device_json "$quiet") ]] || fail "a device that needs nothing is not reported: $quiet" "$(device_json "$quiet")"
done
mkdir -p "$sys/1-24"
echo 2109 >"$sys/1-24/idVendor"
echo 8884 >"$sys/1-24/idProduct"
echo 11 >"$sys/1-24/bDeviceClass"
[[ -z $(device_json 1-24) ]] || fail "a Billboard device is not reported"
pass "Billboards, phones offering ADB or MTP, YubiKeys, a Mac's T2 bridge and cellular modems are not reported"

make_device 1-25 abcd 9999 "" "-t" "" "ff/00/00:-"
[[ $(device_json 1-25 | jq -r .name) == "t" ]] || fail "a device name cannot start with a dash" "$(device_json 1-25)"
pass "a device name cannot start with a dash"

printf '%s\n' epson-inkjet-printer-escpr sane simple-scan >"$INSTALLED"
make_device 1-26 04b8 1120 EPSON "L380 Series" X33 "ff/ff/ff:-" "07/01/02:usblp"
echo "device for L380: usb://EPSON/L380%20Series?serial=X33Q" >"$QUEUES"
[[ $(device_json 1-26 | jq -r .ready) == "false" ]] || fail "a serial that only starts another printer's does not count as its queue"
echo "device for L380: usb://EPSON/L380%20Series?serial=X33&interface=1" >"$QUEUES"
[[ $(device_json 1-26 | jq -r .ready) == "true" ]] || fail "a queue for the whole serial counts"
printf '%s\n' sane simple-scan >"$INSTALLED"
[[ $(device_json 1-26 | jq -r .ready) == "true" ]] || fail "an existing queue for this serial also covers vendor-installed drivers"
rm -rf "$sys/1-26"
: >"$QUEUES"
pass "a printer's queue must carry its whole serial"

printf '%s\n' epson-inkjet-printer-escpr sane simple-scan >"$INSTALLED"
make_device 1-28 04b8 1120 EPSON "L380 Series" "" "ff/ff/ff:-" "07/01/02:usblp"
echo "device for Other: usb://Brother/HL-L2350DW" >"$QUEUES"
[[ $(device_json 1-28 | jq -r .ready) == "false" ]] || fail "without a serial, another vendor's queue does not satisfy this printer"
echo "device for OtherEpson: usb://EPSON/L3110%20Series" >"$QUEUES"
[[ $(device_json 1-28 | jq -r .ready) == "false" ]] || fail "without a serial, another model's queue does not satisfy this printer"
echo "device for L380: usb://Epson/L380%20Series?interface=1" >"$QUEUES"
[[ $(device_json 1-28 | jq -r .ready) == "true" ]] || fail "without a serial, a queue matching vendor and model counts"
printf '%s\n' sane simple-scan >"$INSTALLED"
[[ $(device_json 1-28 | jq -r .ready) == "true" ]] || fail "without a serial, a matching queue also covers vendor-installed drivers"
rm -rf "$sys/1-28"
: >"$QUEUES"
pass "a printer without a serial matches its queue by vendor and model"

echo pcsclite >"$INSTALLED"
[[ $(device_json 1-12 | jq -r .ready) == "false" ]] || fail "a smart card reader missing ccid is not ready"
[[ $(device_json 1-16 | jq -r .ready) == "false" ]] || fail "a device without a driver is never ready"
: >"$INSTALLED"
pass "readiness needs every package of the guide"

# Setup > Devices lists what still needs something, by name, with the target
# omarchy-setup-device takes.
menu_rows=$(detect --menu)
grep -Fxq $'EPSON L380 Series\t04b8:1120' <<<"$menu_rows" || fail "the devices menu lists a printer that needs a driver" "$menu_rows"
grep -Fq "Logitech" <<<"$menu_rows" && fail "the devices menu leaves out what works"
pass "the devices menu lists connected devices that still need something"

# Driverless/unknown devices are listed under Setup > Devices > Other and never
# announced in the main menu.
other_rows=$(detect --menu-other)
grep -Fxq $'Acme Widget\tabcd:1234' <<<"$other_rows" ||
  fail "an unknown device is listed under Other" "$other_rows"
grep -Fq "Acme Widget" <<<"$menu_rows" && fail "an unknown device is not listed in the main menu"
pass "driverless devices are listed under Other rather than the main menu"

all=$(detect)
[[ $(grep -c . <<<"$all") == "$(jq -s 'length' <<<"$all")" ]] || fail "without arguments, every device prints one JSON line"
grep -q '"04b8:1120' <<<"$all" || fail "without arguments, the bus directory is scanned"
grep -q '1-1:1' <<<"$(jq -r .path <<<"$all")" && fail "interfaces in the bus directory are not reported as devices"
pass "without arguments, every device on the bus is checked once"

# The watcher: a device is announced once, only when it is not ready, and only
# a delivered toast counts.
watch_home="$TMPDIR/watch-home"
NOTIFY_LOG="$TMPDIR/notify-log"
NOTIFY_FAIL="$TMPDIR/notify-fail"
mkdir -p "$watch_home"
: >"$NOTIFY_LOG"

cat >"$stub_bin/omarchy-notification-send" <<'SH'
#!/bin/bash
[[ -e $NOTIFY_FAIL ]] && exit 1
printf '%s\n' "$*" >>"$NOTIFY_LOG"
SH
cat >"$stub_bin/omarchy-notification-wait" <<'SH'
#!/bin/bash
exit 0
SH
# Replays the events in $UDEV_EVENTS (none by default), then ends, so the
# watcher runs its login check and whatever those events start, and waits for
# them.
UDEV_EVENTS="$TMPDIR/udev-events"
: >"$UDEV_EVENTS"
cat >"$stub_bin/udevadm" <<'SH'
#!/bin/bash
cat "$UDEV_EVENTS"
SH
chmod +x "$stub_bin/omarchy-notification-send" "$stub_bin/omarchy-notification-wait" "$stub_bin/udevadm"

run_watch() {
  PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" \
  XDG_STATE_HOME="$watch_home/.local/state" \
  XDG_CONFIG_HOME="$watch_home/.config" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  NOTIFY_LOG="$NOTIFY_LOG" NOTIFY_FAIL="$NOTIFY_FAIL" \
  OMARCHY_USB_DEVICES_PATH="$sys" \
  OMARCHY_DEVICE_CATALOG="$catalog" \
  UDEV_EVENTS="$UDEV_EVENTS" \
  OMARCHY_SYSFS_ROOT="$sys" \
  OMARCHY_DEVICE_SETTLE_SECONDS=0 \
  OMARCHY_DEVICE_REPLUG_SECONDS="${REPLUG_SECONDS:-60}" \
    "$ROOT/bin/omarchy-device-watch"
}

# Only the Epson, so the expected toasts stay readable.
mv "$sys" "$TMPDIR/sys-all"
mkdir -p "$sys"
mv "$TMPDIR/sys-all/1-1" "$sys/"

state="$watch_home/.local/state/omarchy/devices"
age_last_toast() {
  local recent=("$state"/recent-*)
  [[ -e ${recent[0]} ]] || fail "a toast to age was recorded"
  touch -d '2 minutes ago' "${recent[@]}" || fail "the last toast can be aged"
}

touch "$NOTIFY_FAIL"
run_watch
[[ ! -s $NOTIFY_LOG ]] || fail "a failed toast is not logged"
compgen -G "$state/recent-*" >/dev/null &&
  fail "a toast that was never delivered does not hold the next one back"
rm "$NOTIFY_FAIL"

run_watch
expected_notify_body=$(jq -r '.["devices.printerScanner"]' "$ROOT/default/i18n/en/cli.json")
[[ -n $expected_notify_body && $expected_notify_body != "null" ]] || fail "devices.printerScanner exists in default/i18n/en/cli.json"
grep -Fq "EPSON L380 Series $expected_notify_body --exec omarchy-launch-floating-terminal-with-presentation omarchy-setup-device 04b8:1120" "$NOTIFY_LOG" ||
  fail "a printer needing a driver is announced with a click that opens its guide" "$(cat "$NOTIFY_LOG")"
grep -Eq -- "--transient .*--exec " "$NOTIFY_LOG" ||
  fail "a reminder sent at every login is transient, so a restart does not stack copies" "$(cat "$NOTIFY_LOG")"
pass "a device that needs software is announced with a click that opens its guide"

# Until it is set up, it keeps asking: at every login, and every time it is
# plugged in -- though not twice for a loose cable.
age_last_toast
run_watch
[[ $(grep -c . "$NOTIFY_LOG") == 2 ]] || fail "a device that still needs software is announced at every login" "$(cat "$NOTIFY_LOG")"
pass "a device that still needs software is announced at every login"

printf 'ACTION=add\nDEVPATH=/1-1\n\nACTION=bind\nDEVPATH=/1-1\n\n' >"$UDEV_EVENTS"
mv "$sys/1-1" "$TMPDIR/unplugged"
age_last_toast
run_watch
mv "$TMPDIR/unplugged" "$sys/1-1"
[[ $(grep -c . "$NOTIFY_LOG") == 2 ]] || fail "an event for a device already gone announces nothing" "$(cat "$NOTIFY_LOG")"
run_watch
[[ $(grep -c . "$NOTIFY_LOG") == 3 ]] || fail "plugging in a device that still needs software announces it" "$(cat "$NOTIFY_LOG")"
run_watch
[[ $(grep -c . "$NOTIFY_LOG") == 3 ]] || fail "a device replugged within a minute is not announced twice" "$(cat "$NOTIFY_LOG")"
# With no window, the login check and the plug event both announce it.
REPLUG_SECONDS=0 run_watch
[[ $(grep -c . "$NOTIFY_LOG") == 5 ]] || fail "a device replugged later is announced again" "$(cat "$NOTIFY_LOG")"
: >"$UDEV_EVENTS"
pass "plugging in a device that still needs software announces it, once a minute at most"

: >"$NOTIFY_LOG"
age_last_toast
printf '%s\n' epson-inkjet-printer-escpr sane simple-scan >"$INSTALLED"
echo "usb://EPSON/L380%20Series?serial=X33Q" >"$QUEUES"
printf 'ACTION=bind\nDEVPATH=/1-1\n\n' >"$UDEV_EVENTS"
run_watch
: >"$UDEV_EVENTS"
[[ ! -s $NOTIFY_LOG ]] || fail "a device that is already set up is not announced" "$(cat "$NOTIFY_LOG")"
pass "a device that is already set up is not announced, at login or when plugged in"

: >"$NOTIFY_LOG"
: >"$INSTALLED"
: >"$QUEUES"
mv "$sys" "$TMPDIR/sys-epson"
mkdir -p "$sys"
cp -r "$TMPDIR/sys-all/1-16" "$sys/"
cp -r "$TMPDIR/sys-all/1-14" "$sys/"
rm -f "$state"/recent-*
run_watch
rm -rf "$sys"
mv "$TMPDIR/sys-epson" "$sys"
[[ ! -s $NOTIFY_LOG ]] || fail "unknown devices and USB fingerprint readers are never announced" "$(cat "$NOTIFY_LOG")"
pass "unknown devices and USB fingerprint readers are never announced"

# The guide itself, with gum answering for the user: it names the device, numbers
# each guide's steps, lists every option it can install, and offers both halves
# of a printer that scans in one menu.
GUM_LOG="$TMPDIR/gum-log"
GUM_ANSWERS="$TMPDIR/gum-answers"
GUM_CONFIRM="$TMPDIR/gum-confirm"
: >"$GUM_LOG"
: >"$GUM_ANSWERS"
cat >"$stub_bin/gum" <<'SH'
#!/bin/bash
# choose answers from $GUM_ANSWERS line by line, then "Done"; confirm says yes
# while $GUM_CONFIRM exists.
case $1 in
style) shift; while [[ $1 == --* ]]; do [[ $1 == "--bold" ]] && shift || shift 2; done; printf '%s\n' "$@" ;;
choose)
  shift
  [[ $1 == "--header" ]] && shift 2
  printf '%s\n' "$@" >>"$GUM_LOG"
  answer=Done
  if [[ -s $GUM_ANSWERS ]]; then
    answer=$(head -n 1 "$GUM_ANSWERS")
    sed -i 1d "$GUM_ANSWERS"
  fi
  echo "$answer"
  ;;
confirm) [[ -e $GUM_CONFIRM ]] ;;
esac
SH
chmod +x "$stub_bin/gum"
: >"$INSTALLED"
: >"$QUEUES"

guide=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  OMARCHY_USB_DEVICES_PATH="$sys" \
  OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120)
for expected in "EPSON L380 Series" "USB 04b8:1120" "Epson printer" "Epson scanner" "1. Choose Install and set up" "2. If it can't match" "Epson ESC/P-R driver (AUR)" "Gutenprint (the package repositories)" "Download the driver from Epson" "SANE and Document Scanner (the package repositories)"; do
  grep -Fq -- "$expected" <<<"$guide" || fail "the device guide shows: $expected" "$guide"
done
for expected in "Install and set up" "Open Print Settings" "Open Document Scanner" "Don't remind me" "Done"; do
  grep -Fxq -- "$expected" "$GUM_LOG" || fail "the device guide offers: $expected" "$(cat "$GUM_LOG")"
done
pass "the device guide shows every guide for the device and one menu for all of them"

: >"$GUM_LOG"
general=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  OMARCHY_USB_DEVICES_PATH="$TMPDIR/no-devices" \
  OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" printer)
grep -Fq "Printers made in the last ten years" <<<"$general" ||
  fail "with no printer connected, Setup > Devices > Printer shows the general printer guide" "$general"
pass "with no printer connected, the general printer guide is shown"

status=0
(
  cd "$TMPDIR"
  PATH="$stub_bin:$ROOT/bin:$PATH" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" '$(touch pwned)' >/dev/null 2>&1
) || status=$?
((status == 1)) || fail "the guide refuses an argument that is neither a role nor a device id"
[[ ! -e $TMPDIR/pwned ]] || fail "the guide never evaluates its argument"
pass "the guide refuses an argument that is neither a role nor a device id"

# Connected lists only devices that still need something.
: >"$GUM_LOG"
printf '%s\n' epson-inkjet-printer-escpr sane simple-scan >"$INSTALLED"
echo "usb://EPSON/L380%20Series?serial=X33Q" >"$QUEUES"
connected=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  OMARCHY_USB_DEVICES_PATH="$sys" \
  OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device")
grep -Fq "Every connected device works" <<<"$connected" ||
  fail "Connected leaves out a device that is already set up" "$connected"
pass "Connected leaves out a device that is already set up"

# Install and set up: a choice for each half, every time, then one summary and
# one confirmation, then the driver, the app to use it, and the CUPS queue.
INSTALL_LOG="$TMPDIR/install-log"
: >"$INSTALL_LOG"
: >"$INSTALLED"
: >"$QUEUES"
for cmd in omarchy-pkg-add omarchy-pkg-aur-add lpadmin udevadm-real; do
  cat >"$stub_bin/$cmd" <<SH
#!/bin/bash
echo "$cmd \$*" >>"\$INSTALL_LOG"
SH
  chmod +x "$stub_bin/$cmd"
done
cat >"$stub_bin/sudo" <<'SH'
#!/bin/bash
export OMARCHY_TEST_IN_SUDO=1
[[ -n ${SUDO_DRAINS_STDIN:-} ]] && cat >/dev/null
[[ $1 == "udevadm" ]] && { shift; exec udevadm-real "$@"; }
exec "$@"
SH
cat >"$stub_bin/lpinfo" <<'SH'
#!/bin/bash
case $* in
*-v*)
  echo "direct usb://EPSON/L380%20Series?serial=X33QZ&interface=1"
  echo "direct usb://EPSON/L380%20Series?serial=X33Q&interface=1"
  ;;
*-m*)
  echo "gutenprint.5.3://escp2-l375/expert Epson L375 - CUPS+Gutenprint v5.3.5"
  echo "gutenprint.5.3://escp2-l380/expert Epson L380 - CUPS+Gutenprint v5.3.5"
  echo "lsb/usr/epson-inkjet-printer-escpr/Epson-L380_Series-epson-escpr-en.ppd Epson L380 Series, Epson Inkjet Printer Driver (ESC/P-R) for Linux"
  ;;
esac
SH
chmod +x "$stub_bin/sudo" "$stub_bin/lpinfo"

printf '%s\n' "Install and set up" "Epson ESC/P-R driver (AUR)" "SANE and Document Scanner (the package repositories)" \
  "1. Epson L380 Series, Epson Inkjet Printer Driver (ESC/P-R) for Linux" >"$GUM_ANSWERS"
touch "$GUM_CONFIRM"
: >"$GUM_LOG"
installing=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$sys" \
  OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 2>&1)
grep -Fxq "Skip" "$GUM_LOG" || fail "every option list offers Skip" "$(cat "$GUM_LOG")"
grep -Fq "From the AUR, built from community-maintained recipes: epson-inkjet-printer-escpr" <<<"$installing" ||
  fail "the summary says what comes from the AUR before anything is installed" "$installing"
expected_log="omarchy-pkg-add sane simple-scan
omarchy-pkg-aur-add epson-inkjet-printer-escpr
lpadmin -p EPSON_L380_Series -E -v usb://EPSON/L380%20Series?serial=X33Q&interface=1 -m lsb/usr/epson-inkjet-printer-escpr/Epson-L380_Series-epson-escpr-en.ppd"
[[ $(grep -v '^udevadm-real\|^lpadmin -d' "$INSTALL_LOG") == "$expected_log" ]] ||
  fail "installing a printer that scans brings in the driver, Document Scanner and the printer's queue" "$(cat "$INSTALL_LOG")"
grep -Fq "udevadm-real trigger --action=add --settle $sys/1-1" "$INSTALL_LOG" ||
  fail "the scanner can be used without unplugging it" "$(cat "$INSTALL_LOG")"
grep -Fxq "2. Epson L380 - CUPS+Gutenprint v5.3.5" "$GUM_LOG" ||
  fail "every installed driver that names the model is offered, the chosen option's first" "$(cat "$GUM_LOG")"
pass "Install and set up asks for each half, then installs the driver, the app and the printer's queue"

# A second L380 already has the plain queue name: this one gets its own queue
# instead of taking that one over.
: >"$INSTALL_LOG"
echo "device for EPSON_L380_Series: usb://EPSON/L380%20Series?serial=OTHER&interface=1" >"$QUEUES"
printf '%s\n' "Install and set up" "Epson ESC/P-R driver (AUR)" "Skip" \
  "1. Epson L380 Series, Epson Inkjet Printer Driver (ESC/P-R) for Linux" >"$GUM_ANSWERS"
PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$sys" \
  OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 >/dev/null 2>&1
grep -Fq "lpadmin -p EPSON_L380_Series_X33Q -E" "$INSTALL_LOG" ||
  fail "a second printer of the same model gets a queue of its own" "$(cat "$INSTALL_LOG")"
grep -q "lpadmin -p EPSON_L380_Series " "$INSTALL_LOG" &&
  fail "another printer's queue is left alone" "$(cat "$INSTALL_LOG")"
: >"$QUEUES"
pass "a second printer of the same model gets a queue of its own"

# An HP that scans over IPP-USB is offered the driverless guide only, so
# choosing its scanning option has to bring in the scanner software too.
: >"$INSTALL_LOG"
printf '%s\n' "Install and set up" \
  "Driverless printing and scanning with ipp-usb, sane-airscan and Document Scanner, for a printer that scans (the package repositories)" >"$GUM_ANSWERS"
PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$TMPDIR/sys-all" \
  OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 03f0:0001 >/dev/null 2>&1
grep -Fxq "omarchy-pkg-add ipp-usb sane-airscan simple-scan" "$INSTALL_LOG" ||
  fail "an HP that scans over IPP-USB gets its scanner software from the driverless guide" "$(cat "$INSTALL_LOG")"
pass "an HP that scans over IPP-USB gets its scanner software from the driverless guide"

# Two printers of the same model are two rows, and each opens itself.
: >"$GUM_LOG"
twin_sys=$sys
sys="$TMPDIR/twins"
make_device 1-1 abcd 1234 Acme Widget S1 "ff/00/00:-"
make_device 1-2 abcd 1234 Acme Widget S2 "ff/00/00:-"
sys=$twin_sys
printf '%s\n' "2. Acme Widget  (abcd:1234:S2)" >"$GUM_ANSWERS"
twins=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  OMARCHY_USB_DEVICES_PATH="$TMPDIR/twins" \
  OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device")
grep -Fq "serial S2" <<<"$twins" || fail "the device picked is the one opened" "$twins"
pass "two devices of the same model can each be picked"

# Epson Scan 2, once chosen, is offered next to Document Scanner.
: >"$GUM_LOG"
: >"$GUM_ANSWERS"
printf '%s\n' epsonscan2 >"$INSTALLED"
PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  OMARCHY_USB_DEVICES_PATH="$sys" \
  OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 >/dev/null
grep -Fxq "Open Epson Scan 2" "$GUM_LOG" || fail "the app of the installed option is offered" "$(cat "$GUM_LOG")"
: >"$INSTALLED"
pass "the app of the installed option is offered"

: >"$INSTALL_LOG"
rm "$GUM_CONFIRM"
printf '%s\n' "Install and set up" "Gutenprint (the package repositories)" "Skip" >"$GUM_ANSWERS"
PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$sys" \
  OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 >/dev/null 2>&1
[[ ! -s $INSTALL_LOG ]] || fail "nothing is installed when the summary is declined" "$(cat "$INSTALL_LOG")"
pass "nothing is installed when the summary is declined"

# Choosing "Don't remind me" suppresses both notifications and --menu rows.
: >"$GUM_LOG"
: >"$NOTIFY_LOG"
printf '%s\n' "Don't remind me" >"$GUM_ANSWERS"
PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  OMARCHY_USB_DEVICES_PATH="$sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 >/dev/null
rm -f "$state"/recent-*
run_watch
[[ ! -s $NOTIFY_LOG ]] || fail "a dismissed device is not announced" "$(cat "$NOTIFY_LOG")"
dismissed_menu=$(HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" detect --menu)
[[ -z $dismissed_menu ]] || fail "a dismissed device is omitted from --menu" "$dismissed_menu"
dismissed_other=$(HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" detect --menu-other)
grep -Fxq $'EPSON L380 Series\t04b8:1120' <<<"$dismissed_other" || fail "a dismissed device moves to --menu-other so it can be re-enabled" "$dismissed_other"
rm -f "$state"/dismissed-*
pass "Don't remind me silences a device in notifications and moves it from --menu to --menu-other"

# Quiet guides (announce: false, e.g. unknown) never offer Don't remind me.
: >"$GUM_LOG"
: >"$GUM_ANSWERS"
PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  OMARCHY_USB_DEVICES_PATH="$TMPDIR/sys-all" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" abcd:1234 >/dev/null
grep -Fxq "Don't remind me" "$GUM_LOG" && fail "quiet guides never offer Don't remind me" "$(cat "$GUM_LOG")"
pass "quiet guides (announce: false) never offer Don't remind me"

# x86_64-only options (epsonscan2) are hidden on non-x86 architectures.
rm -f "$X86_ARCH"
: >"$GUM_ANSWERS"
arm_guide=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  OMARCHY_USB_DEVICES_PATH="$sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120)
grep -Fq "epsonscan2" <<<"$arm_guide" && fail "x86_64-only options are hidden on non-x86" "$arm_guide"
grep -Fq "Epson Scan 2, x86_64 only" <<<"$arm_guide" && fail "x86_64-only option labels are hidden on non-x86" "$arm_guide"
touch "$X86_ARCH"
pass "x86_64-only AUR options are filtered out on non-x86 architectures"

# A failing lpstat opens Print Settings instead of overwriting an existing queue.
: >"$INSTALL_LOG"
cat >"$stub_bin/lpstat" <<'SH'
#!/bin/bash
echo "lpstat: Bad file descriptor" >&2
exit 1
SH
chmod +x "$stub_bin/lpstat"
touch "$GUM_CONFIRM"
printf '%s\n' "Install and set up" "Epson ESC/P-R driver (AUR)" "Skip" \
  "1. Epson L380 Series, Epson Inkjet Printer Driver (ESC/P-R) for Linux" >"$GUM_ANSWERS"
lpstat_err=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 2>&1)
grep -Fq "Couldn't read existing CUPS queues" <<<"$lpstat_err" || fail "a failed lpstat falls back to Print Settings" "$lpstat_err"
grep -q "^lpadmin " "$INSTALL_LOG" && fail "a failed lpstat never runs lpadmin" "$(cat "$INSTALL_LOG")"
pass "a failed lpstat falls back to Print Settings instead of overwriting queues"

# Restore lpstat stub that also checks C-locale pinning and handles empty CUPS (exit 1).
cat >"$stub_bin/lpstat" <<'SH'
#!/bin/bash
if [[ ${LC_MESSAGES:-} != "C" || ${LC_ALL:-} != "C" || ${LANGUAGE:-} != "C" ]]; then
  echo "lpstat: Gerät für EPSON_L380_Series: translated-unexpected"
  exit 0
fi
if [[ ${1:-} == "-d" ]]; then
  echo "no system default destination"
  exit 0
fi
if [[ -e ${LPSTAT_EMPTY_EXIT1:-} ]]; then
  echo "lpstat: No destinations added." >&2
  exit 1
fi
cat "$QUEUES"
SH
chmod +x "$stub_bin/lpstat"

# Case-insensitive queue collision on base name (under exported LC_MESSAGES=de_DE.UTF-8)
# leaves the lowercase queue alone and creates the _<serial> queue instead.
: >"$INSTALL_LOG"
echo "device for epson_l380_series: usb://EPSON/L380%20Series?serial=OTHER&interface=1" >"$QUEUES"
printf '%s\n' "Install and set up" "Epson ESC/P-R driver (AUR)" "Skip" \
  "1. Epson L380 Series, Epson Inkjet Printer Driver (ESC/P-R) for Linux" >"$GUM_ANSWERS"
PATH="$stub_bin:$ROOT/bin:$PATH" \
  LC_MESSAGES=de_DE.UTF-8 \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 >/dev/null 2>&1
grep -Fq "lpadmin -p EPSON_L380_Series_X33Q -E" "$INSTALL_LOG" ||
  fail "case-insensitive base queue match picks _<serial> queue" "$(cat "$INSTALL_LOG")"
grep -q "lpadmin -p EPSON_L380_Series " "$INSTALL_LOG" &&
  fail "case-insensitive base queue match never modifies existing lowercase queue" "$(cat "$INSTALL_LOG")"
pass "case-insensitive base queue match protects existing queue even with LC_MESSAGES=de_DE.UTF-8"

# Case-insensitive collision on _<serial> queue too falls back to Print Settings.
: >"$INSTALL_LOG"
printf '%s\n' \
  "device for epson_l380_series: usb://EPSON/L380%20Series?serial=OTHER1&interface=1" \
  "device for epson_l380_series_x33q: usb://EPSON/L380%20Series?serial=OTHER2&interface=1" >"$QUEUES"
printf '%s\n' "Install and set up" "Epson ESC/P-R driver (AUR)" "Skip" \
  "1. Epson L380 Series, Epson Inkjet Printer Driver (ESC/P-R) for Linux" >"$GUM_ANSWERS"
ci_serial_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  LC_MESSAGES=de_DE.UTF-8 \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 2>&1)
grep -Fq "already belongs to another printer" <<<"$ci_serial_out" ||
  fail "case-insensitive _<serial> collision falls back to Print Settings" "$ci_serial_out"
grep -q "^lpadmin " "$INSTALL_LOG" &&
  fail "case-insensitive _<serial> collision never runs lpadmin" "$(cat "$INSTALL_LOG")"
pass "case-insensitive _<serial> queue match protects existing queue and falls back to Print Settings"

# First-printer path: healthy CUPS with no queues exits 1 ("No destinations added."),
# yet setup still creates and sets the default queue.
: >"$INSTALL_LOG"
: >"$QUEUES"
LPSTAT_EMPTY_EXIT1="$TMPDIR/empty-exit1"
touch "$LPSTAT_EMPTY_EXIT1"
printf '%s\n' "Install and set up" "Epson ESC/P-R driver (AUR)" "Skip" \
  "1. Epson L380 Series, Epson Inkjet Printer Driver (ESC/P-R) for Linux" >"$GUM_ANSWERS"
PATH="$stub_bin:$ROOT/bin:$PATH" \
  LC_MESSAGES=de_DE.UTF-8 LPSTAT_EMPTY_EXIT1="$LPSTAT_EMPTY_EXIT1" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 >/dev/null 2>&1
grep -Fq "lpadmin -p EPSON_L380_Series -E -v usb://EPSON/L380%20Series?serial=X33Q&interface=1" "$INSTALL_LOG" ||
  fail "first-printer path runs lpadmin when lpstat exits 1 with No destinations added" "$(cat "$INSTALL_LOG")"
grep -Fq "lpadmin -d EPSON_L380_Series" "$INSTALL_LOG" ||
  fail "first-printer path sets the new queue as default" "$(cat "$INSTALL_LOG")"
rm -f "$LPSTAT_EMPTY_EXIT1"
pass "first-printer path handles lpstat exit 1 ('No destinations added.') and configures the default queue"

# Root-context CUPS inspection under shared lock: lpstat runs via sudo with
# CUPS_SERVER cleared and C-locale ASCII case-folding (even under tr_TR.UTF-8
# with uppercase I in the queue name).
cat >"$stub_bin/lpstat" <<'SH'
#!/bin/bash
if [[ ${OMARCHY_TEST_IN_SUDO:-0} != "1" ]]; then
  echo "lpstat: must run under sudo to inspect the same scheduler as lpadmin" >&2
  exit 1
fi
if [[ -n ${CUPS_SERVER:-} ]]; then
  echo "lpstat: CUPS_SERVER must be unset for local root scheduler" >&2
  exit 1
fi
if [[ ${LC_MESSAGES:-} != "C" || ${LC_ALL:-} != "C" || ${LANGUAGE:-} != "C" ]]; then
  echo "lpstat: locale not pinned to C" >&2
  exit 1
fi
if [[ ${1:-} == "-d" ]]; then
  echo "no system default destination"
  exit 0
fi
cat "$QUEUES"
SH
chmod +x "$stub_bin/lpstat"

: >"$INSTALL_LOG"
: >"$FLOCK_LOG"
rm -f "$CUPS_TEST_LOCK"
turk_sys="$TMPDIR/turk-sys"
mkdir -p "$turk_sys"
saved_sys=$sys
sys=$turk_sys
make_device 1-1 04b8 1120 EPSON "L380 SERIES" X33Q "ff/ff/ff:-" "07/01/02:usblp"
sys=$saved_sys
echo "device for epson_l380_series: usb://EPSON/L380%20Series?serial=OTHER&interface=1" >"$QUEUES"
printf '%s\n' "Install and set up" "Epson ESC/P-R driver (AUR)" "Skip" \
  "1. Epson L380 Series, Epson Inkjet Printer Driver (ESC/P-R) for Linux" >"$GUM_ANSWERS"
PATH="$stub_bin:$ROOT/bin:$PATH" \
  CUPS_SERVER="remote.cups.invalid:631" LC_ALL=tr_TR.UTF-8 \
  OMARCHY_CUPS_LOCK_FILE="$TMPDIR/evil.lock" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$turk_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 >/dev/null 2>&1
[[ -f $CUPS_TEST_LOCK ]] || fail "shared CUPS lock file is acquired via sudo flock"
grep -Fq "/run/lock/omarchy-cups.lock" "$FLOCK_LOG" ||
  fail "root flock uses fixed /run/lock/omarchy-cups.lock path" "$(cat "$FLOCK_LOG")"
[[ ! -e $TMPDIR/evil.lock ]] ||
  fail "OMARCHY_CUPS_LOCK_FILE from user env never reaches root flock"
grep -Fq "lpadmin -p EPSON_L380_SERIES_X33Q -E" "$INSTALL_LOG" ||
  fail "root-context ASCII case-folding protects lowercase queue even under tr_TR.UTF-8 and CUPS_SERVER" "$(cat "$INSTALL_LOG")"
grep -q "lpadmin -p EPSON_L380_SERIES " "$INSTALL_LOG" &&
  fail "root-context ASCII case-folding never modifies existing lowercase queue" "$(cat "$INSTALL_LOG")"
pass "CUPS queue inspection and write share a root flock with CUPS_SERVER unset and ASCII case-folding"

# Placeholder / ambiguous USB serials: mismatched make/model or multiple
# matching URIs fall back to Print Settings instead of configuring a guess.
cat >"$stub_bin/lpinfo" <<'SH'
#!/bin/bash
case $* in
*-v*)
  echo "direct usb://OtherVendor/OtherModel?serial=X33Q&interface=1"
  ;;
*-m*)
  echo "lsb/usr/epson-inkjet-printer-escpr/Epson-L380_Series-epson-escpr-en.ppd Epson L380 Series, Epson Inkjet Printer Driver (ESC/P-R) for Linux"
  ;;
esac
SH
chmod +x "$stub_bin/lpinfo"
: >"$INSTALL_LOG"
: >"$QUEUES"
printf '%s\n' "Install and set up" "Epson ESC/P-R driver (AUR)" "Skip" >"$GUM_ANSWERS"
launch_log="$TMPDIR/launch-log"
mismatch_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" LAUNCH_LOG="$launch_log" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 2>&1)
grep -Fq "Opening Print Settings" <<<"$mismatch_out" ||
  fail "a USB URI with another make/model falls back to Print Settings" "$mismatch_out"
# The app starts detached, so give a busy machine time to get there.
for ((i = 0; i < 100; i++)); do
  [[ -e $launch_log ]] && break
  sleep 0.1
done
[[ -e $launch_log && $(<"$launch_log") == "-- bash -c system-config-printer" ]] ||
  fail "Print Settings opens through omarchy-launch-app"
grep -q "^lpadmin " "$INSTALL_LOG" &&
  fail "a mismatched make/model URI never runs lpadmin" "$(cat "$INSTALL_LOG")"

cat >"$stub_bin/lpinfo" <<'SH'
#!/bin/bash
case $* in
*-v*)
  echo "direct usb://EPSON/L380%20Series?serial=X33Q&interface=1"
  echo "direct usb://EPSON/L380%20Series?serial=X33Q&interface=2"
  ;;
*-m*)
  echo "lsb/usr/epson-inkjet-printer-escpr/Epson-L380_Series-epson-escpr-en.ppd Epson L380 Series, Epson Inkjet Printer Driver (ESC/P-R) for Linux"
  ;;
esac
SH
chmod +x "$stub_bin/lpinfo"
: >"$INSTALL_LOG"
printf '%s\n' "Install and set up" "Epson ESC/P-R driver (AUR)" "Skip" >"$GUM_ANSWERS"
dup_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 2>&1)
grep -Fq "Opening Print Settings" <<<"$dup_out" ||
  fail "multiple matching USB URIs fall back to Print Settings" "$dup_out"
grep -q "^lpadmin " "$INSTALL_LOG" &&
  fail "multiple matching USB URIs never run lpadmin" "$(cat "$INSTALL_LOG")"
pass "USB URI matching requires make/model agreement and a single unique match"

# HP USB printers: CUPS maps Hewlett-Packard -> HP and strips the leading maker
# word from the model (and preserves literal '+' in URI paths). Both setup and
# serial-less readiness in omarchy-device-detect match like with like, including
# via sysfs ieee1284_id when present.
hp_sys="$TMPDIR/hp-sys"
mkdir -p "$hp_sys"
saved_sys=$sys
sys=$hp_sys
make_device 1-1 03f0 002a "Hewlett-Packard" "HP LaserJet Professional P1102" "000000000Q801234" "07/01/02:usblp"
make_device 1-2 03f0 002b "Hewlett-Packard" "HP LaserJet Professional P1102" "" "07/01/02:usblp"
make_device 1-3 03f0 002c "Hewlett-Packard" "USB Printing Support" "" "07/01/02:usblp"
printf 'MFG:Hewlett-Packard;MDL:HP DeskJet 2700+;CLS:PRINTER;\n' >"$hp_sys/1-3/1-3:1.0/ieee1284_id"
sys=$saved_sys

cat >"$stub_bin/lpinfo" <<'SH'
#!/bin/bash
case $* in
*-v*)
  echo "direct usb://HP/LaserJet%20Professional%20P1102?serial=000000000Q801234"
  ;;
*-m*)
  echo "drv:///hp/hpcups.drv/hp-laserjet_professional_p1102.ppd HP LaserJet Professional P1102, hpcups 3.24"
  ;;
esac
SH
chmod +x "$stub_bin/lpinfo"
: >"$INSTALL_LOG"
: >"$QUEUES"
printf '%s\n' "Install and set up" "HPLIP (the package repositories)" >"$GUM_ANSWERS"
hp_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$hp_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 03f0:002a 2>&1)
grep -Fq "lpadmin -p Hewlett-Packard_HP_LaserJet_Professional_P1102 -E -v usb://HP/LaserJet%20Professional%20P1102?serial=000000000Q801234" "$INSTALL_LOG" ||
  fail "HP USB printer matches normalized CUPS usb://HP/... URI" "$(cat "$INSTALL_LOG") / $hp_out"
grep -Fq "is ready to print." <<<"$hp_out" ||
  fail "HP USB printer setup completes cleanly" "$hp_out"

# Serial-less HP readiness in omarchy-device-detect (both normalized USB strings
# and ieee1284_id with literal '+' in model name).
cat >"$stub_bin/lpstat" <<'SH'
#!/bin/bash
if [[ ${LC_MESSAGES:-} != "C" || ${LC_ALL:-} != "C" || ${LANGUAGE:-} != "C" ]]; then
  exit 1
fi
cat "$QUEUES"
SH
chmod +x "$stub_bin/lpstat"
printf '%s\n' \
  "device for HP_P1102: usb://HP/LaserJet%20Professional%20P1102" \
  "device for HP_2700: usb://HP/DeskJet%202700+" >"$QUEUES"
hp_detect_p1102=$(PATH="$stub_bin:$ROOT/bin:$PATH" INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$hp_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$hp_sys/1-2")
[[ $(jq -r .ready <<<"$hp_detect_p1102") == "true" ]] ||
  fail "serial-less HP printer matches normalized usb://HP/LaserJet%20Professional%20P1102 queue" "$hp_detect_p1102"
hp_detect_2700=$(PATH="$stub_bin:$ROOT/bin:$PATH" INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$hp_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$hp_sys/1-3")
[[ $(jq -r .ready <<<"$hp_detect_2700") == "true" ]] ||
  fail "serial-less printer matches ieee1284_id MFG/MDL with literal '+' in model name" "$hp_detect_2700"
pass "HP USB setup and serial-less readiness normalize Hewlett-Packard/HP and honor ieee1284_id"

# Duplicate identical connected printers sharing a placeholder vendor:product:serial
# fall back to Print Settings even when lpinfo returns one matching URI.
dup_usb_sys="$TMPDIR/dup-usb-sys"
mkdir -p "$dup_usb_sys"
saved_sys=$sys
sys=$dup_usb_sys
make_device 1-1 03f0 002a "Hewlett-Packard" "HP LaserJet Professional P1102" "000000000Q801234" "07/01/02:usblp"
make_device 1-2 03f0 002a "Hewlett-Packard" "HP LaserJet Professional P1102" "000000000Q801234" "07/01/02:usblp"
sys=$saved_sys
: >"$INSTALL_LOG"
: >"$QUEUES"
printf '%s\n' \
  "1. Hewlett-Packard HP LaserJet Professional P1102  (03f0:002a:000000000Q801234)" \
  "Install and set up" \
  "HPLIP (the package repositories)" >"$GUM_ANSWERS"
dup_usb_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$dup_usb_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 03f0:002a 2>&1)
grep -Fq "Opening Print Settings" <<<"$dup_usb_out" ||
  fail "two identical printers with the same placeholder serial fall back to Print Settings" "$dup_usb_out"
grep -q "^lpadmin " "$INSTALL_LOG" &&
  fail "two identical printers with the same placeholder serial never run lpadmin" "$(cat "$INSTALL_LOG")"
pass "two identical printers sharing a placeholder serial fall back to Print Settings"

# A failing lpstat -d must not overwrite an existing system default printer.
cat >"$stub_bin/lpstat" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-d" ]]; then
  echo "lpstat: Transport endpoint is not connected" >&2
  exit 1
fi
cat "$QUEUES"
SH
chmod +x "$stub_bin/lpstat"
: >"$INSTALL_LOG"
: >"$QUEUES"
printf '%s\n' "Install and set up" "HPLIP (the package repositories)" >"$GUM_ANSWERS"
lpstat_d_fail_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$hp_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 03f0:002a 2>&1)
grep -Fq "lpadmin -p Hewlett-Packard_HP_LaserJet_Professional_P1102 -E" "$INSTALL_LOG" ||
  fail "queue creation succeeds even when lpstat -d fails" "$(cat "$INSTALL_LOG")"
grep -q "^lpadmin -d " "$INSTALL_LOG" &&
  fail "a failing lpstat -d never runs lpadmin -d" "$(cat "$INSTALL_LOG")"
grep -Fq "could not check the system default printer" <<<"$lpstat_d_fail_out" ||
  fail "a failing lpstat -d reports that default check failed" "$lpstat_d_fail_out"
pass "a failing lpstat -d leaves the existing system default printer untouched"

# A failing lpadmin -d is reported clearly instead of claiming the printer is ready.
cat >"$stub_bin/lpstat" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-d" ]]; then
  echo "no system default destination"
  exit 0
fi
cat "$QUEUES"
SH
cat >"$stub_bin/lpadmin" <<'SH'
#!/bin/bash
echo "lpadmin $*" >>"$INSTALL_LOG"
[[ ${1:-} == "-d" ]] && exit 1
exit 0
SH
chmod +x "$stub_bin/lpstat" "$stub_bin/lpadmin"
: >"$INSTALL_LOG"
: >"$QUEUES"
printf '%s\n' "Install and set up" "HPLIP (the package repositories)" >"$GUM_ANSWERS"
lpadmin_d_fail_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$hp_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 03f0:002a 2>&1)
grep -Fq "could not be set as the default printer" <<<"$lpadmin_d_fail_out" ||
  fail "a failing lpadmin -d reports default-printer failure" "$lpadmin_d_fail_out"
grep -Fq "is ready to print." <<<"$lpadmin_d_fail_out" &&
  fail "a failing lpadmin -d does not claim the printer is ready" "$lpadmin_d_fail_out"
grep -Fq "CUPS refused the queue" <<<"$lpadmin_d_fail_out" &&
  fail "a failing lpadmin -d does not misreport queue refusal" "$lpadmin_d_fail_out"
pass "a failing lpadmin -d reports the failure and opens Print Settings"

# Readiness with a serial still requires make/model agreement, so another model
# carrying the same placeholder serial does not make a different printer ready
# (and omarchy-device-detect unsets CUPS_SERVER like setup does).
cat >"$stub_bin/lpstat" <<'SH'
#!/bin/bash
[[ -n ${CUPS_SERVER:-} ]] && exit 1
cat "$QUEUES"
SH
chmod +x "$stub_bin/lpstat"
placeholder_sys="$TMPDIR/placeholder-sys"
mkdir -p "$placeholder_sys"
saved_sys=$sys
sys=$placeholder_sys
make_device 1-1 03f0 002a "Hewlett-Packard" "HP LaserJet Professional P1102" "00000000" "07/01/02:usblp"
sys=$saved_sys
printf '%s\n' hplip >"$INSTALLED"
echo "device for Other: usb://Brother/HL-L2350DW?serial=00000000" >"$QUEUES"
other_model_serial=$(PATH="$stub_bin:$ROOT/bin:$PATH" CUPS_SERVER="remote.example:631" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$placeholder_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$placeholder_sys/1-1")
[[ $(jq -r .ready <<<"$other_model_serial") == "false" ]] ||
  fail "a queue for a different model sharing a placeholder serial does not mark this printer ready" "$other_model_serial"
echo "device for HP_P1102: usb://HP/LaserJet%20Professional%20P1102?serial=00000000" >"$QUEUES"
same_model_serial=$(PATH="$stub_bin:$ROOT/bin:$PATH" CUPS_SERVER="remote.example:631" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$placeholder_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$placeholder_sys/1-1")
[[ $(jq -r .ready <<<"$same_model_serial") == "true" ]] ||
  fail "a queue matching both serial and normalized make/model marks the printer ready with CUPS_SERVER unset" "$same_model_serial"
pass "serial readiness requires make/model agreement and unsets CUPS_SERVER"

# Driver selection prefers IEEE 1284 MDL when USB descriptors are generic
# ("USB Printing Support"), running lpadmin -p instead of falling back.
ieee_setup_sys="$TMPDIR/ieee-setup-sys"
mkdir -p "$ieee_setup_sys"
saved_sys=$sys
sys=$ieee_setup_sys
make_device 1-1 03f0 0099 "Hewlett-Packard" "USB Printing Support" "CN123456" "07/01/02:usblp"
printf 'MFG:Hewlett-Packard;MDL:HP LaserJet Pro M404dn;CLS:PRINTER;\n' >"$ieee_setup_sys/1-1/1-1:1.0/ieee1284_id"
sys=$saved_sys

cat >"$stub_bin/lpinfo" <<'SH'
#!/bin/bash
case $* in
*-v*)
  echo "direct usb://HP/LaserJet%20Pro%20M404dn?serial=CN123456"
  ;;
*-m*)
  echo "drv:///hp/hpcups.drv/hp-laserjet_pro_m404-m405.ppd HP LaserJet Pro M404dn, hpcups 3.24"
  ;;
esac
SH
cat >"$stub_bin/lpadmin" <<'SH'
#!/bin/bash
echo "lpadmin $*" >>"$INSTALL_LOG"
exit 0
SH
cat >"$stub_bin/lpstat" <<'SH'
#!/bin/bash
if [[ ${1:-} == "-d" ]]; then
  echo "no system default destination"
  exit 0
fi
cat "$QUEUES"
SH
chmod +x "$stub_bin/lpinfo" "$stub_bin/lpadmin" "$stub_bin/lpstat"
: >"$INSTALL_LOG"
: >"$QUEUES"
printf '%s\n' "Install and set up" "HPLIP (the package repositories)" >"$GUM_ANSWERS"
ieee_setup_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$ieee_setup_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 03f0:0099 2>&1)
grep -Fq "lpadmin -p Hewlett-Packard_USB_Printing_Support -E -v usb://HP/LaserJet%20Pro%20M404dn?serial=CN123456 -m drv:///hp/hpcups.drv/hp-laserjet_pro_m404-m405.ppd" "$INSTALL_LOG" ||
  fail "setup selects driver from ieee1284_id MDL when USB descriptor is generic" "$(cat "$INSTALL_LOG") / $ieee_setup_out"
grep -Fq "is ready to print." <<<"$ieee_setup_out" ||
  fail "setup with ieee1284_id MDL completes cleanly" "$ieee_setup_out"
pass "driver selection prefers IEEE 1284 MDL over generic USB descriptor names"

# Driver selection reads the maker and model out of the description alone. A
# model that is a bare number is also in Gutenprint's version, PPD URIs and other
# makers' names, and none of those may pick a driver.
driver_sys="$TMPDIR/driver-sys"
DRIVER_LIST="$TMPDIR/driver-list"
DRIVER_URI="$TMPDIR/driver-uri"
export DRIVER_LIST DRIVER_URI
cat >"$stub_bin/lpinfo" <<'SH'
#!/bin/bash
case $* in
*-v*) echo "direct $(<"$DRIVER_URI")" ;;
*-m*) cat "$DRIVER_LIST" ;;
esac
SH
chmod +x "$stub_bin/lpinfo"

# set_up_driver <vendor-id> <manufacturer> <product> <usb-uri> <option> <lpinfo -m line>...
# DRIVER_CHOICE answers the driver menu, for the cases that open it.
set_up_driver() {
  local vendor=$1 manufacturer=$2 product=$3 uri=$4 option=$5 saved_sys=$sys
  shift 5
  rm -rf "$driver_sys"
  mkdir -p "$driver_sys"
  sys=$driver_sys
  make_device 1-1 "$vendor" 0abc "$manufacturer" "$product" SN1 "07/01/02:usblp"
  sys=$saved_sys
  echo "$uri?serial=SN1" >"$DRIVER_URI"
  printf '%s\n' "$@" >"$DRIVER_LIST"
  : >"$INSTALL_LOG"
  : >"$QUEUES"
  : >"$GUM_LOG"
  printf '%s\n' "Install and set up" "$option" ${DRIVER_CHOICE:+"$DRIVER_CHOICE"} >"$GUM_ANSWERS"
  driver_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
    HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
    INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
    INSTALL_LOG="$INSTALL_LOG" \
    OMARCHY_USB_DEVICES_PATH="$driver_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
      "$ROOT/bin/omarchy-setup-device" "$vendor:0abc" 2>&1)
}

expect_driver() {
  grep -q "^lpadmin -p .* -m $1\$" "$INSTALL_LOG" || fail "$2" "$(cat "$INSTALL_LOG") / $driver_out"
}

expect_print_settings() {
  grep -q "^lpadmin " "$INSTALL_LOG" && fail "$1" "$(cat "$INSTALL_LOG")"
  grep -Fq "Opening Print Settings" <<<"$driver_out" || fail "$1" "$driver_out"
}

hplip="HPLIP (the package repositories)"
decoys=(
  "gutenprint.5.3://escp2-l375/expert Epson L375 - CUPS+Gutenprint v5.3.5"
  "gutenprint.5.3://hp-lj_4/expert HP LaserJet 4 - CUPS+Gutenprint v5.3.5"
  "drv:///hp/hpcups.drv/hp-deskjet_990c.ppd HP DeskJet 990c, hpcups 3.24"
  "foomatic:HP-LaserJet_6-5-3.ppd HP LaserJet 6 Foomatic/ljet4 5.3"
  "drv:///brother.drv/hl5.ppd Brother HL 5 series"
  "drv:///brother.drv/hl3.ppd Brother HL 3 series"
  "drv:///hp/hpcups.drv/hp-laserjet_5l.ppd HP LaserJet 5L, hpcups 3.24"
  "drv:///hp/hpcups.drv/no-description-5-3.ppd"
)
for number in 5 3; do
  set_up_driver 03f0 "Hewlett-Packard" "HP LaserJet $number" "usb://HP/LaserJet%20$number" "$hplip" "${decoys[@]}"
  expect_print_settings "a version, URI or other maker's name holding $number never picks a driver for an HP LaserJet $number"
  set_up_driver 03f0 "Hewlett-Packard" "HP LaserJet $number" "usb://HP/LaserJet%20$number" "$hplip" "${decoys[@]}" \
    "drv:///hp/hpcups.drv/hp-laserjet_$number.ppd HP LaserJet $number, hpcups 3.24"
  expect_driver "drv:///hp/hpcups.drv/hp-laserjet_$number.ppd" "the driver for an HP LaserJet $number is the only one picked among decoys"
done
pass "a bare-number model picks only the driver whose maker and model both match"

# Makers name themselves differently on the wire and in driver descriptions.
set_up_driver 03f0 "HP Inc." "LaserJet 5" "usb://HP/LaserJet%205" "$hplip" \
  "drv:///hp-long.ppd Hewlett-Packard LaserJet 5 - CUPS+Gutenprint v5.3.5"
expect_driver "drv:///hp-long.ppd" "a Hewlett-Packard driver matches an HP Inc. printer"
set_up_driver 04b8 "SEIKO EPSON" "L380 Series" "usb://EPSON/L380%20Series" "Gutenprint (the package repositories)" \
  "gutenprint.5.3://escp2-l380/expert Epson L380 - CUPS+Gutenprint v5.3.5"
expect_driver "gutenprint.5.3://escp2-l380/expert" "an Epson driver matches a SEIKO EPSON printer"
pass "driver matching knows the longer names of a maker"

# A lone driver that shares only the number may be for another printer, so it is
# offered instead of picked, next to a way out.
deskjet_5="drv:///hp/hpcups.drv/hp-deskjet_5.ppd HP DeskJet 5, hpcups 3.24"
DRIVER_CHOICE="Open Print Settings" \
  set_up_driver 03f0 "Hewlett-Packard" "HP LaserJet 5" "usb://HP/LaserJet%205" "$hplip" "$deskjet_5"
expect_print_settings "a lone HP DeskJet 5 driver is not picked for an HP LaserJet 5"
[[ $(grep -Fx -A1 "1. HP DeskJet 5, hpcups 3.24" "$GUM_LOG") == $'1. HP DeskJet 5, hpcups 3.24\nOpen Print Settings' ]] ||
  fail "a lone driver for part of the model is offered next to Print Settings" "$(cat "$GUM_LOG")"
DRIVER_CHOICE="1. HP DeskJet 5, hpcups 3.24" \
  set_up_driver 03f0 "Hewlett-Packard" "HP LaserJet 5" "usb://HP/LaserJet%205" "$hplip" "$deskjet_5"
expect_driver "drv:///hp/hpcups.drv/hp-deskjet_5.ppd" "a lone driver for part of the model can still be chosen"
set_up_driver 03f0 "Hewlett-Packard" "HP LaserJet 5" "usb://HP/LaserJet%206" "$hplip" "$deskjet_5"
expect_print_settings "without the printer's own URI no queue is added"
grep -Fq "HP DeskJet 5" "$GUM_LOG" &&
  fail "without the printer's own URI no driver is asked for" "$(cat "$GUM_LOG")"
set_up_driver 03f0 "Hewlett-Packard" "HP LaserJet 5" "usb://HP/LaserJet%205" "$hplip" \
  "drv:///hp/hpcups.drv/hp-laserjet_5.ppd HP LaserJet 5, hpcups 3.24"
expect_driver "drv:///hp/hpcups.drv/hp-laserjet_5.ppd" "a lone driver for the whole model is picked"
set_up_driver 04b8 "EPSON" "L380 Series" "usb://EPSON/L380%20Series" "Epson ESC/P-R driver (AUR)" \
  "lsb/usr/escpr/Epson-L380.ppd Epson L380 Series - epson-inkjet-printer-escpr"
expect_driver "lsb/usr/escpr/Epson-L380.ppd" "a lone Epson driver for the whole series is picked"
pass "a lone driver is picked only when it names the whole model"

# The scanner half of an HP needs its permissions replayed, after the queue and
# whatever sudo does with standard input.
hplip_scan="HPLIP with SANE and Document Scanner, for a printer that scans (the package repositories)"
laserjet_5="drv:///hp/hpcups.drv/hp-laserjet_5.ppd HP LaserJet 5, hpcups 3.24"
for drains in "" 1; do
  SUDO_DRAINS_STDIN=$drains \
    set_up_driver 03f0 "Hewlett-Packard" "HP LaserJet 5" "usb://HP/LaserJet%205" "$hplip_scan" "$laserjet_5" </dev/null
  expected_log="omarchy-pkg-add hplip sane simple-scan
lpadmin -p Hewlett-Packard_HP_LaserJet_5 -E -v usb://HP/LaserJet%205?serial=SN1 -m drv:///hp/hpcups.drv/hp-laserjet_5.ppd
udevadm-real trigger --action=add --settle $driver_sys/1-1"
  [[ $(grep -v '^lpadmin -d' "$INSTALL_LOG") == "$expected_log" ]] ||
    fail "HPLIP with SANE adds the queue, then lets the user scan${drains:+, even when sudo reads standard input}" "$(cat "$INSTALL_LOG") / $driver_out"
done
set_up_driver 03f0 "Hewlett-Packard" "HP LaserJet 5" "usb://HP/LaserJet%205" "$hplip" "$laserjet_5"
expect_driver "drv:///hp/hpcups.drv/hp-laserjet_5.ppd" "plain HPLIP adds the queue"
grep -q "^udevadm-real " "$INSTALL_LOG" &&
  fail "plain HPLIP leaves the device's permissions alone" "$(cat "$INSTALL_LOG")"
pass "HPLIP with SANE sets up the queue and the scanner's access"

# Cases the wizard would need a device and a driver package each to reach.
matches_driver() {
  bash -uo pipefail -c 'source "$1"; shift; lpinfo_driver_matches "$@"' _ "$ROOT/install/helpers/device-guide.sh" "$@"
}
matches_driver "a.ppd Lexmark International, Inc. MS310 Series, Lexmark 2.0" "Lexmark" "MS310" ||
  fail "a comma in the maker's name does not cut the model off"
matches_driver "a.ppd KONICA MINOLTA bizhub 226, version 1" "Konica Minolta" "226" ||
  fail "a maker of two words without an alias still matches"
matches_driver "a.ppd HP DeskJet 2700+ Series, hpcups 3.24" "HP" "2700+" ||
  fail "a model is matched literally, whatever it holds"
matches_driver "a.ppd Canon TS Series Ver.5.90" "Canon" "5" &&
  fail "a trailing version is not a model"
matches_driver "a.ppd HP LaserJet 5" "" "5" &&
  fail "without a maker no driver matches"
pass "driver descriptions are read by maker, model and driver suffix"

# expect_full_model <yes|no> <driver description> <maker> <model>
expect_full_model() {
  local matched=no
  if bash -uo pipefail -c 'source "$1"; shift; lpinfo_driver_matches_full_model "$@"' _ \
    "$ROOT/install/helpers/device-guide.sh" "a.ppd $2" "$3" "$4"; then
    matched=yes
  fi
  [[ $matched == "$1" ]] || fail "'$2' names the whole model of '$3' '$4': $1" "got $matched"
}
expect_full_model yes "HP LaserJet 5, hpcups 3.24" "HP" "HP LaserJet 5"
expect_full_model yes "Epson L380 Series - epson-inkjet-printer-escpr" "EPSON" "L380 Series"
expect_full_model yes "Epson L380 - CUPS+Gutenprint v5.3.5" "SEIKO EPSON" "EPSON L380 Series"
expect_full_model yes "HP DeskJet 2700 Series, hpcups 3.24" "HP" "DeskJet 2700"
expect_full_model yes "HP DeskJet 2700+ Series, hpcups 3.24" "HP" "DeskJet 2700+"
expect_full_model yes "Brother HL-L2350DW" "Brother" "HL L2350DW series"
expect_full_model yes "Brother HL L2350DW" "Brother" "HL-L2350DW"
expect_full_model yes "HP LaserJet Professional P1102, hpcups 3.24" "Hewlett-Packard" "HP LaserJet Professional P1102"
expect_full_model yes "HP LaserJet Professional P1102, hpcups 3.24" "HP" "Hewlett-Packard HP LaserJet Professional P1102"
expect_full_model no "HP DeskJet 1010, hpcups 3.24" "HP" "LaserJet 1010"
expect_full_model no "HP Color LaserJet 5, hpcups 3.24" "HP" "LaserJet 5"
expect_full_model no "HP LaserJet 5000, hpcups 3.24" "HP" "LaserJet 5"
expect_full_model no "HP LaserJet 5L, hpcups 3.24" "HP" "LaserJet 5"
expect_full_model no "HP DeskJet 2700+, hpcups 3.24" "HP" "DeskJet 2700"
expect_full_model no "Brother LaserJet 5" "HP" "LaserJet 5"
expect_full_model no "HP LaserJet 5" "HP" ""
expect_full_model no "HP LaserJet Series" "HP" "LaserJet Series"
pass "a driver names the whole model only when maker, family and number agree"

# HPLIP queues (hp:/usb/<Model_With_Underscores>?serial=...) count as ready
# when both serial and normalized model match, while rejecting wrong models,
# suffix models, fax URIs, and network URIs.
hplip_sys="$TMPDIR/hplip-sys"
mkdir -p "$hplip_sys"
saved_sys=$sys
sys=$hplip_sys
make_device 1-1 03f0 002a "Hewlett-Packard" "HP LaserJet Professional P1102" "000000000Q801234" "07/01/02:usblp"
make_device 1-2 03f0 002a "Hewlett-Packard" "HP LaserJet Professional P1102" "00000000" "07/01/02:usblp"
make_device 1-3 03f0 002c "Hewlett-Packard" "USB Printing Support" "CN1" "07/01/02:usblp"
printf 'MFG:HP;MDL:DeskJet 2700 series;CLS:PRINTER;\n' >"$hplip_sys/1-3/1-3:1.0/ieee1284_id"
make_device 1-4 03f0 002a "Hewlett-Packard" "HP LaserJet Professional P1102" "" "07/01/02:usblp"
sys=$saved_sys
printf '%s\n' hplip >"$INSTALLED"

echo "device for HP_P1102: hp:/usb/HP_LaserJet_Professional_P1102?serial=000000000Q801234" >"$QUEUES"
hplip_ready=$(PATH="$stub_bin:$ROOT/bin:$PATH" INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$hplip_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$hplip_sys/1-1")
[[ $(jq -r .ready <<<"$hplip_ready") == "true" ]] ||
  fail "an HPLIP hp:/usb/ queue matching serial and model counts as ready" "$hplip_ready"

printf '%s\n' \
  "device for HP_M404: hp:/usb/HP_LaserJet_Pro_M404dn?serial=00000000" \
  "device for HP_P1102w: hp:/usb/HP_LaserJet_Professional_P1102w?serial=00000000" \
  "device for HP_Fax: hpfax:/usb/HP_LaserJet_Professional_P1102?serial=00000000" \
  "device for HP_Net: hp:/net/HP_LaserJet_Professional_P1102?ip=1.2.3.4" >"$QUEUES"
hplip_mismatch=$(PATH="$stub_bin:$ROOT/bin:$PATH" INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$hplip_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$hplip_sys/1-2")
[[ $(jq -r .ready <<<"$hplip_mismatch") == "false" ]] ||
  fail "other HP models, suffix models, hpfax and hp:/net queues never satisfy readiness" "$hplip_mismatch"

echo "device for HP_2700: hp:/usb/DeskJet_2700_series?serial=CN1" >"$QUEUES"
hplip_ieee=$(PATH="$stub_bin:$ROOT/bin:$PATH" INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$hplip_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$hplip_sys/1-3")
[[ $(jq -r .ready <<<"$hplip_ieee") == "true" ]] ||
  fail "an HPLIP queue matches via ieee1284_id when the USB product string is generic" "$hplip_ieee"

echo "device for HP_P1102: hp:/usb/HP_LaserJet_Professional_P1102?serial=" >"$QUEUES"
hplip_noserial_ok=$(PATH="$stub_bin:$ROOT/bin:$PATH" INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$hplip_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$hplip_sys/1-4")
[[ $(jq -r .ready <<<"$hplip_noserial_ok") == "true" ]] ||
  fail "a serial-less HP printer matches an HPLIP queue with an empty serial" "$hplip_noserial_ok"
echo "device for HP_P1102: hp:/usb/HP_LaserJet_Professional_P1102?serial=SOMEONE" >"$QUEUES"
hplip_noserial_other=$(PATH="$stub_bin:$ROOT/bin:$PATH" INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$hplip_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$hplip_sys/1-4")
[[ $(jq -r .ready <<<"$hplip_noserial_other") == "false" ]] ||
  fail "a serial-less HP printer rejects an HPLIP queue carrying another unit's serial" "$hplip_noserial_other"
pass "HPLIP hp:/usb/ queues count as ready without accepting wrong models, fax, or network URIs"

# Setup and detect share the exact same URI matcher, including printers whose
# USB manufacturer descriptor is empty (product starts with the maker name) and
# printers with both manufacturer and product empty.
nomfg_sys="$TMPDIR/nomfg-sys"
mkdir -p "$nomfg_sys"
saved_sys=$sys
sys=$nomfg_sys
make_device 1-1 04b8 1120 "" "EPSON L380 Series" X33Q "ff/ff/ff:-" "07/01/02:usblp"
sys=$saved_sys

cat >"$stub_bin/lpinfo" <<'SH'
#!/bin/bash
case $* in
*-v*)
  echo "direct usb://EPSON/L380%20Series?serial=X33Q&interface=1"
  ;;
*-m*)
  echo "lsb/usr/epson-inkjet-printer-escpr/Epson-L380_Series-epson-escpr-en.ppd Epson L380 Series, Epson Inkjet Printer Driver (ESC/P-R) for Linux"
  ;;
esac
SH
chmod +x "$stub_bin/lpinfo"
: >"$INSTALL_LOG"
: >"$QUEUES"
printf '%s\n' epson-inkjet-printer-escpr sane simple-scan >"$INSTALLED"
printf '%s\n' \
  "Install and set up" "Epson ESC/P-R driver (AUR)" "Skip" >"$GUM_ANSWERS"
PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$nomfg_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 >/dev/null 2>&1
grep -Fq "lpadmin -p EPSON_L380_Series -E -v usb://EPSON/L380%20Series?serial=X33Q&interface=1" "$INSTALL_LOG" ||
  fail "setup adds queue for printer with empty manufacturer and combined product string" "$(cat "$INSTALL_LOG")"
echo "device for EPSON_L380_Series: usb://EPSON/L380%20Series?serial=X33Q&interface=1" >"$QUEUES"
nomfg_ready=$(PATH="$stub_bin:$ROOT/bin:$PATH" INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$nomfg_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$nomfg_sys/1-1")
[[ $(jq -r .ready <<<"$nomfg_ready") == "true" ]] ||
  fail "detect credits the same empty-manufacturer printer as ready" "$nomfg_ready"

# Both manufacturer and product empty: neither setup nor detect matches the URI.
: >"$INSTALL_LOG"
empty_sys="$TMPDIR/empty-sys"
mkdir -p "$empty_sys"
saved_sys=$sys
sys=$empty_sys
make_device 1-1 04b8 1120 "" "" X33Q "ff/ff/ff:-" "07/01/02:usblp"
sys=$saved_sys
printf '%s\n' "Install and set up" "Epson ESC/P-R driver (AUR)" "Skip" >"$GUM_ANSWERS"
empty_setup_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  INSTALL_LOG="$INSTALL_LOG" \
  OMARCHY_USB_DEVICES_PATH="$empty_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" 04b8:1120 2>&1)
grep -Fq "Opening Print Settings" <<<"$empty_setup_out" ||
  fail "printer with no make/model strings falls back to Print Settings" "$empty_setup_out"
grep -q "^lpadmin " "$INSTALL_LOG" &&
  fail "printer with no make/model strings never runs lpadmin" "$(cat "$INSTALL_LOG")"
empty_detect=$(PATH="$stub_bin:$ROOT/bin:$PATH" INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$empty_sys" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-device-detect" "$empty_sys/1-1")
[[ $(jq -r .ready <<<"$empty_detect") == "false" ]] ||
  fail "detect never marks a printer with no make/model strings ready" "$empty_detect"
pass "setup and detect share one URI matcher, including empty-manufacturer printers"

# Scripts resolve shared assets strictly through $OMARCHY_PATH rather than
# relative to their own binary directory (e.g. /usr on an installed system).
fake_root="$TMPDIR/fake-root"
mkdir -p "$fake_root/bin" "$fake_root/install/helpers"
cp "$ROOT/bin/omarchy-device-detect" "$ROOT/bin/omarchy-setup-device" "$fake_root/bin/"
fake_marker="$TMPDIR/fake-helper-sourced"
printf 'touch "%s"\n' "$fake_marker" >"$fake_root/install/helpers/device-guide.sh"
relocated_out=$(OMARCHY_PATH="$ROOT" PATH="$stub_bin:$ROOT/bin:$PATH" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" \
  OMARCHY_USB_DEVICES_PATH="$nomfg_sys" \
    "$fake_root/bin/omarchy-device-detect" "$nomfg_sys/1-1")
[[ $(jq -r .ready <<<"$relocated_out") == "true" ]] ||
  fail "relocated device-detect loads helper and catalog from OMARCHY_PATH" "$relocated_out"
[[ ! -e $fake_marker ]] ||
  fail "relocated device-detect must not source helpers relative to BASH_SOURCE"
unset_rc=0
env -u OMARCHY_PATH PATH="$stub_bin:$PATH" OMARCHY_USB_DEVICES_PATH="$TMPDIR/no-usb" \
  "$fake_root/bin/omarchy-device-detect" >/dev/null 2>&1 || unset_rc=$?
((unset_rc != 0)) || fail "device-detect fails cleanly when OMARCHY_PATH is unset"
[[ ! -e $fake_marker ]] ||
  fail "with OMARCHY_PATH unset, device-detect must not fall back to BASH_SOURCE"
pass "device scripts resolve helpers and catalog strictly through OMARCHY_PATH"

# Run-only guides (like serial) show Ready to run: and skipping prints no Done.
mkdir -p "$TMPDIR/no-usb"
touch "$GUM_CONFIRM"
: >"$GUM_LOG"
: >"$QUEUES"
: >"$INSTALLED"
printf '%s\n' "Install and set up" "Skip" >"$GUM_ANSWERS"
serial_skip_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  OMARCHY_USB_DEVICES_PATH="$TMPDIR/no-usb" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" serial 2>&1)
grep -Fq "Done. Anything left is in the steps above." <<<"$serial_skip_out" &&
  fail "skipping setup must not report Done." "$serial_skip_out"

rm -f "$GUM_CONFIRM"
printf '%s\n' "Install and set up" "Add me to the uucp group" >"$GUM_ANSWERS"
serial_run_out=$(PATH="$stub_bin:$ROOT/bin:$PATH" \
  HOME="$watch_home" XDG_STATE_HOME="$watch_home/.local/state" \
  INSTALLED="$INSTALLED" QUEUES="$QUEUES" GUM_LOG="$GUM_LOG" GUM_ANSWERS="$GUM_ANSWERS" GUM_CONFIRM="$GUM_CONFIRM" \
  OMARCHY_USB_DEVICES_PATH="$TMPDIR/no-usb" OMARCHY_DEVICE_CATALOG="$catalog" \
    "$ROOT/bin/omarchy-setup-device" serial 2>&1)
grep -Fq "Ready to run:" <<<"$serial_run_out" ||
  fail "run-only setup prints Ready to run:" "$serial_run_out"
grep -Fq "Ready to install:" <<<"$serial_run_out" &&
  fail "run-only setup must not print Ready to install:" "$serial_run_out"
touch "$GUM_CONFIRM"
pass "run-only setup prints Ready to run: and skipping prints no Done."
