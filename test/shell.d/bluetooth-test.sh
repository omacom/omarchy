#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

run_node_test <<'JS'
const fs = require('fs')
const bluetooth = requireFromRoot('shell/plugins/panels/bluetooth/Model.js')
const panelSource = fs.readFileSync(root + '/shell/plugins/panels/bluetooth/Panel.qml', 'utf8')

assert(/IpcHandler[\s\S]*?function toggleBluetooth\(\) \{ root\.toggleBluetooth\(\) \}/.test(panelSource), 'bluetooth exposes the radio toggle over IPC')
assert(/manageIpc: false/.test(panelSource), 'bluetooth owns its IPC handler so it can extend the target methods')

// Writing adapter.enabled sets BlueZ Powered, which does not survive a reboot.
assert(/function toggleBluetooth\(\)[\s\S]*?execDetached\(\["omarchy-bluetooth", adapter\.enabled \? "off" : "on"\]\)/.test(panelSource), 'bluetooth toggles the radio through omarchy-bluetooth')
assert(/if \(radioBlocked\) Quickshell\.execDetached\(\["omarchy-bluetooth", "on"\]\)/.test(panelSource), 'bluetooth turns a vanished blocked radio back on')
assert(!/adapter\.enabled = /.test(panelSource), 'bluetooth never writes the adapter power state directly')

assert(/if \(finishedConnecting\) \{[\s\S]*?scheduleAudioOutputSwitch\(found\)[\s\S]*?root\.close\(\)/.test(panelSource), 'bluetooth closes the panel after a requested connection succeeds')

// Discovery is a BlueZ session that nothing ends at panel close: it persists
// until StopDiscovery or until quickshell's D-Bus connection drops with the
// shell, and a leaked session keeps the radio in inquiry, starving A2DP audio
// on the same controller. The panel tracks the stop it owes and settles it
// once closed.
const retryTimer = panelSource.match(/id: discoveryRetry[\s\S]*?onTriggered: \{[\s\S]*?\n {4}\}/)
assert(retryTimer, 'bluetooth has the discovery retry timer')
assert(/owesDiscoveryStop = true/.test(retryTimer[0]), 'bluetooth takes on the stop it owes when it starts discovery')
assert(/attempts < 5/.test(retryTimer[0]) || /attempts < 5/.test(panelSource), 'bluetooth bounds discovery retry attempts')
assert(/discoveryRetry\.attempts = 0/.test(panelSource), 'bluetooth resets discovery retry budget on open or success')
assert(/function onEnabledChanged\(\) \{\s*if \(root\.adapter\.enabled\) discoveryRetry\.attempts = 0/.test(panelSource), 'bluetooth resets discovery retry budget when the radio comes back on')
assert(/onAdapterChanged: discoveryRetry\.attempts = 0/.test(panelSource), 'bluetooth resets discovery retry budget for a different adapter')

// Quickshell only forwards a discovering write that differs from BlueZ's last
// confirmed state, so a stop written in the same instant as an in-flight
// StartDiscovery would be swallowed. Binding the stop timer to the confirmed
// state means a confirmation landing at any point after close re-arms it.
const stopTimer = panelSource.match(/id: discoveryStop[\s\S]*?onTriggered: \{[\s\S]*?\n {4}\}/)
assert(stopTimer, 'bluetooth has the discovery stop timer')
assert(/running: !root\.opened && root\.owesDiscoveryStop[\s\S]*discovering === true/.test(stopTimer[0]), 'bluetooth arms the stop off the confirmed discovery state while closed')
assert(/discovering = false/.test(stopTimer[0]), 'bluetooth stops discovery after the panel closes')

// One widget instance exists per monitor and they share the default adapter,
// so a closing instance hands the scan to a panel still open on another
// monitor instead of stopping it — that is the popout handoff between
// monitors.
assert(/function openSibling\(\)/.test(panelSource), 'bluetooth can see panel instances on other monitors')
assert(/sibling\.owesDiscoveryStop = true/.test(stopTimer[0]), 'bluetooth moves the stop it owes to an open panel on another monitor instead of stopping its scan')

// The debt clears when BlueZ confirms discovery down, and a destroyed
// instance hands it to a surviving sibling instead of taking it to the grave.
assert(/onDiscoveringChanged[\s\S]{0,120}owesDiscoveryStop = false/.test(panelSource), 'bluetooth settles the stop it owes once discovery is confirmed down')
assert(/Component\.onDestruction: \{[\s\S]{0,400}owesDiscoveryStop = true[\s\S]{0,200}discovering = false/.test(panelSource), 'bluetooth passes the stop it owes to a sibling when an instance is destroyed')

assert(bluetooth.isUuidLike('0000110b-0000-1000-8000-00805f9b34fb'), 'bluetooth detects UUID-like names')
assert(bluetooth.isAddressLike('AA:BB:CC:DD:EE:FF'), 'bluetooth detects address-like names')
assertEqual(bluetooth.normalizedAddress('AA:BB_CC-dd-ee-ff'), 'aabbccddeeff', 'bluetooth normalizes BlueZ and PipeWire address formats')
assert(!bluetooth.hasHumanName({ name: 'AA:BB:CC:DD:EE:FF' }), 'bluetooth rejects address-only device labels')
assert(bluetooth.hasHumanName({ deviceName: 'MX Master 3S' }), 'bluetooth accepts human device labels')
assert(bluetooth.rfkillSoftBlocked('blocked\n'), 'bluetooth reads a soft-blocked radio as off')
assert(bluetooth.rfkillSoftBlocked('unblocked\nblocked\n'), 'bluetooth reads any blocked switch as off')
assert(!bluetooth.rfkillSoftBlocked('unblocked\nunblocked\n'), 'bluetooth does not mistake "unblocked" for blocked')
assert(!bluetooth.rfkillSoftBlocked(''), 'bluetooth treats no switches as missing, not off')

const devices = [
  { name: 'Speaker', connected: false, paired: true, address: '2' },
  { name: 'Headphones', connected: true, address: '1' },
  { name: 'Keyboard', connected: false, address: '3', icon: 'input-keyboard' },
  { name: 'AA:BB:CC:DD:EE:FF', connected: true, address: '4' },
  { name: 'Mouse', connected: false, trusted: true, address: '5' },
  { name: 'Streetlight', connected: false, address: '9' }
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
assertDeepEqual(lists.discovered.map(bluetooth.deviceLabel), ['Keyboard'], 'bluetooth groups class-bearing discovered devices')
assertDeepEqual(lists.other.map(bluetooth.deviceLabel), ['Streetlight'], 'bluetooth groups classless discovered devices apart')
assertDeepEqual(bluetooth.visibleSections(lists, true, false), ['connected', 'known', 'discovered', 'otherHeader'], 'bluetooth offers the classless group while scanning')
assertDeepEqual(bluetooth.visibleSections(lists, true, true), ['connected', 'known', 'discovered', 'otherHeader', 'other'], 'bluetooth reveals the classless group on request')
assertDeepEqual(bluetooth.visibleSections(lists, false), ['connected', 'known'], 'bluetooth hides discovered sections when not scanning')
assert(
  bluetooth.deviceHasClass({ icon: 'input-keyboard' }) && !bluetooth.deviceHasClass({ icon: '' }) && !bluetooth.deviceHasClass({ icon: 'unknown' }),
  'bluetooth treats only a real BlueZ class as identifying a device'
)

const arrayLikeLists = bluetooth.deviceLists({
  0: { name: 'Earbuds', connected: true, address: '6' },
  1: { name: 'Trackpad', paired: true, address: '7' },
  2: { name: 'Gamepad', address: '8', icon: 'input-gaming' },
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

# CLI tests for `omarchy-bluetooth` (`omarchy bluetooth ...`).
cli_tmp=$(mktemp -d)
trap 'rm -rf "$device_tmp" "$cli_tmp"' EXIT

mkdir -p "$cli_tmp/bin" "$cli_tmp/state"
BT_STATE_DIR="$cli_tmp/state"
printf 'yes\n' >"$BT_STATE_DIR/powered"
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
    if os.environ.get("TEST_NO_CTRL") != "1":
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
        print("Device AA:BB:CC:DD:EE:05 JBL Go 3")
        print("Device AA:BB:CC:DD:EE:06 Lone Tracker")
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
    if mac == "AA:BB:CC:DD:EE:05":
        print("Device AA:BB:CC:DD:EE:05 (random)")
        print("\tName: JBL Go 3")
        print("\tAlias: JBL Go 3")
        print("\tPaired: no")
        print("\tBonded: no")
        print("\tTrusted: no")
        print("\tConnected: no")
        print("\tUUID: Google (0000fe2c-0000-1000-8000-00805f9b34fb)")
        raise SystemExit(0)
    if mac == "AA:BB:CC:DD:EE:06":
        print("Device AA:BB:CC:DD:EE:06 (random)")
        print("\tName: Lone Tracker")
        print("\tAlias: Lone Tracker")
        print("\tPaired: no")
        print("\tBonded: no")
        print("\tTrusted: no")
        print("\tConnected: no")
        print("\tUUID: Google (0000fe2c-0000-1000-8000-00805f9b34fb)")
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
exit 0
SH

# BlueZ over D-Bus, for adapters other than bluetoothctl's default. The second
# adapter and its speaker exist only with TEST_SECOND_ADAPTER=1.
cat >"$cli_tmp/bin/busctl" <<'PY'
#!/usr/bin/python3
import json
import os
import sys

state = os.environ["TEST_STATE_DIR"]
args = [a for a in sys.argv[1:] if not a.startswith("--")]
speaker = "/org/bluez/hci1/dev_AA_BB_CC_DD_EE_05"

with open(os.path.join(state, "bt.log"), "a", encoding="utf-8") as log:
    log.write("busctl " + " ".join(args) + "\n")

def read_s(name, default=""):
    try:
        return open(os.path.join(state, name), encoding="utf-8").read().strip()
    except OSError:
        return default

def write_s(name, value):
    with open(os.path.join(state, name), "w", encoding="utf-8") as fh:
        fh.write(value + "\n")

def v(kind, data):
    return {"type": kind, "data": data}

if args[-1:] == ["GetManagedObjects"]:
    objects = {"/org/bluez/hci0": {"org.bluez.Adapter1": {"Address": v("s", "50:2E:66:58:2A:60"), "Powered": v("b", True)}}}
    if os.environ.get("TEST_SECOND_ADAPTER") == "1":
        objects["/org/bluez/hci1"] = {"org.bluez.Adapter1": {"Address": v("s", "11:22:33:44:55:66"), "Powered": v("b", read_s("hci1_powered", "yes") == "yes")}}
        if read_s("remote_present", "yes") == "yes":
            objects[speaker] = {
                "org.bluez.Device1": {
                    "Address": v("s", "AA:BB:CC:DD:EE:05"),
                    "Name": v("s", "Marley Get Together"),
                    "Alias": v("s", "Marley Get Together"),
                    "Paired": v("b", True),
                    "Trusted": v("b", True),
                    "Connected": v("b", read_s("remote_connected", "no") == "yes"),
                    "UUIDs": v("as", ["0000110b-0000-1000-8000-00805f9b34fb"]),
                    "Adapter": v("o", "/org/bluez/hci1"),
                },
                "org.bluez.Battery1": {"Percentage": v("y", 70)},
            }
        if os.environ.get("TEST_DUPLICATE") == "1":
            airpods = {"Address": v("s", "AA:BB:CC:DD:EE:01"), "Name": v("s", "AirPods Pro"), "Paired": v("b", True)}
            objects["/org/bluez/hci0/dev_AA_BB_CC_DD_EE_01"] = {"org.bluez.Device1": airpods}
            objects["/org/bluez/hci1/dev_AA_BB_CC_DD_EE_01"] = {"org.bluez.Device1": {**airpods, "Connected": v("b", True)}}
    print(json.dumps({"type": "a{oa{sa{sv}}}", "data": [objects]}))
elif args[:3] == ["call", "org.bluez", speaker] and args[-1] in ("Connect", "Disconnect"):
    write_s("remote_connected", "yes" if args[-1] == "Connect" else "no")
elif args[:2] == ["set-property", "org.bluez"] and args[2:5] == ["/org/bluez/hci1", "org.bluez.Adapter1", "Powered"]:
    write_s("hci1_powered", "yes")
elif args[:2] == ["call", "org.bluez"] and args[-2:] == ["o", speaker]:
    write_s("remote_present", "no")
PY

chmod +x "$cli_tmp/bin/bluetoothctl" "$cli_tmp/bin/rfkill" "$cli_tmp/bin/busctl"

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
assert [d["label"] for d in devs] == ["AirPods Pro", "MX Master 3S", "JBL Go 3", "Lone Tracker"], devs
assert "AA:BB:CC:DD:EE:05" not in {d["address"] for d in devs}, devs
PY
out=$(bt_cli list --all --json)
python3 - "$out" <<'PY'
import json, sys
devs = json.loads(sys.argv[1])
addrs = {d["address"] for d in devs}
assert len(devs) == 6 and "AA:BB:CC:DD:EE:04" in addrs and "AA:BB:CC:DD:EE:05" in addrs, devs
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

export TEST_SECOND_ADAPTER=1
out=$(bt_cli list --paired --json)
python3 - "$out" <<'PY'
import json, sys
devs = {d["label"]: d for d in json.loads(sys.argv[1])}
assert devs["Marley Get Together"]["battery"] == 70 and devs["Marley Get Together"]["profiles"] == ["Audio Sink"], devs
PY
: >"$BT_STATE_DIR/bt.log"
bt_cli connect "Marley Get Together" >/dev/null || fail "connect a device on a second adapter by name"
grep -q "busctl call org.bluez /org/bluez/hci1/dev_AA_BB_CC_DD_EE_05 org.bluez.Device1 Connect" "$BT_STATE_DIR/bt.log" ||
  fail "connect drives the second adapter's device over D-Bus" "$(cat "$BT_STATE_DIR/bt.log")"
! grep -q "bluetoothctl.* connect" "$BT_STATE_DIR/bt.log" || fail "connect must not ask the default controller"
bt_cli disconnect -- /org/bluez/hci1/dev_AA_BB_CC_DD_EE_05 >/dev/null || fail "disconnect a device by its object path"
[[ $(cat "$BT_STATE_DIR/remote_connected") == "no" ]] || fail "disconnect by path reaches the second adapter"
printf 'no\n' >"$BT_STATE_DIR/hci1_powered"
bt_cli forget AA:BB:CC:DD:EE:05 >/dev/null || fail "forget a device on a second adapter by MAC"
grep -q "busctl set-property org.bluez /org/bluez/hci1 org.bluez.Adapter1 Powered b true" "$BT_STATE_DIR/bt.log" ||
  fail "forget powers the device's own adapter"
grep -q "busctl call org.bluez /org/bluez/hci1 org.bluez.Adapter1 RemoveDevice o /org/bluez/hci1/dev_AA_BB_CC_DD_EE_05" "$BT_STATE_DIR/bt.log" ||
  fail "forget removes the device from its own adapter"
: >"$BT_STATE_DIR/bt.log"
TEST_DUPLICATE=1 bt_cli disconnect -- /org/bluez/hci0/dev_AA_BB_CC_DD_EE_01 >/dev/null || fail "disconnect by a default-adapter path"
grep -q "bluetoothctl --timeout 10 disconnect AA:BB:CC:DD:EE:01" "$BT_STATE_DIR/bt.log" &&
  ! grep -q "busctl call org.bluez /org/bluez/hci1/dev_AA_BB_CC_DD_EE_01" "$BT_STATE_DIR/bt.log" ||
  fail "a default-adapter path acts there even when another adapter has the same device connected" "$(cat "$BT_STATE_DIR/bt.log")"
unset TEST_SECOND_ADAPTER
pass "bluetooth CLI lists and drives devices on an adapter other than the default"

status=0
bt_cli scan --timeout 0 >/dev/null 2>&1 || status=$?
(( status == 2 )) || fail "invalid --timeout should exit 2" "got $status"
pass "bluetooth CLI scan rejects out-of-range --timeout with exit 2"

# Direct IPC (`omarchy-shell omarchy.bluetooth open|show|toggle|close|hide`)
# lands on whichever per-monitor copy claimed the target first; lifecycle
# methods must route through the shell's monitor-aware router so open/show
# target the focused monitor and close/hide/toggle reach an open copy on any
# monitor instead of leaving discovery running on an unseen output.
run_node_test <<'JS'
const fs = require('fs')
const bar = requireFromRoot('shell/plugins/bar/BarModel.js')
const panelSource = fs.readFileSync(path.join(root, 'shell/plugins/panels/bluetooth/Panel.qml'), 'utf8')
const ipcStart = panelSource.indexOf('ShellIpc {')
assert(ipcStart >= 0, 'bluetooth panel defines a ShellIpc block')

let depth = 0
let ipcEnd = -1
for (let i = panelSource.indexOf('{', ipcStart); i < panelSource.length; i++) {
  if (panelSource[i] === '{') depth++
  else if (panelSource[i] === '}' && --depth === 0) {
    ipcEnd = i
    break
  }
}
assert(ipcEnd > ipcStart, 'bluetooth panel ShellIpc block is balanced')

const ipcFunctions = panelSource
  .slice(panelSource.indexOf('{', ipcStart) + 1, ipcEnd)
  .replace(/^\s*target:\s*[^\n]*$/m, '')
const bindIpc = (panelRoot) =>
  new Function('root', `${ipcFunctions}\nreturn { open, close, show, hide, toggle, toggleBluetooth }`)(panelRoot)

let focusedScreen = 'DP-3'
const makePanel = (screenName) => {
  const panel = {
    screenName,
    moduleName: 'omarchy.bluetooth',
    opened: false,
    bar: null,
    open() { this.opened = true },
    close() { this.opened = false },
    toggle() { this.opened ? this.close() : this.open() },
    toggleBluetooth() {}
  }
  return panel
}

const headless = makePanel('HEADLESS-1')
const dp3 = makePanel('DP-3')
const slots = [headless, dp3].map((panel) => ({
  slot: { moduleName: panel.moduleName, visible: true, width: 24, height: 26, activeItem: panel },
  screenName: panel.screenName
}))

const pickPanel = (id) => {
  if (id !== 'omarchy.bluetooth') return null
  const candidates = slots.map((entry) => ({
    slot: entry.slot,
    screenName: entry.screenName,
    opened: entry.slot.activeItem.opened === true
  }))
  const chosen = bar.pickPanelSlot(candidates, focusedScreen)
  return chosen ? chosen.activeItem : null
}

const fakeBar = {
  shell: {
    summon(id) {
      const item = pickPanel(id)
      if (!item) return false
      item.open()
      return true
    },
    hide(id) {
      const item = pickPanel(id)
      if (!item) return false
      item.close()
      return true
    },
    toggle(id, payload) {
      const item = pickPanel(id)
      if (!item) return false
      return item.opened ? this.hide(id) : this.summon(id, payload)
    }
  }
}
headless.bar = fakeBar
dp3.bar = fakeBar

// First monitor's copy owns the ShellIpc target, as in multi-monitor bars.
const ipc = bindIpc(headless)

ipc.open()
assertEqual(dp3.opened, true, 'bluetooth IPC open targets the focused monitor')
assertEqual(headless.opened, false, 'bluetooth IPC open does not open the unfocused first monitor')

// Moving focus elsewhere must still let close/hide/toggle dismiss the open copy.
focusedScreen = 'HEADLESS-1'
ipc.close()
assertEqual(dp3.opened, false, 'bluetooth IPC close dismisses the open panel even after focus moves')
assertEqual(headless.opened, false, 'bluetooth IPC close leaves the unfocused copy closed')

focusedScreen = 'DP-3'
ipc.show()
assertEqual(dp3.opened, true, 'bluetooth IPC show targets the focused monitor')
assertEqual(headless.opened, false, 'bluetooth IPC show leaves the unfocused first monitor closed')

focusedScreen = 'HEADLESS-1'
ipc.hide()
assertEqual(dp3.opened, false, 'bluetooth IPC hide dismisses the open panel on another monitor')

focusedScreen = 'DP-3'
ipc.toggle()
assertEqual(dp3.opened, true, 'bluetooth IPC toggle opens the focused monitor when closed')
assertEqual(headless.opened, false, 'bluetooth IPC toggle leaves the unfocused first monitor closed')

focusedScreen = 'HEADLESS-1'
ipc.toggle()
assertEqual(dp3.opened, false, 'bluetooth IPC toggle closes the open panel even after focus moves')

// Standalone fallback when bar.shell is unavailable still acts on root directly.
const standalone = makePanel('eDP-1')
const standaloneIpc = bindIpc(standalone)
standaloneIpc.open()
assertEqual(standalone.opened, true, 'bluetooth IPC open falls back to root without bar.shell')
standaloneIpc.close()
assertEqual(standalone.opened, false, 'bluetooth IPC close falls back to root without bar.shell')
standaloneIpc.toggle()
assertEqual(standalone.opened, true, 'bluetooth IPC toggle falls back to root without bar.shell')
JS
