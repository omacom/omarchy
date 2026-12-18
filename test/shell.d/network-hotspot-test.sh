#!/bin/bash

set -euo pipefail
source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

python - "$ROOT/bin/omarchy-network-hotspot" <<'PY'
import json
import os
import runpy
import subprocess
import sys
from unittest.mock import Mock, patch

helper = runpy.run_path(sys.argv[1])
NM, run = helper["NM"], helper["run"]
error = helper["HotspotError"]
iface = "wlan-test"
data = dict(ssid=" Café:42 ", password=" x$ ' :! ", band="bg", uplink="eth-test")
key = helper["profile_uuid"](iface)
client = Mock()
device = Mock(spec=NM.DeviceWifi)
client.get_device_by_iface.return_value = device
device.get_capabilities.return_value = NM.DeviceWifiCapabilities.AP
device.get_active_connection.return_value = None
device.get_iface.return_value = iface
client.get_connection_by_uuid.return_value = None

assert run(client, "status", iface, {})["exists"] is False
for changes in (dict(ssid="🙂"*9), dict(password="short"), dict(band="usb")):
    try:
        run(client, "save", iface, data | changes)
    except error:
        pass
    else:
        raise AssertionError(changes.keys())
client.get_dbus_connection.assert_not_called()

run(client, "save", iface, data)
call = client.get_dbus_connection().call_sync.call_args.args
assert call[3] == "AddConnection"
settings, = call[4].unpack()
assert settings["connection"]["autoconnect"] is False
assert settings["connection"]["permissions"]
assert settings["802-11-wireless"]["mode"] == "ap"
assert bytes(settings["802-11-wireless"]["ssid"]).decode() == data["ssid"]
assert settings["802-11-wireless-security"]["psk"] == data["password"]
assert settings["ipv4"]["method"] == "shared"
assert settings["ipv4"]["address-data"] == [{"address": "10.42.77.1", "prefix": 24}]

profile = helper["configure"](None, iface, data)
client.get_connection_by_uuid.return_value = profile
assert run(client, "status", iface, {}) == dict(interface=iface, active=False, exists=True, ssid=data["ssid"], band="bg", bands=["auto", "bg", "a"], hidden=False, shared=False)
assert data["password"] not in json.dumps(run(client, "status", iface, {}))
device.get_active_connection.return_value = Mock()
with patch("subprocess.run") as nmcli, patch.dict(run.__globals__, uplink_for=lambda _: "eth-test"), patch("subprocess.check_output") as routes:
    routes.return_value = json.dumps([{"dst": "10.42.77.0/24", "dev": iface}])
    run(client, "stop", iface, {})
    nmcli.assert_not_called()
    device.get_active_connection.return_value.get_uuid.return_value = "old-profile"
    run(client, "start", iface, {})
    started = nmcli.call_count
    routes.return_value = json.dumps([{"dst": "10.42.0.0/16", "dev": "eth-test"}])
    try:
        run(client, "start", iface, {})
    except error as exc:
        assert str(exc) == "subnet" and nmcli.call_count == started
    else:
        raise AssertionError("hotspot started on a conflicting subnet")
    assert nmcli.call_args.args[0] == ["nmcli", "--wait", "30", "connection", "up", "uuid", key, "ifname", iface]
    active = device.get_active_connection.return_value
    active.get_uuid.return_value = key
    active.get_path.return_value = "/active/17"
    run(client, "stop", iface, {})
    assert nmcli.call_args.args[0][-2:] == ["apath", "/active/17"]

device.get_active_connection.return_value = None
with patch.object(NM.Client, "new", return_value=client), patch("subprocess.run") as nmcli:
    nmcli.side_effect = [subprocess.CalledProcessError(1, "nmcli"), None]
    try:
        helper["activate"](key, iface, "old-profile")
    except subprocess.CalledProcessError:
        assert nmcli.call_args.args[0][-4:] == ["uuid", "old-profile", "ifname", iface]
    else:
        raise AssertionError("hotspot activation failure was hidden")

device.get_capabilities.return_value |= NM.DeviceWifiCapabilities.FREQ_VALID | NM.DeviceWifiCapabilities.FREQ_2GHZ
assert run(client, "status", iface, {})["bands"] == ["bg"]
device.get_capabilities.return_value = NM.DeviceWifiCapabilities.AP
profile.commit_changes = Mock()
profile.get_secrets = Mock(return_value=call[4].get_child_value(0))
run(client, "save", iface, dict(ssid="Updated", band="a", password=""))
profile.commit_changes.assert_called_once_with(True, None)
assert profile.get_setting_wireless_security().props.psk == data["password"]
assert profile.get_setting_wireless().props.band == "a"
run(client, "save", iface, dict(ssid="Updated", band="auto", password="", hidden=True))
state = run(client, "status", iface, {})
assert state["band"] == "auto" and state["hidden"]

rules = helper["firewall_rules"](iface, "eth-test")
assert len(rules) == 4
assert ["out", "on", "eth-test"] == rules[-1][5:8]
assert rules[-1][-1] == "10.42.77.0/24"

with patch.dict(run.__globals__, ufw=Mock(return_value="")):
    ufw = run.__globals__["ufw"]
    save = Mock(side_effect=error("failed"))
    try:
        helper["update_firewall"](rules, "omarchy-hotspot-test", save)
    except error:
        assert ufw.call_args_list[-4].args[:4] == ("--force", "route", "delete", "allow")
        assert ufw.call_args_list[-1].args[:3] == ("--force", "delete", "allow")
    else:
        raise AssertionError("failed profile write did not abort firewall setup")

assert not helper["valid_ssid"]("AP\x1b[5m")
assert helper["terminal_text"]("AP\x1b[5m") == "AP�[5m"
assert helper["valid_password"]("a" * 64) and not helper["valid_password"]("x" * 64)
existing = helper["configure"](None, iface, data)
old_ipv4 = existing.get_setting_ip4_config().get_address(0).get_address()
helper["configure_wireless"](existing, dict(ssid="Future name", password="secret123", band="a", hidden=True))
assert existing.get_setting_ip4_config().get_address(0).get_address() == old_ipv4
assert existing.get_setting_by_name("user").get_data(helper["UPLINK_KEY"]) == data["uplink"]

assert helper["parse_stations"](
    "Station 02:00:00:00:00:01 (on wlan-test)\n"
    "\trx bytes:\t1024\n\ttx bytes:\t3072\n"
    "Station 02:00:00:00:00:02 (on wlan-test)\n\ttx bytes: 0\n"
) == {"02:00:00:00:00:01": {"rx": 1024, "tx": 3072}, "02:00:00:00:00:02": {"tx": 0}}
assert helper["client_addresses"]([
    {"dst": "192.0.2.10", "lladdr": "02:00:00:00:00:01", "state": ["STALE"]},
    {"dst": "192.0.2.11", "lladdr": "02:00:00:00:00:02", "state": ["FAILED"]},
]) == {"02:00:00:00:00:01": "192.0.2.10"}
assert helper["client_names"](
    "0 02:00:00:00:00:01 192.0.2.10 mobile *\n"
    "0 02:00:00:00:00:02 192.0.2.11 bad\x1b[4m *\n"
) == {"02:00:00:00:00:01": "mobile"}
assert helper["format_bytes"](1024) == "1.0 KiB" and helper["format_bytes"](None) == "–"

combinations = "\tvalid interface combinations:\n\t\t * #{ managed } <= 1, #{ AP, P2P-client, P2P-GO } <= 1,\n\t\t   total <= 2, #channels <= 1\n\tHT Capability overrides:\n"
assert helper["concurrent"](combinations)
assert not helper["concurrent"](combinations.replace("AP, ", ""))
assert not helper["concurrent"](combinations.replace("total <= 2", "total <= 1"))
assert not helper["concurrent"]("\tvalid interface combinations:\n\t\t * #{ managed, AP } <= 1,\n\t\t   total <= 1, #channels <= 1\n")
assert not helper["concurrent"]("")
assert helper["shared_mac"]("c0:35:32:9d:72:9d") == "c2:35:32:9d:72:9c"
shared = helper["SHARED_IFACE"]
config = helper["shared_config"]("Café \"q\"".encode(), 'pa"ss word', 5745, True)
assert "ssid=436166c3a9202271" in config and 'pa"ss' not in config and "frequency=5745" in config
assert "mode=2" in config and "ignore_broadcast_ssid=1" in config
assert f"psk={'a' * 64}" in helper["shared_config"](b"x", "a" * 64, 2412, False)
reader, writer = os.pipe()
os.write(writer, b"phy#0: scan started\nwlan-test (phy #0): disconnected\nwlan-te")
lines, pending = helper["read_lines"](reader, b"")
assert lines == ["phy#0: scan started", "wlan-test (phy #0): disconnected"] and pending == b"wlan-te"
os.write(writer, b"st (phy #0): ch_switch_started_notify\n")
assert helper["read_lines"](reader, pending) == (["wlan-test (phy #0): ch_switch_started_notify"], b"")
os.close(reader), os.close(writer)

station = Mock()
station.get_state.return_value = NM.ActiveConnectionState.ACTIVATED
station.get_connection.return_value.get_setting_wireless.return_value.props.mode = "infrastructure"
station.get_uuid.return_value = "home-wifi"
device.get_active_connection.return_value = station
profile.get_setting_by_name("user").set_data(helper["UPLINK_KEY"], iface)
profile.get_setting_by_name("user").set_data(helper["AP_KEY"], shared)
with patch.dict(run.__globals__, supports_concurrent=lambda _: True, uplink_for=lambda ap: iface if ap == shared else "",
                check_subnet=Mock(), shared_running=lambda _: False), patch("subprocess.run") as calls:
    assert helper["ap_interface"](device) == shared
    calls.return_value.returncode = 0
    run(client, "start", iface, {})
    assert calls.call_args.args[0][0] == "pkexec" and calls.call_args.args[0][2:] == ["shared-start", iface]
    profile.get_setting_by_name("user").set_data(helper["AP_KEY"], iface)
    try:
        run(client, "start", iface, {})
    except error as exc:
        assert str(exc) == "firewall"
    else:
        raise AssertionError("a grant for the adapter itself started a hotspot beside Wi-Fi")
with patch.dict(run.__globals__, supports_concurrent=lambda _: False):
    assert helper["ap_interface"](device) == iface
with patch.dict(run.__globals__, shared_running=lambda name: name == iface), patch("subprocess.run") as calls:
    calls.return_value.returncode = 0
    assert run(client, "status", iface, {})["active"] and run(client, "status", iface, {})["shared"]
    run(client, "stop", iface, {})
    assert calls.call_args.args[0][2:] == ["shared-stop", iface]
    try:
        run(client, "save", iface, data | {"uplink": iface})
    except error as exc:
        assert str(exc) == "stopFirst"
    else:
        raise AssertionError("changed the firewall grant of a running hotspot")
spare = Mock(spec=NM.DeviceWifi)
spare.get_iface.return_value = "wlan-spare"
spare.get_capabilities.return_value = NM.DeviceWifiCapabilities.AP
spare.get_state.return_value = NM.DeviceState.DISCONNECTED
spare.get_active_connection.return_value = None
device.get_state.return_value = NM.DeviceState.ACTIVATED
client.get_devices.return_value = [spare, device]
client.get_connection_by_uuid.side_effect = lambda key: profile if key == helper["profile_uuid"](iface) else None
with patch.dict(run.__globals__, shared_running=lambda name: name == iface):
    assert run(client, "status", "", {})["interface"] == iface
with patch.dict(run.__globals__, shared_running=lambda _: False):
    assert run(client, "status", "", {})["interface"] == "wlan-spare"
client.get_connection_by_uuid.side_effect = None
device.get_active_connection.return_value = None

profile.get_setting_by_name("user").set_data(helper["OWNER_KEY"], None)
for action in ("save", "start", "stop"):
    try:
        run(client, action, iface, data)
    except error as exc:
        assert str(exc) == "conflict"
    else:
        raise AssertionError("UUID collision accepted")
PY
pass "hotspot validation, ownership, shared settings, private credentials, updates, and device-specific activation"
