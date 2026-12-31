import hashlib
import io
import json
import struct
import subprocess
import sys
import tempfile
import unittest
from contextlib import redirect_stdout
from pathlib import Path
from unittest import mock

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "install" / "helpers"))

import luks_workqueue


def run_cryptsetup(args, input_bytes=None):
    return subprocess.run(
        ["cryptsetup", *args],
        input=input_bytes,
        capture_output=True,
        check=True,
    )


def luks_dump_field(image: Path, prefix: str) -> str:
    out = run_cryptsetup(["luksDump", str(image)]).stdout.decode()
    for line in out.splitlines():
        if line.strip().startswith(prefix):
            return line.split(":", 1)[1].strip()
    return ""


def luks_dump_flags(image: Path) -> set[str]:
    raw = luks_dump_field(image, "Flags:")
    if not raw or raw == "(no flags)":
        return set()
    return set(raw.split())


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


class LuksWorkqueueTests(unittest.TestCase):
    def _make_luks2_image(self, td: str, name: str = "luks2.img") -> Path:
        img = Path(td) / name
        subprocess.run(["truncate", "-s", "32M", str(img)], check=True)
        run_cryptsetup(
            [
                "luksFormat",
                "--type",
                "luks2",
                "--batch-mode",
                "--pbkdf",
                "pbkdf2",
                "--pbkdf-force-iterations",
                "1000",
                "--key-file",
                "-",
                str(img),
            ],
            input_bytes=b"test-passphrase-1234",
        )
        return img

    def test_persists_flags_from_partial_45_462_state_and_preserves_passphrase(self):
        with tempfile.TemporaryDirectory() as td:
            img = self._make_luks2_image(td)
            # Pre-seed allow-discards + no-read-workqueue (exact 4.5-4.6.2 state)
            self.assertEqual(
                luks_workqueue.persist_luks2_flags(
                    str(img), wanted=(1 << 3) | (1 << 24)
                ),
                "updated",
            )
            self.assertEqual(
                luks_dump_flags(img), {"allow-discards", "no-read-workqueue"}
            )

            # Migration adds no-write-workqueue while preserving existing flags
            self.assertEqual(
                luks_workqueue.persist_luks2_flags(str(img)), "updated"
            )
            self.assertEqual(
                luks_dump_flags(img),
                {"allow-discards", "no-read-workqueue", "no-write-workqueue"},
            )
            epoch_after = luks_dump_field(img, "Epoch:")

            # Second run does not rewrite the header (epoch unchanged)
            self.assertEqual(
                luks_workqueue.persist_luks2_flags(str(img)),
                "already_persisted",
            )
            self.assertEqual(luks_dump_field(img, "Epoch:"), epoch_after)

            # Passphrase still unlocks the updated LUKS2 header
            run_cryptsetup(
                ["open", "--test-passphrase", "--key-file", "-", str(img)],
                b"test-passphrase-1234",
            )

    def test_same_boot_retry_still_signals_reboot_without_rewriting_header(self):
        with tempfile.TemporaryDirectory() as td:
            img = self._make_luks2_image(td)
            self.assertEqual(
                luks_workqueue.persist_luks2_flags(str(img)), "updated"
            )
            epoch_after = luks_dump_field(img, "Epoch:")

            # Live root still lacks active flags -> main([]) reports reboot needed
            buf = io.StringIO()
            with mock.patch.object(
                luks_workqueue, "root_crypt_devices", return_value=[str(img)]
            ):
                with redirect_stdout(buf):
                    rc = luks_workqueue.main([])
            self.assertEqual(rc, 0)
            self.assertIn("after a restart", buf.getvalue())
            self.assertEqual(luks_dump_field(img, "Epoch:"), epoch_after)

            # Post-reboot live root has both flags active -> root_crypt_devices() empty
            buf2 = io.StringIO()
            with mock.patch.object(
                luks_workqueue, "root_crypt_devices", return_value=[]
            ):
                with redirect_stdout(buf2):
                    rc2 = luks_workqueue.main([])
            self.assertEqual(rc2, 0)
            self.assertEqual(buf2.getvalue(), "")

    def test_skips_luks1_and_detached_header_raw_device(self):
        with tempfile.TemporaryDirectory() as td:
            luks1 = Path(td) / "luks1.img"
            subprocess.run(["truncate", "-s", "16M", str(luks1)], check=True)
            run_cryptsetup(
                [
                    "luksFormat",
                    "--type",
                    "luks1",
                    "--batch-mode",
                    "--iter-time",
                    "10",
                    "--key-file",
                    "-",
                    str(luks1),
                ],
                input_bytes=b"test-passphrase-1234",
            )
            self.assertEqual(
                luks_workqueue.persist_luks2_flags(str(luks1)), "skipped"
            )

            # Raw non-LUKS file simulates a detached-header ciphertext partition
            raw_data = Path(td) / "detached-data.img"
            subprocess.run(["truncate", "-s", "16M", str(raw_data)], check=True)
            self.assertEqual(
                luks_workqueue.persist_luks2_flags(str(raw_data)), "skipped"
            )

    def test_skips_dm_integrity_luks2(self):
        with tempfile.TemporaryDirectory() as td:
            img = self._make_luks2_image(td, "luks2-integrity.img")
            add_luks2_integrity_metadata(img)
            dump = run_cryptsetup(["luksDump", str(img)]).stdout.decode()
            self.assertIn("integrity: aead", dump)

            self.assertEqual(
                luks_workqueue.persist_luks2_flags(str(img)), "skipped"
            )
            self.assertEqual(luks_dump_flags(img), set())

    def test_backing_device_from_status(self):
        pre_463 = """
/dev/mapper/root is active and is in use.
  type:    LUKS2
  cipher:  aes-xts-plain64
  device:  /dev/nvme0n1p2
  flags:   discards no_read_workqueue
"""
        self.assertEqual(
            luks_workqueue.backing_device_from_status(pre_463), "/dev/nvme0n1p2"
        )

        post_463 = """
/dev/mapper/root is active and is in use.
  type:    LUKS2
  cipher:  aes-xts-plain64
  device:  /dev/nvme0n1p2
  flags:   discards no_read_workqueue no_write_workqueue
"""
        self.assertIsNone(luks_workqueue.backing_device_from_status(post_463))

        with_integrity = """
/dev/mapper/root is active and is in use.
  type:    LUKS2
  integrity: hmac(sha256)
  device:  /dev/nvme0n1p2
  flags:   discards no_read_workqueue
"""
        self.assertIsNone(
            luks_workqueue.backing_device_from_status(with_integrity)
        )

        with_reencrypt = """
/dev/mapper/root is active and is in use.
  type:    LUKS2
  reencryption: in-progress
  device:  /dev/nvme0n1p2
  flags:   discards no_read_workqueue
"""
        self.assertIsNone(
            luks_workqueue.backing_device_from_status(with_reencrypt)
        )

        luks1 = """
/dev/mapper/root is active.
  type:    LUKS1
  device:  /dev/nvme0n1p2
"""
        self.assertIsNone(luks_workqueue.backing_device_from_status(luks1))

    def test_eligible_cli_prints_mappers_and_exits_zero(self):
        buf = io.StringIO()
        with mock.patch.object(
            luks_workqueue, "eligible_root_crypt_mappers", return_value=[]
        ):
            with redirect_stdout(buf):
                rc = luks_workqueue.main(["--eligible"])
        self.assertEqual(rc, 0)
        self.assertEqual(buf.getvalue(), "")

        buf = io.StringIO()
        with mock.patch.object(
            luks_workqueue,
            "eligible_root_crypt_mappers",
            return_value=["/dev/mapper/root"],
        ):
            with redirect_stdout(buf):
                rc = luks_workqueue.main(["--eligible"])
        self.assertEqual(rc, 0)
        self.assertEqual(buf.getvalue().strip(), "/dev/mapper/root")

    def test_cpu_has_aes_parses_x86_and_aarch64(self):
        self.assertTrue(
            luks_workqueue.cpu_has_aes_text("flags\t\t: fpu vme aes avx2\n")
        )
        self.assertTrue(
            luks_workqueue.cpu_has_aes_text("Features\t: fp asimd aes pmull\n")
        )
        self.assertFalse(
            luks_workqueue.cpu_has_aes_text("flags\t\t: fpu vme avx2\n")
        )
        self.assertFalse(
            luks_workqueue.cpu_has_aes_text("flags\t\t: fpu aesni caesar\n")
        )

    def test_is_nvme_ssd_from_lsblk_json(self):
        nvme = json.dumps({
            "blockdevices": [
                {"name": "/dev/mapper/root", "type": "crypt", "tran": None, "rota": False},
                {"name": "/dev/nvme0n1p2", "type": "part", "tran": "nvme", "rota": False},
                {"name": "/dev/nvme0n1", "type": "disk", "tran": "nvme", "rota": False},
            ]
        })
        self.assertTrue(luks_workqueue.is_nvme_ssd_json(nvme))

        sata = json.dumps({
            "blockdevices": [
                {"name": "/dev/sda", "type": "disk", "tran": "sata", "rota": False},
            ]
        })
        self.assertFalse(luks_workqueue.is_nvme_ssd_json(sata))

        usb = json.dumps({
            "blockdevices": [
                {"name": "/dev/sdb", "type": "disk", "tran": "usb", "rota": False},
            ]
        })
        self.assertFalse(luks_workqueue.is_nvme_ssd_json(usb))

        mixed = json.dumps({
            "blockdevices": [
                {"name": "/dev/nvme0n1", "type": "disk", "tran": "nvme", "rota": False},
                {"name": "/dev/sda", "type": "disk", "tran": "sata", "rota": False},
            ]
        })
        self.assertFalse(luks_workqueue.is_nvme_ssd_json(mixed))

        virtio = json.dumps({
            "blockdevices": [
                {"name": "/dev/vda", "type": "disk", "tran": "virtio", "rota": True},
            ]
        })
        self.assertFalse(luks_workqueue.is_nvme_ssd_json(virtio))
        self.assertFalse(luks_workqueue.is_nvme_ssd_json(""))

    def test_root_crypt_devices_forces_c_locale_for_cryptsetup_status(self):
        fake_proc = mock.Mock(
            stdout=(
                "/dev/mapper/root is active.\n"
                "  type:    LUKS2\n"
                "  device:  /dev/nvme0n1p2\n"
                "  flags:   discards\n"
            )
        )
        with (
            mock.patch.object(
                luks_workqueue,
                "eligible_root_crypt_mappers",
                return_value=["/dev/mapper/root"],
            ),
            mock.patch.object(
                luks_workqueue.subprocess, "run", return_value=fake_proc
            ) as run_mock,
        ):
            devices = luks_workqueue.root_crypt_devices()

        self.assertEqual(devices, ["/dev/nvme0n1p2"])
        self.assertEqual(run_mock.call_args.kwargs["env"]["LC_ALL"], "C")


if __name__ == "__main__":
    unittest.main()
