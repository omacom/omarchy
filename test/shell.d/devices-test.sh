#!/bin/bash

set -euo pipefail

source "$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)/base-test.sh"

require_command python3

ROOT="$ROOT" python3 - <<'PY'
"""Hardware-free tests for backend/devices.py.

Run from the plugin root:  python3 -m unittest discover -s tests -v

Everything is mocked: sysfs lives in a temp dir, CLIs are faked via run_cmd,
and hidraw I/O goes through an in-memory fake device. Nothing touches real
hardware, BlueZ, PipeWire or solaar.
"""

from __future__ import annotations

import contextlib
import fcntl
import importlib.util
import io
import json
import os
import shlex
import sys
import tempfile
import unittest
from pathlib import Path
from typing import Any, Callable
from unittest import mock

import importlib.machinery
ROOT = Path(os.environ["ROOT"])
_loader = importlib.machinery.SourceFileLoader("devices", str(ROOT / "bin" / "omarchy-device-hub"))
_spec = importlib.util.spec_from_loader(_loader.name, _loader)
devices = importlib.util.module_from_spec(_spec)
assert _spec.loader is not None
sys.modules["devices"] = devices
_spec.loader.exec_module(devices)

MAC = "AA:BB:CC:DD:EE:01"
MAC2 = "AA:BB:CC:DD:EE:02"


# ---------------------------------------------------------------------------
# Fakes
# ---------------------------------------------------------------------------

class FakeSys:
    """Temp /sys/class tree; patch devices.SYS_CLASS to it."""

    def __init__(self, root: Path) -> None:
        self.root = root
        (root / "power_supply").mkdir(parents=True, exist_ok=True)
        (root / "hidraw").mkdir(parents=True, exist_ok=True)

    def power_supply(self, name: str, **attrs: str) -> None:
        d = self.root / "power_supply" / name
        d.mkdir(parents=True, exist_ok=True)
        for k, v in attrs.items():
            (d / k).write_text(v + "\n")

    def hidraw(self, name: str, pid: str, ff05: bool, hid_name: str = "ATK NK mouse NANO dongle", vendor: str = "373B") -> None:
        d = self.root / "hidraw" / name / "device"
        d.mkdir(parents=True, exist_ok=True)
        (d / "uevent").write_text(f"DRIVER=hid-generic\nHID_ID=0003:0000{vendor}:0000{pid}\nHID_NAME={hid_name}\n")
        desc = b"\x05\x01\x09\x02" + (b"\x06\x05\xff\x09\x01" if ff05 else b"\x09\x06")
        (d / "report_descriptor").write_bytes(desc)


class FakeCLI:
    """Records every argv; responds via handler(argv) -> (rc, out, err)."""

    def __init__(self, handler: Callable[[list[str]], tuple[int, str, str] | None], tools: set[str]) -> None:
        self.handler = handler
        self.tools = tools
        self.calls: list[list[str]] = []

    def run_cmd(self, args: list[str], timeout: float = 4.0) -> tuple[int, str, str]:
        args = [os.path.basename(args[0])] + list(args[1:])  # which() returns /usr/bin/<tool>
        self.calls.append(args)
        res = self.handler(list(args))
        return res if res is not None else (1, "", "unhandled")

    def which(self, name: str) -> str | None:
        return f"/usr/bin/{name}" if name in self.tools else None

    def patch(self) -> contextlib.ExitStack:
        stack = contextlib.ExitStack()
        stack.enter_context(mock.patch.object(devices, "run_cmd", self.run_cmd))
        stack.enter_context(mock.patch.object(devices.shutil, "which", self.which))
        return stack

    def flat(self) -> list[str]:
        return [" ".join(c) for c in self.calls]


class FakeHid:
    """In-memory hidraw: responder(tx_bytes) -> list of rx reports queued for reading."""

    def __init__(self, responder: Callable[[bytes], list[bytes]], preload: list[bytes] | None = None) -> None:
        self.responder = responder
        self.rx: list[bytes] = list(preload or [])
        self.tx: list[bytes] = []
        self.opened: list[str] = []
        self.closed = 0

    def open(self, path: str) -> int:
        self.opened.append(path)
        return 99

    def close(self, fd: int) -> None:
        self.closed += 1

    def write(self, fd: int, data: bytes) -> int:
        self.tx.append(bytes(data))
        self.rx.extend(self.responder(bytes(data)))
        return len(data)

    def read(self, fd: int) -> bytes:
        if not self.rx:
            raise BlockingIOError
        return self.rx.pop(0)

    def wait(self, fd: int, timeout: float) -> bool:
        return bool(self.rx)

    def patch(self) -> contextlib.ExitStack:
        stack = contextlib.ExitStack()
        stack.enter_context(mock.patch.object(devices, "_hid_open", self.open))
        stack.enter_context(mock.patch.object(devices, "_hid_close", self.close))
        stack.enter_context(mock.patch.object(devices, "_hid_write", self.write))
        stack.enter_context(mock.patch.object(devices, "_hid_read", self.read))
        stack.enter_context(mock.patch.object(devices, "_hid_wait", self.wait))
        return stack


def rx_frame(cmd: int, payload: bytes, status: int = 0) -> bytes:
    raw = bytearray(64)
    raw[0], raw[1], raw[2], raw[5], raw[6] = 0x08, 0x72, status, cmd, len(payload)
    raw[7 : 7 + len(payload)] = payload
    return bytes(raw)


def tx_cmd(tx: bytes) -> int:
    return tx[6]


def tx_data(tx: bytes) -> bytes:
    return tx[8:]


def dpi_table(active: int, stages: list[tuple[int, int, bytes, int]]) -> bytes:
    out = bytearray((active, len(stages)))
    for x, y, bgr, flag in stages:
        out += x.to_bytes(2, "little") + y.to_bytes(2, "little") + bgr + bytes((flag,))
    return bytes(out.ljust(66, b"\x00"))


def atk_responder(table: bytes, state: dict[str, Any] | None = None) -> Callable[[bytes], list[bytes]]:
    """A healthy ATK V2 mouse."""
    state = state if state is not None else {}

    def respond(tx: bytes) -> list[bytes]:
        if tx[0] != 0x08 or tx[2] != 0x72:
            return []
        cmd = tx_cmd(tx)
        data = tx_data(tx)
        state.setdefault("cmds", []).append(cmd)
        if cmd == 0x07:
            return [rx_frame(0x07, bytes((77,)) + (3900).to_bytes(2, "little"))]
        if cmd == 0x0F:
            return [rx_frame(0x0F, b"\x00")]
        if cmd == 0x09:
            cfg = bytearray(18)
            cfg[2], cfg[5], cfg[6], cfg[7], cfg[8] = 0, 0, 1, 0, 0
            cfg[9:11] = (60).to_bytes(2, "little")
            cfg[11] = 4
            return [rx_frame(0x09, bytes(cfg))]
        if cmd == 0x17:
            addr = int.from_bytes(data[0:2], "little")
            n = data[2]
            mem = table[addr - 1 : addr - 1 + n]
            return [rx_frame(0x17, data[0:2] + bytes((n,)) + mem)]
        if cmd in (0x1C, 0x88, 0x4A):
            return [rx_frame(cmd, b"\x01\x02\x03\x04\x05\x06")]
        # SET commands ack with empty payload
        state.setdefault("sets", []).append((cmd, tx[3], tx[7], bytes(data[: tx[7]])))
        return [rx_frame(cmd, b"")]

    return respond


class TmpCase(unittest.TestCase):
    def setUp(self) -> None:
        self._tmp = tempfile.TemporaryDirectory()
        self.tmp = Path(self._tmp.name)
        self.sys = FakeSys(self.tmp / "sys")
        self.stack = contextlib.ExitStack()
        self.stack.enter_context(mock.patch.object(devices, "SYS_CLASS", self.tmp / "sys"))
        self.stack.enter_context(mock.patch.object(devices, "SOLAAR_CONFIG_PATH", self.tmp / "solaar.yaml"))
        self.stack.enter_context(mock.patch.dict(os.environ, {"XDG_RUNTIME_DIR": str(self.tmp)}))
        self.stderr = io.StringIO()
        self.stack.enter_context(contextlib.redirect_stderr(self.stderr))

    def tearDown(self) -> None:
        self.stack.close()
        self._tmp.cleanup()

    def run_main(self, *argv: str) -> tuple[int, dict[str, Any], str]:
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf):
            code = devices.main(list(argv))
        out = buf.getvalue()
        return code, json.loads(out), out


def busctl_json(entries: list[dict[str, Any]]) -> str:
    objs: dict[str, Any] = {"/org/bluez/hci0": {"org.bluez.Adapter1": {}}}
    for e in entries:
        path = f"/org/bluez/{e.get('hci', 'hci0')}/dev_{e['mac'].replace(':', '_')}"
        ifaces: dict[str, Any] = {
            "org.bluez.Device1": {
                "Address": {"type": "s", "data": e["mac"]},
                "Alias": {"type": "s", "data": e["name"]},
                "Icon": {"type": "s", "data": e.get("icon", "")},
                "Paired": {"type": "b", "data": e.get("paired", True)},
                "Connected": {"type": "b", "data": e.get("connected", False)},
                "UUIDs": {"type": "as", "data": e.get("uuids", [])},
            }
        }
        if "battery" in e:
            ifaces["org.bluez.Battery1"] = {"Percentage": {"type": "y", "data": e["battery"]}}
        objs[path] = ifaces
    return json.dumps({"type": "a{oa{sa{sv}}}", "data": [objs]})


PACTL_CARDS = f"""Card #42
\tName: bluez_card.{MAC.replace(':', '_')}
\tProfiles:
\t\ta2dp-sink: High Fidelity Playback (A2DP Sink) (sinks: 1, sources: 0, priority: 40, available: yes)
\t\theadset-head-unit: Headset Head Unit (HSP/HFP) (sinks: 1, sources: 1, priority: 30, available: yes)
\t\ta2dp-sink-ldac: High Fidelity Playback (LDAC) (sinks: 1, sources: 0, priority: 41, available: no)
\t\toff: Off (sinks: 0, sources: 0, priority: 0, available: yes)
\tActive Profile: a2dp-sink
"""


# ---------------------------------------------------------------------------
# B1: UPower regression
# ---------------------------------------------------------------------------

UPOWER_DUMP = """Device: /org/freedesktop/UPower/devices/battery_BAT0
  native-path:          BAT0
  power supply:         yes
  battery
    percentage:          55%

Device: /org/freedesktop/UPower/devices/line_power_AC
  native-path:          AC
  power supply:         yes
  line-power
    online:              yes

Device: /org/freedesktop/UPower/devices/gaming_input_ps_controller_battery
  native-path:          ps-controller-battery-xx
  model:                Wireless Controller
  power supply:         no
  gaming-input
    state:               discharging
    battery-level:       high
    percentage:          70%

Device: /org/freedesktop/UPower/devices/battery_hidpp_battery_2
  native-path:          hidpp_battery_2
  model:                Logitech K400 Plus
  power supply:         no
  keyboard
    state:               fully-charged
    battery-level:       full
    percentage:          100% (should be ignored)

Device: /org/freedesktop/UPower/devices/DisplayDevice
  power supply:         yes
  battery
    percentage:          55%

Daemon:
  daemon-version:  1.90
"""


class UPowerTests(TmpCase):
    def cli(self) -> FakeCLI:
        return FakeCLI(lambda a: (0, UPOWER_DUMP, "") if a[:2] == ["upower", "-d"] else None, {"upower"})

    def test_undeduped_device_does_not_raise(self) -> None:
        with self.cli().patch():
            devs = devices.discover_upower_devices()
        names = {d["name"]: d for d in devs}
        self.assertIn("Wireless Controller", names)
        pad = names["Wireless Controller"]
        self.assertEqual(pad["battery"]["percent"], 70)
        self.assertEqual(pad["battery"]["level"], "High")
        self.assertEqual(pad["kind"], "gamepad")

    def test_ignored_percentage_uses_level_and_skips_ac_and_display(self) -> None:
        with self.cli().patch():
            devs = devices.discover_upower_devices()
        names = {d["name"]: d for d in devs}
        k400 = names["Logitech K400 Plus"]
        self.assertIsNone(k400["battery"]["percent"])
        self.assertEqual(k400["battery"]["level"], "Full")
        self.assertEqual(k400["battery"]["status"], "full")
        ids = {d["id"] for d in devs}
        self.assertNotIn("upower:line_power_AC", ids)
        self.assertNotIn("upower:battery_BAT0", ids)
        self.assertNotIn("upower:DisplayDevice", ids)

    def test_upower_detail(self) -> None:
        with self.cli().patch():
            code, payload, _ = self.run_main("detail", "upower:gaming_input_ps_controller_battery")
        self.assertEqual(code, 0)
        self.assertTrue(payload["ok"])
        self.assertEqual(payload["device"]["battery"]["percent"], 70)
        self.assertNotIn("_native", payload["device"])


# ---------------------------------------------------------------------------
# B2: adapter isolation, malformed data, main catch-all
# ---------------------------------------------------------------------------

class IsolationTests(TmpCase):
    def test_failing_adapter_does_not_break_others(self) -> None:
        def boom() -> list[dict[str, Any]]:
            raise RuntimeError("kaboom")

        ok_dev = devices.finalize({
            "id": "ps:x", "name": "X", "shortName": "X", "kind": "device", "transport": "Wireless",
            "provider": "power_supply", "connected": True, "state": "connected",
            "battery": devices.battery_dict(50), "info": [], "controls": [],
        }, False)
        res = devices.run_adapters({"bad": boom, "good": lambda: [ok_dev]})
        self.assertEqual(res["bad"], [])
        self.assertEqual(res["good"], [ok_dev])
        self.assertIn("bad adapter failed", self.stderr.getvalue())

    def test_scan_survives_every_adapter_crashing(self) -> None:
        def boom() -> list[dict[str, Any]]:
            raise ValueError("bad")

        with mock.patch.object(devices, "ADAPTERS", {k: boom for k in devices.ADAPTERS}):
            code, payload, raw = self.run_main("scan")
        self.assertEqual(code, 0)
        self.assertEqual(payload["devices"], [])
        self.assertEqual(raw.count("\n"), 1)

    def test_main_catch_all_emits_single_line_json(self) -> None:
        with mock.patch.object(devices, "do_scan", side_effect=RuntimeError("line one\nline two")):
            code, payload, raw = self.run_main("scan")
        self.assertEqual(code, 1)
        self.assertFalse(payload["ok"])
        self.assertIn("line one", payload["error"])
        self.assertNotIn("line two", payload["error"])
        self.assertEqual(raw.count("\n"), 1)

    def test_usage_errors_exit_2(self) -> None:
        for argv in (["bogus"], ["set", "bt:" + MAC], ["detail"], ["scan", "extra"]):
            code, payload, _ = self.run_main(*argv)
            self.assertEqual(code, 2, argv)
            self.assertFalse(payload["ok"])

    def test_malformed_solaar_config_entries(self) -> None:
        yaml_text = (
            "- _NAME: Wireless Mouse MX Test\n  _serial: 1234ABCD\n  _absent: 5\n  dpi: true\n"
            "  smart-shift: abc\n  disable-keyboard-keys: [1, 2]\n  fn-swap: 'false'\n"
            "- _NAME: Wireless Keyboard K999\n  _absent: [fn-swap]\n  fn-swap: true\n"
            "- not-a-dict\n"
        )
        (self.tmp / "solaar.yaml").write_text(yaml_text)
        try:
            import yaml  # noqa: F401
        except ImportError:
            self.skipTest("PyYAML not installed")
        with FakeCLI(lambda a: None, set()).patch():
            devs = devices.discover_logitech_devices()
        by_name = {d["name"]: d for d in devs}
        mx = by_name["Wireless Mouse MX Test"]
        ctrl = {c["id"]: c for c in mx["controls"]}
        self.assertIs(ctrl["solaar:fn-swap"]["value"], False)  # string "false" is not truthy
        self.assertNotIn("solaar:dpi", ctrl)  # bool is not a DPI
        self.assertEqual(ctrl["solaar:smart-shift"]["value"], 0)
        self.assertNotIn("solaar:fn-swap", {c["id"] for c in by_name["Wireless Keyboard K999"]["controls"]})

    def test_malformed_openscq30_json(self) -> None:
        cats = [
            "junk",
            {"categoryId": "x", "settings": "nope"},
            {"categoryId": "soundModes", "settings": [
                {"settingId": "manualNoiseCanceling", "type": "range", "setting": {"start": "abc", "end": None, "step": "x"}},
                {"settingId": "bad id!", "type": "toggle"},
                {"settingId": "gamingMode", "type": "toggle", "setting": "notadict"},
            ]},
        ]

        def handler(a: list[str]) -> tuple[int, str, str] | None:
            if a[1:3] == ["paired-devices", "list"]:
                return 0, MAC + "\n", ""
            if "list-settings" in a:
                return 0, json.dumps(cats), ""
            if "setting" in a and "-g" in a:
                return 0, json.dumps([{"settingId": "gamingMode", "value": True}]), ""
            return None

        with FakeCLI(handler, {"openscq30-cli"}).patch():
            controls, _, _ = devices.soundcore_controls(MAC, True)
        ids = {c["id"]: c for c in controls}
        self.assertEqual(ids[f"scq:{MAC}:manualNoiseCanceling"]["min"], 0)
        self.assertIs(ids[f"scq:{MAC}:gamingMode"]["value"], True)
        self.assertFalse(any("bad id" in c["id"] for c in controls))


# ---------------------------------------------------------------------------
# Strict validation & option-injection defense
# ---------------------------------------------------------------------------

class ValidationTests(TmpCase):
    def test_mac_regex(self) -> None:
        self.assertEqual(devices.validate_mac("aa:bb:cc:dd:ee:01"), "AA:BB:CC:DD:EE:01")
        for bad in ("AA:BB:CC:DD:EE", "AA:BB:CC:DD:EE:0G", "AA-BB-CC-DD-EE-01", "--help", "AA:BB:CC:DD:EE:01:", 5, None):
            with self.assertRaises(devices.UsageError, msg=bad):
                devices.validate_mac(bad)

    def test_pid_regex(self) -> None:
        self.assertEqual(devices.validate_pid_hex("12ab"), "12AB")
        for bad in ("123", "12345", "12G4", "", "0000373B", None):
            with self.assertRaises(devices.UsageError, msg=bad):
                devices.validate_pid_hex(bad)

    def test_strict_bool(self) -> None:
        for v, want in ((True, True), (False, False), (1, True), (0, False), ("false", False), ("False", False),
                        ("off", False), ("0", False), ("true", True), ("on", True)):
            self.assertIs(devices.parse_strict_bool(v), want, v)
        for bad in ("maybe", "", 2, None, [], 1.5):
            with self.assertRaises(devices.UsageError, msg=repr(bad)):
                devices.parse_strict_bool(bad)

    def test_strict_int(self) -> None:
        self.assertEqual(devices.parse_strict_int("1000"), 1000)
        self.assertEqual(devices.parse_strict_int(3.0), 3)
        for bad in (True, "1e3", "abc", 1.5, None, "--1"):
            with self.assertRaises(devices.UsageError, msg=repr(bad)):
                devices.parse_strict_int(bad)

    def test_exact_hid_id_match_not_substring(self) -> None:
        # PID 1216 appears as a substring of another product id; must not match.
        self.sys.hidraw("hidraw0", "0121", ff05=True, hid_name="Other 1216 thing")
        self.sys.hidraw("hidraw1", "1216", ff05=False)
        self.sys.hidraw("hidraw2", "1216", ff05=True, vendor="046D")
        self.assertIsNone(devices.atk_v2_find_node("1216"))
        self.sys.hidraw("hidraw3", "1216", ff05=True)
        self.assertEqual(devices.atk_v2_find_node("1216"), "/dev/hidraw3")

    def test_find_node_requires_ff05(self) -> None:
        self.sys.hidraw("hidraw4", "1216", ff05=False)
        self.sys.hidraw("hidraw5", "1216", ff05=False)
        self.assertIsNone(devices.atk_v2_find_node("1216"))

    def assert_rejected(self, cli: FakeCLI, *argv: str) -> dict[str, Any]:
        with cli.patch():
            code, payload, _ = self.run_main(*argv)
        self.assertEqual(code, 2, (argv, payload))
        self.assertFalse(payload["ok"])
        return payload

    def bt_cli(self) -> FakeCLI:
        def handler(a: list[str]) -> tuple[int, str, str] | None:
            if a[:2] == ["pactl", "list"]:
                return 0, PACTL_CARDS, ""
            return 0, "", ""

        return FakeCLI(handler, {"pactl", "based-connect", "bosectl", "openscq30-cli", "solaar", "bluetoothctl"})

    def test_option_injection_rejected_everywhere(self) -> None:
        cli = self.bt_cli()
        dev = f"bt:{MAC}"
        self.assert_rejected(cli, "set", dev, f"bt:profile:{MAC}", json.dumps("--server=evil"))
        self.assert_rejected(cli, "set", dev, f"bt:profile:{MAC}", json.dumps("a2dp-sink-ldac"))  # unavailable
        self.assert_rejected(cli, "set", dev, f"bt:profile:{MAC}", json.dumps("made-up"))
        self.assert_rejected(cli, "set", dev, "bose:anc", json.dumps("-c"))
        self.assert_rejected(cli, "set", dev, "bose:anc", json.dumps("max"))
        self.assert_rejected(cli, "set", dev, f"scq:{MAC}:ambientSoundMode", json.dumps("-x"))
        self.assert_rejected(cli, "set", dev, f"scq:{MAC}:ambientSoundMode", json.dumps("a\nb"))
        self.assert_rejected(cli, "set", dev, f"scq:{MAC}:bad-id!", json.dumps("x"))
        self.assert_rejected(cli, "set", dev, f"scq:{MAC2}:ambientSoundMode", json.dumps("Normal"))
        self.assert_rejected(cli, "set", dev, f"bt:profile:{MAC2}", json.dumps("a2dp-sink"))
        self.assert_rejected(cli, "set", "bt:--help", f"bt:profile:{MAC}", json.dumps("a2dp-sink"))
        self.assert_rejected(cli, "set", dev, "bt:profile:--x", json.dumps("a2dp-sink"))
        self.assert_rejected(cli, "action", "bt:-rf", "bt_forget")
        self.assert_rejected(cli, "action", dev, "rm_everything")
        written = [c for c in cli.calls if c[0] in ("based-connect", "bosectl", "openscq30-cli", "bluetoothctl")
                   or (c[0] == "pactl" and c[1] == "set-card-profile")]
        self.assertEqual(written, [], "no mutating command may run for rejected input")

    def test_solaar_allowlists(self) -> None:
        (self.tmp / "solaar.yaml").write_text("- _NAME: Wireless Touch Keyboard K400 Plus\n  _serial: 1234ABCD\n  fn-swap: true\n")
        try:
            import yaml  # noqa: F401
        except ImportError:
            self.skipTest("PyYAML not installed")
        cli = FakeCLI(lambda a: (0, "", ""), {"solaar"})
        dev = "logitech:1234ABCD"
        self.assert_rejected(cli, "set", dev, "solaar:divert-keys", json.dumps("x"))
        self.assert_rejected(cli, "set", dev, "solaar-map:disable-keyboard-keys:Esc", "true")
        self.assert_rejected(cli, "set", dev, "solaar-map:divert-keys:Caps Lock", "true")
        self.assert_rejected(cli, "set", dev, "solaar:fn-swap", json.dumps("maybe"))
        self.assert_rejected(cli, "set", dev, "solaar:change-host", "4")
        self.assert_rejected(cli, "set", dev, "solaar:smart-shift", "99")
        self.assert_rejected(cli, "set", "logitech:NOPE", "solaar:fn-swap", "true")
        self.assertFalse(any(c[:2] == ["solaar", "config"] for c in cli.calls))

        with cli.patch(), mock.patch.object(devices, "do_detail", return_value={"id": dev}):
            code, payload, _ = self.run_main("set", dev, "solaar:fn-swap", json.dumps("false"))
        self.assertEqual(code, 0)
        self.assertEqual(cli.calls[-1], ["solaar", "config", "1234ABCD", "fn-swap", "false"])
        self.assertEqual(payload, {"ok": True, "device": {"id": dev}})

    def test_atk_value_validation(self) -> None:
        self.sys.hidraw("hidraw6", "1216", ff05=True)
        hid = FakeHid(atk_responder(dpi_table(0, [(800, 800, b"\x01\x02\x03", 0)])))
        cli = FakeCLI(lambda a: None, set())
        with hid.patch():
            self.assert_rejected(cli, "set", "atk:1216", "atk:1216:polling", "8000")  # 1K receiver ceiling
            self.assert_rejected(cli, "set", "atk:1216", "atk:1216:polling", "333")
            self.assert_rejected(cli, "set", "atk:1216", "atk:1216:debounce", "3")
            self.assert_rejected(cli, "set", "atk:1216", "atk:1216:lod", "4")
            self.assert_rejected(cli, "set", "atk:1216", "atk:1216:motion_sync", json.dumps("nah"))
            self.assert_rejected(cli, "set", "atk:1216", "atk:1216:dpi", "999999")
            self.assert_rejected(cli, "set", "atk:1216", "atk:1216:explode", "1")
            self.assert_rejected(cli, "set", "atk:1216", "atk:ABCD:dpi", "800")  # control/device mismatch
            self.assert_rejected(cli, "set", "atk:1216", "atk:1216:dpi:extra", "800")
            self.assert_rejected(cli, "set", "atk:12", "atk:12:dpi", "800")
        self.assertEqual(hid.tx, [], "nothing may be written to hidraw for invalid input")

    def test_strict_bool_reaches_hid_correctly(self) -> None:
        self.sys.hidraw("hidraw6", "1216", ff05=True)
        st: dict[str, Any] = {}
        hid = FakeHid(atk_responder(dpi_table(0, [(800, 800, b"\x01\x02\x03", 0)]), st))
        with hid.patch():
            ok, err = devices.atk_v2_write("1216", "motion_sync", "false")
        self.assertTrue(ok, err)
        self.assertEqual(st["sets"][-1], (0x0D, 3, 1, b"\x00"))

    def test_udev_notice_is_shell_quoted(self) -> None:
        weird = Path("/tmp/dir with space/it's/70-atk-hidraw.rules")
        with mock.patch.object(devices, "UDEV_RULE_PATH", weird):
            cmd = devices.udev_install_command()
        self.assertIn(shlex.quote(str(weird)), cmd)
        self.assertEqual(shlex.split(cmd)[3], str(weird))


# ---------------------------------------------------------------------------
# ATK V2 protocol
# ---------------------------------------------------------------------------

class AtkProtocolTests(TmpCase):
    def test_build_layout_and_checksum(self) -> None:
        f = devices.atk_v2_build(0x15, 5, 2, (300).to_bytes(2, "little"))
        self.assertEqual(len(f), 64)
        self.assertEqual(f[0], 0x08)
        self.assertEqual(f[2], 0x72)
        self.assertEqual((f[3], f[4], f[5], f[6], f[7]), (5, 0, 1, 0x15, 2))
        self.assertEqual(f[8:10], (300).to_bytes(2, "little"))
        self.assertEqual(f[1], sum(f[2:]) & 0xFF)
        with self.assertRaises(ValueError):
            devices.atk_v2_build(0x100, 1, 1)
        with self.assertRaises(ValueError):
            devices.atk_v2_build(0x01, 1, 1, b"\x00" * 57)

    def test_decode(self) -> None:
        self.assertEqual(devices.atk_v2_decode(rx_frame(0x07, b"\x50"), 0x07), ("ok", b"\x50"))
        self.assertEqual(devices.atk_v2_decode(rx_frame(0x07, b"\x50", status=0x73), 0x07), ("skip", None))
        self.assertEqual(devices.atk_v2_decode(rx_frame(0x07, b"", status=0x01), 0x07), ("error", None))
        self.assertEqual(devices.atk_v2_decode(rx_frame(0x09, b"\x50"), 0x07), ("skip", None))
        self.assertEqual(devices.atk_v2_decode(b"\x08\x72\x00", 0x07), ("skip", None))
        bad_len = bytearray(rx_frame(0x07, b"\x50"))[:10]
        bad_len[6] = 40
        self.assertEqual(devices.atk_v2_decode(bytes(bad_len), 0x07), ("skip", None))
        self.assertEqual(devices.atk_v2_decode(b"\x01" + rx_frame(0x07, b"")[1:], 0x07), ("skip", None))

    def test_xfer_drains_stale_reports_first(self) -> None:
        stale = rx_frame(0x07, b"\x05")  # late reply from an earlier request
        hid = FakeHid(lambda tx: [rx_frame(0x07, b"\x50")], preload=[stale, b"\x01\x00\x00"])
        with hid.patch():
            pl, _ = devices.atk_v2_xfer(99, 0x07, 2, 1)
        self.assertEqual(pl, b"\x50")

    def test_xfer_skips_input_events_and_busy(self) -> None:
        hid = FakeHid(lambda tx: [b"\x01\x00\x05\x00", rx_frame(0x07, b"", status=0x73), rx_frame(0x07, b"\x42")])
        with hid.patch():
            pl, _ = devices.atk_v2_xfer(99, 0x07, 2, 1)
        self.assertEqual(pl, b"\x42")

    def test_read_mem_checks_echoed_address_and_length(self) -> None:
        table = bytes(range(1, 67))

        def respond(tx: bytes) -> list[bytes]:
            data = tx_data(tx)
            addr = int.from_bytes(data[0:2], "little")
            n = data[2]
            wrong = (addr + 10).to_bytes(2, "little") + bytes((n,)) + b"\xee" * n
            short = data[0:2] + bytes((n - 1,)) + b"\xdd" * n
            good = data[0:2] + bytes((n,)) + table[addr - 1 : addr - 1 + n]
            return [rx_frame(0x17, wrong), rx_frame(0x17, short), rx_frame(0x17, good)]

        with FakeHid(respond).patch():
            self.assertEqual(devices.atk_v2_read_mem(99, 1, 66), table)

    def test_read_mem_fails_on_only_bad_echo(self) -> None:
        def respond(tx: bytes) -> list[bytes]:
            data = tx_data(tx)
            return [rx_frame(0x17, b"\xff\xff" + bytes((data[2],)) + b"\x00" * data[2])]

        with FakeHid(respond).patch():
            self.assertIsNone(devices.atk_v2_read_mem(99, 1, 20))

    def test_dpi_payload_preserves_y_colour_and_flag(self) -> None:
        bgr = b"\x10\x20\x30"
        uniform = dpi_table(1, [(400, 400, b"\x00\x00\x00", 0), (800, 800, bgr, 7)])
        p = devices.atk_build_dpi_payload(uniform, 1600)
        self.assertEqual(p[0], 1)
        self.assertEqual(int.from_bytes(p[1:3], "little"), 1600)
        self.assertEqual(int.from_bytes(p[3:5], "little"), 1600)
        self.assertEqual(p[5:8], bgr)
        self.assertEqual(p[8], 7)
        self.assertEqual(p[9], 1)
        self.assertEqual(len(p), 10)

        ratio = dpi_table(0, [(800, 400, bgr, 0)])
        p2 = devices.atk_build_dpi_payload(ratio, 1600)
        self.assertEqual(int.from_bytes(p2[3:5], "little"), 800)

        with self.assertRaises(ValueError):
            devices.atk_build_dpi_payload(b"\x05\x02" + b"\x00" * 64, 800)  # active >= count
        with self.assertRaises(ValueError):
            devices.atk_build_dpi_payload(b"", 800)

    def test_dpi_write_end_to_end(self) -> None:
        self.sys.hidraw("hidraw6", "1216", ff05=True)
        st: dict[str, Any] = {}
        table = dpi_table(0, [(1000, 500, b"\x0a\x0b\x0c", 3)])
        hid = FakeHid(atk_responder(table, st))
        with hid.patch():
            ok, err = devices.atk_v2_write("1216", "dpi", "2000")
        self.assertTrue(ok, err)
        cmd, plen, clen, data = st["sets"][-1]
        self.assertEqual((cmd, plen, clen), (0x02, 12, 10))
        self.assertEqual(int.from_bytes(data[1:3], "little"), 2000)
        self.assertEqual(int.from_bytes(data[3:5], "little"), 1000)  # ratio kept
        self.assertEqual(data[5:9], b"\x0a\x0b\x0c\x03")
        self.assertEqual(hid.opened, ["/dev/hidraw6"])
        self.assertEqual(hid.closed, 1)

    def test_sleep_frame_matches_reference(self) -> None:
        self.sys.hidraw("hidraw6", "1216", ff05=True)
        st: dict[str, Any] = {}
        with FakeHid(atk_responder(dpi_table(0, [(800, 800, b"\x00\x00\x00", 0)]), st)).patch():
            ok, _ = devices.atk_v2_write("1216", "sleep", 300)
        self.assertTrue(ok)
        self.assertEqual(st["sets"][-1], (0x15, 5, 2, (300).to_bytes(2, "little")))

    def test_hid_lock_path_and_contention(self) -> None:
        path = devices.hid_lock_path()
        self.assertEqual(path, self.tmp / "omarchy-devices-hid.lock")
        with mock.patch.dict(os.environ, {"XDG_RUNTIME_DIR": ""}):
            self.assertEqual(devices.hid_lock_path(), Path(f"/tmp/omarchy-devices-hid-{os.getuid()}.lock"))
        holder = os.open(path, os.O_RDWR | os.O_CREAT, 0o600)
        try:
            fcntl.flock(holder, fcntl.LOCK_EX)
            with self.assertRaises(TimeoutError):
                with devices.hid_lock(timeout=0.1):
                    pass
            self.sys.hidraw("hidraw6", "1216", ff05=True)
            hid = FakeHid(atk_responder(dpi_table(0, [(800, 800, b"\x00\x00\x00", 0)])))
            real_lock = devices.hid_lock
            with hid.patch(), mock.patch.object(devices, "hid_lock", lambda timeout=6.0: real_lock(timeout=0.1)):
                state, err = devices.atk_read_state("/dev/hidraw6", 0x1216)
            self.assertEqual((state, err), (None, "busy"))
            self.assertEqual(hid.tx, [])
        finally:
            os.close(holder)
        with devices.hid_lock(timeout=0.1):
            pass  # free again

    def test_read_state_scan_vs_full(self) -> None:
        self.sys.hidraw("hidraw6", "1216", ff05=True)
        table = dpi_table(0, [(1600, 1600, b"\x00\x00\x00", 0)])
        st: dict[str, Any] = {}
        with FakeHid(atk_responder(table, st)).patch():
            quick, err = devices.atk_read_state("/dev/hidraw6", 0x1216, full=False)
        self.assertIsNone(err)
        self.assertEqual(quick["percent"], 77)
        self.assertEqual(quick["voltage_mv"], 3900)
        self.assertEqual(set(st["cmds"]), {0x07, 0x0F})
        with FakeHid(atk_responder(table)).patch():
            full, _ = devices.atk_read_state("/dev/hidraw6", 0x1216, full=True)
        self.assertEqual(full["dpi_x"], 1600)
        self.assertEqual(full["polling_rate"], 1000)
        self.assertEqual(full["debounce_ms"], 4)
        self.assertEqual(full["sleep_seconds"], 60)
        self.assertIs(full["motion_sync"], True)

    def test_read_state_rejects_non_hidraw_paths(self) -> None:
        self.assertEqual(devices.atk_read_state("/etc/passwd", 0), (None, "io"))

    def test_io_error_gives_notice_and_offline(self) -> None:
        self.sys.hidraw("hidraw6", "1216", ff05=True)

        def bad_open(path: str) -> int:
            raise OSError(5, "Input/output error")

        with mock.patch.object(devices, "_hid_open", bad_open):
            devs = devices.discover_atk_devices()
        self.assertEqual(devs[0]["state"], "offline")
        self.assertIn("notice:atk-io", {c["id"] for c in devs[0]["controls"]})

    def test_permission_notice(self) -> None:
        self.sys.hidraw("hidraw6", "1216", ff05=True)

        def denied(path: str) -> int:
            raise PermissionError(13, "denied")

        with mock.patch.object(devices, "_hid_open", denied):
            devs = devices.discover_atk_devices()
        notice = next(c for c in devs[0]["controls"] if c["id"] == "notice:atk-udev")
        self.assertIn("udevadm", notice["description"])

    def test_atk_detail_has_controls_scan_does_not(self) -> None:
        self.sys.hidraw("hidraw4", "1216", ff05=False)
        self.sys.hidraw("hidraw6", "1216", ff05=True)
        table = dpi_table(0, [(800, 800, b"\x00\x00\x00", 0)])
        hid = FakeHid(atk_responder(table))
        with hid.patch():
            scan = devices.discover_atk_devices()
            self.assertEqual(scan[0]["controls"], [])
            self.assertFalse(scan[0]["detailLoaded"])
            code, payload, _ = self.run_main("detail", "atk:1216")
        self.assertEqual(code, 0)
        ids = {c["id"] for c in payload["device"]["controls"]}
        self.assertTrue({"atk:1216:polling", "atk:1216:dpi", "atk:1216:debounce", "atk:1216:sleep"} <= ids)
        polling = next(c for c in payload["device"]["controls"] if c["id"] == "atk:1216:polling")
        self.assertNotIn("8000", {o["value"] for o in polling["options"]})
        self.assertEqual(set(hid.opened), {"/dev/hidraw6"})  # only the vendor node is probed


# ---------------------------------------------------------------------------
# Dedupe
# ---------------------------------------------------------------------------

def _dev(id_: str, name: str, provider: str, connected: bool = True, pct: int | None = None, **extra: Any) -> dict[str, Any]:
    d = {
        "id": id_, "name": name, "shortName": name, "kind": "device", "transport": "X", "provider": provider,
        "connected": connected, "state": "connected" if connected else "offline",
        "battery": devices.battery_dict(pct), "info": [], "controls": [],
    }
    d.update(extra)
    return devices.finalize(d, False)


class DedupeTests(unittest.TestCase):
    def test_bt_absorbs_kernel_and_upower_batteries(self) -> None:
        merged = devices.merge_devices({
            "bluetooth": [_dev(f"bt:{MAC}", "Liberty 4 NC", "bluez", mac=MAC)],
            "power_supply": [_dev("ps:hid-x-battery", "Liberty 4 NC Battery", "power_supply", pct=64, _btMac=MAC, _native="hid-x")],
            "upower": [_dev("upower:headset_dev_x", "soundcore Liberty 4 NC", "upower", pct=60, _btMac=MAC)],
        })
        self.assertEqual([d["id"] for d in merged], [f"bt:{MAC}"])
        self.assertEqual(merged[0]["battery"]["percent"], 64)
        self.assertNotIn("_btMac", json.dumps(merged))

    def test_bt_keeps_own_battery(self) -> None:
        merged = devices.merge_devices({
            "bluetooth": [_dev(f"bt:{MAC}", "Pad", "bluez", pct=90, mac=MAC)],
            "power_supply": [_dev("ps:p", "Pad", "power_supply", pct=10, _btMac=MAC)],
        })
        self.assertEqual(len(merged), 1)
        self.assertEqual(merged[0]["battery"]["percent"], 90)

    def test_logitech_vs_power_supply_and_offline_bt(self) -> None:
        merged = devices.merge_devices({
            "logitech": [_dev("logitech:1", "Wireless Touch Keyboard K400 Plus", "logitech_hidpp")],
            "power_supply": [_dev("ps:hidpp_battery_2", "K400 Plus", "power_supply", pct=100, _native="hidpp_battery_2")],
            "upower": [_dev("upower:battery_hidpp_battery_2", "Logitech K400 Plus", "upower", _native="hidpp_battery_2")],
            "bluetooth": [_dev(f"bt:{MAC2}", "K400 Plus", "bluez", connected=False, mac=MAC2)],
        })
        self.assertEqual([d["id"] for d in merged], ["logitech:1"])

    def test_unrelated_devices_survive(self) -> None:
        merged = devices.merge_devices({
            "power_supply": [_dev("ps:BAT0", "BAT0", "power_supply", pct=50, _native="BAT0")],
            "upower": [_dev("upower:pad", "Wireless Controller", "upower", pct=70, _native="pad")],
        })
        self.assertEqual({d["id"] for d in merged}, {"ps:BAT0", "upower:pad"})


# ---------------------------------------------------------------------------
# Scan (no side effects) and single-device JSON contracts
# ---------------------------------------------------------------------------

def full_handler(state: dict[str, Any]) -> Callable[[list[str]], tuple[int, str, str] | None]:
    def handler(a: list[str]) -> tuple[int, str, str] | None:
        if a[0] == "busctl":
            return 0, busctl_json(state["bt"]), ""
        if a[:3] == ["pactl", "list", "cards"]:
            return 0, PACTL_CARDS, ""
        if a[:2] == ["upower", "-d"]:
            return 0, UPOWER_DUMP, ""
        if a[0] == "openscq30-cli" and a[1:3] == ["paired-devices", "list"]:
            return 0, state.get("scq_paired", ""), ""
        if a[0] == "openscq30-cli" and a[1] == "list-models":
            return 0, "SoundcoreA3947\tsoundcore Liberty 4 NC\n", ""
        if a[0] == "openscq30-cli" and a[1:3] == ["paired-devices", "add"]:
            state["scq_paired"] = MAC
            return 0, "", ""
        if a[0] == "openscq30-cli" and "-s" in a:
            return 0, "", ""
        if a[0] == "based-connect" and "--device-status" in a:
            return 0, "Name: QC35\nLanguage: English (below)\nAuto-Off: never\nNoise Cancelling: low\n", ""
        if a[0] in ("based-connect", "bluetoothctl", "pactl", "bosectl", "solaar"):
            return 0, "", ""
        return None

    return handler


class ContractTests(TmpCase):
    def setUp(self) -> None:
        super().setUp()
        self.state: dict[str, Any] = {"bt": [
            {"mac": MAC, "name": "soundcore Liberty 4 NC", "connected": True, "battery": 80, "icon": "audio-headset"},
            {"mac": MAC2, "name": "Bose QuietComfort 35", "connected": True, "uuids": [devices.BOSE_UUID]},
            {"mac": "AA:BB:CC:DD:EE:03", "name": "Unpaired Thing", "paired": False},
            {"mac": "AA:BB:CC:DD:EE:04", "name": "Second Adapter Pad", "connected": True, "hci": "hci1", "battery": 33},
        ]}
        self.cli = FakeCLI(full_handler(self.state), {
            "busctl", "pactl", "upower", "openscq30-cli", "based-connect", "bluetoothctl", "solaar",
        })
        self.sys.power_supply("BAT0", type="Battery", scope="System", capacity="55", status="Discharging")

    def test_scan_has_no_side_effects_or_vendor_calls(self) -> None:
        with self.cli.patch():
            code, payload, _ = self.run_main("scan")
        self.assertEqual(code, 0)
        flat = self.cli.flat()
        for bad in ("paired-devices", "openscq30", "based-connect", "bosectl", "solaar", "set-card-profile",
                    "bluetoothctl connect", "bluetoothctl remove"):
            self.assertFalse(any(bad in c for c in flat), f"scan ran {bad}: {flat}")
        self.assertEqual(sum(1 for c in self.cli.calls if c[0] == "busctl"), 1, "one D-Bus call for all BT devices")
        ids = {d["id"] for d in payload["devices"]}
        self.assertIn("bt:AA:BB:CC:DD:EE:04", ids)  # hci1 adapter discovered
        self.assertNotIn("bt:AA:BB:CC:DD:EE:03", ids)  # unpaired noise filtered
        self.assertIn("ps:BAT0", ids)
        self.assertTrue(all(d["detailLoaded"] is False for d in payload["devices"]))
        liberty = next(d for d in payload["devices"] if d["id"] == f"bt:{MAC}")
        prof = next(c for c in liberty["controls"] if c["id"] == f"bt:profile:{MAC}")
        self.assertEqual([o["value"] for o in prof["options"]], ["a2dp-sink", "headset-head-unit"])
        self.assertEqual(payload["summary"]["lowestBattery"], 33)

    def test_detail_soundcore_offers_pair_action_without_pairing(self) -> None:
        with self.cli.patch():
            code, payload, _ = self.run_main("detail", f"bt:{MAC}")
        self.assertEqual(code, 0)
        self.assertTrue(payload["ok"])
        self.assertTrue(payload["device"]["detailLoaded"])
        pair = [c for c in payload["device"]["controls"] if c.get("actionId") == "scq_pair"]
        self.assertEqual(len(pair), 1)
        self.assertFalse(any("add" in c for c in self.cli.calls))

    def test_scq_pair_action_registers_then_returns_device(self) -> None:
        with self.cli.patch(), mock.patch.object(devices, "do_scan", side_effect=AssertionError("no scan")):
            code, payload, _ = self.run_main("action", f"bt:{MAC}", "scq_pair")
        self.assertEqual(code, 0)
        self.assertIn(["openscq30-cli", "paired-devices", "add", "-m", "SoundcoreA3947", "-a", MAC], self.cli.calls)
        self.assertEqual(payload["device"]["id"], f"bt:{MAC}")

    def test_detail_bose_reads_level_with_correct_flags(self) -> None:
        with self.cli.patch():
            code, payload, _ = self.run_main("detail", f"bt:{MAC2}")
        self.assertEqual(code, 0)
        anc = next(c for c in payload["device"]["controls"] if c["id"] == "bose:anc")
        self.assertEqual(anc["value"], "low")  # "below" must not match
        self.assertIn(["based-connect", "--device-status", "--", MAC2], self.cli.calls)
        self.assertFalse(any("-n" in c for c in self.cli.calls if c[0] == "based-connect"))

    def test_bosectl_has_no_fake_value(self) -> None:
        cli = FakeCLI(full_handler(self.state), {"busctl", "bosectl"})
        with cli.patch():
            controls, _ = devices.bose_controls(MAC2, True)
        self.assertEqual(controls[0]["value"], "")

    def test_set_bose_uses_noise_cancelling_flag(self) -> None:
        with self.cli.patch(), mock.patch.object(devices, "do_scan", side_effect=AssertionError("no scan")):
            code, payload, _ = self.run_main("set", f"bt:{MAC2}", "bose:anc", json.dumps("high"))
        self.assertEqual(code, 0)
        self.assertIn(["based-connect", "--noise-cancelling=high", "--", MAC2], self.cli.calls)
        self.assertEqual(payload["device"]["id"], f"bt:{MAC2}")

    def test_set_profile_returns_single_device(self) -> None:
        with self.cli.patch(), mock.patch.object(devices, "do_scan", side_effect=AssertionError("no scan")):
            code, payload, _ = self.run_main("set", f"bt:{MAC}", f"bt:profile:{MAC}", json.dumps("headset-head-unit"))
        self.assertEqual(code, 0, payload)
        self.assertIn(["pactl", "--", "set-card-profile", f"bluez_card.{MAC.replace(':', '_')}", "headset-head-unit"], self.cli.calls)
        self.assertEqual(set(payload), {"ok", "device"})
        self.assertEqual(payload["device"]["id"], f"bt:{MAC}")

    def test_set_soundcore_value(self) -> None:
        self.state["scq_paired"] = MAC
        with self.cli.patch(), mock.patch.object(devices, "do_detail", return_value={"id": f"bt:{MAC}"}):
            code, payload, _ = self.run_main("set", f"bt:{MAC}", f"scq:{MAC}:ambientSoundMode", json.dumps("NoiseCanceling"))
        self.assertEqual(code, 0)
        self.assertIn(["openscq30-cli", "device", "-a", MAC, "setting", "-s", "ambientSoundMode=NoiseCanceling"], self.cli.calls)

    def test_actions(self) -> None:
        with self.cli.patch(), mock.patch.object(devices, "do_scan", side_effect=AssertionError("no scan")):
            code, payload, _ = self.run_main("action", f"bt:{MAC}", "bt_forget")
            self.assertEqual((code, payload), (0, {"ok": True, "removedId": f"bt:{MAC}"}))
            self.assertIn(["bluetoothctl", "remove", MAC], self.cli.calls)
            code, payload, _ = self.run_main("action", f"bt:{MAC}", "bt_disconnect")
            self.assertEqual(code, 0)
            self.assertEqual(payload["device"]["id"], f"bt:{MAC}")

    def test_runtime_failure_exit_1(self) -> None:
        cli = FakeCLI(lambda a: (1, "", "Failed to connect: org.bluez.Error\nmore") if a[0] == "bluetoothctl" else None,
                      {"bluetoothctl"})
        with cli.patch():
            code, payload, _ = self.run_main("action", f"bt:{MAC}", "bt_connect")
        self.assertEqual(code, 1)
        self.assertEqual(payload, {"ok": False, "error": "Failed to connect: org.bluez.Error"})

    def test_detail_missing_device(self) -> None:
        with self.cli.patch():
            code, payload, _ = self.run_main("detail", "bt:AA:BB:CC:DD:EE:99")
        self.assertEqual((code, payload["ok"]), (1, False))

    def test_kernel_bt_battery_fills_missing_bluez_battery(self) -> None:
        self.state["bt"] = [{"mac": MAC2, "name": "Keyboard K", "connected": True}]
        self.sys.power_supply(f"hid-{MAC2.lower()}-battery", type="Battery", scope="Device", capacity="42",
                              model_name="Keyboard K")
        with self.cli.patch():
            _, payload, _ = self.run_main("scan")
        bt = [d for d in payload["devices"] if d["id"] == f"bt:{MAC2}"]
        self.assertEqual(len(bt), 1)
        self.assertEqual(bt[0]["battery"]["percent"], 42)
        self.assertFalse(any(d["id"].startswith("ps:hid-") for d in payload["devices"]))


if __name__ == "__main__":
    unittest.main()

PY
