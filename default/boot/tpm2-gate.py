#!/usr/bin/python3
"""Verify that the host TPM 2.0 device is eligible for automatic enrollment."""

from contextlib import contextmanager
import os, select, signal, socket, stat, struct, sys, time

TPM2_ST_NO_SESSIONS, TPM2_ST_SESSIONS = 0x8001, 0x8002
TPM2_CC_SELF_TEST, TPM2_CC_GET_CAPABILITY, TPM2_CC_TEST_PARMS = 0x143, 0x17A, 0x18A
TPM2_CAP_TPM_PROPERTIES, TPM2_CAP_ECC_CURVES = 0x6, 0x8
TPM2_RC_SUCCESS, TPM2_RC_TESTING = 0x0, 0x90A
TPM2_PT_FAMILY, TPM2_PT_REVISION, TPM2_PT_MANUFACTURER = 0x100, 0x102, 0x105
TPM2_PT_PERMANENT, TPM2_PT_STARTUP_CLEAR = 0x200, 0x201
TPM2_PT_LOCKOUT_COUNTER, TPM2_PT_MAX_AUTH_FAIL = 0x20E, 0x20F

TPM2_FAMILY_2_0, MIN_REVISION, MIN_MAX_AUTH_FAIL = 0x322E3000, 138, 3
PERMANENT_IN_LOCKOUT, STARTUP_CLEAR_REQUIRED, TPM2_ECC_NIST_P256 = 0x200, 0x6, 0x3
IO_TIMEOUT, PROBE_TIMEOUT, MAX_CAP_PAGES = 2.0, 5.0, 16


class GateError(Exception):
    pass


def _sorted_nodes(directory: str, prefix: str):
    try:
        entries = os.listdir(directory)
    except OSError:
        return []
    n = len(prefix)
    return sorted((int(e[n:]), e) for e in entries if e.startswith(prefix) and e[n:].isdigit())


def _resolve_tpm_name(root: str, tpmrm_name: str, index: int) -> str:
    dev_link = f"{root}/sys/class/tpmrm/{tpmrm_name}/device"
    if os.path.islink(dev_link):
        target = os.path.realpath(dev_link)
        base = os.path.basename(target)
        if base.startswith("tpm") and base[3:].isdigit():
            return base
        children = _sorted_nodes(os.path.join(target, "tpm"), "tpm")
        if children:
            return children[0][1]
    return f"tpm{index}"


def resolve_tpm_device(root: str, device_override: str | None = None) -> str:
    if not os.path.isdir(f"{root}/sys/firmware/efi"):
        raise GateError("legacy BIOS boot")

    sys_nodes = _sorted_nodes(f"{root}/sys/class/tpmrm", "tpmrm")
    dev_nodes = _sorted_nodes(f"{root}/dev", "tpmrm")

    if device_override:
        dev_path = device_override
        base = os.path.basename(device_override)
        if base.startswith("tpmrm") and base[5:].isdigit():
            idx, tpmrm_name = int(base[5:]), base
        elif sys_nodes:
            idx, tpmrm_name = sys_nodes[0]
        else:
            idx, tpmrm_name = 0, "tpmrm0"
    else:
        dev_indices = {idx for idx, _ in dev_nodes}
        ordered = [item for item in sys_nodes if item[0] in dev_indices] or dev_nodes
        if not ordered:
            raise GateError("no TPM 2.0 device")
        idx, tpmrm_name = ordered[0]
        dev_path = f"{root}/dev/{tpmrm_name}"

    tpm_name = _resolve_tpm_name(root, tpmrm_name, idx)
    if not os.path.isdir(f"{root}/sys/class/tpm/{tpm_name}/pcr-sha256"):
        raise GateError("no SHA-256 PCR bank")
    return dev_path


@contextmanager
def open_tpm(dev_path: str, *, allow_socket: bool, timeout: float):
    sock = None
    fd = -1
    try:
        st = os.stat(dev_path)
        if allow_socket and stat.S_ISSOCK(st.st_mode):
            sock = socket.socket(socket.AF_UNIX, socket.SOCK_STREAM)
            sock.settimeout(timeout)
            sock.connect(dev_path)
            sock.setblocking(False)
            fd = sock.fileno()
        else:
            fd = os.open(dev_path, os.O_RDWR | os.O_NONBLOCK)
    except OSError as exc:
        if sock is not None:
            sock.close()
        raise GateError(f"cannot open {dev_path}: {exc.strerror or exc}") from exc
    try:
        yield fd
    finally:
        if sock is not None:
            sock.close()
        else:
            os.close(fd)


def transact(fd: int, cmd: bytes, timeout: float = IO_TIMEOUT):
    deadline = time.monotonic() + timeout
    view = memoryview(cmd)
    written = 0
    while written < len(cmd):
        remaining = deadline - time.monotonic()
        if remaining <= 0 or not select.select([], [fd], [], remaining)[1]:
            raise GateError("device timed out")
        try:
            written += os.write(fd, view[written:])
        except BlockingIOError:
            continue
        except OSError as exc:
            raise GateError(f"device write error: {exc.strerror or exc}") from exc
    if time.monotonic() > deadline:
        raise GateError("device timed out")

    buf = bytearray()
    expected = None
    rc = 0
    while True:
        remaining = deadline - time.monotonic()
        if remaining <= 0 or not select.select([fd], [], [], remaining)[0]:
            raise GateError("device timed out")
        try:
            chunk = os.read(fd, 4096)
        except BlockingIOError:
            continue
        except OSError as exc:
            raise GateError(f"device read error: {exc.strerror or exc}") from exc
        if not chunk:
            raise GateError("short response from device")
        buf.extend(chunk)
        if expected is None and len(buf) >= 10:
            tag, expected, rc = struct.unpack(">HII", buf[:10])
            if tag not in (TPM2_ST_NO_SESSIONS, TPM2_ST_SESSIONS) or not (10 <= expected <= 4096):
                raise GateError(f"invalid response header (tag=0x{tag:04x}, size={expected})")
        if expected is not None and len(buf) >= expected:
            break

    if time.monotonic() > deadline:
        raise GateError("device timed out")
    if len(buf) != expected:
        raise GateError(f"response size mismatch ({len(buf)} != {expected})")
    return rc, bytes(buf[10:])


def _get_tpm_properties(fd: int, start_prop: int, end_prop: int, timeout: float) -> dict[int, int]:
    props: dict[int, int] = {}
    prop = start_prop
    for _ in range(MAX_CAP_PAGES):
        req_count = min(32, end_prop - prop + 1)
        cmd = struct.pack(">HIIIII", TPM2_ST_NO_SESSIONS, 22, TPM2_CC_GET_CAPABILITY, TPM2_CAP_TPM_PROPERTIES, prop, req_count)
        rc, body = transact(fd, cmd, timeout)
        if rc != TPM2_RC_SUCCESS:
            raise GateError(f"GetCapability(0x{start_prop:03x}) failed (0x{rc:x})")
        if len(body) < 9:
            raise GateError("truncated GetCapability response")
        more, cap, count = struct.unpack(">BII", body[:9])
        if cap != TPM2_CAP_TPM_PROPERTIES or len(body) != 9 + count * 8:
            raise GateError("malformed GetCapability response")
        last_prop = prop - 1
        for i in range(count):
            p, v = struct.unpack_from(">II", body, 9 + i * 8)
            props[p], last_prop = v, p
        if more == 0 or count == 0 or last_prop >= end_prop:
            return props
        if last_prop < prop:
            raise GateError("GetCapability non-monotonic property")
        prop = last_prop + 1
    raise GateError("GetCapability pagination limit exceeded")


def _format_mfg(value: int | None) -> str:
    if value is None:
        return ""
    text = "".join(chr(b) for b in struct.pack(">I", value) if 0x20 <= b <= 0x7E).strip()
    return f" ({text})" if text else ""


def probe_fd(fd: int, timeout: float = IO_TIMEOUT):
    rc, _ = transact(fd, struct.pack(">HIIB", TPM2_ST_NO_SESSIONS, 11, TPM2_CC_SELF_TEST, 0), timeout)
    if rc not in (TPM2_RC_SUCCESS, TPM2_RC_TESTING):
        raise GateError(f"self-test failed (0x{rc:x})")

    fixed = _get_tpm_properties(fd, TPM2_PT_FAMILY, TPM2_PT_MANUFACTURER, timeout)
    mfg = _format_mfg(fixed.get(TPM2_PT_MANUFACTURER))
    if fixed.get(TPM2_PT_FAMILY) != TPM2_FAMILY_2_0:
        raise GateError(f"unsupported family indicator{mfg}")
    rev = fixed.get(TPM2_PT_REVISION)
    if rev is None or rev < MIN_REVISION:
        detail = "missing spec revision" if rev is None else f"spec revision {rev // 100}.{rev % 100:02d} < 1.38"
        raise GateError(f"{detail}{mfg}")

    var = _get_tpm_properties(fd, TPM2_PT_PERMANENT, TPM2_PT_MAX_AUTH_FAIL, timeout)
    perm, sc = var.get(TPM2_PT_PERMANENT), var.get(TPM2_PT_STARTUP_CLEAR)
    if perm is None or (perm & PERMANENT_IN_LOCKOUT):
        raise GateError("missing PERMANENT property" if perm is None else "device is in dictionary-attack lockout")
    if sc is None or (sc & STARTUP_CLEAR_REQUIRED) != STARTUP_CLEAR_REQUIRED:
        raise GateError("storage or endorsement hierarchy disabled")
    counter, max_fail = var.get(TPM2_PT_LOCKOUT_COUNTER), var.get(TPM2_PT_MAX_AUTH_FAIL)
    if counter is None or max_fail is None:
        raise GateError("missing dictionary-attack lockout properties")
    if max_fail < MIN_MAX_AUTH_FAIL:
        raise GateError(f"dictionary-attack threshold too low ({max_fail} < {MIN_MAX_AUTH_FAIL})")
    if counter >= max_fail:
        raise GateError(f"dictionary-attack counter at limit ({counter}/{max_fail})")

    rc, _ = transact(fd, struct.pack(">HIIHHHH", TPM2_ST_NO_SESSIONS, 18, TPM2_CC_TEST_PARMS, 0x25, 0x6, 128, 0x43), timeout)
    if rc != TPM2_RC_SUCCESS:
        raise GateError(f"AES-128-CFB unsupported (0x{rc:x})")

    ecc_cmd = struct.pack(">HIIIII", TPM2_ST_NO_SESSIONS, 22, TPM2_CC_GET_CAPABILITY, TPM2_CAP_ECC_CURVES, TPM2_ECC_NIST_P256, 1)
    rc, body = transact(fd, ecc_cmd, timeout)
    if rc != TPM2_RC_SUCCESS:
        raise GateError(f"ECC curve query failed (0x{rc:x})")
    if len(body) < 9:
        raise GateError("ECC NIST P-256 unsupported")
    _, cap, count = struct.unpack(">BII", body[:9])
    if cap != TPM2_CAP_ECC_CURVES or count < 1 or len(body) != 9 + count * 2 or struct.unpack_from(">H", body, 9)[0] != TPM2_ECC_NIST_P256:
        raise GateError("ECC NIST P-256 unsupported")


def run_probe_bounded(
    dev_path: str,
    *,
    allow_socket: bool,
    io_timeout: float = IO_TIMEOUT,
    probe_timeout: float = PROBE_TIMEOUT,
) -> None:
    r_fd, w_fd = os.pipe()
    pid = os.fork()
    if pid == 0:
        os.close(r_fd)
        os.closerange(3, w_fd)
        os.closerange(w_fd + 1, 1 << 30)
        try:
            devnull = os.open(os.devnull, os.O_RDWR)
            for std_fd in (0, 1, 2):
                os.dup2(devnull, std_fd)
            if devnull > 2:
                os.close(devnull)
        except OSError:
            for std_fd in (0, 1, 2):
                try:
                    os.close(std_fd)
                except OSError:
                    pass
        err = ""
        try:
            with open_tpm(dev_path, allow_socket=allow_socket, timeout=io_timeout) as fd:
                probe_fd(fd, timeout=io_timeout)
        except GateError as exc:
            err = str(exc)
        except BaseException as exc:
            err = f"probe error: {exc}"
        try:
            if err:
                os.write(w_fd, err.encode("utf-8", "replace"))
        except OSError:
            pass
        finally:
            os.close(w_fd)
        os._exit(1 if err else 0)

    os.close(w_fd)
    chunks = bytearray()
    try:
        deadline = time.monotonic() + probe_timeout
        while True:
            remaining = deadline - time.monotonic()
            if remaining <= 0 or not select.select([r_fd], [], [], remaining)[0]:
                try:
                    os.kill(pid, signal.SIGKILL)
                except ProcessLookupError:
                    pass
                try:
                    os.waitpid(pid, os.WNOHANG)
                except ChildProcessError:
                    pass
                raise GateError("device timed out")
            data = os.read(r_fd, 4096)
            if not data:
                break
            chunks.extend(data)
    finally:
        os.close(r_fd)

    _, status = os.waitpid(pid, 0)
    if os.WIFEXITED(status) and os.WEXITSTATUS(status) == 0:
        return
    msg = chunks.decode("utf-8", "replace").strip()
    raise GateError(msg or "device probe failed")


def main(argv: list[str], *, io_timeout: float = IO_TIMEOUT, probe_timeout: float = PROBE_TIMEOUT) -> int:
    non_root = os.geteuid() != 0
    device_override = None
    if len(argv) == 2 and argv[0] == "--device" and argv[1]:
        if not non_root:
            print("tpm2: --device is only allowed for non-root tests", file=sys.stderr)
            return 2
        device_override = argv[1]
    elif argv:
        print("Usage: tpm2-gate.py [--device <path>]", file=sys.stderr)
        return 2

    root = os.environ.get("OMARCHY_TPM2_GATE_TEST_ROOT", "").rstrip("/") if non_root else ""
    try:
        dev_path = resolve_tpm_device(root, device_override)
        run_probe_bounded(dev_path, allow_socket=non_root, io_timeout=io_timeout, probe_timeout=probe_timeout)
    except GateError as exc:
        print(f"tpm2: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
