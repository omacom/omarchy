import importlib.machinery
import importlib.util
import os
import socket
import struct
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


def make_dns_reply(query: bytes, rcode: int, ancount: int, qr: int = 1) -> bytes:
  txid = struct.unpack("!H", query[:2])[0]
  flags = (qr << 15) | 0x0180 | (rcode & 0x0F)
  return struct.pack("!HHHHHH", txid, flags, 1, ancount, 0, 0) + query[12:]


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

  def test_parse_valid_domains_keeps_search_and_routing_domains_and_rejects_flags(self):
    got = mod.parse_valid_domains(["guest.test.", "guest.test", "~corp.local", "~.", ".", "-badflag", "--help"])
    self.assertEqual(got, ["guest.test", "~corp.local"])

  def test_dns_response_ok_rejects_servfail_refused_and_empty_answers(self):
    query = mod.build_dns_query("ping.omacom.io")
    self.assertFalse(mod.dns_response_ok(query, make_dns_reply(query, rcode=2, ancount=0)))
    self.assertFalse(mod.dns_response_ok(query, make_dns_reply(query, rcode=5, ancount=0)))
    self.assertFalse(mod.dns_response_ok(query, make_dns_reply(query, rcode=0, ancount=0)))
    self.assertFalse(mod.dns_response_ok(query, make_dns_reply(query, rcode=0, ancount=1, qr=0)))
    self.assertTrue(mod.dns_response_ok(query, make_dns_reply(query, rcode=0, ancount=1)))

  def test_probe_pinned_servers_binds_socket_to_target_device(self):
    query = mod.build_dns_query("ping.omacom.io")
    reply = make_dns_reply(query, rcode=0, ancount=1)
    fake_sock = mock.MagicMock()
    fake_sock.__enter__.return_value = fake_sock
    fake_sock.recv.return_value = reply

    with mock.patch.object(mod.socket, "socket", return_value=fake_sock):
      ok = mod.probe_pinned_servers(["1.1.1.1"], dev="wlan0")

    self.assertTrue(ok)
    if hasattr(socket, "SO_BINDTODEVICE"):
      fake_sock.setsockopt.assert_called_once_with(socket.SOL_SOCKET, socket.SO_BINDTODEVICE, b"wlan0\x00")

  def test_connected_links_skips_full_links_and_keeps_dual_stack_dns_and_search_domains(self):
    def fake_run(argv, check=False):
      if "status" in argv:
        return mock.Mock(
          returncode=0,
          stdout=(
            "eth0:ethernet:connected:full:none\n"
            "wlan0:wifi:connected:limited:none\n"
            "wg0:wireguard:connected:limited:none\n"
          ),
        )
      if "device" in argv and "show" in argv:
        dev = argv[-1]
        if dev == "eth0":
          return mock.Mock(returncode=0, stdout="IP4.GATEWAY:10.0.0.1\nDHCP4.OPTION[5]:domain_name_servers = 10.0.0.1\n")
        return mock.Mock(
          returncode=0,
          stdout=(
            "IP4.GATEWAY:192.168.77.1\n"
            "IP6.GATEWAY:fe80::1\n"
            "IP4.DOMAIN[1]:guest.test\n"
            "IP6.DOMAIN[1]:v6.test\n"
            "DHCP4.OPTION[5]:domain_name_servers = 192.168.77.1 -badflag\n"
            "DHCP4.OPTION[8]:domain_name = guest.test\n"
            "DHCP4.OPTION[12]:requested_domain_name_servers = 1\n"
            "DHCP6.OPTION[2]:dhcp6_name_servers = fd00::53\n"
          ),
        )
      return mock.Mock(returncode=0, stdout="")

    with mock.patch.object(mod, "run_cmd", side_effect=fake_run):
      links = mod.connected_links_with_dhcp_dns()
    self.assertEqual(links, [("wlan0", ["192.168.77.1", "fd00::53"], ["guest.test", "v6.test"])])

  def test_limited_blocked_pinned_dns_applies_dhcp_dns_and_preserves_search_domains(self):
    calls = []
    detached = []

    def fake_run(argv, check=False):
      calls.append(argv)
      return mock.Mock(returncode=0, stdout="")

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "probe_pinned_servers", return_value=False) as probe_mock,
      mock.patch.object(
        mod,
        "connected_links_with_dhcp_dns",
        return_value=[("wlan0", ["192.168.77.1", "fd00::53"], ["guest.test"])],
      ),
      mock.patch.object(mod, "run_cmd", side_effect=fake_run),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
      mock.patch.dict(os.environ, {"CONNECTIVITY_STATE": "LIMITED"}),
    ):
      rc = mod.main(["helper", "", "connectivity-change"])

    self.assertEqual(rc, 0)
    probe_mock.assert_called_once_with(["1.1.1.1", "2606:4700:4700::1111"], dev="wlan0")
    self.assertIn(["resolvectl", "dns", "--", "wlan0", "192.168.77.1", "fd00::53"], calls)
    self.assertIn(["resolvectl", "domain", "--", "wlan0", "guest.test", "~."], calls)
    self.assertTrue((self.state / "wlan0").is_file())
    self.assertEqual(detached, [["nmcli", "networking", "connectivity", "check"]])

  def test_up_checks_only_the_joined_link_before_networkmanager_has_an_answer(self):
    def fake_run(argv, check=False):
      if "DEVICE,TYPE,STATE,IP4-CONNECTIVITY,IP6-CONNECTIVITY" in argv:
        return mock.Mock(returncode=0, stdout=status)
      return mock.Mock(returncode=0, stdout="IP4.GATEWAY:192.168.77.1\nDHCP4.OPTION[1]:domain_name_servers = 192.168.77.1\n")

    for status, pinned_answers, expected in (
      ("wlan0:wifi:connected:none:none\neth0:ethernet:connected:limited:none\n", False, ["wlan0"]),
      ("wlan0:wifi:connected:none:none\n", True, []),
      ("wlan0:wifi:connected:full:full\n", False, []),
    ):
      with (
        self.subTest(status=status, pinned_answers=pinned_answers),
        mock.patch.object(mod, "resolved_active", return_value=True),
        mock.patch.object(mod, "probe_pinned_servers", return_value=pinned_answers),
        mock.patch.object(mod, "run_cmd", side_effect=fake_run),
        mock.patch.object(mod, "apply_dhcp_dns", return_value=True) as apply_mock,
        mock.patch.object(mod, "spawn_detached"),
      ):
        mod.main(["helper", "wlan0", "up"])
      self.assertEqual([call.args[0] for call in apply_mock.call_args_list], expected)

  def test_limited_with_working_pinned_dns_does_nothing(self):
    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "connected_links_with_dhcp_dns", return_value=[("wlan0", ["192.168.77.1"], [])]),
      mock.patch.object(mod, "probe_pinned_servers", return_value=True),
      mock.patch.object(mod, "apply_dhcp_dns") as apply_mock,
      mock.patch.dict(os.environ, {"CONNECTIVITY_STATE": "LIMITED"}),
    ):
      mod.main(["helper", "", "connectivity-change"])
    apply_mock.assert_not_called()
    self.assertFalse(self.state.exists())

  def test_full_reverts_only_links_that_are_full_and_keeps_portal_links(self):
    self.state.mkdir(parents=True)
    (self.state / "eth0").write_text("10.0.0.1\n")
    (self.state / "wlan0").write_text("192.168.77.1\n")
    calls = []
    detached = []

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(
        mod,
        "device_connectivities",
        return_value={
          "eth0": ("ethernet", "connected", "full", "none"),
          "wlan0": ("wifi", "connected", "portal", "none"),
        },
      ),
      mock.patch.object(mod, "probe_pinned_servers", return_value=True) as probe_mock,
      mock.patch.object(mod, "run_cmd", side_effect=lambda a, check=False: (calls.append(a), mock.Mock(returncode=0, stdout=""))[1]),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
      mock.patch.dict(os.environ, {"CONNECTIVITY_STATE": "FULL"}),
    ):
      mod.main(["helper", "", "connectivity-change"])

    probe_mock.assert_called_once_with(["1.1.1.1", "2606:4700:4700::1111"], dev="eth0")
    self.assertIn(["resolvectl", "revert", "--", "eth0"], calls)
    self.assertNotIn(["resolvectl", "revert", "--", "wlan0"], calls)
    self.assertIn(["nmcli", "general", "reload", "dns-full"], detached)
    self.assertFalse((self.state / "eth0").exists())
    self.assertTrue((self.state / "wlan0").is_file())

  def test_full_schedules_recovery_when_pinned_dns_still_blocked_and_down_cleans_up(self):
    self.state.mkdir(parents=True)
    (self.state / "wlan0").write_text("192.168.77.1\n")
    calls = []
    detached = []

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "device_connectivities", return_value={"wlan0": ("wifi", "connected", "full", "none")}),
      mock.patch.object(mod, "probe_pinned_servers", return_value=False),
      mock.patch.object(mod, "run_cmd", side_effect=lambda a, check=False: (calls.append(a), mock.Mock(returncode=0, stdout=""))[1]),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
      mock.patch.dict(os.environ, {"CONNECTIVITY_STATE": "FULL"}),
    ):
      mod.main(["helper", "", "connectivity-change"])
    self.assertTrue((self.state / "wlan0").is_file())
    self.assertEqual(calls, [])
    self.assertEqual(len(detached), 1)
    self.assertEqual(detached[0][-2:], ["", "recover"])

    detached.clear()
    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "run_cmd", side_effect=lambda a, check=False: (calls.append(a), mock.Mock(returncode=0, stdout=""))[1]),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
    ):
      mod.main(["helper", "wlan0", "down"])
    self.assertIn(["resolvectl", "revert", "--", "wlan0"], calls)
    self.assertIn(["nmcli", "general", "reload", "dns-full"], detached)
    self.assertFalse((self.state / "wlan0").exists())

  def test_recover_keeps_polling_until_pinned_dns_unblocks_after_full(self):
    self.state.mkdir(parents=True)
    (self.state / "wlan0").write_text("192.168.77.1\n")
    calls = []
    detached = []

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "device_connectivities", return_value={"wlan0": ("wifi", "connected", "full", "none")}),
      mock.patch.object(mod, "probe_pinned_servers", side_effect=[False, False, False, True]),
      mock.patch.object(mod.time, "sleep") as sleep_mock,
      mock.patch.object(mod, "run_cmd", side_effect=lambda a, check=False: (calls.append(a), mock.Mock(returncode=0, stdout=""))[1]),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
    ):
      rc = mod.recover_pinned_dns(backoff=(5, 15), poll_interval=60)

    self.assertEqual(rc, 0)
    self.assertEqual([c.args[0] for c in sleep_mock.call_args_list], [5, 15, 60, 60])
    self.assertIn(["resolvectl", "revert", "--", "wlan0"], calls)
    self.assertIn(["nmcli", "general", "reload", "dns-full"], detached)
    self.assertFalse((self.state / "wlan0").exists())
    self.assertEqual(mod.active_markers(), [])

  def test_link_that_signs_in_beside_a_full_one_gets_pinned_dns_back(self):
    wlan0 = "none"
    detached = []

    def fake_run(argv, check=False):
      if "DEVICE,TYPE,STATE,IP4-CONNECTIVITY,IP6-CONNECTIVITY" in argv:
        return mock.Mock(returncode=0, stdout=f"eth0:ethernet:connected:full:none\nwlan0:wifi:connected:{wlan0}:none\n")
      if argv[-1] == "connectivity":
        return mock.Mock(returncode=0, stdout="full\n")
      return mock.Mock(returncode=0, stdout="IP4.GATEWAY:192.168.77.1\nDHCP4.OPTION[1]:domain_name_servers = 192.168.77.1\n")

    def sign_in_later(delay):
      nonlocal wlan0
      wlan0 = "full" if delay == 60 else "portal"

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "probe_pinned_servers", side_effect=lambda servers, dev: wlan0 == "full"),
      mock.patch.object(mod.time, "sleep", side_effect=sign_in_later),
      mock.patch.object(mod, "run_cmd", side_effect=fake_run),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
    ):
      mod.main(["helper", "wlan0", "up"])
      self.assertTrue((self.state / "wlan0").is_file())
      self.assertEqual(detached[-1][-1], "recover")
      mod.recover_pinned_dns(backoff=(5,), poll_interval=60)

    self.assertFalse((self.state / "wlan0").exists())

  def test_recover_exits_when_link_marker_disappears(self):
    self.state.mkdir(parents=True)
    marker = self.state / "wlan0"
    marker.write_text("192.168.77.1\n")

    def drop_marker(_delay):
      marker.unlink(missing_ok=True)

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "probe_pinned_servers") as probe_mock,
      mock.patch.object(mod.time, "sleep", side_effect=drop_marker),
    ):
      rc = mod.recover_pinned_dns(backoff=(5,), poll_interval=60)

    self.assertEqual(rc, 0)
    probe_mock.assert_not_called()

  def test_dns_change_applies_to_limited_link_and_reverts_recovered_full_link(self):
    calls = []
    detached = []

    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "device_connectivities", return_value={"wlan0": ("wifi", "connected", "limited", "none")}),
      mock.patch.object(mod, "probe_pinned_servers", return_value=False),
      mock.patch.object(mod, "connected_links_with_dhcp_dns", return_value=[("wlan0", ["192.168.77.1"], [])]),
      mock.patch.object(mod, "run_cmd", side_effect=lambda a, check=False: (calls.append(a), mock.Mock(returncode=0, stdout=""))[1]),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
    ):
      mod.main(["helper", "", "dns-change"])
    self.assertIn(["resolvectl", "dns", "--", "wlan0", "192.168.77.1"], calls)
    self.assertTrue((self.state / "wlan0").is_file())

    calls.clear()
    detached.clear()
    with (
      mock.patch.object(mod, "resolved_active", return_value=True),
      mock.patch.object(mod, "device_connectivities", return_value={"wlan0": ("wifi", "connected", "full", "none")}),
      mock.patch.object(mod, "connected_links_with_dhcp_dns", return_value=[]),
      mock.patch.object(mod, "probe_pinned_servers", return_value=True),
      mock.patch.object(mod, "run_cmd", side_effect=lambda a, check=False: (calls.append(a), mock.Mock(returncode=0, stdout=""))[1]),
      mock.patch.object(mod, "spawn_detached", side_effect=detached.append),
    ):
      mod.main(["helper", "", "dns-change"])
    self.assertIn(["resolvectl", "revert", "--", "wlan0"], calls)
    self.assertIn(["nmcli", "general", "reload", "dns-full"], detached)
    self.assertFalse((self.state / "wlan0").exists())


if __name__ == "__main__":
  unittest.main()
