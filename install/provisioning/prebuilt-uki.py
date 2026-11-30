#!/usr/bin/env python3
"""Fast-path deployment of the ISO's pre-built UKI during first-boot setup.

When omarchy-provision-owner drops the temporary provisioning key on a Limine
UEFI install whose kernel, initramfs drop-ins, and keyboard layout still match
the ISO's pre-built omarchy-splash UKI (/var/lib/omarchy-iso/prebuilt-uki.efi),
copying that UKI, embedding the machine's cmdline in place, and registering it
with limine-entry-tool avoids a ~6 s mkinitcpio + ukify rebuild.

Fails closed (exits non-zero without touching the ESP) on any mismatch so the
caller falls back to limine-update.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
from pathlib import Path
import re
import shlex
import shutil
import struct
import subprocess

PLACEHOLDER = b"omarchy.cmdline_room="
_HEADER_READ = 65536


def _parse_pe_sections(header: bytes) -> tuple[int, int, list[tuple[bytes, int, int, int, int]]] | None:
    if len(header) < 0x40 or header[:2] != b"MZ":
        return None
    pe = struct.unpack_from("<I", header, 0x3C)[0]
    if len(header) < pe + 24 or header[pe:pe + 4] != b"PE\0\0":
        return None
    machine, count = struct.unpack_from("<HH", header, pe + 4)
    optional_size = struct.unpack_from("<H", header, pe + 20)[0]
    if machine not in (0x8664, 0xAA64) or count == 0 or len(header) < pe + 24 + 112:
        return None
    magic = struct.unpack_from("<H", header, pe + 24)[0]
    if magic != 0x20B:
        return None
    num_rva = struct.unpack_from("<I", header, pe + 24 + 108)[0]
    if 112 + num_rva * 8 > optional_size:
        return None
    size_of_image, size_of_headers = struct.unpack_from("<II", header, pe + 24 + 56)
    table = pe + 24 + optional_size
    headers_end = table + 40 * count
    if len(header) < headers_end or size_of_headers < headers_end or size_of_image <= size_of_headers:
        return None
    sections = []
    for idx in range(count):
        entry = table + 40 * idx
        name = header[entry:entry + 8].rstrip(b"\0")
        vsize, vaddr, rsize, roff = struct.unpack_from("<IIII", header, entry + 8)
        sections.append((name, vsize, vaddr, rsize, roff))
    return size_of_headers, size_of_image, sections


def _cmdline_section(header: bytes, file_size: int) -> tuple[int, int] | None:
    parsed = _parse_pe_sections(header)
    if parsed is None:
        return None
    size_of_headers, size_of_image, sections = parsed
    has_linux = False
    has_initrd = False
    cmdline = None
    raw_ranges: list[tuple[int, int]] = []
    virt_ranges: list[tuple[int, int]] = []
    for name, vsize, vaddr, rsize, roff in sections:
        if rsize > 0:
            if roff < size_of_headers or roff + rsize > file_size:
                return None
            raw_ranges.append((roff, roff + rsize))
        vspan = vsize or rsize
        if vspan > 0:
            if vaddr < size_of_headers or vaddr + vspan > size_of_image:
                return None
            virt_ranges.append((vaddr, vaddr + vspan))
        if name == b".linux" and rsize > 0 and vsize > 0:
            has_linux = True
        elif name == b".initrd" and rsize > 0 and vsize > 0:
            has_initrd = True
        elif name == b".cmdline" and cmdline is None:
            cmdline = (roff, min(vsize, rsize))
    for ranges in (raw_ranges, virt_ranges):
        ranges.sort()
        for (_, prev_end), (next_start, _) in zip(ranges, ranges[1:]):
            if prev_end > next_start:
                return None
    if not (has_linux and has_initrd and cmdline is not None):
        return None
    return cmdline


def _cmdline_room(image, data: bytes) -> tuple[int, int] | None:
    image.seek(0, 2)
    file_size = image.tell()
    image.seek(0)
    found = _cmdline_section(image.read(_HEADER_READ), file_size)
    if found is None:
        return None
    offset, room = found
    image.seek(offset)
    section = image.read(room)
    if PLACEHOLDER not in section or len(data) > room:
        return None
    return offset, room


def _embed_cmdline(uki: Path, cmdline: str) -> bool:
    data = " ".join(cmdline.split()).encode("utf-8")
    with uki.open("r+b") as image:
        found = _cmdline_room(image, data)
        if found is None:
            return False
        offset, room = found
        image.seek(offset)
        image.write(data.ljust(room, b" "))
        image.flush()
        os.fsync(image.fileno())
    return True


def _parse_kv_file(path: Path, values: dict[str, str]) -> None:
    try:
        text = path.read_text(encoding="utf-8", errors="replace")
    except OSError:
        return
    for line in text.splitlines():
        m = re.match(r"^\s*([A-Za-z_][A-Za-z0-9_]*)\s*=\s*(.*)$", line)
        if not m:
            continue
        key, raw_val = m.group(1), m.group(2).strip()
        try:
            tokens = shlex.split(raw_val, comments=True)
            val = " ".join(tokens)
        except ValueError:
            val = raw_val.strip("\"'")
        values[key] = val


def _load_limine_config(root: Path) -> dict[str, str]:
    values: dict[str, str] = {}
    etc = root / "etc"
    share_dir = root / "usr/share/limine-entry-tool.d"
    if share_dir.is_dir():
        for path in sorted(share_dir.glob("*.conf")):
            _parse_kv_file(path, values)
    if (etc / "limine-entry-tool.conf").is_file():
        _parse_kv_file(etc / "limine-entry-tool.conf", values)
    if (etc / "limine-entry-tool.d").is_dir():
        for path in sorted((etc / "limine-entry-tool.d").glob("*.conf")):
            _parse_kv_file(path, values)
    # Match limine-common-functions: ENABLE_ENROLL_LIMINE_CONFIG is honored only
    # from /etc/default/limine.
    values["ENABLE_ENROLL_LIMINE_CONFIG"] = ""
    if (etc / "default/limine").is_file():
        _parse_kv_file(etc / "default/limine", values)
    return values


def _secure_boot_requires_signing(root: Path) -> bool:
    # Check firmware Secure Boot state: an unsigned pre-built UKI cannot boot
    # when Secure Boot is enabled. Fail closed if efivars is absent/unmounted
    # or the SecureBoot efivar cannot be read cleanly.
    efivars = root / "sys/firmware/efi/efivars"
    if not efivars.is_dir():
        return True
    sb_var = efivars / "SecureBoot-8be4df61-93ca-11d2-aa0d-00e098032b8c"
    if sb_var.exists() or sb_var.is_symlink():
        try:
            data = sb_var.read_bytes()
            if len(data) < 5 or data[4] != 0:
                return True
        except OSError:
            return True

    # If sbctl is present, fail closed on any error/timeout/invalid JSON so a
    # broken check never deploys an unsigned UKI on a signing machine.
    if not shutil.which("sbctl"):
        return False
    try:
        res = subprocess.run(
            ["sbctl", "setup", "--print-state", "--json"],
            capture_output=True,
            text=True,
            check=False,
            timeout=5,
        )
        if res.returncode != 0:
            return True
        data = json.loads(res.stdout)
        if not isinstance(data, dict):
            return True
        return bool(data.get("installed"))
    except (OSError, subprocess.TimeoutExpired, ValueError):
        return True


def _platform_allowed(omarchy_path: Path) -> bool:
    detector = omarchy_path / "bin/omarchy-hw-platform"
    if not detector.is_file():
        return False
    try:
        res = subprocess.run([str(detector)], capture_output=True, text=True, check=False, timeout=5)
    except (OSError, subprocess.TimeoutExpired):
        return False
    return res.returncode == 0 and res.stdout.strip() in ("x86", "aarch64")


def _sha256(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def _dropins_match(etc: Path, manifest: Path) -> bool:
    try:
        lines = manifest.read_text(encoding="utf-8").splitlines()
    except (OSError, UnicodeDecodeError):
        return False
    expected: dict[str, str] = {}
    for raw in lines:
        if not raw.strip():
            continue
        parts = raw.split("  ", 1)
        if len(parts) != 2:
            return False
        digest, rel = parts
        if not re.fullmatch(r"[0-9a-f]{64}", digest):
            return False
        rel_path = Path(rel)
        if rel_path.is_absolute() or ".." in rel_path.parts or rel in expected:
            return False
        expected[rel] = digest
    if not expected:
        return False
    for rel, digest in expected.items():
        candidate = etc / rel
        if not candidate.is_file() or candidate.is_symlink():
            return False
        try:
            if _sha256(candidate) != digest:
                return False
        except OSError:
            return False
    dropin_dir = etc / "mkinitcpio.conf.d"
    if dropin_dir.is_dir():
        for conf in dropin_dir.glob("*.conf"):
            if f"mkinitcpio.conf.d/{conf.name}" not in expected:
                return False
    return True


def _keymap_of(vconsole: Path) -> str | None:
    if not vconsole.is_file():
        return ""
    try:
        text = vconsole.read_text(encoding="utf-8")
    except (OSError, UnicodeDecodeError):
        return None
    keymap = ""
    toggle = ""
    for line in text.splitlines():
        line = line.strip()
        if line.startswith("KEYMAP="):
            keymap = line.partition("=")[2].strip().strip("\"'")
        elif line.startswith("KEYMAP_TOGGLE="):
            toggle = line.partition("=")[2].strip().strip("\"'")
    if toggle:
        return None
    return keymap


def _is_plain_us_splash(rendered: str) -> bool:
    kv: dict[str, str] = {}
    for raw in rendered.splitlines():
        line = raw.strip()
        if not line:
            continue
        if "=" not in line:
            return False
        k, v = line.split("=", 1)
        kv[k.strip()] = v.strip().strip("'\"")
    if set(kv) - {"KEYMAP", "XKBLAYOUT", "XKBMODEL", "XKBVARIANT", "XKBOPTIONS"}:
        return False
    if kv.get("KEYMAP", "us") not in ("", "us"):
        return False
    if kv.get("XKBLAYOUT", "us") not in ("", "us"):
        return False
    if kv.get("XKBVARIANT", ""):
        return False
    if kv.get("XKBMODEL", "") not in ("", "pc105", "pc105+inet"):
        return False
    if kv.get("XKBOPTIONS", "") not in ("", "terminate:ctrl_alt_bksp"):
        return False
    return True


def _splash_layout_matches(vconsole: Path, layouts_bin: Path, baked_splash: bytes, baked_keymap: str) -> bool:
    try:
        baked_norm = baked_splash.decode("utf-8").strip()
    except UnicodeDecodeError:
        return False
    if not vconsole.is_file():
        return baked_keymap == "us" and _is_plain_us_splash(baked_norm)
    chosen_raw = _keymap_of(vconsole)
    if chosen_raw is None:
        return False
    if (chosen_raw or "us") != baked_keymap:
        return False
    if not layouts_bin.is_file():
        return False
    try:
        res = subprocess.run([str(layouts_bin), str(vconsole)], capture_output=True, check=False, timeout=5)
    except (OSError, subprocess.TimeoutExpired):
        return False
    if res.returncode != 0:
        return False
    try:
        rendered = res.stdout.decode("utf-8").strip()
    except UnicodeDecodeError:
        return False
    if rendered == baked_norm:
        return True
    return _is_plain_us_splash(baked_norm) and _is_plain_us_splash(rendered)


def _installed_kernels(root: Path) -> list[tuple[str, str]] | None:
    modules_dir = root / "usr/lib/modules"
    if not modules_dir.is_dir():
        return None
    found = []
    try:
        entries = sorted(modules_dir.iterdir())
    except OSError:
        return None
    for entry in entries:
        if not entry.is_dir():
            continue
        pkgbase = entry / "pkgbase"
        has_builtin = (entry / "modules.builtin").exists()
        if not (pkgbase.exists() or has_builtin):
            continue
        try:
            name = pkgbase.read_text(encoding="utf-8").strip()
        except (OSError, UnicodeDecodeError):
            return None
        if not name:
            return None
        found.append((entry.name, name))
    return found


def _under_root(root: Path, path_str: str) -> Path:
    return root / path_str.lstrip("/")


def _reject(reason: str) -> int:
    print(f"prebuilt-uki: {reason}; falling back to limine-update")
    return 1


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--root", default="/")
    parser.add_argument("--omarchy-path", default=os.environ.get("OMARCHY_PATH", "/usr/share/omarchy"))
    args = parser.parse_args()

    root = Path(args.root)
    etc = root / "etc"
    omarchy_path = Path(args.omarchy_path)

    if not (root / "sys/firmware/efi").is_dir():
        return _reject("not booted via UEFI")
    if not _platform_allowed(omarchy_path):
        return _reject("platform uses its own boot images")
    if _secure_boot_requires_signing(root):
        return _reject("Secure Boot or sbctl signing is active or indeterminate")
    if not shutil.which("limine-entry-tool"):
        return _reject("limine-entry-tool not found")

    cfg = _load_limine_config(root)
    if cfg.get("ENABLE_UKI", "").lower() != "yes":
        return _reject("ENABLE_UKI is not enabled")
    if cfg.get("ENABLE_ENROLL_LIMINE_CONFIG", "").lower() == "yes":
        return _reject("Limine config enrollment is enabled")
    if cfg.get("MKINITCPIO_UKI_OPTIONS", "").strip():
        return _reject("custom MKINITCPIO_UKI_OPTIONS is configured")

    esp_str = cfg.get("ESP_PATH") or "/boot"
    esp = _under_root(root, esp_str)
    if not (esp / "limine.conf").is_file():
        return _reject(f"{esp}/limine.conf missing")

    custom_name = cfg.get("CUSTOM_UKI_NAME", "")
    if custom_name and re.fullmatch(r"[a-z0-9]+", custom_name):
        uki_prefix = custom_name
    else:
        try:
            uki_prefix = (etc / "machine-id").read_text(encoding="utf-8").strip()
        except OSError:
            uki_prefix = ""
    if not uki_prefix:
        return _reject("could not determine UKI prefix")

    prebuilt_dir = root / "var/lib/omarchy-iso"
    prebuilt_uki = prebuilt_dir / "prebuilt-uki.efi"
    splash_marker = prebuilt_dir / "prebuilt-uki.splash"
    kernel_file = prebuilt_dir / "prebuilt-uki.kernel"
    kver_file = prebuilt_dir / "prebuilt-uki.kver"
    dropins_file = prebuilt_dir / "prebuilt-uki.dropins"
    keymap_file = prebuilt_dir / "prebuilt-uki.keymap"

    for required in (prebuilt_uki, splash_marker, kernel_file, kver_file, dropins_file):
        if not required.is_file() or required.is_symlink():
            return _reject(f"missing {required.name}")
    if keymap_file.is_symlink():
        return _reject("prebuilt-uki.keymap is a symlink")

    try:
        baked_kernel = kernel_file.read_text(encoding="utf-8").strip()
        baked_kver = kver_file.read_text(encoding="utf-8").strip()
        baked_splash = splash_marker.read_bytes()
        baked_keymap = keymap_file.read_text(encoding="utf-8").strip() if keymap_file.is_file() else "us"
        baked_keymap = baked_keymap or "us"
    except (OSError, UnicodeDecodeError):
        return _reject("prebuilt-uki metadata unreadable")

    if not baked_kernel or not baked_kver:
        return _reject("prebuilt-uki kernel metadata empty")

    fallback_cfg = cfg.get("MKINITCPIO_FALLBACK", "").lower()
    if fallback_cfg in ("yes", baked_kernel.lower()):
        return _reject("MKINITCPIO_FALLBACK is enabled")
    fallback_uki = esp / "EFI/Linux" / f"{uki_prefix}_{baked_kernel}-fallback.efi"
    if fallback_uki.exists() or fallback_uki.is_symlink():
        return _reject("existing fallback UKI requires full rebuild")

    kernels = _installed_kernels(root)
    if kernels != [(baked_kver, baked_kernel)]:
        return _reject(f"installed kernels {kernels} differ from prebuilt ({baked_kver}, {baked_kernel})")

    if not _dropins_match(etc, dropins_file):
        return _reject("initramfs config differs from pre-built UKI")

    layouts_bin = omarchy_path / "default/splash/layouts"
    if not _splash_layout_matches(etc / "vconsole.conf", layouts_bin, baked_splash, baked_keymap):
        return _reject("keyboard layout differs from pre-built UKI")

    res = subprocess.run(
        ["limine-entry-tool", "--get-cmdline", baked_kernel, "--no-mutex", "--no-hooks"],
        capture_output=True,
        text=True,
        check=False,
    )
    if res.returncode != 0:
        return _reject("limine-entry-tool --get-cmdline failed")
    cmdline_lines = [line.strip() for line in res.stdout.splitlines() if line.strip()]
    cmdline = cmdline_lines[-1] if cmdline_lines else ""
    if not cmdline:
        return _reject("empty kernel cmdline")
    if "cryptkey=" in cmdline or "provisioning.key" in cmdline:
        return _reject("cryptkey or provisioning key still present in cmdline")

    data = " ".join(cmdline.split()).encode("utf-8")
    try:
        with prebuilt_uki.open("rb") as image:
            if _cmdline_room(image, data) is None:
                return _reject("kernel cmdline does not fit in pre-built UKI")
    except OSError:
        return _reject("pre-built UKI unreadable")

    uki_name = f"{uki_prefix}_{baked_kernel}.efi"
    esp_uki = esp / "EFI/Linux" / uki_name
    esp_uki_stage = esp_uki.with_name(f".{uki_name}.staging")
    try:
        esp_uki.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(prebuilt_uki, esp_uki_stage)
        if not _embed_cmdline(esp_uki_stage, cmdline):
            return _reject("failed to embed cmdline into staged UKI")
        os.replace(esp_uki_stage, esp_uki)
    except OSError as exc:
        return _reject(f"failed to deploy pre-built UKI: {exc}")
    finally:
        esp_uki_stage.unlink(missing_ok=True)

    add_path = f"{esp_str.rstrip('/')}/EFI/Linux/{uki_name}"
    add_res = subprocess.run(
        [
            "limine-entry-tool",
            "--add-uki",
            baked_kernel,
            add_path,
            "--comment",
            "Pre-built UKI",
        ],
        check=False,
    )
    if add_res.returncode != 0:
        return _reject("limine-entry-tool --add-uki failed")

    print(f"prebuilt-uki: deployed {add_path} for {baked_kernel} ({baked_kver})")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
