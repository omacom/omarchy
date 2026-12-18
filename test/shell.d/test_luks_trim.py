import hashlib
import json
import struct
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "install" / "helpers"))

import luks_trim


def run_cryptsetup(args, input_bytes=None):
    return subprocess.run(
        ["cryptsetup", *args],
        input=input_bytes,
        capture_output=True,
        check=True,
    )


def make_luks_image(path: Path, fmt: str = "luks2", extra_args=()):
    with open(path, "wb") as f:
        f.truncate(32 * 1024 * 1024)
    args = ["luksFormat", "--type", fmt, "--batch-mode", "--key-file", "-"]
    if fmt == "luks2":
        args += ["--pbkdf", "pbkdf2", "--pbkdf-force-iterations", "1000"]
    else:
        args += ["--iter-time", "1"]
    args += [*extra_args, str(path)]
    run_cryptsetup(args, input_bytes=b"testpass")


def add_luks2_integrity_metadata(path: Path) -> None:
    """Mark a real LUKS2 image as authenticated (dm-integrity) in both headers."""
    data = bytearray(path.read_bytes())
    hdr_size = struct.unpack_from(">Q", data, 8)[0]
    for offset in (0, hdr_size):
        raw_json = bytes(data[offset + 4096 : offset + hdr_size]).rstrip(b"\x00")
        meta = json.loads(raw_json.decode("utf-8"))
        seg = meta["segments"]["0"]
        seg["encryption"] = "aes-gcm-random"
        seg["integrity"] = {
            "type": "aead",
            "journal_encryption": "none",
            "journal_integrity": "none",
        }
        encoded = json.dumps(meta, separators=(",", ":")).encode("utf-8")
        json_cap = hdr_size - 4096
        assert len(encoded) < json_cap
        data[offset + 4096 : offset + hdr_size] = encoded + b"\x00" * (json_cap - len(encoded))
        data[offset + 0x1C0 : offset + 0x200] = b"\x00" * 0x40
        digest = hashlib.sha256(data[offset : offset + hdr_size]).digest()
        data[offset + 0x1C0 : offset + 0x1E0] = digest
    path.write_bytes(data)


def dump_flags(path: Path) -> set[str]:
    out = run_cryptsetup(["luksDump", str(path)]).stdout.decode()
    for line in out.splitlines():
        if line.startswith("Flags:"):
            raw = line.split(":", 1)[1].strip()
            return set() if raw == "(no flags)" else set(raw.split())
    return set()


class LuksTrimTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.dir = Path(self.tmp.name)

    def tearDown(self):
        self.tmp.cleanup()

    def test_sets_persistent_flags_and_preserves_passphrase(self):
        img = self.dir / "plain.img"
        make_luks_image(img)
        self.assertEqual(dump_flags(img), set())

        self.assertTrue(luks_trim.persist_luks2_flags(str(img)))
        self.assertEqual(dump_flags(img), {"allow-discards", "no-read-workqueue"})

        self.assertTrue(luks_trim.persist_luks2_flags(str(img)))
        self.assertEqual(dump_flags(img), {"allow-discards", "no-read-workqueue"})

        run_cryptsetup(["open", "--test-passphrase", "--key-file", "-", str(img)], b"testpass")

    def test_preserves_existing_other_flags(self):
        img = self.dir / "custom.img"
        make_luks_image(img)
        self.assertTrue(luks_trim.persist_luks2_flags(str(img), wanted=1 << 25))
        self.assertEqual(dump_flags(img), {"no-write-workqueue"})

        self.assertTrue(luks_trim.persist_luks2_flags(str(img)))
        self.assertEqual(
            dump_flags(img),
            {"allow-discards", "no-read-workqueue", "no-write-workqueue"},
        )

    def test_keeps_flags_when_allow_discards_already_set(self):
        img = self.dir / "already.img"
        make_luks_image(img)
        self.assertTrue(
            luks_trim.persist_luks2_flags(str(img), wanted=luks_trim.CRYPT_ACTIVATE_ALLOW_DISCARDS)
        )
        self.assertEqual(dump_flags(img), {"allow-discards"})

        self.assertTrue(luks_trim.persist_luks2_flags(str(img)))
        self.assertEqual(dump_flags(img), {"allow-discards"})

    def test_skips_luks1(self):
        img = self.dir / "luks1.img"
        make_luks_image(img, fmt="luks1")
        self.assertFalse(luks_trim.persist_luks2_flags(str(img)))

    def test_skips_dm_integrity_luks2(self):
        img = self.dir / "integrity.img"
        make_luks_image(img)
        add_luks2_integrity_metadata(img)
        dump = run_cryptsetup(["luksDump", str(img)]).stdout.decode()
        self.assertIn("integrity: aead", dump)

        self.assertFalse(luks_trim.persist_luks2_flags(str(img)))
        self.assertEqual(dump_flags(img), set())

    def test_parse_cryptsetup_status(self):
        plain = """/dev/mapper/root is active and is in use.
  type:    LUKS2
  cipher:  aes-xts-plain64
  device:  /dev/nvme0n1p2
  mode:    read/write
"""
        self.assertEqual(luks_trim.backing_device_from_status(plain), "/dev/nvme0n1p2")

        live_discards = plain + "  flags:   discards no_read_workqueue\n"
        self.assertIsNone(luks_trim.backing_device_from_status(live_discards))

        with_integrity = plain + "  integrity: aead\n"
        self.assertIsNone(luks_trim.backing_device_from_status(with_integrity))

        luks1 = plain.replace("LUKS2", "LUKS1")
        self.assertIsNone(luks_trim.backing_device_from_status(luks1))


if __name__ == "__main__":
    unittest.main()
