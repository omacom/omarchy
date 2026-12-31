#!/usr/bin/python3
"""Persist LUKS2 dm-crypt workqueue bypass flags on encrypted NVMe roots."""

import ctypes
import errno
import json
import os
import subprocess
import sys

CRYPT_LUKS2 = b"LUKS2"
CRYPT_FLAGS_ACTIVATION = 0
CRYPT_ACTIVATE_NO_READ_WORKQUEUE = 1 << 24
CRYPT_ACTIVATE_NO_WRITE_WORKQUEUE = 1 << 25
WANTED_FLAGS = CRYPT_ACTIVATE_NO_READ_WORKQUEUE | CRYPT_ACTIVATE_NO_WRITE_WORKQUEUE
ACTIVE_FLAGS = {"no_read_workqueue", "no_write_workqueue"}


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


def cpu_has_aes_text(cpuinfo: str) -> bool:
    """Return True if /proc/cpuinfo advertises hardware AES (x86 or aarch64)."""
    for line in cpuinfo.splitlines():
        key, sep, rest = line.partition(":")
        if sep and key.strip() in ("flags", "Features"):
            if "aes" in rest.split():
                return True
    return False


def cpu_has_aes() -> bool:
    with open("/proc/cpuinfo", encoding="utf-8") as fh:
        return cpu_has_aes_text(fh.read())


def is_nvme_ssd_json(lsblk_json: str) -> bool:
    """Return True when every physical disk backing a mapping is a non-rotational NVMe SSD."""
    if not lsblk_json.strip():
        return False
    data = json.loads(lsblk_json)
    disks = [
        dev
        for dev in data.get("blockdevices", [])
        if dev.get("type") == "disk"
    ]
    if not disks:
        return False
    return all(
        dev.get("tran") == "nvme" and dev.get("rota") in (False, "0")
        for dev in disks
    )


def is_nvme_ssd(device: str) -> bool:
    out = subprocess.run(
        ["lsblk", "-J", "-lpso", "NAME,TYPE,TRAN,ROTA", device],
        capture_output=True,
        text=True,
        check=True,
    ).stdout
    return is_nvme_ssd_json(out)


def persist_luks2_flags(device: str, wanted: int = WANTED_FLAGS) -> str:
    """Persist activation flags in a LUKS2 header without a passphrase.

    Returns:
      - "updated": header flags were updated now
      - "already_persisted": wanted flags were already persisted in the header
      - "skipped": non-LUKS2, detached header, dm-integrity, or unsupported state
                   (such as paused online reencryption)
    """
    lib = _load_libcryptsetup()
    cd = ctypes.c_void_p()
    _check_rc(lib.crypt_init(ctypes.byref(cd), os.fsencode(device)), device)
    try:
        rc = lib.crypt_load(cd, CRYPT_LUKS2, None)
        if rc == -errno.EINVAL:
            return "skipped"
        _check_rc(rc, device)

        ip = _CryptParamsIntegrity()
        if lib.crypt_get_integrity_info(cd, ctypes.byref(ip)) == 0 and (
            ip.integrity or ip.tag_size
        ):
            return "skipped"

        flags = ctypes.c_uint32()
        _check_rc(
            lib.crypt_persistent_flags_get(
                cd, CRYPT_FLAGS_ACTIVATION, ctypes.byref(flags)
            ),
            device,
        )
        if (flags.value & wanted) == wanted:
            return "already_persisted"

        rc = lib.crypt_persistent_flags_set(
            cd, CRYPT_FLAGS_ACTIVATION, flags.value | wanted
        )
        if rc == -errno.EINVAL:
            return "skipped"
        _check_rc(rc, device)
        return "updated"
    finally:
        lib.crypt_free(cd)


def backing_device_from_status(status_text: str) -> str | None:
    """Parse `cryptsetup status` output and return the backing device if it still needs flags."""
    fields: dict[str, str] = {}
    for line in status_text.splitlines():
        if ":" not in line:
            continue
        key, value = line.split(":", 1)
        fields[key.strip().lower()] = value.strip()

    if fields.get("type") != "LUKS2":
        return None
    if "integrity" in fields or "reencryption" in fields:
        return None
    if ACTIVE_FLAGS.issubset(set(fields.get("flags", "").split())):
        return None
    device = fields.get("device")
    return device or None


def eligible_root_crypt_mappers() -> list[str]:
    """Return active root crypt mapper paths backed exclusively by NVMe SSDs."""
    if not cpu_has_aes():
        return []

    lines = subprocess.run(
        ["findmnt", "-no", "SOURCE", "--nofsroot", "/"],
        capture_output=True,
        text=True,
        check=True,
    ).stdout.splitlines()
    source = lines[-1].strip() if lines else ""
    if not source.startswith("/dev/"):
        return []

    lsblk_out = subprocess.run(
        ["lsblk", "-J", "-lpso", "NAME,TYPE", source],
        capture_output=True,
        text=True,
        check=True,
    ).stdout
    mappers: list[str] = []
    for dev in json.loads(lsblk_out).get("blockdevices", []):
        name = dev.get("name")
        if dev.get("type") == "crypt" and name and name not in mappers:
            if is_nvme_ssd(name):
                mappers.append(name)
    return mappers


def root_crypt_devices() -> list[str]:
    """Return backing block devices of eligible root LUKS2 NVMe mappings needing flags."""
    devices: list[str] = []
    for mapper in eligible_root_crypt_mappers():
        status = subprocess.run(
            ["cryptsetup", "status", mapper],
            capture_output=True,
            text=True,
            check=True,
            env={**os.environ, "LC_ALL": "C"},
        ).stdout
        backing = backing_device_from_status(status)
        if backing and backing not in devices:
            devices.append(backing)
    return devices


def main(argv: list[str]) -> int:
    if argv == ["--eligible"]:
        for mapper in eligible_root_crypt_mappers():
            print(mapper)
        return 0

    from_live_root = not argv
    targets = argv if argv else root_crypt_devices()
    for device in targets:
        state = persist_luks2_flags(device)
        if state == "updated" or (from_live_root and state == "already_persisted"):
            print(f"{device} will bypass dm-crypt workqueues after a restart")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
