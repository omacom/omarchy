#!/usr/bin/python3
"""Persist LUKS2 discard and read-workqueue flags on the root crypt volume(s)."""

import ctypes
import os
import subprocess
import sys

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

    Returns True when flags were written, False when skipped (non-LUKS2,
    authenticated dm-integrity volume, or allow-discards already persisted).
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
            return False

        new_flags = flags.value | wanted
        if new_flags == flags.value:
            return False

        _check_rc(
            lib.crypt_persistent_flags_set(cd, CRYPT_FLAGS_ACTIVATION, new_flags),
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


def root_crypt_devices() -> list[str]:
    """Return backing block devices of eligible active LUKS2 mappings under `/`."""
    lines = subprocess.run(
        ["findmnt", "-no", "SOURCE", "--nofsroot", "/"],
        capture_output=True,
        text=True,
        check=True,
    ).stdout.splitlines()
    source = lines[-1].strip() if lines else ""
    if not source.startswith("/dev/"):
        return []

    lsblk = subprocess.run(
        ["lsblk", "-nlpso", "NAME,TYPE", source],
        capture_output=True,
        text=True,
        check=True,
    ).stdout

    devices: list[str] = []
    for line in lsblk.splitlines():
        parts = line.rsplit(None, 1)
        if len(parts) < 2 or parts[1] != "crypt":
            continue
        status = subprocess.run(
            ["cryptsetup", "status", parts[0]],
            capture_output=True,
            text=True,
            check=True,
        ).stdout
        backing = backing_device_from_status(status)
        if backing and backing not in devices:
            devices.append(backing)
    return devices


def main(argv: list[str]) -> int:
    targets = argv if argv else root_crypt_devices()
    for device in targets:
        if persist_luks2_flags(device):
            print(f"updated {device}")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
