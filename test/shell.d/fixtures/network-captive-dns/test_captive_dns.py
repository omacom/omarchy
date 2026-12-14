import importlib.machinery
import importlib.util
import os
import tempfile
import unittest
from pathlib import Path
from unittest import mock

ROOT = Path(__file__).resolve().parents[4]
HELPER = ROOT / "bin" / "omarchy-network-captive-dns"
loader = importlib.machinery.SourceFileLoader("captive_dns", str(HELPER))
spec = importlib.util.spec_from_loader("captive_dns", loader)
mod = importlib.util.module_from_spec(spec)
loader.exec_module(mod)


class CaptiveDnsTests(unittest.TestCase):
  def setUp(self):
    self.tmp = tempfile.TemporaryDirectory()
    self.root = Path(self.tmp.name)
    self.conf = self.root / "20-omarchy-dns.conf"
    self.state = self.root / "state"
    self.conf.write_text("[global-dns]\n\n[global-dns-domain-*]\nservers=1.1.1.1,2606:4700:4700::1111\n")
    mod.NM_DNS_CONF = self.conf
    mod.STATE_DIR = self.state

  def tearDown(self):
    self.tmp.cleanup()

  def test_parse_valid_ips_rejects_flags_and_garbage(self):
    got = mod.parse_valid_ips(["-h", "--interface=eth0", "192.168.77.1", "fe80::1", "not-an-ip", "1.1.1.1#cloudflare-dns.com"])
    self.assertEqual(got, ["192.168.77.1", "fe80::1", "1.1.1.1"])

  def test_connected_links_keeps_dual_stack_ipv4_and_ipv6_and_skips_requested_flag(self):
    def fake_run(argv, check=False):
      if argv[:4] == ["nmcli", "-t", "-f", "DEVICE,TYPE,STATE"]:
        return mock.Mock(returncode=0, stdout="wlan0:wifi:connected\nwg0:wireguard:connected\n")
      if "IP4.GATEWAY,IP6.GATEWAY" in argv:
        return mock.Mock(returncode=0, stdout="IP4.GATEWAY:192.168.77.1\nIP6.GATEWAY:fe80::1\n")
      if "DHCP4.OPTION,DHCP6.OPTION" in argv:
        return mock.Mock(
          returncode=0,
          stdout=(
            "DHCP4.OPTION[5]:domain_name_servers = 192.168.77.1 -badflag\n"
            "DHCP4.OPTION[12]:requested_domain_name_servers = 1\n"
            "DHCP6.OPTION[2]:dhcp6_name_servers = fd00::53\n"
          ),
        )
      return mock.Mock(returncode=0, stdout="")

    with mock.patch.object(mod, "run_cmd", side_effect=fake_run):
      links = mod.connected_links_with_dhcp_dns()
    self.assertEqual(links, [("wlan0", ["192.168.77.1", "fd00::53"])])

  def test_limited_blocked_pinned_dns_applies_validated_dhcp_dns_with_double_dash(self):
    calls = []
    detached = []

    def fake_run(argv, check=False):
      calls.append(argv)
      return mock.Mock(returncode=0, stdout="")

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "probe_pinned_servers", return_value=False),
      mock.patch.object(mod, "connected_links_with_dhcp_dns", return_value=[("wlan0", ["192.168.77.1", "fd00::53"])]),
      mock.patch.object(mod, "run_cmd", side_effect=fake_run),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
      mock.patch.dict(os.environ, {"CONNECTIVITY_STATE": "LIMITED"}),
    ):
      rc = mod.main(["helper", "", "connectivity-change"])

    self.assertEqual(rc, 0)
    self.assertIn(["resolvectl", "dns", "--", "wlan0", "192.168.77.1", "fd00::53"], calls)
    self.assertIn(["resolvectl", "domain", "--", "wlan0", "~."], calls)
    self.assertTrue((self.state / "wlan0").is_file())
    self.assertEqual(detached, [["nmcli", "networking", "connectivity", "check"]])

  def test_limited_with_working_pinned_dns_does_nothing(self):
    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "probe_pinned_servers", return_value=True),
      mock.patch.object(mod, "apply_dhcp_dns") as apply_mock,
      mock.patch.dict(os.environ, {"CONNECTIVITY_STATE": "LIMITED"}),
    ):
      mod.main(["helper", "", "connectivity-change"])
    apply_mock.assert_not_called()
    self.assertFalse(self.state.exists())

  def test_full_reverts_and_reloads_nm_dns_full_when_pinned_dns_works(self):
    self.state.mkdir(parents=True)
    (self.state / "wlan0").write_text("192.168.77.1\n")
    calls = []
    detached = []

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "probe_pinned_servers", return_value=True),
      mock.patch.object(mod, "run_cmd", side_effect=lambda a, check=False: (calls.append(a), mock.Mock(returncode=0, stdout=""))[1]),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
      mock.patch.dict(os.environ, {"CONNECTIVITY_STATE": "FULL"}),
    ):
      mod.main(["helper", "", "connectivity-change"])

    self.assertIn(["resolvectl", "revert", "--", "wlan0"], calls)
    self.assertIn(["nmcli", "general", "reload", "dns-full"], detached)
    self.assertFalse((self.state / "wlan0").exists())

  def test_full_keeps_dhcp_dns_if_venue_still_blocks_pinned_dns_until_down(self):
    self.state.mkdir(parents=True)
    (self.state / "wlan0").write_text("192.168.77.1\n")
    calls = []
    detached = []

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "probe_pinned_servers", return_value=False),
      mock.patch.object(mod, "run_cmd", side_effect=lambda a, check=False: (calls.append(a), mock.Mock(returncode=0, stdout=""))[1]),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
      mock.patch.dict(os.environ, {"CONNECTIVITY_STATE": "FULL"}),
    ):
      mod.main(["helper", "", "connectivity-change"])
    self.assertTrue((self.state / "wlan0").is_file())
    self.assertEqual(calls, [])

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "run_cmd", side_effect=lambda a, check=False: (calls.append(a), mock.Mock(returncode=0, stdout=""))[1]),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
    ):
      mod.main(["helper", "wlan0", "down"])
    self.assertIn(["resolvectl", "revert", "--", "wlan0"], calls)
    self.assertIn(["nmcli", "general", "reload", "dns-full"], detached)
    self.assertFalse((self.state / "wlan0").exists())

  def test_dns_change_while_limited_activates_fallback(self):
    calls = []
    detached = []

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "current_connectivity", return_value="limited"),
      mock.patch.object(mod, "probe_pinned_servers", return_value=False),
      mock.patch.object(mod, "connected_links_with_dhcp_dns", return_value=[("wlan0", ["192.168.77.1"])]),
      mock.patch.object(mod, "run_cmd", side_effect=lambda a, check=False: (calls.append(a), mock.Mock(returncode=0, stdout=""))[1]),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
    ):
      mod.main(["helper", "", "dns-change"])
    self.assertIn(["resolvectl", "dns", "--", "wlan0", "192.168.77.1"], calls)
    self.assertTrue((self.state / "wlan0").is_file())


if __name__ == "__main__":
  unittest.main()
