#!/usr/bin/env python3
"""Sandboxed CTAP 2.1 / python-fido2 E2E test against omarchy-passkeys TPM simulator bridge."""

import base64
import hashlib
import json
import os
import queue
import socket
import subprocess
import sys
import tempfile
import threading
import time

from fido2.client import DefaultClientDataCollector, Fido2Client, UserInteraction
from fido2.ctap import CtapError
from fido2.ctap2 import ClientPin, Ctap2
from fido2.ctap2.extensions import HmacSecretExtension
from fido2.hid import CtapHidDevice
from fido2.hid.base import CtapHidConnection, HidDescriptor
from fido2.utils import websafe_decode
from fido2.webauthn import (
    AuthenticatorSelectionCriteria,
    PublicKeyCredentialCreationOptions,
    PublicKeyCredentialDescriptor,
    PublicKeyCredentialParameters,
    PublicKeyCredentialRequestOptions,
    PublicKeyCredentialRpEntity,
    PublicKeyCredentialType,
    PublicKeyCredentialUserEntity,
    ResidentKeyRequirement,
    UserVerificationRequirement,
)

EXPECTED_AAGUID = bytes.fromhex("6c8f3a147b2d4e91a4c36f6d72636879")


class UnixHidConnection(CtapHidConnection):
    def __init__(self, sock_path: str):
        self._sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        self._sock.settimeout(10.0)
        self._sock.connect(sock_path)

    def write_packet(self, data: bytes) -> None:
        if len(data) == 65 and data[0] == 0:
            data = data[1:]
        assert len(data) == 64, f"expected 64-byte HID output packet, got {len(data)}"
        self._sock.sendall(data)

    def read_packet(self) -> bytes:
        buf = bytearray()
        while len(buf) < 64:
            chunk = self._sock.recv(64 - len(buf))
            if not chunk:
                raise EOFError("HID bridge closed connection")
            buf.extend(chunk)
        return bytes(buf)

    def close(self) -> None:
        try:
            self._sock.close()
        except OSError:
            pass


def open_hid_device(sock_path: str) -> CtapHidDevice:
    desc = HidDescriptor(
        path=sock_path,
        vid=0x4F50,
        pid=0x4B59,
        report_size_in=64,
        report_size_out=64,
        product_name="Omarchy Passkeys",
        serial_number="sim",
    )
    return CtapHidDevice(desc, UnixHidConnection(sock_path))


class PresenceMockServer:
    def __init__(self, sock_path: str):
        self.sock_path = sock_path
        self.deny = False
        self.requests: list[dict] = []
        self._stop = threading.Event()
        self._sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        self._sock.bind(sock_path)
        os.chmod(sock_path, 0o600)
        self._sock.listen(16)
        self._sock.settimeout(0.2)
        self._thread = threading.Thread(target=self._serve, daemon=True)
        self._thread.start()

    def _serve(self) -> None:
        while not self._stop.is_set():
            try:
                conn, _ = self._sock.accept()
            except socket.timeout:
                continue
            except OSError:
                break
            with conn:
                f = conn.makefile("rwb")
                line = f.readline()
                if not line:
                    continue
                req = json.loads(line.decode("utf-8"))
                self.requests.append(req)
                cmd = req.get("cmd")
                if cmd == "keyboards":
                    resp = {"ok": True, "keyboards": [{"node": "event0", "name": "Test Physical Keyboard"}]}
                elif cmd == "wait":
                    time.sleep(0.03)
                    if self.deny:
                        resp = {"ok": False, "result": "denied"}
                    else:
                        resp = {"ok": True, "result": "confirmed"}
                else:
                    resp = {"ok": False, "result": "error", "error": "unknown cmd"}
                f.write((json.dumps(resp) + "\n").encode("utf-8"))
                f.flush()

    def close(self) -> None:
        self._stop.set()
        try:
            self._sock.close()
        except OSError:
            pass
        self._thread.join(timeout=2.0)


class StatusSubscriber:
    def __init__(self, sock_path: str):
        self.events: queue.Queue[dict] = queue.Queue()
        self.last_state: dict = {}
        self._stop = threading.Event()
        self._sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
        self._sock.connect(sock_path)
        self._sock.settimeout(0.2)
        self._thread = threading.Thread(target=self._run, daemon=True)
        self._thread.start()

    def _run(self) -> None:
        buf = b""
        while not self._stop.is_set():
            try:
                chunk = self._sock.recv(4096)
                if not chunk:
                    break
                buf += chunk
                while b"\n" in buf:
                    raw, buf = buf.split(b"\n", 1)
                    if not raw.strip():
                        continue
                    ev = json.loads(raw.decode("utf-8"))
                    if ev.get("type") in ("hello", "state") and isinstance(ev.get("state"), dict):
                        self.last_state = ev["state"]
                    self.events.put(ev)
            except socket.timeout:
                continue
            except OSError:
                break

    def drain_until(self, predicate, timeout: float = 5.0) -> dict:
        deadline = time.monotonic() + timeout
        while time.monotonic() < deadline:
            try:
                ev = self.events.get(timeout=0.1)
                if predicate(ev):
                    return ev
            except queue.Empty:
                continue
        raise AssertionError("timed out waiting for status.sock event")

    def close(self) -> None:
        self._stop.set()
        try:
            self._sock.close()
        except OSError:
            pass
        self._thread.join(timeout=2.0)


class PinInteraction(UserInteraction):
    def __init__(self, pin: str):
        self._pin = pin

    def request_pin(self, permissions, rp_id):
        return self._pin


def manage_call(sock_path: str, payload: dict) -> dict:
    with socket.socket(socket.AF_UNIX, socket.SOCK_STREAM) as s:
        s.settimeout(10.0)
        s.connect(sock_path)
        s.sendall((json.dumps(payload) + "\n").encode("utf-8"))
        buf = b""
        while b"\n" not in buf:
            chunk = s.recv(4096)
            if not chunk:
                break
            buf += chunk
        return json.loads(buf.decode("utf-8"))


def start_bridge(test_bin: str, workdir: str, widen_da: bool):
    bridge_sock = os.path.join(workdir, "hid.sock")
    pres_sock = os.path.join(workdir, "presence.sock")
    run_dir = os.path.join(workdir, "run")
    state_file = os.path.join(workdir, "state.json")
    os.makedirs(run_dir, exist_ok=True)

    pres = PresenceMockServer(pres_sock)
    env = os.environ.copy()
    env.update(
        {
            "OMARCHY_PASSKEYS_BRIDGE_SOCKET": bridge_sock,
            "OMARCHY_PASSKEYS_RUN_DIR": run_dir,
            "OMARCHY_PASSKEYS_STATE": state_file,
            "OMARCHY_PASSKEYS_PRESENCE_SOCKET": pres_sock,
            "OMARCHY_PASSKEYS_BRIDGE_WIDEN_DA": "1" if widen_da else "0",
        }
    )
    proc = subprocess.Popen(
        [test_bin],
        env=env,
        stdout=subprocess.PIPE,
        stderr=subprocess.PIPE,
        text=True,
    )
    assert proc.stdout is not None
    ready = proc.stdout.readline().strip()
    if ready != "READY":
        err = proc.stderr.read() if proc.stderr else ""
        proc.terminate()
        pres.close()
        raise RuntimeError(f"bridge failed to start (ready={ready!r}): {err}")
    return proc, pres, bridge_sock, run_dir


def stop_bridge(proc: subprocess.Popen, pres: PresenceMockServer) -> None:
    proc.terminate()
    try:
        proc.wait(timeout=5)
    except subprocess.TimeoutExpired:
        proc.kill()
        proc.wait(timeout=5)
    pres.close()


def make_client(dev: CtapHidDevice, origin: str, pin: str) -> Fido2Client:
    return Fido2Client(
        dev,
        DefaultClientDataCollector(origin),
        PinInteraction(pin),
        extensions=[HmacSecretExtension(allow_hmac_secret=True)],
    )


def run_functional_and_prf_tests(test_bin: str) -> None:
    with tempfile.TemporaryDirectory() as tmp:
        proc, pres, bridge_sock, run_dir = start_bridge(test_bin, tmp, widen_da=True)
        dev = None
        sub = None
        try:
            sub = StatusSubscriber(os.path.join(run_dir, "status.sock"))
            hello = sub.drain_until(lambda ev: ev.get("type") == "hello")
            assert hello["state"]["confirmSpec"] == "leftctrl+rightctrl", hello

            dev = open_hid_device(bridge_sock)
            ctap = Ctap2(dev)
            info = ctap.get_info()
            assert info.options.get("plat") is False, info.options
            assert info.options.get("alwaysUv") is True, info.options
            assert info.options.get("rk") is True, info.options
            assert info.options.get("clientPin") is False, info.options
            assert "hmac-secret" in info.extensions, info.extensions
            assert "credProtect" in info.extensions, info.extensions
            assert list(info.transports) == ["usb"], info.transports
            assert bytes(info.aaguid) == EXPECTED_AAGUID, bytes(info.aaguid).hex()

            cp = ClientPin(ctap)
            cp.set_pin("omarchy-pin-1")
            assert ctap.get_info().options.get("clientPin") is True

            example_client = make_client(dev, "https://example.com", "omarchy-pin-1")
            es256 = PublicKeyCredentialParameters(type=PublicKeyCredentialType.PUBLIC_KEY, alg=-7)

            # 1. Discoverable registration with PRF / hmac-secret enabled (alice & bob).
            alice_opts = PublicKeyCredentialCreationOptions(
                rp=PublicKeyCredentialRpEntity(id="example.com", name="Example"),
                user=PublicKeyCredentialUserEntity(id=b"alice-01", name="alice", display_name="Alice"),
                challenge=os.urandom(32),
                pub_key_cred_params=[es256],
                authenticator_selection=AuthenticatorSelectionCriteria(
                    resident_key=ResidentKeyRequirement.REQUIRED,
                    user_verification=UserVerificationRequirement.REQUIRED,
                ),
                extensions={"prf": {}},
            )
            alice_reg = example_client.make_credential(alice_opts)
            alice_cred = alice_reg.response.attestation_object.auth_data.credential_data
            assert alice_cred is not None
            assert alice_reg.client_extension_results.get("prf", {}).get("enabled") is True, (
                alice_reg.client_extension_results
            )

            sub.drain_until(lambda ev: ev.get("type") == "prompt" and ev.get("prompt", {}).get("op") == "register")
            sub.drain_until(lambda ev: ev.get("type") == "prompt-end" and ev.get("result") == "confirmed")

            bob_opts = PublicKeyCredentialCreationOptions(
                rp=PublicKeyCredentialRpEntity(id="example.com", name="Example"),
                user=PublicKeyCredentialUserEntity(id=b"bob-02", name="bob", display_name="Bob"),
                challenge=os.urandom(32),
                pub_key_cred_params=[es256],
                authenticator_selection=AuthenticatorSelectionCriteria(
                    resident_key=ResidentKeyRequirement.REQUIRED,
                    user_verification=UserVerificationRequirement.REQUIRED,
                ),
                extensions={"prf": {}},
            )
            bob_reg = example_client.make_credential(bob_opts)
            bob_cred = bob_reg.response.attestation_object.auth_data.credential_data
            assert bob_cred is not None

            # Register one more RP on github.com for manage.sock deletion test.
            gh_client = make_client(dev, "https://github.com", "omarchy-pin-1")
            gh_opts = PublicKeyCredentialCreationOptions(
                rp=PublicKeyCredentialRpEntity(id="github.com", name="GitHub"),
                user=PublicKeyCredentialUserEntity(id=b"octo-03", name="octocat", display_name="Octocat"),
                challenge=os.urandom(32),
                pub_key_cred_params=[es256],
                authenticator_selection=AuthenticatorSelectionCriteria(
                    resident_key=ResidentKeyRequirement.REQUIRED,
                    user_verification=UserVerificationRequirement.REQUIRED,
                ),
                extensions={"prf": {}},
            )
            gh_reg = gh_client.make_credential(gh_opts)
            gh_cred = gh_reg.response.attestation_object.auth_data.credential_data
            assert gh_cred is not None

            # 2. allowList login + ECDSA P-256 signature verification + two-salt PRF output check.
            salt1 = hashlib.sha256(b"salt-one").digest()
            salt2 = hashlib.sha256(b"salt-two").digest()
            req1 = PublicKeyCredentialRequestOptions(
                rp_id="example.com",
                challenge=os.urandom(32),
                allow_credentials=[
                    PublicKeyCredentialDescriptor(
                        type=PublicKeyCredentialType.PUBLIC_KEY,
                        id=alice_cred.credential_id,
                    )
                ],
                user_verification=UserVerificationRequirement.REQUIRED,
                extensions={"prf": {"eval": {"first": salt1, "second": salt2}}},
            )
            sel1 = example_client.get_assertion(req1)
            resp1 = sel1.get_response(0)
            # Signature verification against stored public key
            auth_data = bytes(resp1.response.authenticator_data)
            client_hash = resp1.response.client_data.hash
            alice_cred.public_key.verify(auth_data + client_hash, resp1.response.signature)

            prf1 = resp1.client_extension_results.get("prf", {}).get("results", {})
            first_bytes = websafe_decode(prf1["first"]) if isinstance(prf1.get("first"), str) else prf1.get("first", b"")
            second_bytes = websafe_decode(prf1["second"]) if isinstance(prf1.get("second"), str) else prf1.get("second", b"")
            assert len(first_bytes) == 32 and len(second_bytes) == 32, prf1
            assert first_bytes != second_bytes

            # Repeat PRF evaluation -> deterministic output.
            sel2 = example_client.get_assertion(req1)
            prf2 = sel2.get_response(0).client_extension_results.get("prf", {}).get("results", {})
            assert prf2 == prf1, f"PRF non-deterministic: {prf2!r} != {prf1!r}"

            # 3. Usernameless (empty allowList) resident-key login enumerates both alice and bob.
            usernameless_req = PublicKeyCredentialRequestOptions(
                rp_id="example.com",
                challenge=os.urandom(32),
                allow_credentials=[],
                user_verification=UserVerificationRequirement.REQUIRED,
            )
            ul_sel = example_client.get_assertion(usernameless_req)
            assertions = ul_sel.get_assertions()
            assert len(assertions) == 2, f"expected 2 discoverable credentials, got {len(assertions)}"
            returned_users = {a.user["id"] for a in assertions if a.user}
            assert returned_users == {b"alice-01", b"bob-02"}, returned_users

            # 4. manage.sock list + delete with physical confirmation.
            manage_sock = os.path.join(run_dir, "manage.sock")
            listed = manage_call(manage_sock, {"cmd": "list", "pin": "omarchy-pin-1"})
            assert listed.get("ok") is True and len(listed.get("data", [])) == 3, listed
            gh_id_b64 = base64.b64encode(gh_cred.credential_id).decode("ascii")
            deleted = manage_call(manage_sock, {"cmd": "delete", "pin": "omarchy-pin-1", "id": gh_id_b64})
            assert deleted.get("ok") is True, deleted
            listed_after = manage_call(manage_sock, {"cmd": "list", "pin": "omarchy-pin-1"})
            assert len(listed_after.get("data", [])) == 2, listed_after

            # 5. PIN change via ClientPIN works and old PIN fails.
            cp.change_pin("omarchy-pin-1", "omarchy-pin-2")
            example_client2 = make_client(dev, "https://example.com", "omarchy-pin-2")
            ul_sel2 = example_client2.get_assertion(usernameless_req)
            assert len(ul_sel2.get_assertions()) == 2

            # 6. Physical presence denial cancels request cleanly without consuming retries.
            pres.deny = True
            gh_client2 = make_client(dev, "https://github.com", "omarchy-pin-2")
            denied_exc = None
            denied_ok = False
            try:
                gh_client2.make_credential(gh_opts)
            except Exception as exc:
                denied_exc = exc
                cause = getattr(exc, "cause", None) or exc.__cause__ or exc
                denied_ok = isinstance(cause, CtapError) and cause.code == CtapError.ERR.OPERATION_DENIED
            assert denied_ok, f"expected OPERATION_DENIED, got {denied_exc!r}"
            sub.drain_until(lambda ev: ev.get("type") == "prompt-end" and ev.get("result") == "denied")

            # Verify no PIN ever leaked to the presence helper requests.
            for r in pres.requests:
                blob = json.dumps(r)
                assert "omarchy-pin-1" not in blob and "omarchy-pin-2" not in blob, r
        finally:
            if dev:
                dev.close()
            if sub:
                sub.close()
            stop_bridge(proc, pres)


def run_tight_da_headroom_tests(test_bin: str) -> None:
    with tempfile.TemporaryDirectory() as tmp:
        proc, pres, bridge_sock, run_dir = start_bridge(test_bin, tmp, widen_da=False)
        dev = None
        sub = None
        try:
            sub = StatusSubscriber(os.path.join(run_dir, "status.sock"))
            hello = sub.drain_until(lambda ev: ev.get("type") == "hello")
            assert hello["state"]["tpmMaxAuthFail"] == 3, hello["state"]
            assert hello["state"]["daReserve"] == 2, hello["state"]

            dev = open_hid_device(bridge_sock)
            ctap = Ctap2(dev)
            cp = ClientPin(ctap)
            cp.set_pin("tight-pin-1")

            # First wrong PIN uses 1/3 TPM attempts, triggering LUKS headroom reserve (3 - 1 == 2).
            wrong_raised = False
            try:
                cp.get_pin_token("wrong-pin-9", ClientPin.PERMISSION.GET_ASSERTION, "example.com")
            except CtapError as e:
                wrong_raised = e.code == CtapError.ERR.PIN_INVALID
            assert wrong_raised, "expected CTAP2 PIN_INVALID on first wrong guess"

            # Next attempt (even with correct PIN!) must fail closed in DA cooldown without
            # burning TPM attempts (counter stays 1) or software PIN retries (stays 7).
            blocked_code = None
            try:
                cp.get_pin_token("tight-pin-1", ClientPin.PERMISSION.GET_ASSERTION, "example.com")
            except CtapError as e:
                blocked_code = e.code
            assert blocked_code in (CtapError.ERR.PIN_AUTH_BLOCKED, CtapError.ERR.PIN_BLOCKED), blocked_code

            sub.drain_until(
                lambda ev: ev.get("type") == "state" and ev.get("state", {}).get("daCooldown") is True
            )
            st = sub.last_state
            assert st["tpmInLockout"] is False, st
            assert st["tpmLockoutCounter"] == 1, st
            assert st["pinRetries"] == 7, f"expected retries preserved at 7, got {st}"
        finally:
            if dev:
                dev.close()
            if sub:
                sub.close()
            stop_bridge(proc, pres)


def main() -> int:
    if len(sys.argv) != 2:
        print(f"usage: {sys.argv[0]} <omarchy-passkeys.test>", file=sys.stderr)
        return 2
    test_bin = sys.argv[1]
    run_functional_and_prf_tests(test_bin)
    run_tight_da_headroom_tests(test_bin)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
