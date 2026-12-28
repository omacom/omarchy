#!/usr/bin/python3
"""Persist LUKS2 discard and read-workqueue flags on the root crypt volume(s)."""

import ctypes
import os
import subprocess
import sys
from pathlib import Path

CRYPT_LUKS2 = b"LUKS2"
CRYPT_FLAGS_ACTIVATION = 0
CRYPT_ACTIVATE_ALLOW_DISCARDS = 1 << 3
CRYPT_ACTIVATE_NO_READ_WORKQUEUE = 1 << 24
WANTED_FLAGS = CRYPT_ACTIVATE_ALLOW_DISCARDS | CRYPT_ACTIVATE_NO_READ_WORKQUEUE


class _CryptParamsIntegrity(ctypes.Structure):
    _fields_ = [
        ("journal_size", ctypes.c_uint64),
        ("journal_watermark", ctypes.c_uint),
        ("journal_commit_time", ctypes.c_uint),
        ("interleave_sectors", ctypes.c_uint32),
        ("tag_size", ctypes.c_uint32),
        ("sector_size", ctypes.c_uint32),
        ("buffer_sectors", ctypes.c_uint32),
        ("integrity", ctypes.c_char_p),
        ("integrity_key_size", ctypes.c_uint32),
        ("journal_integrity", ctypes.c_char_p),
        ("journal_integrity_key", ctypes.c_char_p),
        ("journal_integrity_key_size", ctypes.c_uint32),
        ("journal_crypt", ctypes.c_char_p),
        ("journal_crypt_key", ctypes.c_char_p),
        ("journal_crypt_key_size", ctypes.c_uint32),
    ]


def _load_libcryptsetup():
    lib = ctypes.CDLL("libcryptsetup.so.12")
    lib.crypt_init.argtypes = [ctypes.POINTER(ctypes.c_void_p), ctypes.c_char_p]
    lib.crypt_init.restype = ctypes.c_int
    lib.crypt_load.argtypes = [ctypes.c_void_p, ctypes.c_char_p, ctypes.c_void_p]
    lib.crypt_load.restype = ctypes.c_int
    lib.crypt_get_type.argtypes = [ctypes.c_void_p]
    lib.crypt_get_type.restype = ctypes.c_char_p
    lib.crypt_get_integrity_info.argtypes = [
        ctypes.c_void_p,
        ctypes.POINTER(_CryptParamsIntegrity),
    ]
    lib.crypt_get_integrity_info.restype = ctypes.c_int
    lib.crypt_persistent_flags_get.argtypes = [
        ctypes.c_void_p,
        ctypes.c_int,
        ctypes.POINTER(ctypes.c_uint32),
    ]
    lib.crypt_persistent_flags_get.restype = ctypes.c_int
    lib.crypt_persistent_flags_set.argtypes = [
        ctypes.c_void_p,
        ctypes.c_int,
        ctypes.c_uint32,
    ]
    lib.crypt_persistent_flags_set.restype = ctypes.c_int
    lib.crypt_free.argtypes = [ctypes.c_void_p]
    lib.crypt_free.restype = None
    return lib


def _check_rc(rc: int, device: str) -> None:
    if rc < 0:
        raise OSError(-rc, os.strerror(-rc), device)


def persist_luks2_flags(device: str, wanted: int = WANTED_FLAGS) -> bool:
    """Persist activation flags in a LUKS2 header without a passphrase.

    Returns True when the header allows discards, now or from an earlier run,
    False when skipped (non-LUKS2 or authenticated dm-integrity volume).
    """
    lib = _load_libcryptsetup()
    cd = ctypes.c_void_p()
    _check_rc(lib.crypt_init(ctypes.byref(cd), os.fsencode(device)), device)
    try:
        _check_rc(lib.crypt_load(cd, None, None), device)
        if lib.crypt_get_type(cd) != CRYPT_LUKS2:
            return False

        ip = _CryptParamsIntegrity()
        if lib.crypt_get_integrity_info(cd, ctypes.byref(ip)) == 0 and (
            ip.integrity or ip.tag_size
        ):
            return False

        flags = ctypes.c_uint32()
        _check_rc(
            lib.crypt_persistent_flags_get(
                cd, CRYPT_FLAGS_ACTIVATION, ctypes.byref(flags)
            ),
            device,
        )
        if flags.value & CRYPT_ACTIVATE_ALLOW_DISCARDS:
            return True

        _check_rc(
            lib.crypt_persistent_flags_set(
                cd, CRYPT_FLAGS_ACTIVATION, flags.value | wanted
            ),
            device,
        )
        return True
    finally:
        lib.crypt_free(cd)


def backing_device_from_status(status_text: str) -> str | None:
    """Parse `cryptsetup status` output and return the backing device if eligible."""
    fields: dict[str, str] = {}
    for line in status_text.splitlines():
        if ":" not in line:
            continue
        key, value = line.split(":", 1)
        fields[key.strip().lower()] = value.strip()

    if fields.get("type") != "LUKS2":
        return None
    if "integrity" in fields:
        return None
    if "discards" in fields.get("flags", "").split():
        return None
    device = fields.get("device")
    return device or None


def parse_btrfs_devices(output: str) -> list[str]:
    """Return the device paths `btrfs filesystem show` lists for a filesystem."""
    devices: list[str] = []
    for line in output.splitlines():
        parts = line.split()
        if "path" not in parts:
            continue
        index = parts.index("path") + 1
        if index >= len(parts):
            continue
        device = parts[index]
        if device.startswith("/dev/") and device not in devices:
            devices.append(device)
    return devices


def root_block_devices() -> list[str]:
    """Return every block device backing the mounted `/` filesystem.

    A multi-device Btrfs root has one mounted source but several member
    devices, so ask Btrfs for all of them. Other filesystems have a single
    source.
    """
    fstype = subprocess.run(
        ["findmnt", "-no", "FSTYPE", "/"],
        capture_output=True,
        text=True,
        check=True,
    ).stdout.strip()
    if fstype == "btrfs":
        show = subprocess.run(
            ["btrfs", "filesystem", "show", "/"],
            capture_output=True,
            text=True,
        )
        if show.returncode == 0:
            devices = parse_btrfs_devices(show.stdout)
            if devices:
                return devices

    lines = subprocess.run(
        ["findmnt", "-no", "SOURCE", "--nofsroot", "/"],
        capture_output=True,
        text=True,
        check=True,
    ).stdout.splitlines()
    source = lines[-1].strip() if lines else ""
    return [source] if source.startswith("/dev/") else []


def root_crypt_mappings() -> list[str]:
    """Return every active dm-crypt mapping under the mounted `/` filesystem."""
    roots = root_block_devices()
    if not roots:
        return []
    root_set = {os.path.realpath(device) for device in roots}
    mappings: list[str] = []

    def add(lines: str) -> None:
        for line in lines.splitlines():
            parts = line.rsplit(None, 1)
            if len(parts) < 2 or parts[1] != "crypt":
                continue
            if parts[0] not in mappings:
                mappings.append(parts[0])

    for device in roots:
        stack = subprocess.run(
            ["lsblk", "-nlpso", "NAME,TYPE", device],
            capture_output=True,
            text=True,
            check=True,
        ).stdout
        add(stack)

    # A `btrfs filesystem show` member is normally the mapped device, but if it
    # names the partition beneath the mapping, walk the other way too.
    listing = subprocess.run(
        ["lsblk", "-nrpo", "NAME,TYPE"],
        capture_output=True,
        text=True,
        check=True,
    ).stdout
    for line in listing.splitlines():
        parts = line.rsplit(None, 1)
        if len(parts) < 2 or parts[1] != "crypt" or parts[0] in mappings:
            continue
        stack = subprocess.run(
            ["lsblk", "-nlpso", "NAME,TYPE", parts[0]],
            capture_output=True,
            text=True,
            check=True,
        ).stdout
        for stack_line in stack.splitlines():
            stack_parts = stack_line.rsplit(None, 1)
            if len(stack_parts) < 2:
                continue
            if os.path.realpath(stack_parts[0]) in root_set:
                mappings.append(parts[0])
                break
    return mappings


def _mapping_trim_state(mapping: str) -> tuple[bool, bool] | None:
    """Return (is LUKS2, live mapping passes discards), or None if unknown.

    Reads sysfs, so an unprivileged migration run can tell an unencrypted or
    already-applied install from one that still needs a privileged header write.
    """
    block = Path("/sys/class/block") / os.path.basename(os.path.realpath(mapping))
    try:
        dm_uuid = (block / "dm" / "uuid").read_text().strip()
    except OSError:
        return None
    if not dm_uuid.startswith("CRYPT-LUKS2-"):
        return (False, False)
    try:
        discard_max = int((block / "queue" / "discard_max_bytes").read_text().strip())
    except (OSError, ValueError):
        return None
    return (True, discard_max > 0)


def root_trim_probe() -> str:
    """Classify `/` without privileges: none, ready, or pending.

    `none` is an unencrypted (or LUKS1) root that this migration leaves alone;
    `ready` is a LUKS2 root whose live mapping already passes discards; `pending`
    means a LUKS2 root that may need its header flags written or a restart.
    """
    mappings = root_crypt_mappings()
    luks2 = 0
    pending = False
    unknown = False
    for mapping in mappings:
        state = _mapping_trim_state(mapping)
        if state is None:
            unknown = True
            continue
        is_luks2, discards = state
        if not is_luks2:
            continue
        luks2 += 1
        if not discards:
            pending = True
    if luks2 == 0:
        return "pending" if unknown else "none"
    return "pending" if pending or unknown else "ready"


def root_crypt_devices() -> list[str]:
    """Return backing block devices of eligible active LUKS2 mappings under `/`."""
    devices: list[str] = []
    for mapping in root_crypt_mappings():
        status = subprocess.run(
            ["cryptsetup", "status", mapping],
            capture_output=True,
            text=True,
            check=True,
        ).stdout
        backing = backing_device_from_status(status)
        if backing and backing not in devices:
            devices.append(backing)
    return devices


def main(argv: list[str]) -> int:
    if argv == ["--probe"]:
        print(root_trim_probe())
        return 0
    targets = argv if argv else root_crypt_devices()
    for device in targets:
        if persist_luks2_flags(device):
            print(f"{device} allows TRIM after a restart")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
