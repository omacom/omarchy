import importlib.machinery
import importlib.util
import os
import socket
import ssl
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
    self.resolved_conf = self.root / "resolved.conf"
    self.resolved_conf_dir = self.root / "resolved.conf.d"
    self.state = self.root / "state"
    self.conf.write_text("[global-dns]\n\n[global-dns-domain-*]\nservers=1.1.1.1,2606:4700:4700::1111\n")
    mod.NM_DNS_CONF = self.conf
    mod.RESOLVED_CONF = self.resolved_conf
    mod.RESOLVED_CONF_DIR = self.resolved_conf_dir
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

  def test_parse_server_token_extracts_custom_ports_and_rejects_invalid_ports(self):
    self.assertEqual(
      mod.parse_server_token("9.9.9.9:8853#dns.quad9.net"),
      ("9.9.9.9", 8853, "dns.quad9.net", False),
    )
    self.assertEqual(
      mod.parse_server_token("dns+tls://9.9.9.9:8853#dns.quad9.net"),
      ("9.9.9.9", 8853, "dns.quad9.net", True),
    )
    self.assertEqual(
      mod.parse_server_token("[2606:4700:4700::1111]:8853#cloudflare-dns.com"),
      ("2606:4700:4700::1111", 8853, "cloudflare-dns.com", False),
    )
    self.assertEqual(
      mod.parse_server_token("[2620:fe::fe]:5353"),
      ("2620:fe::fe", 5353, None, False),
    )
    self.assertEqual(
      mod.parse_server_token("[2620:fe::fe]"),
      ("2620:fe::fe", None, None, False),
    )
    self.assertEqual(
      mod.parse_server_token("2620:fe::fe"),
      ("2620:fe::fe", None, None, False),
    )
    for bad in (
      "9.9.9.9:",
      "9.9.9.9:0",
      "9.9.9.9:65536",
      "9.9.9.9:" + "9" * 5000,
      "9.9.9.9:abc",
      "[2620:fe::fe]:",
      "[2620:fe::fe]:0",
      "[2620:fe::fe]:70000",
      "[2620:fe::fe]:bad",
      "[2620:fe::fe]extra",
      "[1.1.1.1]:853",
    ):
      self.assertIsNone(mod.parse_server_token(bad), bad)

    self.assertEqual(
      mod.parse_valid_ips(["9.9.9.9:8853#dns.quad9.net", "[2620:fe::fe]:5353", "9.9.9.9:0", "[2620:fe::fe]:bad"]),
      ["9.9.9.9", "2620:fe::fe"],
    )

  def test_read_resolved_dot_config_parses_mode_sni_and_dropins(self):
    self.resolved_conf.write_text(
      "[Resolve]\n"
      "DNS=1.1.1.1#cloudflare-dns.com 2606:4700:4700::1111#cloudflare-dns.com\n"
      "DNSOverTLS=opportunistic\n"
    )
    self.resolved_conf_dir.mkdir()
    (self.resolved_conf_dir / "10-strict.conf").write_text("[Resolve]\nDNSOverTLS=yes\n")

    mode, endpoints = mod.read_resolved_dot_config()
    self.assertEqual(mode, "yes")
    self.assertEqual(endpoints, {
      "1.1.1.1": [(None, "cloudflare-dns.com")],
      "2606:4700:4700::1111": [(None, "cloudflare-dns.com")],
    })

  def test_read_resolved_dot_config_parses_custom_ports_and_resets_on_empty_dns(self):
    self.resolved_conf.write_text(
      "[Resolve]\n"
      "DNS=9.9.9.9:8853#dns.quad9.net [2620:fe::fe]:5353\n"
      "DNSOverTLS=opportunistic\n"
    )
    mode, endpoints = mod.read_resolved_dot_config()
    self.assertEqual(mode, "opportunistic")
    self.assertEqual(endpoints, {"9.9.9.9": [(8853, "dns.quad9.net")], "2620:fe::fe": [(5353, None)]})

    self.resolved_conf_dir.mkdir()
    (self.resolved_conf_dir / "10-reset.conf").write_text("[Resolve]\nDNS=\nDNS=9.9.9.9#dns.quad9.net\n")
    mode, endpoints = mod.read_resolved_dot_config()
    self.assertEqual(mode, "opportunistic")
    self.assertEqual(endpoints, {"9.9.9.9": [(None, "dns.quad9.net")]})

  def test_probe_pinned_servers_opportunistic_succeeds_via_dot_when_udp53_blocked(self):
    self.resolved_conf.write_text(
      "[Resolve]\n"
      "DNS=1.1.1.1#cloudflare-dns.com\n"
      "DNSOverTLS=opportunistic\n"
    )
    with (
      mock.patch.object(mod, "probe_dot", return_value=True) as dot_mock,
      mock.patch.object(mod, "probe_udp", return_value=False) as udp_mock,
    ):
      ok = mod.probe_pinned_servers(["1.1.1.1"], dev="wlan0")

    self.assertTrue(ok)
    dot_mock.assert_called_once()
    self.assertEqual(dot_mock.call_args.kwargs["sni"], "cloudflare-dns.com")
    self.assertEqual(dot_mock.call_args.kwargs["dev"], "wlan0")
    udp_mock.assert_not_called()

  def test_probe_pinned_servers_opportunistic_falls_back_to_udp_when_dot_blocked(self):
    self.resolved_conf.write_text(
      "[Resolve]\n"
      "DNS=1.1.1.1#cloudflare-dns.com\n"
      "DNSOverTLS=opportunistic\n"
    )
    with (
      mock.patch.object(mod, "probe_dot", return_value=False) as dot_mock,
      mock.patch.object(mod, "probe_udp", return_value=True) as udp_mock,
    ):
      ok = mod.probe_pinned_servers(["1.1.1.1"], dev="wlan0")

    self.assertTrue(ok)
    dot_mock.assert_called_once()
    udp_mock.assert_called_once()

  def test_probe_pinned_servers_strict_dot_rejects_udp53_fallback(self):
    self.resolved_conf.write_text(
      "[Resolve]\n"
      "DNS=1.1.1.1#cloudflare-dns.com\n"
      "DNSOverTLS=yes\n"
    )
    with (
      mock.patch.object(mod, "probe_dot", return_value=False) as dot_mock,
      mock.patch.object(mod, "probe_udp", return_value=True) as udp_mock,
    ):
      ok = mod.probe_pinned_servers(["1.1.1.1"], dev="wlan0")

    self.assertFalse(ok)
    dot_mock.assert_called_once()
    udp_mock.assert_not_called()

  def test_probe_pinned_servers_explicit_dot_scheme_probes_dot_only(self):
    self.conf.write_text("[global-dns]\n\n[global-dns-domain-*]\nservers=dns+tls://9.9.9.9#dns.quad9.net\n")
    with (
      mock.patch.object(mod, "probe_dot", return_value=True) as dot_mock,
      mock.patch.object(mod, "probe_udp", return_value=False) as udp_mock,
    ):
      ok = mod.probe_pinned_servers(mod.read_pinned_servers(), dev="wlan0")

    self.assertTrue(ok)
    dot_mock.assert_called_once()
    self.assertEqual(dot_mock.call_args.kwargs["sni"], "dns.quad9.net")
    udp_mock.assert_not_called()

  def test_probe_pinned_servers_dot_no_skips_dot_probe(self):
    self.resolved_conf.write_text("[Resolve]\nDNSOverTLS=no\n")
    with (
      mock.patch.object(mod, "probe_dot", return_value=True) as dot_mock,
      mock.patch.object(mod, "probe_udp", return_value=False) as udp_mock,
    ):
      ok = mod.probe_pinned_servers(["1.1.1.1"], dev="wlan0")

    self.assertFalse(ok)
    dot_mock.assert_not_called()
    udp_mock.assert_called_once()

  def test_resolved_standard_ports_follow_the_transport(self):
    for mode, port, expected in (("yes", 53, 853), ("no", 853, 53)):
      with self.subTest(mode=mode):
        server = f"9.9.9.9:{port}#dns.quad9.net"
        self.conf.write_text(f"[global-dns-domain-*]\nservers={server}\n")
        self.resolved_conf.write_text(f"[Resolve]\nDNSOverTLS={mode}\nDNS={server}\n")
        with mock.patch.object(mod, "probe_dot") as dot, mock.patch.object(mod, "probe_udp") as udp:
          mod.probe_pinned_servers(mod.read_pinned_servers())
        probe = dot if mode == "yes" else udp
        self.assertEqual(probe.call_args.kwargs["port"], expected)

  def test_same_ip_keeps_each_tls_name_with_its_port(self):
    pins = "9.9.9.9:8853#first.test 9.9.9.9:9853#second.test"
    for nm, resolved in (("dns+udp://9.9.9.9", pins), (pins.replace(" ", ","), "")):
      with self.subTest(nm=nm):
        self.conf.write_text(f"[global-dns-domain-*]\nservers={nm}\n")
        self.resolved_conf.write_text(f"[Resolve]\nDNSOverTLS=yes\nDNS={resolved}\n")
        with (
          mock.patch.object(mod, "probe_dot", side_effect=[False, True]) as dot,
          mock.patch.object(mod, "probe_udp") as udp,
        ):
          self.assertTrue(mod.probe_pinned_servers(mod.read_pinned_servers()))
        self.assertEqual(
          [(call.kwargs["port"], call.kwargs["sni"]) for call in dot.call_args_list],
          [(8853, "first.test"), (9853, "second.test")],
        )
        udp.assert_not_called()

  def test_probe_pinned_servers_uses_custom_dot_port_for_recovery(self):
    self.conf.write_text("[global-dns]\n\n[global-dns-domain-*]\nservers=9.9.9.9:8853#dns.quad9.net\n")
    self.resolved_conf.write_text(
      "[Resolve]\n"
      "DNS=9.9.9.9:8853#dns.quad9.net\n"
      "DNSOverTLS=yes\n"
    )
    self.state.mkdir(parents=True)
    (self.state / "wlan0").write_text("192.168.77.1\n")

    query = mod.build_dns_query("ping.omacom.io")
    reply = make_dns_reply(query, rcode=0, ancount=1)
    with (
      mock.patch.object(mod.socket, "socket") as socket_cls,
      mock.patch.object(mod.ssl, "create_default_context") as context,
      mock.patch.object(mod, "device_connectivities", return_value={"wlan0": ("wifi", "connected", "full", "none")}),
      mock.patch.object(mod, "run_cmd") as run,
      mock.patch.object(mod, "spawn_detached") as spawn,
    ):
      raw_sock = socket_cls.return_value.__enter__.return_value
      wrap = context.return_value.wrap_socket
      tls_sock = wrap.return_value.__enter__.return_value
      tls_sock.recv.side_effect = [struct.pack("!H", len(reply)), reply]
      still_blocked = mod.reconcile_full_markers(mod.read_pinned_servers(), assume_full=True)

    self.assertFalse(still_blocked)
    raw_sock.connect.assert_called_once_with(("9.9.9.9", 8853))
    wrap.assert_called_once_with(raw_sock, server_hostname="dns.quad9.net")
    run.assert_any_call(["resolvectl", "revert", "--", "wlan0"])
    spawn.assert_called_once_with(["nmcli", "general", "reload", "dns-full"])
    self.assertFalse((self.state / "wlan0").exists())

  def test_probe_pinned_servers_uses_custom_ipv6_udp_port(self):
    self.conf.write_text("[global-dns]\n\n[global-dns-domain-*]\nservers=2620:fe::fe\n")
    self.resolved_conf.write_text("[Resolve]\nDNS=[2620:fe::fe]:5353\nDNSOverTLS=no\n")

    query = mod.build_dns_query("ping.omacom.io")
    reply = make_dns_reply(query, rcode=0, ancount=1)
    fake_sock = mock.MagicMock()
    fake_sock.__enter__.return_value = fake_sock
    fake_sock.recv.return_value = reply

    with mock.patch.object(mod.socket, "socket", return_value=fake_sock) as sock_cls:
      ok = mod.probe_pinned_servers(mod.read_pinned_servers(), dev="wlan0")

    self.assertTrue(ok)
    sock_cls.assert_called_once_with(socket.AF_INET6, socket.SOCK_DGRAM)
    fake_sock.connect.assert_called_once_with(("2620:fe::fe", 5353))

  def test_probe_pinned_servers_uses_custom_dot_port_from_nm_hint_on_ipv6(self):
    self.conf.write_text(
      "[global-dns]\n\n[global-dns-domain-*]\n"
      "servers=dns+tls://[2606:4700:4700::1111]:8853#cloudflare-dns.com\n"
    )
    with (
      mock.patch.object(mod, "probe_dot", return_value=True) as dot_mock,
      mock.patch.object(mod, "probe_udp", return_value=False) as udp_mock,
    ):
      ok = mod.probe_pinned_servers(mod.read_pinned_servers(), dev="wlan0")

    self.assertTrue(ok)
    dot_mock.assert_called_once()
    self.assertEqual(dot_mock.call_args.args[0], "2606:4700:4700::1111")
    self.assertEqual(dot_mock.call_args.kwargs["sni"], "cloudflare-dns.com")
    self.assertEqual(dot_mock.call_args.kwargs["port"], 8853)
    udp_mock.assert_not_called()

  def test_probe_dot_verifies_tls_binds_device_and_reads_fragmented_reply(self):
    query = mod.build_dns_query("ping.omacom.io")
    reply = make_dns_reply(query, rcode=0, ancount=1)
    framed = struct.pack("!H", len(reply)) + reply

    raw_sock = mock.MagicMock()
    raw_sock.__enter__.return_value = raw_sock
    tls_sock = mock.MagicMock()
    tls_sock.__enter__.return_value = tls_sock
    stream = bytearray(framed)

    def fake_recv(n):
      take = min(n, 3, len(stream))
      chunk = bytes(stream[:take])
      del stream[:take]
      return chunk

    tls_sock.recv.side_effect = fake_recv

    fake_ctx = mock.MagicMock()
    fake_ctx.wrap_socket.return_value = tls_sock

    with (
      mock.patch.object(mod.socket, "socket", return_value=raw_sock),
      mock.patch.object(mod.ssl, "create_default_context", return_value=fake_ctx),
    ):
      ok = mod.probe_dot("1.1.1.1", query, sni="cloudflare-dns.com", dev="wlan0")

    self.assertTrue(ok)
    raw_sock.connect.assert_called_once_with(("1.1.1.1", 853))
    fake_ctx.wrap_socket.assert_called_once_with(raw_sock, server_hostname="cloudflare-dns.com")
    tls_sock.sendall.assert_called_once_with(struct.pack("!H", len(query)) + query)
    if hasattr(socket, "SO_BINDTODEVICE"):
      raw_sock.setsockopt.assert_called_once_with(socket.SOL_SOCKET, socket.SO_BINDTODEVICE, b"wlan0\x00")

  def test_probe_dot_timeout_includes_all_reply_fragments(self):
    query = mod.build_dns_query("ping.omacom.io")
    reply = make_dns_reply(query, rcode=0, ancount=1)
    raw = mock.MagicMock()
    ctx = mock.MagicMock()
    tls = ctx.wrap_socket.return_value.__enter__.return_value
    fragments = iter([struct.pack("!H", len(reply)), reply[:4], reply[4:]])
    elapsed = 0

    def receive(size):
      nonlocal elapsed
      elapsed += 0.6
      return next(fragments)

    tls.recv.side_effect = receive
    with (
      mock.patch.object(mod.socket, "socket", return_value=raw),
      mock.patch.object(mod.ssl, "create_default_context", return_value=ctx),
      mock.patch.object(mod.time, "monotonic", side_effect=lambda: elapsed),
    ):
      self.assertFalse(mod.probe_dot("1.1.1.1", query, timeout=1))

  def test_probe_dot_rejects_tls_verification_failure(self):
    query = mod.build_dns_query("ping.omacom.io")
    raw_sock = mock.MagicMock()
    raw_sock.__enter__.return_value = raw_sock
    fake_ctx = mock.MagicMock()
    fake_ctx.wrap_socket.side_effect = ssl.SSLCertVerificationError("self-signed")

    with (
      mock.patch.object(mod.socket, "socket", return_value=raw_sock),
      mock.patch.object(mod.ssl, "create_default_context", return_value=fake_ctx),
    ):
      ok = mod.probe_dot("1.1.1.1", query, sni="cloudflare-dns.com", dev="wlan0")

    self.assertFalse(ok)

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
