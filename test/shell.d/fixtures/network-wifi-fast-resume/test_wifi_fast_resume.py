#!/usr/bin/python3

import importlib.machinery
import importlib.util
import subprocess
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[4]
HELPER_PATH = ROOT / "bin" / "omarchy-network-wifi-fast-resume"

loader = importlib.machinery.SourceFileLoader("wifi_fast_resume", str(HELPER_PATH))
spec = importlib.util.spec_from_loader(loader.name, loader)
mod = importlib.util.module_from_spec(spec)
loader.exec_module(mod)


def ok(stdout: str = "") -> subprocess.CompletedProcess[str]:
  return subprocess.CompletedProcess([], 0, stdout, "")


def err(stderr: str = "error") -> subprocess.CompletedProcess[str]:
  return subprocess.CompletedProcess([], 1, "", stderr)


class FakeClock:
  def __init__(self):
    self.now = 0.0

  def monotonic(self) -> float:
    return self.now

  def sleep(self, dt: float) -> None:
    self.now += dt


class WifiFastResumeTests(unittest.TestCase):
  def test_parse_iw_link_freq_float_and_int(self):
    sample = (
      "Connected to 9c:53:22:cb:86:4a (on wlan0)\n"
      "\tSSID: Industrial Allusions\n"
      "\tfreq: 5805.0\n"
      "\tsignal: -42 dBm\n"
    )
    self.assertEqual(mod.parse_iw_link_freq(sample), 5805)
    self.assertEqual(mod.parse_iw_link_freq("\tfreq: 2437\n"), 2437)
    self.assertEqual(mod.parse_iw_link_freq("\tfreq: 6135.0\n"), 6135)
    self.assertIsNone(mod.parse_iw_link_freq("Not connected.\n"))
    self.assertIsNone(mod.parse_iw_link_freq("\tfreq: 900\n"))

  def test_cache_lru_dedup_and_cap(self):
    with tempfile.TemporaryDirectory() as tmp:
      state = Path(tmp) / "omarchy" / "wifi-recent-freqs"
      self.assertEqual(mod.read_cached_freqs(state), [])
      self.assertEqual(mod.update_cached_freqs(5805, state), [5805])
      self.assertEqual(mod.update_cached_freqs(5240, state), [5240, 5805])
      self.assertEqual(mod.update_cached_freqs(2437, state), [2437, 5240, 5805])
      # Adding a 4th drops oldest (5805)
      self.assertEqual(mod.update_cached_freqs(6135, state), [6135, 2437, 5240])
      # Re-recording existing moves it to front without duplicating
      self.assertEqual(mod.update_cached_freqs(5240, state), [5240, 6135, 2437])
      self.assertEqual(mod.read_cached_freqs(state), [5240, 6135, 2437])
      # Invalid frequency is ignored
      self.assertEqual(mod.update_cached_freqs(100, state), [5240, 6135, 2437])

  def test_record_interface_ignores_non_wireless(self):
    with tempfile.TemporaryDirectory() as tmp:
      state = Path(tmp) / "freqs"
      sys_net = Path(tmp) / "net"
      (sys_net / "eth0").mkdir(parents=True)
      calls = []
      mod.record_interface("eth0", runner=lambda c: calls.append(c) or ok(), state_file=state, sys_class_net=sys_net)
      self.assertEqual(calls, [])
      self.assertEqual(mod.read_cached_freqs(state), [])

  def test_record_interface_persists_wireless_freq(self):
    with tempfile.TemporaryDirectory() as tmp:
      state = Path(tmp) / "freqs"
      sys_net = Path(tmp) / "net"
      (sys_net / "wlan0" / "wireless").mkdir(parents=True)
      runner = lambda c: ok("\tSSID: Test\n\tfreq: 5805.0\n")
      mod.record_interface("wlan0", runner=runner, state_file=state, sys_class_net=sys_net)
      self.assertEqual(mod.read_cached_freqs(state), [5805])

  def test_targeted_scan_hit_connects_without_full_scan(self):
    clock = FakeClock()
    calls = []
    scan_triggered = {"done": False}
    aborted = {"done": False}

    def runner(cmd):
      calls.append(cmd)
      if cmd[-2:] == ["GetInterface", "s"] or "GetInterface" in cmd:
        return ok('o "/fi/w1/wpa_supplicant1/Interfaces/4"\n')
      if cmd[-1] == "State":
        if scan_triggered["done"]:
          return ok('s "authenticating"\n')
        return ok('s "disconnected"\n')
      if cmd[-1] == "Scanning":
        if not aborted["done"]:
          return ok("b true\n")
        return ok("b false\n")
      if "AbortScan" in cmd:
        aborted["done"] = True
        return ok()
      if "Scan" in cmd and "Channels" in cmd:
        scan_triggered["done"] = True
        return ok()
      return err()

    res = mod.fast_resume_interface("wlan0", [5805, 5240], runner=runner, monotonic=clock.monotonic, sleeper=clock.sleep)
    self.assertEqual(res, "connected")
    self.assertTrue(any("AbortScan" in c for c in calls))
    targeted = [c for c in calls if "Scan" in c and "Channels" in c]
    self.assertEqual(len(targeted), 1)
    self.assertEqual(targeted[0][-7:], ["Channels", "a(uu)", "2", "5805", "20", "5240", "20"])
    # No fallback full scan should have been called
    full_scans = [c for c in calls if "Scan" in c and "Channels" not in c]
    self.assertEqual(full_scans, [])

  def test_targeted_scan_miss_falls_back_to_full_scan(self):
    clock = FakeClock()
    calls = []
    phase = {"step": 0}

    def runner(cmd):
      calls.append(cmd)
      if "GetInterface" in cmd:
        return ok('o "/fi/w1/wpa_supplicant1/Interfaces/4"\n')
      if cmd[-1] == "State":
        return ok('s "disconnected"\n')
      if cmd[-1] == "Scanning":
        if phase["step"] == 0:
          return ok("b true\n")  # NM initial scan
        if phase["step"] == 1:
          return ok("b false\n")  # after abort
        if phase["step"] == 2:
          phase["step"] = 3
          return ok("b true\n")  # targeted scan running
        return ok("b false\n")  # targeted scan finished
      if "AbortScan" in cmd:
        phase["step"] = 1
        return ok()
      if "Scan" in cmd and "Channels" in cmd:
        phase["step"] = 2
        return ok()
      if "Scan" in cmd and "Channels" not in cmd:
        return ok()
      return err()

    res = mod.fast_resume_interface("wlan0", [5805], runner=runner, monotonic=clock.monotonic, sleeper=clock.sleep)
    self.assertEqual(res, "fallback-full-scan")
    full_scans = [c for c in calls if "Scan" in c and "Channels" not in c]
    self.assertEqual(len(full_scans), 1)

  def test_handle_resume_skips_when_wifi_disabled_or_no_wpas(self):
    with tempfile.TemporaryDirectory() as tmp:
      state = Path(tmp) / "freqs"
      mod.update_cached_freqs(5805, state)

      # wpa_supplicant inactive (e.g., iwd)
      calls = []
      mod.handle_resume(runner=lambda c: calls.append(c) or err(), state_file=state)
      self.assertEqual(len(calls), 1)

      # Wi-Fi disabled in NM
      calls = []
      def disabled_runner(cmd):
        calls.append(cmd)
        if cmd[:2] == ["busctl", "status"]:
          return ok()
        if cmd[:2] == ["nmcli", "-t"]:
          return ok("disabled\n")
        return err()

      mod.handle_resume(runner=disabled_runner, state_file=state)
      self.assertEqual(len(calls), 2)

  def test_run_cmd_forces_c_locale(self):
    res = mod.run_cmd(["python3", "-c", "import os; print(os.environ.get('LC_ALL', ''))"])
    self.assertEqual(res.returncode, 0)
    self.assertEqual(res.stdout.strip(), "C")

  def test_targeted_scan_rejected_restarts_full_scan(self):
    clock = FakeClock()
    calls = []
    aborted = {"done": False}

    def runner(cmd):
      calls.append(cmd)
      if "GetInterface" in cmd:
        return ok('o "/fi/w1/wpa_supplicant1/Interfaces/4"\n')
      if cmd[-1] == "State":
        return ok('s "disconnected"\n')
      if cmd[-1] == "Scanning":
        return ok("b true\n") if not aborted["done"] else ok("b false\n")
      if "AbortScan" in cmd:
        aborted["done"] = True
        return ok()
      if "Scan" in cmd and "Channels" in cmd:
        return err("Scan request rejected")
      if "Scan" in cmd and "Channels" not in cmd:
        return ok()
      return err()

    res = mod.fast_resume_interface("wlan0", [5805], runner=runner, monotonic=clock.monotonic, sleeper=clock.sleep)
    self.assertEqual(res, "scan-rejected")
    targeted = [c for c in calls if "Scan" in c and "Channels" in c]
    self.assertEqual(len(targeted), 3)
    full_scans = [c for c in calls if "Scan" in c and "Channels" not in c]
    self.assertEqual(len(full_scans), 1)


if __name__ == "__main__":
  unittest.main()
