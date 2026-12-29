#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const bluetooth = requireFromRoot('shell/plugins/panels/bluetooth/Model.js')

assert(bluetooth.isUuidLike('0000110b-0000-1000-8000-00805f9b34fb'), 'bluetooth detects UUID-like names')
assert(bluetooth.isAddressLike('AA:BB:CC:DD:EE:FF'), 'bluetooth detects address-like names')
assertEqual(bluetooth.normalizedAddress('AA:BB_CC-dd-ee-ff'), 'aabbccddeeff', 'bluetooth normalizes BlueZ and PipeWire address formats')
assert(!bluetooth.hasHumanName({ name: 'AA:BB:CC:DD:EE:FF' }), 'bluetooth rejects address-only device labels')
assert(bluetooth.hasHumanName({ deviceName: 'MX Master 3S' }), 'bluetooth accepts human device labels')

const devices = [
  { name: 'Speaker', connected: false, paired: true, address: '2' },
  { name: 'Headphones', connected: true, address: '1' },
  { name: 'Keyboard', connected: false, address: '3' },
  { name: 'AA:BB:CC:DD:EE:FF', connected: true, address: '4' },
  { name: 'Mouse', connected: false, trusted: true, address: '5' }
]

const arrayLikeDevices = {
  0: devices[0],
  1: devices[1],
  length: 2
}
assertDeepEqual(
  bluetooth.toArray(arrayLikeDevices).map(bluetooth.deviceLabel),
  ['Speaker', 'Headphones'],
  'bluetooth converts Quickshell QObjectList-style values into arrays'
)

const lists = bluetooth.deviceLists(devices)
assertDeepEqual(lists.connected.map(bluetooth.deviceLabel), ['Headphones'], 'bluetooth groups connected devices')
assertDeepEqual(lists.known.map(bluetooth.deviceLabel), ['Mouse', 'Speaker'], 'bluetooth groups known devices by label')
assertDeepEqual(lists.discovered.map(bluetooth.deviceLabel), ['Keyboard'], 'bluetooth groups discovered devices')
assertDeepEqual(bluetooth.visibleSections(lists, true), ['connected', 'known', 'discovered'], 'bluetooth shows discovered section while scanning')
assertDeepEqual(bluetooth.visibleSections(lists, false), ['connected', 'known'], 'bluetooth hides discovered section when not scanning')

const repeated = [
  { name: 'CI4 AC', address: 'AA:BB:CC:DD:EE:02' },
  { name: 'CI4 AC', address: 'AA:BB:CC:DD:EE:01' },
  { name: 'Controller', address: 'AA:BB:CC:DD:EE:03' }
]
const collapsed = bluetooth.discoveryRows(repeated, {}, '')
assertEqual(collapsed.length, 2, 'bluetooth collapses repeated discovery names')
assertEqual(collapsed[0].groupCount, 2, 'bluetooth counts devices with distinct addresses')
const groupKey = bluetooth.rowKey(collapsed[0])
const expanded = bluetooth.discoveryRows(repeated, { [groupKey]: true }, groupKey)
assertDeepEqual(
  expanded.filter(row => row.showAddress).map(row => row.address),
  ['AA:BB:CC:DD:EE:01', 'AA:BB:CC:DD:EE:02'],
  'bluetooth keeps each address selectable inside a group'
)
assert(
  bluetooth.discoveryRows(repeated, {}, bluetooth.rowKey(repeated[0]))[0].expanded,
  'bluetooth keeps the selected address visible when discovery creates a group around it'
)
const pairedDuplicate = { ...repeated[0], address: repeated[0].address.toLowerCase(), paired: true }
const deduplicated = bluetooth.deviceLists([...repeated, pairedDuplicate])
assertDeepEqual(deduplicated.known, [pairedDuplicate], 'bluetooth prefers the paired record at a repeated address')
assertEqual(deduplicated.discovered.length, 2, 'bluetooth omits the duplicate discovery record at a paired address')

const arrayLikeLists = bluetooth.deviceLists({
  0: { name: 'Earbuds', connected: true, address: '6' },
  1: { name: 'Trackpad', paired: true, address: '7' },
  2: { name: 'Gamepad', address: '8' },
  length: 3
})
assertDeepEqual(arrayLikeLists.connected.map(bluetooth.deviceLabel), ['Earbuds'], 'bluetooth groups connected devices from array-like values')
assertDeepEqual(arrayLikeLists.known.map(bluetooth.deviceLabel), ['Trackpad'], 'bluetooth groups known devices from array-like values')
assertDeepEqual(arrayLikeLists.discovered.map(bluetooth.deviceLabel), ['Gamepad'], 'bluetooth groups discovered devices from array-like values')

assertDeepEqual(
  bluetooth.deviceRow({ name: 'Deadbeef', address: '1', connected: false }),
  { address: '1', name: 'Deadbeef', deviceName: '', connected: false, state: -1, batteryAvailable: false, battery: 0, pairing: false },
  'bluetooth projects device rows with primitives only'
)
assertEqual(
  bluetooth.deviceLabel(bluetooth.deviceRow({ name: 'Generic', deviceName: 'MX Master 3S', address: '2', connected: true })),
  'MX Master 3S',
  'bluetooth keeps deviceName in row projections so labels survive QObject-free rows'
)

assertDeepEqual(
  bluetooth.withPendingAction({ a: 'connecting' }, 'b', 'forgetting'),
  { a: 'connecting', b: 'forgetting' },
  'bluetooth adds pending actions immutably'
)
assertDeepEqual(bluetooth.withPendingAction({ a: 'connecting' }, 'a', ''), {}, 'bluetooth clears pending actions immutably')

const bluetoothSink = {
  isSink: true,
  isStream: false,
  ready: true,
  name: 'bluez_output.AA_BB_CC_DD_EE_FF.1',
  properties: {
    'device.product.name': 'JBL Go 3'
  }
}
assert(
  bluetooth.bluetoothSinkMatchesDevice(bluetoothSink, { address: 'AA:BB:CC:DD:EE:FF', name: 'JBL Go 3' }),
  'bluetooth matches audio sinks by device address'
)
assert(
  bluetooth.bluetoothSinkMatchesDevice(
    {
      isSink: true,
      isStream: false,
      ready: true,
      name: 'alsa_output.usb-speaker',
      properties: { 'device.product.name': 'JBL Go 3' }
    },
    { address: '11:22:33:44:55:66', name: 'JBL Go 3' }
  ),
  'bluetooth matches audio sinks by human device label when address is unavailable'
)
assert(
  !bluetooth.bluetoothSinkMatchesDevice({ isSink: false, isStream: false, ready: true, name: 'bluez_output.AA_BB_CC_DD_EE_FF.1', properties: {} }, { address: 'AA:BB:CC:DD:EE:FF', name: 'JBL Go 3' }),
  'bluetooth ignores non-sink nodes when matching audio outputs'
)
JS

# Turning Bluetooth off is an rfkill soft block, not a bluetoothctl power off,
# because only the block survives a reboot. These mocks stand in for that pair:
# rfkill moves the block, and bluetoothd powers the adapter up once it is gone.
device_tmp=$(mktemp -d)
trap 'rm -rf "$device_tmp"' EXIT

mock_bin="$device_tmp/bin"
mkdir -p "$mock_bin"
export POWERED_FILE="$device_tmp/powered"

cat >"$mock_bin/bluetoothctl" <<'SH'
#!/bin/bash

printf '%s\n' "$*" >>"$BLUETOOTHCTL_LOG"
if [[ $1 == "power" && $2 == "on" && -n ${MOCK_LATE_REBLOCK:-} ]]; then
  # The controller returns blocked just as the direct power request fails.
  touch "$MOCK_REBLOCK_FILE"
  exit 1
fi
[[ $1 == "power" && $2 == "on" ]] && echo yes >"$POWERED_FILE"
[[ $1 == "list" ]] &&
  for c in ${MOCK_CONTROLLERS:-AA:BB:CC:DD:EE:FF}; do printf 'Controller %s mock\n' "$c"; done
# Per-controller state where a test set it, the shared file otherwise.
if [[ $1 == "show" ]]; then
  state="$POWERED_FILE"
  [[ -n ${2:-} && -f "$POWERED_FILE.$2" ]] && state="$POWERED_FILE.$2"
  printf '\tPowered: %s\n' "$(cat "$state")"
fi
exit 0
SH

cat >"$mock_bin/rfkill" <<'SH'
#!/bin/bash

printf 'rfkill %s\n' "$*" >>"$BLUETOOTHCTL_LOG"
# The is-blocked read: one SOFT column per bluetooth switch, and no output at all
# on a machine that has none.
# util-linux translates the cell values, so a German session prints "gesperrt"
# where the C locale prints "blocked": the mock does the same unless the caller
# pinned the locale.
# MOCK_REBLOCK_FILE stands in for a controller behind a platform switch whose
# own switch was saved as blocked: the first unblock lifts the platform switch,
# the controller comes back blocked, and only a second unblock powers it.
if [[ -n ${MOCK_REBLOCK_FILE:-} ]]; then
  if [[ $1 == "--noheadings" ]]; then
    [[ -e $MOCK_REBLOCK_FILE ]] && echo blocked || echo unblocked
    exit 0
  fi
  if [[ $1 == "unblock" ]]; then
    if [[ ! -e $MOCK_REBLOCK_FILE ]]; then
      [[ -n ${MOCK_LATE_REBLOCK:-} ]] || touch "$MOCK_REBLOCK_FILE"
    else
      rm -f "$MOCK_REBLOCK_FILE"
      echo yes >"$POWERED_FILE"
    fi
    exit 0
  fi
fi
if [[ $1 == "--noheadings" ]]; then
  if [[ -n ${MOCK_SOFT_STATE:-} ]]; then
    if [[ ${LC_ALL:-} == "C" ]]; then
      printf '%s\n' "$MOCK_SOFT_STATE"
    else
      printf '%s\n' "$MOCK_SOFT_STATE" | sed 's/^unblocked$/nicht gesperrt/; s/^blocked$/gesperrt/'
    fi
  fi
  exit 0
fi
if [[ $* == *"list bluetooth"* ]]; then
  [[ -n ${RFKILL_LIST:-} ]] && printf '%s\n' "$RFKILL_LIST"
  exit 0
fi
# Lifting the block is normally all it takes: AutoEnable is left at its default,
# so bluetoothd powers the adapter up on its own. RFKILL_INERT stands in for the
# adapter that was powered down without a block, where it does not.
[[ $1 == "unblock" && -z ${RFKILL_INERT:-} ]] && echo yes >"$POWERED_FILE"
[[ $1 == "block" ]] && echo no >"$POWERED_FILE"
exit 0
SH

chmod +x "$mock_bin/bluetoothctl" "$mock_bin/rfkill"

# $ROOT/bin so omarchy-bluetooth-device resolves the real omarchy-bluetooth-power.
bluetooth_run() {
  local powered="$1"
  shift

  echo "$powered" >"$POWERED_FILE"
  : >"$device_tmp/log"
  PATH="$mock_bin:$ROOT/bin:$PATH" BLUETOOTHCTL_LOG="$device_tmp/log" \
    OMARCHY_BLUETOOTH_POWER_WAIT_SECONDS=0 "$@" ||
    fail "$* exits cleanly with Powered: $powered"
  printf '%s' "$device_tmp/log"
}

bluetooth_power() {
  bluetooth_run "$1" "$ROOT/bin/omarchy-bluetooth-power" "$2"
}

# Off has to be the block. A bluetoothctl power off would read the same until the
# next boot, then quietly come back on.
off_log=$(bluetooth_power yes off)
grep -qx "rfkill block bluetooth" "$off_log" ||
  fail "bluetooth turns off with an rfkill block" "$(cat "$off_log")"
pass "bluetooth turns off with an rfkill block"

grep -q "power off" "$off_log" &&
  fail "bluetooth does not also power the adapter down" "$(cat "$off_log")"
pass "bluetooth does not also power the adapter down"

# Unblocking is enough on its own, so there is nothing left to ask bluetoothctl.
on_log=$(bluetooth_power no on)
grep -qx "rfkill unblock bluetooth" "$on_log" ||
  fail "bluetooth turns on by lifting the block" "$(cat "$on_log")"
pass "bluetooth turns on by lifting the block"

grep -q "power on" "$on_log" &&
  fail "bluetooth leaves the power-on to bluetoothd when the block is lifted" "$(cat "$on_log")"
pass "bluetooth leaves the power-on to bluetoothd when the block is lifted"

# An adapter powered down without a block is one bluetoothd will not pick up.
inert_log=$(RFKILL_INERT=1 bluetooth_power no on)
grep -qx "power on" "$inert_log" ||
  fail "bluetooth powers the adapter on when unblocking does not" "$(cat "$inert_log")"
pass "bluetooth powers the adapter on when unblocking does not"

# The panel switch reads Powered, so that is what toggle has to invert.
toggle_on_log=$(bluetooth_power yes toggle)
grep -qx "rfkill block bluetooth" "$toggle_on_log" ||
  fail "bluetooth toggles a powered adapter off" "$(cat "$toggle_on_log")"
pass "bluetooth toggles a powered adapter off"

toggle_off_log=$(bluetooth_power no toggle)
grep -qx "rfkill unblock bluetooth" "$toggle_off_log" ||
  fail "bluetooth toggles an unpowered adapter on" "$(cat "$toggle_off_log")"
pass "bluetooth toggles an unpowered adapter on"

# The power-on shortcut is the whole point of skipping the stabilization sleep:
# pair/connect from the panel run against an adapter that is already powered.
bluetooth_device_log() {
  bluetooth_run "$1" "$ROOT/bin/omarchy-bluetooth-device" connect AA:BB:CC:DD:EE:FF
}

powered_log=$(bluetooth_device_log yes)
grep -q "rfkill" "$powered_log" &&
  fail "bluetooth skips the power-on delay when the adapter is already powered"
pass "bluetooth skips the power-on delay when the adapter is already powered"

grep -qx "connect AA:BB:CC:DD:EE:FF" "$powered_log" ||
  fail "bluetooth still connects when the adapter is already powered"
pass "bluetooth still connects when the adapter is already powered"

# Connecting to a device while Bluetooth is off has to lift the block first —
# BlueZ refuses to power an adapter up while one is set.
unpowered_log=$(bluetooth_device_log no)
grep -qx "rfkill unblock bluetooth" "$unpowered_log" ||
  fail "bluetooth lifts the block before connecting" "$(cat "$unpowered_log")"
pass "bluetooth lifts the block before connecting"

grep -qx "connect AA:BB:CC:DD:EE:FF" "$unpowered_log" ||
  fail "bluetooth connects once the adapter is up" "$(cat "$unpowered_log")"
pass "bluetooth connects once the adapter is up"

# Blocking hits every radio at once, so the read has to span them too. A bare
# bluetoothctl show reports the default controller and misses a powered dongle.
echo yes >"$POWERED_FILE.11:22:33:44:55:66"
export MOCK_CONTROLLERS="AA:BB:CC:DD:EE:FF 11:22:33:44:55:66"
multi_log=$(bluetooth_power no toggle)
unset MOCK_CONTROLLERS
rm -f "$POWERED_FILE.11:22:33:44:55:66"

grep -qx "rfkill block bluetooth" "$multi_log" ||
  fail "bluetooth counts a secondary controller as on" "$(cat "$multi_log")"
pass "bluetooth counts a secondary controller as on"

# What the bar widget asks when BlueZ hands it no adapter: a soft block means
# Bluetooth is off and the widget stays put, no bluetooth switch at all means the
# machine has no radio and the widget is right to go.
blocked_state() {
  MOCK_SOFT_STATE="$1" PATH="$mock_bin:$ROOT/bin:$PATH" BLUETOOTHCTL_LOG="$device_tmp/log" \
    "$ROOT/bin/omarchy-bluetooth-power" is-blocked
}

blocked_state $'unblocked\nblocked' ||
  fail "bluetooth reports a soft-blocked radio as blocked"
pass "bluetooth reports a soft-blocked radio as blocked"

blocked_state $'unblocked\nunblocked' &&
  fail "bluetooth reports an unblocked radio as not blocked"
pass "bluetooth reports an unblocked radio as not blocked"

# "unblocked" contains "blocked", so a loose match here would pin the widget to
# the bar on every machine that has no Bluetooth at all.
blocked_state "" &&
  fail "bluetooth reports a machine with no rfkill switch as not blocked"
pass "bluetooth reports a machine with no rfkill switch as not blocked"

# The mock rfkill translates the column unless the query pins the locale, the
# way util-linux does on a localized system. A helper that read the English
# word from a translated column would hide the widget again on those machines.
LC_ALL= blocked_state $'unblocked\nblocked' ||
  fail "bluetooth reads the rfkill block in a localized session"
pass "bluetooth reads the rfkill block in a localized session"

# On laptops with a platform ACPI switch (e.g. ThinkPad's tpacpi_bluetooth_sw),
# off must block only the hci* switches so the platform switch does not cut USB
# power and detach the adapter from BlueZ.
platform_off_log=$(RFKILL_LIST=$'0 tpacpi_bluetooth_sw\n5 hci0\n6 hci1' bluetooth_power yes off)
grep -qx "rfkill block 5 6" "$platform_off_log" ||
  fail "bluetooth blocks only hci* rfkill switches when present" "$(cat "$platform_off_log")"
grep -qx "rfkill block bluetooth" "$platform_off_log" &&
  fail "bluetooth does not block platform ACPI rfkill switches" "$(cat "$platform_off_log")"
pass "bluetooth blocks only hci* rfkill switches and leaves platform switches alone"

platform_on_log=$(RFKILL_LIST=$'0 tpacpi_bluetooth_sw\n5 hci0' bluetooth_power no on)
grep -qx "rfkill unblock bluetooth" "$platform_on_log" ||
  fail "bluetooth still unblocks all bluetooth rfkill switches on power-on" "$(cat "$platform_on_log")"
pass "bluetooth unblocks all bluetooth rfkill switches on power-on"

# Lifting the platform switch brings the controller back, and systemd-rfkill
# restores its own switch to what it last saved. A radio turned off before the
# platform block landed comes back blocked after the unblock has already run,
# so one `on` has to lift that block too instead of failing on bluetoothctl.
echo no >"$POWERED_FILE"
: >"$device_tmp/log"
PATH="$mock_bin:$ROOT/bin:$PATH" BLUETOOTHCTL_LOG="$device_tmp/log" \
  MOCK_REBLOCK_FILE="$device_tmp/reblocked" OMARCHY_BLUETOOTH_POWER_WAIT_SECONDS=2 \
  "$ROOT/bin/omarchy-bluetooth-power" on ||
  fail "bluetooth turns on a controller that comes back blocked" "$(cat "$device_tmp/log")"
[[ $(grep -cx "rfkill unblock bluetooth" "$device_tmp/log") == 2 ]] ||
  fail "bluetooth lifts the block a returning controller brings with it" "$(cat "$device_tmp/log")"
grep -q "power on" "$device_tmp/log" &&
  fail "bluetooth does not ask a blocked controller to power on" "$(cat "$device_tmp/log")"
pass "bluetooth lifts the block a returning controller brings with it"

echo no >"$POWERED_FILE"
: >"$device_tmp/log"
PATH="$mock_bin:$ROOT/bin:$PATH" BLUETOOTHCTL_LOG="$device_tmp/log" \
  MOCK_REBLOCK_FILE="$device_tmp/late" MOCK_LATE_REBLOCK=1 OMARCHY_BLUETOOTH_POWER_WAIT_SECONDS=2 \
  "$ROOT/bin/omarchy-bluetooth-power" on ||
  fail "bluetooth lifts a block restored during the fallback wait" "$(cat "$device_tmp/log")"
pass "bluetooth lifts a block restored during the fallback wait"

# CLI tests for `omarchy-bluetooth` (`omarchy bluetooth ...`).
cli_tmp=$(mktemp -d)
trap 'rm -rf "$device_tmp" "$cli_tmp"' EXIT

mkdir -p "$cli_tmp/bin" "$cli_tmp/state"
BT_STATE_DIR="$cli_tmp/state"
printf 'yes\n' >"$BT_STATE_DIR/powered"
printf 'active\n' >"$BT_STATE_DIR/bt_service"
printf 'yes\n' >"$BT_STATE_DIR/airpods_connected"
printf 'no\n' >"$BT_STATE_DIR/mouse_connected"
printf 'no\n' >"$BT_STATE_DIR/speaker_paired"
printf 'no\n' >"$BT_STATE_DIR/speaker_connected"
printf 'no\n' >"$BT_STATE_DIR/speaker_trusted"
printf 'yes\n' >"$BT_STATE_DIR/mouse_present"
: >"$BT_STATE_DIR/bt.log"

cat >"$cli_tmp/bin/bluetoothctl" <<'PY'
#!/usr/bin/python3
import os
import sys

state = os.environ["TEST_STATE_DIR"]
args = sys.argv[1:]

with open(os.path.join(state, "bt.log"), "a", encoding="utf-8") as log:
    log.write("bluetoothctl " + " ".join(args) + "\n")

def read_s(name, default=""):
    try:
        return open(os.path.join(state, name), encoding="utf-8").read().strip()
    except OSError:
        return default

def write_s(name, value):
    with open(os.path.join(state, name), "w", encoding="utf-8") as fh:
        fh.write(value + "\n")

cmd = []
i = 0
while i < len(args):
    if args[i] == "--timeout":
        i += 2
    else:
        cmd.append(args[i])
        i += 1

if cmd == ["list"]:
    detached = os.environ.get("TEST_RFKILL_DETACHED") == "1" and read_s("powered", "yes") != "yes"
    if os.environ.get("TEST_NO_CTRL") != "1" and not detached:
        print("Controller 50:2E:66:58:2A:60 dhh-bc [default]")
    raise SystemExit(0)

if cmd[:1] == ["show"]:
    powered = read_s("powered", "yes")
    print("Controller 50:2E:66:58:2A:60 (public)")
    print("\tName: dhh-bc")
    print("\tAlias: dhh-bc")
    print(f"\tPowered: {powered}")
    print("\tDiscoverable: no")
    print("\tPairable: yes")
    print("\tDiscovering: no")
    raise SystemExit(0)

if cmd[:1] == ["power"] and len(cmd) >= 2:
    write_s("powered", "yes" if cmd[1] == "on" else "no")
    raise SystemExit(0)

if cmd[:1] == ["devices"]:
    if os.environ.get("TEST_RFKILL_DETACHED") == "1" and read_s("powered", "yes") != "yes":
        raise SystemExit(0)
    filt = cmd[1] if len(cmd) >= 2 else ""
    if not filt or (filt == "Connected" and read_s("airpods_connected", "yes") == "yes") or filt in ("Paired", "Trusted"):
        print("Device AA:BB:CC:DD:EE:01 AirPods Pro")
    if read_s("mouse_present", "yes") == "yes":
        if not filt or (filt == "Connected" and read_s("mouse_connected", "no") == "yes") or filt in ("Paired", "Trusted"):
            print("Device AA:BB:CC:DD:EE:02 MX Master 3S")
    if (
        not filt
        or (filt == "Connected" and read_s("speaker_connected", "no") == "yes")
        or (filt == "Paired" and read_s("speaker_paired", "no") == "yes")
        or (filt == "Trusted" and read_s("speaker_trusted", "no") == "yes")
    ):
        print("Device AA:BB:CC:DD:EE:03 JBL Go 3")
    if not filt:
        print("Device AA:BB:CC:DD:EE:04 AA-BB-CC-DD-EE-04")
    raise SystemExit(0)

if cmd[:1] == ["info"] and len(cmd) >= 2:
    mac = cmd[1].upper()
    if mac == "AA:BB:CC:DD:EE:01":
        print("Device AA:BB:CC:DD:EE:01 (public)")
        print("\tName: AirPods Pro")
        print("\tAlias: AirPods Pro")
        print("\tIcon: audio-headset")
        print("\tPaired: yes")
        print("\tBonded: yes")
        print("\tTrusted: yes")
        print("\tBlocked: no")
        print(f"\tConnected: {read_s('airpods_connected', 'yes')}")
        print("\tRSSI: 0xffffffc6 (-58)")
        print("\tBattery Percentage: 0x55 (85)")
        print("\tUUID: Audio Sink (0000110b-0000-1000-8000-00805f9b34fb)")
        print("\tUUID: Handsfree (0000111e-0000-1000-8000-00805f9b34fb)")
        raise SystemExit(0)
    if mac == "AA:BB:CC:DD:EE:02" and read_s("mouse_present", "yes") == "yes":
        print("Device AA:BB:CC:DD:EE:02 (random)")
        print("\tName: MX Master 3S")
        print("\tAlias: MX Master 3S")
        print("\tIcon: input-mouse")
        print("\tPaired: yes")
        print("\tTrusted: yes")
        print(f"\tConnected: {read_s('mouse_connected', 'no')}")
        raise SystemExit(0)
    if mac == "AA:BB:CC:DD:EE:03":
        print("Device AA:BB:CC:DD:EE:03 (public)")
        print("\tName: JBL Go 3")
        print("\tAlias: JBL Go 3")
        print("\tIcon: audio-card")
        print(f"\tPaired: {read_s('speaker_paired', 'no')}")
        print(f"\tTrusted: {read_s('speaker_trusted', 'no')}")
        print(f"\tConnected: {read_s('speaker_connected', 'no')}")
        raise SystemExit(0)
    if mac == "AA:BB:CC:DD:EE:04":
        print("Device AA:BB:CC:DD:EE:04 (random)")
        print("\tAlias: AA-BB-CC-DD-EE-04")
        print("\tPaired: no")
        print("\tTrusted: no")
        print("\tConnected: no")
        raise SystemExit(0)
    print(f"Device {mac} not available")
    raise SystemExit(1)

if cmd[:2] == ["scan", "on"]:
    if os.environ.get("TEST_FAIL_SCAN") == "1":
        print("Failed to start discovery: org.bluez.Error.NotReady")
        raise SystemExit(1)
    print("Discovery started")
    raise SystemExit(0)

if cmd[:1] == ["pair"] and len(cmd) >= 2:
    if cmd[1].upper() == "AA:BB:CC:DD:EE:03":
        write_s("speaker_paired", "yes")
    raise SystemExit(0)

if cmd[:1] == ["trust"] and len(cmd) >= 2:
    if os.environ.get("TEST_FAIL_TRUST") == "1":
        print("Failed to set trust: org.bluez.Error.Failed")
        raise SystemExit(1)
    if cmd[1].upper() == "AA:BB:CC:DD:EE:03":
        write_s("speaker_trusted", "yes")
    raise SystemExit(0)

if cmd[:1] == ["untrust"] and len(cmd) >= 2:
    if cmd[1].upper() == "AA:BB:CC:DD:EE:03":
        write_s("speaker_trusted", "no")
    raise SystemExit(0)

if cmd[:1] == ["connect"] and len(cmd) >= 2:
    if os.environ.get("TEST_TIMEOUT_CONNECT") == "1":
        raise SystemExit(0)
    if os.environ.get("TEST_FAIL_CONNECT") == "1":
        print("Failed to connect: org.bluez.Error.Failed br-connection-page-timeout")
        raise SystemExit(1)
    mac = cmd[1].upper()
    if mac == "AA:BB:CC:DD:EE:01":
        write_s("airpods_connected", "yes")
    elif mac == "AA:BB:CC:DD:EE:02":
        write_s("mouse_connected", "yes")
    elif mac == "AA:BB:CC:DD:EE:03":
        write_s("speaker_connected", "yes")
    raise SystemExit(0)

if cmd[:1] == ["disconnect"] and len(cmd) >= 2:
    mac = cmd[1].upper()
    if mac == "AA:BB:CC:DD:EE:01":
        write_s("airpods_connected", "no")
    elif mac == "AA:BB:CC:DD:EE:02":
        write_s("mouse_connected", "no")
    elif mac == "AA:BB:CC:DD:EE:03":
        write_s("speaker_connected", "no")
    raise SystemExit(0)

if cmd[:1] == ["remove"] and len(cmd) >= 2:
    if cmd[1].upper() == "AA:BB:CC:DD:EE:02":
        write_s("mouse_present", "no")
    raise SystemExit(0)

raise SystemExit(0)
PY

cat >"$cli_tmp/bin/rfkill" <<'SH'
#!/bin/bash
printf 'rfkill %s\n' "$*" >>"$TEST_STATE_DIR/bt.log"
[[ $1 == "block" ]] && printf 'no\n' >"$TEST_STATE_DIR/powered"
[[ $1 == "unblock" ]] && printf 'yes\n' >"$TEST_STATE_DIR/powered"
if [[ $* == *"list bluetooth"* && ${TEST_RFKILL_DETACHED:-0} == "1" ]]; then
  if [[ $(<"$TEST_STATE_DIR/powered") == "no" ]]; then
    printf 'blocked\n'
  else
    printf 'unblocked\n'
  fi
fi
exit 0
SH

cat >"$cli_tmp/bin/systemctl" <<'SH'
#!/bin/bash
printf 'systemctl %s\n' "$*" >>"$TEST_STATE_DIR/bt.log"
if [[ $1 == "is-active" && $2 == "bluetooth.service" ]]; then
  state=$(cat "$TEST_STATE_DIR/bt_service")
  printf '%s\n' "$state"
  [[ $state == "active" ]] && exit 0 || exit 3
fi
if [[ $2 == "bluetooth.service" ]]; then
  [[ $1 == "start" ]] && printf 'active\n' >"$TEST_STATE_DIR/bt_service"
  [[ $1 == "stop" ]] && printf 'inactive\n' >"$TEST_STATE_DIR/bt_service"
fi
exit 0
SH

cat >"$cli_tmp/bin/sudo" <<'SH'
#!/bin/bash
printf 'sudo %s\n' "$*" >>"$TEST_STATE_DIR/bt.log"
if [[ $1 == "/usr/bin/systemctl" && $3 == "bluetooth.service" ]]; then
  [[ $2 == "start" ]] && printf 'active\n' >"$TEST_STATE_DIR/bt_service"
  [[ $2 == "stop" ]] && printf 'inactive\n' >"$TEST_STATE_DIR/bt_service"
fi
exit 0
SH

chmod +x "$cli_tmp/bin/bluetoothctl" "$cli_tmp/bin/rfkill" "$cli_tmp/bin/systemctl" "$cli_tmp/bin/sudo"

bt_cli() {
  PATH="$cli_tmp/bin:$ROOT/bin:$PATH" TEST_STATE_DIR="$BT_STATE_DIR" \
    OMARCHY_BLUETOOTH_POWER_WAIT_SECONDS=0 "$ROOT/bin/omarchy-bluetooth" "$@"
}

out=$(bt_cli status --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert d["available"] is True and d["powered"] is True and d["power"] == "on", d
assert d["controller"]["address"] == "50:2E:66:58:2A:60", d
assert len(d["connected"]) == 1, d
c = d["connected"][0]
assert c["label"] == "AirPods Pro" and c["battery"] == 85 and c["rssi"] == -58, c
PY
pass "bluetooth CLI status --json reports controller, power, and connected device battery/RSSI"

out=$(bt_cli list --json)
python3 - "$out" <<'PY'
import json, sys
devs = json.loads(sys.argv[1])
assert [d["label"] for d in devs] == ["AirPods Pro", "MX Master 3S", "JBL Go 3"], devs
PY
out=$(bt_cli list --all --json)
python3 - "$out" <<'PY'
import json, sys
devs = json.loads(sys.argv[1])
assert len(devs) == 4 and any(d["address"] == "AA:BB:CC:DD:EE:04" for d in devs), devs
PY
out=$(bt_cli list --connected --json)
python3 - "$out" <<'PY'
import json, sys
assert [d["label"] for d in json.loads(sys.argv[1])] == ["AirPods Pro"]
PY
out=$(bt_cli list --paired --json)
python3 - "$out" <<'PY'
import json, sys
assert [d["label"] for d in json.loads(sys.argv[1])] == ["AirPods Pro", "MX Master 3S"]
PY
pass "bluetooth CLI list sorts devices, hides unnamed BLE beacons by default, and filters"

out=$(bt_cli info "airpods pro" --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert d["address"] == "AA:BB:CC:DD:EE:01" and d["profiles"] == ["Audio Sink", "Handsfree"], d
PY
out=$(bt_cli info "aa-bb-cc-dd-ee-01" --json)
python3 - "$out" <<'PY'
import json, sys
assert json.loads(sys.argv[1])["label"] == "AirPods Pro"
PY
pass "bluetooth CLI info resolves devices by name or hyphen/colon MAC address"

for blank in "" "   "; do
  status=0
  bt_cli forget "$blank" >/dev/null 2>&1 || status=$?
  (( status == 2 )) || fail "blank device name should exit 2" "got $status"
done
pass "bluetooth CLI rejects blank device names before matching"

status=0
TEST_FAIL_TRUST=1 bt_cli pair "JBL Go 3" >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "pair should fail when trust fails" "got $status"
pass "bluetooth CLI pair surfaces trust failures"

: >"$BT_STATE_DIR/bt.log"
out=$(bt_cli pair "JBL Go 3" --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert d["paired"] is True and d["trusted"] is True and d["connected"] is True, d
PY
grep -q "bluetoothctl trust AA:BB:CC:DD:EE:03" "$BT_STATE_DIR/bt.log" || fail "pair trusts device"
grep -q "bluetoothctl --timeout 20 connect AA:BB:CC:DD:EE:03" "$BT_STATE_DIR/bt.log" || fail "pair connects device"
pass "bluetooth CLI pair pairs, trusts, and connects a device resolved by name"

out=$(bt_cli untrust "JBL Go 3" --json)
python3 - "$out" <<'PY'
import json, sys
assert json.loads(sys.argv[1])["trusted"] is False
PY
out=$(bt_cli disconnect "AirPods Pro" --json)
python3 - "$out" <<'PY'
import json, sys
assert json.loads(sys.argv[1])["connected"] is False
PY
out=$(bt_cli forget "MX Master 3S" --json)
python3 - "$out" <<'PY'
import json, sys
assert json.loads(sys.argv[1])["forgotten"]["address"] == "AA:BB:CC:DD:EE:02"
PY
pass "bluetooth CLI untrust, disconnect, and forget work by device name"

status=0
TEST_FAIL_CONNECT=1 bt_cli connect "AirPods Pro" >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "failed bluetooth connect should exit 1" "got $status"
status=0
TEST_TIMEOUT_CONNECT=1 bt_cli connect "AirPods Pro" >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "bluetooth connect must fail when bluetoothctl --timeout exits 0 without connecting" "got $status"
status=0
TEST_NO_CTRL=1 bt_cli scan --timeout 1 >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "bluetooth scan without an adapter should fail clearly" "got $status"
pass "bluetooth CLI connect reports failures, silent timeouts, and missing adapters"

status=0
TEST_FAIL_SCAN=1 bt_cli scan --timeout 1 >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "failed bluetooth scan should exit 1" "got $status"
pass "bluetooth CLI scan reports discovery failures"

: >"$BT_STATE_DIR/bt.log"
out=$(bt_cli off --json)
python3 - "$out" <<'PY'
import json, sys
assert json.loads(sys.argv[1])["powered"] is False
PY
grep -qx "rfkill block bluetooth" "$BT_STATE_DIR/bt.log" || fail "bluetooth off uses rfkill via omarchy-bluetooth-power"

: >"$BT_STATE_DIR/bt.log"
out=$(bt_cli scan --timeout 1 --json)
grep -qx "rfkill unblock bluetooth" "$BT_STATE_DIR/bt.log" || fail "bluetooth scan powers adapter on via rfkill unblock"
grep -q "bluetoothctl --timeout 1 scan on" "$BT_STATE_DIR/bt.log" || fail "bluetooth scan passes --timeout to bluetoothctl"
pass "bluetooth CLI off/on/toggle uses rfkill persistence and scan auto-powers adapter on"

status=0
bt_cli scan --timeout 0 >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "invalid --timeout should exit 2" "got $status"
pass "bluetooth CLI scan rejects out-of-range --timeout with exit 2"

if (( EUID == 0 )); then
  bt_stop_cmd="systemctl stop bluetooth.service"
  bt_start_cmd="systemctl start bluetooth.service"
else
  bt_stop_cmd="sudo /usr/bin/systemctl stop bluetooth.service"
  bt_start_cmd="sudo /usr/bin/systemctl start bluetooth.service"
fi

: >"$BT_STATE_DIR/bt.log"
out=$(bt_cli stop --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert d["service"] == "stopped" and d["available"] is False and d["powered"] is False, d
PY
grep -qx "systemctl --user stop bt-agent.service" "$BT_STATE_DIR/bt.log" || fail "bluetooth stop stops bt-agent.service"
grep -qx "$bt_stop_cmd" "$BT_STATE_DIR/bt.log" || fail "bluetooth stop stops bluetooth.service"

: >"$BT_STATE_DIR/bt.log"
out=$(bt_cli status)
grep -q "stopped" <<<"$out" || fail "bluetooth status reports stopped service" "$out"
! grep -q "^bluetoothctl " "$BT_STATE_DIR/bt.log" || fail "bluetooth status while stopped does not D-Bus-activate bluetoothd via bluetoothctl" "$(cat "$BT_STATE_DIR/bt.log")"

: >"$BT_STATE_DIR/bt.log"
out=$(bt_cli start --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert d["service"] == "running" and d["available"] is True, d
PY
grep -qx "$bt_start_cmd" "$BT_STATE_DIR/bt.log" || fail "bluetooth start starts bluetooth.service"
grep -qx "systemctl --user start bt-agent.service" "$BT_STATE_DIR/bt.log" || fail "bluetooth start starts bt-agent.service"
[[ -z $(bt_cli stop) ]] || fail "bluetooth stop is quiet without --json"
[[ -z $(bt_cli start) ]] || fail "bluetooth start is quiet without --json"
[[ -z $(bt_cli off) ]] || fail "bluetooth off is quiet without --json"
pass "bluetooth CLI start/stop manages bluetooth.service, stays quiet without --json, and status does not wake a stopped daemon"

# On laptops whose platform rfkill switch disconnects the USB controller when
# soft-blocked, BlueZ lists no controller while Bluetooth is off, but the
# rfkill switch is still present.
: >"$BT_STATE_DIR/bt.log"
TEST_RFKILL_DETACHED=1 bt_cli off >/dev/null
out=$(TEST_RFKILL_DETACHED=1 bt_cli status --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert d["available"] is True and d["powered"] is False and d["power"] == "off", d
assert d["controller"] is None, d
PY
out=$(TEST_RFKILL_DETACHED=1 bt_cli scan --timeout 1 --json)
grep -qx "rfkill unblock bluetooth" "$BT_STATE_DIR/bt.log" || fail "bluetooth scan unblocks rfkill when controller is detached"
pass "bluetooth CLI treats an rfkill-detached radio as off rather than unavailable and unblocks it on scan"

# Connecting by device name while detached has to unblock rfkill before BlueZ
# can resolve the name.
TEST_RFKILL_DETACHED=1 bt_cli off >/dev/null
: >"$BT_STATE_DIR/bt.log"
out=$(TEST_RFKILL_DETACHED=1 bt_cli connect "AirPods Pro" --json)
python3 - "$out" <<'PY'
import json, sys
d = json.loads(sys.argv[1])
assert d["address"] == "AA:BB:CC:DD:EE:01" and d["connected"] is True, d
PY
grep -qx "rfkill unblock bluetooth" "$BT_STATE_DIR/bt.log" || fail "bluetooth connect by name unblocks rfkill before resolving"
pass "bluetooth CLI connect by device name unblocks an rfkill-detached radio first"

TEST_RFKILL_DETACHED=1 bt_cli off >/dev/null
: >"$BT_STATE_DIR/bt.log"
status=0
TEST_RFKILL_DETACHED=1 bt_cli connect "" >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "empty device names should exit 2" "got $status"
if grep -q '^rfkill unblock ' "$BT_STATE_DIR/bt.log"; then
  fail "bluetooth CLI leaves a blocked radio alone for an empty device name"
fi
pass "bluetooth CLI rejects empty device names before powering the radio"

bt_cli off >/dev/null
: >"$BT_STATE_DIR/bt.log"
status=0
bt_cli connect "Unknown Bluetooth device" >/dev/null 2>&1 || status=$?
(( status == 1 )) || fail "unknown bluetooth devices should exit 1" "got $status"
if grep -q '^rfkill unblock ' "$BT_STATE_DIR/bt.log"; then
  fail "bluetooth CLI leaves an attached radio off when the device name is unknown"
fi
pass "bluetooth CLI resolves the device before powering an attached radio"

# The same transitions in the running panel: adapter gone with the radio
# blocked, adapter back, adapter gone with no block, and a shell started with
# the radio already blocked.
require_compositor "bluetooth radio-off runtime test"
require_command quickshell

stage=$(mktemp -d)
trap 'rm -rf "$device_tmp" "$cli_tmp" "$stage"' EXIT
fixture="$SHELL_TEST_DIR/fixtures/bluetooth-radio-off"
mkdir -p "$stage/bluetooth" "$stage/bin" "$stage/home"
ln -s "$ROOT/shell/Ui" "$stage/Ui"
ln -s "$ROOT/shell/Commons" "$stage/Commons"
cp -r "$fixture/mocks" "$stage/mocks"
cp "$fixture/shell.qml" "$stage/shell.qml"
cp "$ROOT/shell/plugins/panels/bluetooth/Model.js" "$stage/bluetooth/Model.js"
sed -e 's|^import Quickshell.Bluetooth$|import Quickshell.Bluetooth\nimport "../mocks"|' \
  -e 's/\bBluetooth\.\(defaultAdapter\|devices\)/BluetoothMock.\1/g' \
  "$ROOT/shell/plugins/panels/bluetooth/Panel.qml" >"$stage/bluetooth/Panel.qml"

# Simulate the rfkill state and BlueZ service ownership without requiring a radio.
cat >"$stage/bin/omarchy-bluetooth-power" <<'SH'
#!/bin/bash
printf '%s %s\n' "${0##*/}" "$1" >>"$BT_TEST_DIR/log"
case $1 in
  off) echo blocked >"$BT_TEST_DIR/rfkill" ;;
  on)
    echo unblocked >"$BT_TEST_DIR/rfkill"
    # Unblocking reports a change on the switch while the controller is still
    # booting, before BlueZ has an adapter again.
    echo "idx 0 type 2 op 2 soft 0 hard 0" >>"$BT_TEST_DIR/rfkill-events"
    echo on >"$BT_TEST_DIR/power-requested"
    ;;
  wait-on) read -r _ <"$BT_TEST_DIR/power-requested" ;;
  unplug)
    echo none >"$BT_TEST_DIR/rfkill"
    echo "idx 9 type 2 op 1 soft 1 hard 0" >>"$BT_TEST_DIR/rfkill-events"
    ;;
  delay-query) echo delayed >"$BT_TEST_DIR/rfkill" ;;
  wait-query) read -r _ <"$BT_TEST_DIR/query-started" ;;
  release-query) echo release >"$BT_TEST_DIR/query-release" ;;
  stop-bluez) echo 'The name org.bluez does not have an owner' >>"$BT_TEST_DIR/bluez-events" ;;
  start-bluez) echo 'The name org.bluez is owned by :1.1' >>"$BT_TEST_DIR/bluez-events" ;;
  is-blocked)
    state=$(<"$BT_TEST_DIR/rfkill")
    if [[ $state == "delayed" ]]; then
      echo query-delayed >>"$BT_TEST_DIR/log"
      echo start >"$BT_TEST_DIR/query-started"
      read -r _ <"$BT_TEST_DIR/query-release"
    fi
    [[ $state == "blocked" ]]
    ;;
esac
SH
# rfkill event: the switch changes the panel follows while the radio is off.
cat >"$stage/bin/rfkill" <<'SH'
#!/bin/bash
[[ $1 == event ]] && exec tail -n+1 -F "$BT_TEST_DIR/rfkill-events" 2>/dev/null
SH
cat >"$stage/bin/gdbus" <<'SH'
#!/bin/bash
echo 'The name org.bluez is owned by :1.1'
exec tail -n+1 -F "$BT_TEST_DIR/bluez-events" 2>/dev/null
SH
chmod +x "$stage/bin/omarchy-bluetooth-power" "$stage/bin/rfkill" "$stage/bin/gdbus"
ln -s omarchy-bluetooth-power "$stage/bin/omarchy-bluetooth"
: >"$stage/rfkill-events"
: >"$stage/bluez-events"
mkfifo "$stage/query-started" "$stage/query-release" "$stage/power-requested"
echo unblocked >"$stage/rfkill"

printf 'en\n' >"$stage/language"
turned_off_text=$(jq -er '."bluetooth.turnedOff" | strings | select(length > 0)' "$ROOT/default/i18n/en/shell.json")
output=$(HOME="$stage/home" OMARCHY_PATH="$ROOT" OMARCHY_LANGUAGE_FILE="$stage/language" \
  PATH="$stage/bin:$PATH" BT_TEST_DIR="$stage" BT_TEST_TURNED_OFF="$turned_off_text" \
  timeout 30 quickshell -p "$stage" --no-color 2>&1) || fail "bluetooth radio-off fixture exits cleanly" "$output"
[[ $output == *"RESULT pass"* ]] || fail "bluetooth radio-off runtime assertions pass" "$output"
if rg -q 'RESULT fail|ReferenceError|TypeError|Error:|Unable to assign|Binding loop' <<< "$output"; then
  fail "bluetooth radio-off fixture has no QML errors" "$output"
fi
grep -qx "omarchy-bluetooth on" "$stage/log" || fail "the panel switch turns a blocked radio back on"
grep -qx query-delayed "$stage/log" || fail "the runtime test overlaps an in-flight rfkill query"
pass "bluetooth widget handles power, missing hardware, blocked startup, BlueZ stop/start, and unplug in QML"
