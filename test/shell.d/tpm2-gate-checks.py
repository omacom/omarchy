#!/usr/bin/python3
"""Unit and wire-protocol tests for default/boot/tpm2-gate.py and bin/omarchy-hw-tpm2."""

import importlib.util
import os
from pathlib import Path
import socket
import struct
import subprocess
import sys
import tempfile
import threading
import time
import unittest


ROOT = Path(os.environ.get("OMARCHY_PATH") or Path(__file__).resolve().parents[2])
GATE_SCRIPT = ROOT / "default/boot/tpm2-gate.py"
HW_SCRIPT = ROOT / "bin/omarchy-hw-tpm2"

TPM2_ST_NO_SESSIONS = 0x8001
TPM2_CC_SELF_TEST = 0x00000143
TPM2_CC_GET_CAPABILITY = 0x0000017A
TPM2_CC_TEST_PARMS = 0x0000018A

TPM2_CAP_TPM_PROPERTIES = 0x00000006
TPM2_CAP_ECC_CURVES = 0x00000008


def load_gate_module():
    spec = importlib.util.spec_from_file_location("tpm2_gate", GATE_SCRIPT)
    if spec is None or spec.loader is None:
        raise FileNotFoundError(f"Missing gate script: {GATE_SCRIPT}")
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


def make_mfg(tag: str) -> int:
    raw = tag.encode("ascii").ljust(4, b"\x00")[:4]
    return struct.unpack(">I", raw)[0]


def default_fixed_props(revision: int = 159, mfg: str = "INTC", family: int = 0x322E3000):
    return {
        0x100: family,
        0x101: 0,
        0x102: revision,
        0x103: 100,
        0x104: 2024,
        0x105: make_mfg(mfg),
        0x10B: 0x00070002,
        0x10C: 0x00010000,
    }


def default_var_props(
    permanent: int = 0x00000000,
    startup_clear: int = 0x80000007,
    lockout_counter: int = 0,
    max_auth_fail: int = 32,
):
    return {
        0x200: permanent,
        0x201: startup_clear,
        0x208: 0,
        0x209: 7,
        0x20E: lockout_counter,
        0x20F: max_auth_fail,
    }


class FakeTPM:
    def __init__(
        self,
        *,
        fixed_props=None,
        var_props=None,
        self_test_rc: int = 0,
        test_parms_rc: int = 0,
        ecc_rc: int = 0,
        ecc_curves=None,
        page_size: int = 64,
        infinite_more_data: bool = False,
        hang_on_cc=None,
    ):
        self.fixed_props = dict(default_fixed_props() if fixed_props is None else fixed_props)
        self.var_props = dict(default_var_props() if var_props is None else var_props)
        self.self_test_rc = self_test_rc
        self.test_parms_rc = test_parms_rc
        self.ecc_rc = ecc_rc
        self.ecc_curves = [0x0003] if ecc_curves is None else list(ecc_curves)
        self.page_size = page_size
        self.infinite_more_data = infinite_more_data
        self.hang_on_cc = hang_on_cc
        self.seen_commands = []

    def handle(self, req: bytes):
        if len(req) < 10:
            return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10, 0x000001D5)
        tag, size, cc = struct.unpack(">HII", req[:10])
        self.seen_commands.append(cc)
        if self.hang_on_cc is not None and cc == self.hang_on_cc:
            return None
        if tag != TPM2_ST_NO_SESSIONS or size != len(req):
            return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10, 0x000001D5)

        if cc == TPM2_CC_SELF_TEST:
            if len(req) != 11 or req[10] != 0:
                return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10, 0x00000184)
            return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10, self.self_test_rc)

        if cc == TPM2_CC_TEST_PARMS:
            if len(req) != 18:
                return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10, 0x000001D5)
            alg_type, sym_alg, bits, mode = struct.unpack(">HHHH", req[10:18])
            if (alg_type, sym_alg, bits, mode) != (0x0025, 0x0006, 128, 0x0043):
                return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10, 0x000002C6)
            return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10, self.test_parms_rc)

        if cc == TPM2_CC_GET_CAPABILITY:
            if len(req) != 22:
                return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10, 0x000001D5)
            cap, prop, count = struct.unpack(">III", req[10:22])
            if cap == TPM2_CAP_TPM_PROPERTIES:
                source = self.fixed_props if prop < 0x200 else self.var_props
                keys = sorted(k for k in source if k >= prop)
                limit = min(count, self.page_size)
                selected = keys[:limit]
                more = 1 if (len(keys) > len(selected) or self.infinite_more_data) else 0
                body = bytearray(struct.pack(">BII", more, cap, len(selected)))
                for k in selected:
                    body.extend(struct.pack(">II", k, source[k]))
                return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10 + len(body), 0) + bytes(body)
            if cap == TPM2_CAP_ECC_CURVES:
                if self.ecc_rc != 0:
                    return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10, self.ecc_rc)
                curves = [c for c in self.ecc_curves if c >= prop][:count]
                more = 1 if len([c for c in self.ecc_curves if c >= prop]) > len(curves) else 0
                body = bytearray(struct.pack(">BII", more, cap, len(curves)))
                for c in curves:
                    body.extend(struct.pack(">H", c))
                return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10 + len(body), 0) + bytes(body)
            return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10, 0x00000084)

        return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10, 0x00000143)


class FakeTPMServer:
    """Unix-socket fake /dev/tpmrmN responder plus sysfs fixture tree."""

    def __init__(
        self,
        root: Path,
        tpm: FakeTPM,
        *,
        index: int = 0,
        efi: bool = True,
        sha256: bool = True,
        sysfs_style: str = "standard",
    ):
        self.root = Path(root)
        self.tpm = tpm
        self.index = index
        self.efi = efi
        self.sha256 = sha256
        self.sysfs_style = sysfs_style
        self.sock_path = self.root / "dev" / f"tpmrm{index}"
        self.connections = 0
        self._stop = threading.Event()
        self._sock = None
        self._thread = None

    def setup_tree(self):
        (self.root / "dev").mkdir(parents=True, exist_ok=True)
        (self.root / "sys/class/tpmrm").mkdir(parents=True, exist_ok=True)
        tpm_dir = self.root / "sys/class/tpm" / f"tpm{self.index}"
        tpm_dir.mkdir(parents=True, exist_ok=True)
        if self.efi:
            (self.root / "sys/firmware/efi").mkdir(parents=True, exist_ok=True)
        if self.sha256:
            (tpm_dir / "pcr-sha256").mkdir(parents=True, exist_ok=True)

        tpmrm_dir = self.root / "sys/class/tpmrm" / f"tpmrm{self.index}"
        if self.sysfs_style == "qualcomm":
            # DT-booted Qualcomm auxiliary_bus layout: no ACPI, no DMI.
            aux = self.root / "sys/devices/platform/qcom-spss/qcom_spss.tpm.0"
            (aux / "tpm" / f"tpm{self.index}").mkdir(parents=True, exist_ok=True)
            tpmrm_dir.mkdir(parents=True, exist_ok=True)
            os.symlink(aux, tpmrm_dir / "device")
        elif self.sysfs_style == "direct_tpm_link":
            tpmrm_dir.mkdir(parents=True, exist_ok=True)
            os.symlink(tpm_dir, tpmrm_dir / "device")
        else:
            tpmrm_dir.mkdir(parents=True, exist_ok=True)

    def start(self):
        self.setup_tree()
        if self.sock_path.exists():
            self.sock_path.unlink()
        self._sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        self._sock.bind(str(self.sock_path))
        self._sock.listen(8)
        self._sock.settimeout(0.05)
        self._thread = threading.Thread(target=self._serve, daemon=True)
        self._thread.start()
        return self

    def _serve(self):
        while not self._stop.is_set():
            try:
                conn, _ = self._sock.accept()
            except socket.timeout:
                continue
            except OSError:
                break
            self.connections += 1
            threading.Thread(target=self._handle_conn, args=(conn,), daemon=True).start()

    def _handle_conn(self, conn: socket.socket):
        conn.settimeout(0.5)
        try:
            while not self._stop.is_set():
                try:
                    header = self._recv_exact(conn, 10)
                except socket.timeout:
                    continue
                if not header:
                    break
                _, size, _ = struct.unpack(">HII", header)
                rest = self._recv_exact(conn, max(0, size - 10))
                resp = self.tpm.handle(header + rest)
                if resp is None:
                    # Simulate a wedged TPM: hold socket open until stopped.
                    self._stop.wait(5.0)
                    break
                conn.sendall(resp)
        except OSError:
            pass
        finally:
            conn.close()

    @staticmethod
    def _recv_exact(conn: socket.socket, n: int) -> bytes:
        buf = bytearray()
        while len(buf) < n:
            chunk = conn.recv(n - len(buf))
            if not chunk:
                return b""
            buf.extend(chunk)
        return bytes(buf)

    def stop(self):
        self._stop.set()
        if self._sock is not None:
            try:
                self._sock.close()
            except OSError:
                pass
        if self._thread is not None:
            self._thread.join(timeout=1.0)
        if self.sock_path.exists():
            try:
                self.sock_path.unlink()
            except OSError:
                pass

    def __enter__(self):
        return self.start()

    def __exit__(self, *_exc):
        self.stop()


def serve_forever(root_dir: str, profile: str):
    if profile == "modern":
        tpm = FakeTPM(fixed_props=default_fixed_props(revision=159, mfg="INTC"))
    elif profile == "slb9665":
        tpm = FakeTPM(
            fixed_props=default_fixed_props(revision=116, mfg="IFX"),
            test_parms_rc=0x02CA,
            ecc_rc=0x00000084,
        )
    else:
        raise SystemExit(f"Unknown profile: {profile}")
    srv = FakeTPMServer(Path(root_dir), tpm)
    srv.start()
    ready = Path(root_dir) / ".ready"
    ready.write_text("ready\n")
    try:
        while True:
            time.sleep(1.0)
    except KeyboardInterrupt:
        pass
    finally:
        srv.stop()


class Tpm2GateWireTests(unittest.TestCase):
    """Pure wire-protocol tests that run identically under EUID != 0 and EUID == 0."""

    def setUp(self):
        self.gate = load_gate_module()

    def _run_probe(self, tpm: FakeTPM, timeout: float = 0.5):
        client, server = socket.socketpair(socket.AF_UNIX, socket.SOCK_STREAM)
        stop = threading.Event()

        def responder():
            server.settimeout(0.05)
            try:
                while not stop.is_set():
                    try:
                        hdr = FakeTPMServer._recv_exact(server, 10)
                    except socket.timeout:
                        continue
                    if not hdr:
                        break
                    _, sz, _ = struct.unpack(">HII", hdr)
                    body = FakeTPMServer._recv_exact(server, max(0, sz - 10))
                    resp = tpm.handle(hdr + body)
                    if resp is None:
                        stop.wait(2.0)
                        break
                    server.sendall(resp)
            except OSError:
                pass
            finally:
                server.close()

        t = threading.Thread(target=responder, daemon=True)
        t.start()
        try:
            client.setblocking(False)
            self.gate.probe_fd(client.fileno(), timeout=timeout)
        finally:
            stop.set()
            client.close()
            t.join(timeout=1.0)

    def test_modern_revisions_and_swtpm_pass(self):
        for rev, mfg in [(138, "INTC"), (159, "IFX"), (159, "AMD"), (183, "SWTP")]:
            with self.subTest(rev=rev, mfg=mfg):
                self._run_probe(FakeTPM(fixed_props=default_fixed_props(revision=rev, mfg=mfg)))

    def test_self_test_testing_passes_and_failure_rejects(self):
        self._run_probe(FakeTPM(self_test_rc=0x0000090A))
        with self.assertRaisesRegex(self.gate.GateError, r"self-test.*0x101"):
            self._run_probe(FakeTPM(self_test_rc=0x00000101))

    def test_slb9665_failures_revision_aes_and_ecc(self):
        # 1. Revision 1.16 < 1.38 with IFX manufacturer tag.
        with self.assertRaisesRegex(self.gate.GateError, r"1\.16 < 1\.38 \(IFX\)"):
            self._run_probe(
                FakeTPM(
                    fixed_props=default_fixed_props(revision=116, mfg="IFX"),
                    test_parms_rc=0x02CA,
                    ecc_rc=0x84,
                )
            )
        # 2. Revision passes, but TestParms(AES-128-CFB) returns 0x02CA.
        with self.assertRaisesRegex(self.gate.GateError, r"AES-128-CFB.*0x2ca"):
            self._run_probe(FakeTPM(test_parms_rc=0x02CA))
        # 3. Revision & AES pass, but GetCapability(ECC_CURVES) returns 0x84 (TPM2_RC_VALUE).
        with self.assertRaisesRegex(self.gate.GateError, r"ECC.*0x84"):
            self._run_probe(FakeTPM(ecc_rc=0x00000084))
        # 4. ECC returns wrong curve (not NIST P-256).
        with self.assertRaisesRegex(self.gate.GateError, r"NIST P-256"):
            self._run_probe(FakeTPM(ecc_curves=[0x0004]))

    def test_family_indicator_checked(self):
        with self.assertRaisesRegex(self.gate.GateError, r"family"):
            self._run_probe(FakeTPM(fixed_props=default_fixed_props(family=0x312E3200)))

    def test_var_properties_lockout_and_hierarchies(self):
        with self.assertRaisesRegex(self.gate.GateError, r"lockout"):
            self._run_probe(FakeTPM(var_props=default_var_props(permanent=0x00000200)))
        with self.assertRaisesRegex(self.gate.GateError, r"hierarch"):
            self._run_probe(FakeTPM(var_props=default_var_props(startup_clear=0x80000003)))
        with self.assertRaisesRegex(self.gate.GateError, r"hierarch"):
            self._run_probe(FakeTPM(var_props=default_var_props(startup_clear=0x80000005)))
        with self.assertRaisesRegex(self.gate.GateError, r"threshold|< 3"):
            self._run_probe(FakeTPM(var_props=default_var_props(max_auth_fail=2)))
        with self.assertRaisesRegex(self.gate.GateError, r"counter|limit"):
            self._run_probe(FakeTPM(var_props=default_var_props(lockout_counter=3, max_auth_fail=3)))
        missing_da = default_var_props()
        del missing_da[0x20F]
        with self.assertRaisesRegex(self.gate.GateError, r"lockout|MAX_AUTH_FAIL|dictionary"):
            self._run_probe(FakeTPM(var_props=missing_da))

    def test_more_data_pagination_and_iteration_bound(self):
        # Discrete TPM with 48 FIXED (0x100..0x12F) and 24 VAR (0x200..0x217) properties,
        # small MAX_CAP_BUFFER returning 2 properties/page: must succeed and stop at 0x105 / 0x20F.
        full_fixed = {k: 0 for k in range(0x100, 0x130)}
        full_fixed.update(default_fixed_props())
        full_var = {k: 0 for k in range(0x200, 0x218)}
        full_var.update(default_var_props())
        paged_tpm = FakeTPM(fixed_props=full_fixed, var_props=full_var, page_size=2)
        self._run_probe(paged_tpm)
        # 1 SelfTest + 3 FIXED pages (0x100..0x105) + 8 VAR pages (0x200..0x20F) + 1 TestParms + 1 ECC = 14 cmds.
        self.assertEqual(len(paged_tpm.seen_commands), 14, paged_tpm.seen_commands)

        # Non-monotonic repeated property with moreData=1 fails cleanly instead of looping.
        class StuckPropTPM(FakeTPM):
            def handle(self, req: bytes):
                _, _, cc = struct.unpack(">HII", req[:10])
                if cc == TPM2_CC_GET_CAPABILITY:
                    cap, _, _ = struct.unpack(">III", req[10:22])
                    if cap == TPM2_CAP_TPM_PROPERTIES:
                        body = struct.pack(">BIIII", 1, cap, 1, 0x100, 0x322E3000)
                        return struct.pack(">HII", TPM2_ST_NO_SESSIONS, 10 + len(body), 0) + body
                return super().handle(req)

        with self.assertRaisesRegex(self.gate.GateError, r"non-monotonic"):
            self._run_probe(StuckPropTPM())

        # Direct pagination bound guard (MAX_CAP_PAGES=16) stops wide queries cleanly.
        wide_fixed = {k: 0 for k in range(0x100, 0x130)}
        wide_tpm = FakeTPM(fixed_props=wide_fixed, page_size=1)
        client, server = socket.socketpair(socket.AF_UNIX, socket.SOCK_STREAM)
        stop = threading.Event()
        def responder():
            server.settimeout(0.05)
            try:
                while not stop.is_set():
                    try:
                        hdr = FakeTPMServer._recv_exact(server, 10)
                    except socket.timeout:
                        continue
                    if not hdr:
                        break
                    _, sz, _ = struct.unpack(">HII", hdr)
                    body = FakeTPMServer._recv_exact(server, max(0, sz - 10))
                    server.sendall(wide_tpm.handle(hdr + body))
            except OSError:
                pass
            finally:
                server.close()
        t = threading.Thread(target=responder, daemon=True)
        t.start()
        try:
            client.setblocking(False)
            with self.assertRaisesRegex(self.gate.GateError, r"pagination limit"):
                self.gate._get_tpm_properties(client.fileno(), 0x100, 0x1FF, 0.5)
        finally:
            stop.set()
            client.close()
            t.join(timeout=1.0)

    def test_hung_device_times_out_quickly(self):
        t0 = time.monotonic()
        with self.assertRaisesRegex(self.gate.GateError, r"timed out"):
            self._run_probe(FakeTPM(hang_on_cc=TPM2_CC_SELF_TEST), timeout=0.1)
        self.assertLess(time.monotonic() - t0, 0.5)

    def test_delayed_select_past_deadline_still_times_out(self):
        # Reproduce Linux tpm_common_poll() holding priv->buffer_mutex past timeout:
        # select() blocks until the slow response arrives (0.12s > 0.05s timeout) and
        # then returns readable with valid bytes; transact() must still raise timed out.
        class SlowTPM(FakeTPM):
            def handle(self, req: bytes):
                time.sleep(0.12)
                return super().handle(req)

        real_select = self.gate.select.select

        def blocking_select(r, w, x, _timeout=None):
            return real_select(r, w, x, 1.0)

        self.gate.select.select = blocking_select
        try:
            with self.assertRaisesRegex(self.gate.GateError, r"timed out"):
                self._run_probe(SlowTPM(), timeout=0.05)
        finally:
            self.gate.select.select = real_select


class Tpm2GateSubprocessTests(unittest.TestCase):
    """End-to-end CLI tests covering bin/omarchy-hw-tpm2 and default/boot/tpm2-gate.py."""

    def _run(self, cmd, env_extra=None):
        env = os.environ.copy()
        env["OMARCHY_PATH"] = str(ROOT)
        if env_extra:
            env.update(env_extra)
        return subprocess.run(cmd, env=env, text=True, capture_output=True, timeout=5)

    @unittest.skipIf(os.geteuid() == 0, "requires non-root")
    def test_timeout_closes_child_stdio_so_capture_returns_immediately(self):
        with tempfile.TemporaryDirectory() as td:
            # Make the child ignore SIGKILL? Cannot ignore SIGKILL, so test with a
            # child that blocks on a FIFO and verify stderr capture returns within
            # probe_timeout while checking child fds 0/1/2 point to /dev/null.
            with FakeTPMServer(Path(td), FakeTPM(hang_on_cc=0x143)) as srv:
                t0 = time.monotonic()
                res = self._run(
                    [
                        "/usr/bin/python3",
                        "-c",
                        (
                            "import importlib.util, os, sys; "
                            "spec = importlib.util.spec_from_file_location('g', sys.argv[1]); "
                            "mod = importlib.util.module_from_spec(spec); spec.loader.exec_module(mod); "
                            "orig_kill = os.kill; "
                            "os.kill = lambda pid, sig: None; "  # simulate uninterruptible D-state child!
                            "rc = mod.main(['--device', sys.argv[2]], io_timeout=5.0, probe_timeout=0.15); "
                            "sys.exit(rc)"
                        ),
                        str(GATE_SCRIPT),
                        str(srv.sock_path),
                    ],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                elapsed = time.monotonic() - t0
                self.assertEqual(res.returncode, 1)
                self.assertIn("device timed out", res.stderr)
                self.assertLess(elapsed, 1.5, f"captured stdout/stderr hung for {elapsed:.2f}s waiting on child")

            # Also prove an inherited flock fd is NOT held by a hung child after timeout.
            lock_path = Path(td) / "caller.lock"
            with FakeTPMServer(Path(td), FakeTPM(hang_on_cc=0x143)) as srv:
                res = self._run(
                    [
                        "/usr/bin/python3",
                        "-c",
                        (
                            "import fcntl, importlib.util, os, sys; "
                            "spec = importlib.util.spec_from_file_location('g', sys.argv[1]); "
                            "mod = importlib.util.module_from_spec(spec); spec.loader.exec_module(mod); "
                            "lfd = os.open(sys.argv[3], os.O_CREAT | os.O_RDWR, 0o600); "
                            "fcntl.flock(lfd, fcntl.LOCK_EX | fcntl.LOCK_NB); "
                            "os.kill = lambda pid, sig: None; "
                            "rc = mod.main(['--device', sys.argv[2]], io_timeout=5.0, probe_timeout=0.15); "
                            "os.close(lfd); "
                            "chk = os.open(sys.argv[3], os.O_RDWR); "
                            "fcntl.flock(chk, fcntl.LOCK_EX | fcntl.LOCK_NB); "
                            "os.close(chk); "
                            "sys.exit(42 if rc == 1 else 99)"
                        ),
                        str(GATE_SCRIPT),
                        str(srv.sock_path),
                        str(lock_path),
                    ],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                self.assertEqual(res.returncode, 42, res.stderr)
                self.assertIn("device timed out", res.stderr)

    @unittest.skipUnless(os.geteuid() == 0, "requires root")
    def test_root_ignores_test_root_and_rejects_device_flag(self):
        with tempfile.TemporaryDirectory() as td:
            with FakeTPMServer(Path(td), FakeTPM()) as srv:
                res_hw = self._run(
                    [str(HW_SCRIPT), "--auto"],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                self.assertIn(res_hw.returncode, (0, 1), res_hw.stderr)
                self.assertEqual(srv.connections, 0)

                res_py = self._run(
                    ["/usr/bin/python3", str(GATE_SCRIPT)],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                self.assertIn(res_py.returncode, (0, 1), res_py.stderr)
                self.assertEqual(srv.connections, 0)

                res_dev = self._run(
                    ["/usr/bin/python3", str(GATE_SCRIPT), "--device", str(srv.sock_path)],
                )
                self.assertEqual(res_dev.returncode, 2, res_dev.stderr)
                self.assertEqual(srv.connections, 0)

    @unittest.skipIf(os.geteuid() == 0, "requires non-root")
    def test_non_root_cli_and_sysfs_fixtures(self):

        # 1. Modern TPM passes silently; bare omarchy-hw-tpm2 performs ZERO I/O.
        with tempfile.TemporaryDirectory() as td:
            with FakeTPMServer(Path(td), FakeTPM()) as srv:
                bare = self._run(
                    [str(HW_SCRIPT)],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                self.assertEqual(bare.returncode, 0, bare.stderr)
                self.assertEqual(bare.stdout, "")
                self.assertEqual(bare.stderr, "")
                self.assertEqual(srv.connections, 0, "bare omarchy-hw-tpm2 must do zero TPM I/O")

                auto = self._run(
                    [str(HW_SCRIPT), "--auto"],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                self.assertEqual(auto.returncode, 0, auto.stderr)
                self.assertEqual(auto.stdout, "")
                self.assertEqual(auto.stderr, "")
                self.assertEqual(srv.connections, 1)

        # 2. Qualcomm auxiliary_bus layout (no ACPI/DMI) passes.
        with tempfile.TemporaryDirectory() as td:
            with FakeTPMServer(
                Path(td),
                FakeTPM(fixed_props=default_fixed_props(revision=159, mfg="QCOM")),
                sysfs_style="qualcomm",
            ):
                auto = self._run(
                    [str(HW_SCRIPT), "--auto"],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                self.assertEqual(auto.returncode, 0, auto.stderr)

        # 3. Direct tpmrmN/device -> tpmN symlink layout and non-zero index tpmrm1 pass.
        with tempfile.TemporaryDirectory() as td:
            with FakeTPMServer(Path(td), FakeTPM(), index=1, sysfs_style="direct_tpm_link"):
                auto = self._run(
                    [str(HW_SCRIPT), "--auto"],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                self.assertEqual(auto.returncode, 0, auto.stderr)

        # 4. Legacy BIOS (no /sys/firmware/efi) rejected before opening TPM.
        with tempfile.TemporaryDirectory() as td:
            with FakeTPMServer(Path(td), FakeTPM(), efi=False) as srv:
                auto = self._run(
                    [str(HW_SCRIPT), "--auto"],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                self.assertEqual(auto.returncode, 1)
                self.assertIn("tpm2: legacy BIOS boot", auto.stderr)
                self.assertEqual(srv.connections, 0)

        # 5. SHA-1-only TPM (no pcr-sha256) rejected before opening TPM.
        with tempfile.TemporaryDirectory() as td:
            with FakeTPMServer(Path(td), FakeTPM(), sha256=False) as srv:
                auto = self._run(
                    [str(HW_SCRIPT), "--auto"],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                self.assertEqual(auto.returncode, 1)
                self.assertIn("tpm2: no SHA-256 PCR bank", auto.stderr)
                self.assertEqual(srv.connections, 0)

        # 6. SLB 9665 rev 1.16 fails with 1-line diagnostic on stderr.
        with tempfile.TemporaryDirectory() as td:
            slb = FakeTPM(
                fixed_props=default_fixed_props(revision=116, mfg="IFX"),
                test_parms_rc=0x02CA,
                ecc_rc=0x84,
            )
            with FakeTPMServer(Path(td), slb):
                auto = self._run(
                    [str(HW_SCRIPT), "--auto"],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                self.assertEqual(auto.returncode, 1)
                lines = [l for l in auto.stderr.splitlines() if l.strip()]
                self.assertEqual(len(lines), 1, auto.stderr)
                self.assertRegex(lines[0], r"^tpm2: .*1\.16 < 1\.38 \(IFX\)")

        # 7. --device non-root override works directly against tpm2-gate.py.
        with tempfile.TemporaryDirectory() as td:
            with FakeTPMServer(Path(td), FakeTPM()) as srv:
                res = self._run(
                    ["/usr/bin/python3", str(GATE_SCRIPT), "--device", str(srv.sock_path)],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                self.assertEqual(res.returncode, 0, res.stderr)

        # 8. No TPM device fast-fails in omarchy-hw-tpm2 --auto.
        with tempfile.TemporaryDirectory() as td:
            (Path(td) / "sys/class/tpmrm").mkdir(parents=True)
            (Path(td) / "dev").mkdir(parents=True)
            res = self._run(
                [str(HW_SCRIPT), "--auto"],
                {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
            )
            self.assertEqual(res.returncode, 1)
            self.assertIn("tpm2: no TPM 2.0 device", res.stderr)

        # 9. Invalid CLI arguments exit 2 on both omarchy-hw-tpm2 and tpm2-gate.py.
        bad_hw = self._run([str(HW_SCRIPT), "--bogus"])
        self.assertEqual(bad_hw.returncode, 2)
        self.assertIn("Usage:", bad_hw.stderr)

        bad_py = self._run(["/usr/bin/python3", str(GATE_SCRIPT), "--bogus"])
        self.assertEqual(bad_py.returncode, 2)

        # 10. main() fork watchdog returns 1 with "tpm2: device timed out" within probe_timeout
        # even when the child's per-command io_timeout is much longer (models D-state / hung char dev).
        with tempfile.TemporaryDirectory() as td:
            with FakeTPMServer(Path(td), FakeTPM(hang_on_cc=TPM2_CC_SELF_TEST)) as srv:
                runner = (
                    "import importlib.util, sys; "
                    f"spec = importlib.util.spec_from_file_location('g', {str(GATE_SCRIPT)!r}); "
                    "m = importlib.util.module_from_spec(spec); spec.loader.exec_module(m); "
                    f"sys.exit(m.main(['--device', {str(srv.sock_path)!r}], io_timeout=5.0, probe_timeout=0.2))"
                )
                t0 = time.monotonic()
                res = self._run(
                    ["/usr/bin/python3", "-c", runner],
                    {"OMARCHY_TPM2_GATE_TEST_ROOT": td},
                )
                elapsed = time.monotonic() - t0
                self.assertEqual(res.returncode, 1, res.stderr)
                self.assertIn("tpm2: device timed out", res.stderr)
                self.assertLess(elapsed, 1.0, f"fork watchdog took too long: {elapsed:.2f}s")


if __name__ == "__main__":
    if len(sys.argv) == 4 and sys.argv[1] == "--serve":
        serve_forever(sys.argv[2], sys.argv[3])
    else:
        unittest.main(verbosity=2)
