# Copyright (C) 2023-2026 Vladislav Nepogodin
# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
# SPDX-License-Identifier: GPL-3.0-only
#
# This file is a port of CachyOS chwd src/device.rs at revision
# 5ef1c2a6f11b5055dac84dab40a71de91e8c1c86, with Omarchy-safe sysfs device
# discovery replacing chwd's libpci/libusb scan.
#
# This program is free software: you can redistribute it and/or modify it
# under the terms of the GNU General Public License as published by the Free
# Software Foundation, version 3 of the License.
#
# This program is distributed in the hope that it will be useful, but WITHOUT
# ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or
# FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for
# more details.
#
# You should have received a copy of the GNU General Public License along with
# this program. If not, see <https://www.gnu.org/licenses/>. The full GPL-3.0
# text is in LICENSE-GPL-3.0 at the repository root. See NOTICE.md.

"""Device model and sysfs PCI/USB discovery ported from chwd device.rs/data.rs.

chwd fills PCI devices through libpci (which reads PCI config space and can
resume runtime-suspended GPUs) and USB devices through libusb, resolving names
from hwdata pci.ids/usb.ids. Omarchy reads only the cached sysfs ID files and
resolves names from the hwdata text databases, never from a device node.
"""

from __future__ import annotations

import os
import re
from dataclasses import dataclass, field
from pathlib import Path
from typing import TYPE_CHECKING

if TYPE_CHECKING:
    from .profile import Profile


DEFAULT_PCI_DEVICES_PATH = "/sys/bus/pci/devices"
DEFAULT_PCI_IDS_PATH = "/usr/share/hwdata/pci.ids"
DEFAULT_USB_DEVICES_PATH = "/sys/bus/usb/devices"
DEFAULT_USB_IDS_PATHS = (
    "/usr/share/hwdata/usb.ids",
    "/usr/share/misc/usb.ids",
    "/var/lib/usbutils/usb.ids",
)


def _env_path(name: str, default: str) -> Path:
    value = os.environ.get(name)
    return Path(value) if value else Path(default)


@dataclass
class Device:
    """Port of chwd device::Device."""

    class_name: str = ""
    device_name: str = ""
    vendor_name: str = ""
    class_id: str = ""
    device_id: str = ""
    vendor_id: str = ""
    sysfs_busid: str = ""
    sysfs_id: str = ""
    available_profiles: list["Profile"] = field(default_factory=list)
    installed_profiles: list["Profile"] = field(default_factory=list)

    def get_available_profiles(self) -> list["Profile"]:
        return list(self.available_profiles)

    def device_info(self) -> str:
        return (
            f"{self.sysfs_busid} "
            f"({self.class_id}:{self.vendor_id}:{self.device_id}) "
            f"{self.class_name} {self.vendor_name} {self.device_name}"
        )


def get_unique_devices(devices: list[Device]) -> list[Device]:
    """Port of chwd get_unique_devices."""

    unique: list[Device] = []
    for device in devices:
        if any(
            device.sysfs_busid == existing.sysfs_busid
            and device.sysfs_id == existing.sysfs_id
            for existing in unique
        ):
            continue
        unique.append(device)
    return unique


class PciIdsDatabase:
    """Minimal reader for /usr/share/hwdata/pci.ids names (no config access)."""

    def __init__(self) -> None:
        self.vendor_names: dict[str, str] = {}
        self.device_names: dict[tuple[str, str], str] = {}
        self.class_names: dict[str, str] = {}
        self.subclass_names: dict[tuple[str, str], str] = {}

    @classmethod
    def load(cls, path: Path | str | None = None) -> "PciIdsDatabase":
        db = cls()
        if path is None:
            path = _env_path("OMARCHY_PCI_IDS_PATH", DEFAULT_PCI_IDS_PATH)
        try:
            content = Path(path).read_text(encoding="utf-8", errors="replace")
        except OSError:
            return db
        db._parse(content)
        return db

    def _parse(self, content: str) -> None:
        vendor_re = re.compile(r"^([0-9a-fA-F]{4})\s+(.*)$")
        class_re = re.compile(r"^C\s+([0-9a-fA-F]{2})\s+(.*)$")
        sub_re = re.compile(r"^([0-9a-fA-F]{2,4})\s+(.*)$")
        current_vendor: str | None = None
        current_class: str | None = None
        in_class = False
        for raw_line in content.splitlines():
            if not raw_line or raw_line.startswith("#"):
                continue
            if raw_line.startswith("C "):
                match = class_re.match(raw_line)
                if match:
                    current_class = match.group(1).lower()
                    self.class_names[current_class] = match.group(2).strip()
                in_class = True
                current_vendor = None
                continue
            if raw_line.startswith("\t"):
                if raw_line.startswith("\t\t"):
                    continue
                match = sub_re.match(raw_line.lstrip("\t"))
                if not match:
                    continue
                ident = match.group(1).lower()
                name = match.group(2).strip()
                if in_class and current_class and len(ident) == 2:
                    self.subclass_names[(current_class, ident)] = name
                elif not in_class and current_vendor and len(ident) == 4:
                    self.device_names[(current_vendor, ident)] = name
                continue
            match = vendor_re.match(raw_line)
            if match:
                current_vendor = match.group(1).lower()
                self.vendor_names[current_vendor] = match.group(2).strip()
                current_class = None
                in_class = False

    def vendor_name(self, vendor_id: str) -> str:
        return self.vendor_names.get(vendor_id.lower(), "")

    def device_name(self, vendor_id: str, device_id: str) -> str:
        return self.device_names.get((vendor_id.lower(), device_id.lower()), "")

    def class_name(self, class_id: str) -> str:
        class_id = class_id.lower()
        if len(class_id) >= 4:
            subclass = self.subclass_names.get((class_id[:2], class_id[2:4]))
            if subclass:
                return subclass
        return self.class_names.get(class_id[:2], "")


_HEX_RE = re.compile(r"^0[xX]([0-9a-fA-F]+)$")


def _parse_hex(value: str) -> int | None:
    match = _HEX_RE.match(value.strip())
    if not match:
        return None
    return int(match.group(1), 16)


def _format_id(value: int, width: int = 4) -> str:
    return f"{value & ((1 << (width * 4)) - 1):0{width}x}"


def _parse_pci_class(value: str) -> str | None:
    match = _HEX_RE.match(value.strip())
    if not match:
        return None
    digits = match.group(1)
    packed = int(digits, 16)
    if len(digits) >= 6:
        # sysfs class is base class + subclass + prog-if (0x030000).
        class_id = (packed >> 8) & 0xFFFF
    elif len(digits) == 4:
        class_id = packed & 0xFFFF
    elif len(digits) == 2:
        class_id = (packed & 0xFF) << 8
    else:
        class_id = packed & 0xFFFF
    return _format_id(class_id, 4)


def discover_pci_devices(
    devices_path: Path | str | None = None,
    pci_ids_path: Path | str | None = None,
) -> list[Device]:
    """Discover PCI devices from cached sysfs ID files, in bus order.

    chwd uses libpci::PCIAccess::devices(), which reads PCI config space.
    Omarchy's helper seam OMARCHY_PCI_DEVICES_PATH overrides the sysfs root.
    Missing, empty, or non-hex sysfs ID files skip the device rather than
    guessing a default.
    """

    base = Path(devices_path) if devices_path else _env_path(
        "OMARCHY_PCI_DEVICES_PATH", DEFAULT_PCI_DEVICES_PATH
    )
    pci_ids = PciIdsDatabase.load(pci_ids_path)
    try:
        entries = sorted(base.iterdir(), key=lambda path: path.name)
    except OSError:
        return []

    devices: list[Device] = []
    for entry in entries:
        if not entry.is_dir():
            continue
        try:
            vendor_raw = (entry / "vendor").read_text(encoding="utf-8")
            device_raw = (entry / "device").read_text(encoding="utf-8")
            class_raw = (entry / "class").read_text(encoding="utf-8")
        except OSError:
            continue
        vendor_value = _parse_hex(vendor_raw)
        device_value = _parse_hex(device_raw)
        class_id = _parse_pci_class(class_raw)
        if vendor_value is None or device_value is None or class_id is None:
            continue
        vendor_id = _format_id(vendor_value, 4)
        device_id = _format_id(device_value, 4)
        devices.append(
            Device(
                class_name=pci_ids.class_name(class_id),
                device_name=pci_ids.device_name(vendor_id, device_id),
                vendor_name=pci_ids.vendor_name(vendor_id),
                class_id=class_id,
                device_id=device_id,
                vendor_id=vendor_id,
                sysfs_busid=entry.name,
                sysfs_id="",
            )
        )
    return devices

class UsbIdsDatabase:
    """Reader for hwdata usb.ids names, ported from chwd libusb/src/usb_ids.rs."""

    def __init__(self) -> None:
        self.vendors: dict[str, str] = {}
        self.products: dict[tuple[str, str], str] = {}

    @classmethod
    def load(cls, path: Path | str | None = None) -> "UsbIdsDatabase":
        db = cls()
        if path is None:
            override = os.environ.get("OMARCHY_USB_IDS_PATH")
            if override:
                search_paths: tuple[str | Path, ...] = (override,)
            else:
                search_paths = DEFAULT_USB_IDS_PATHS
        else:
            search_paths = (path,)
        for candidate in search_paths:
            try:
                content = Path(candidate).read_text(encoding="utf-8", errors="replace")
            except OSError:
                continue
            db._parse(content)
            return db
        return db

    @staticmethod
    def _parse_id_entry(line: str) -> tuple[str, str] | None:
        rest = line.lstrip()
        if len(rest) < 4:
            return None
        hex_part = rest[:4]
        try:
            value = int(hex_part, 16)
        except ValueError:
            return None
        name = rest[4:].lstrip()
        return f"{value:04x}", name

    def _parse(self, content: str) -> None:
        current_vendor: str | None = None
        for line in content.splitlines():
            if not line or line.startswith("#"):
                continue
            if line.startswith("\t"):
                if not line.startswith("\t\t") and current_vendor is not None:
                    entry = self._parse_id_entry(line[1:])
                    if entry is not None:
                        product_id, name = entry
                        self.products[(current_vendor, product_id)] = name
                continue
            entry = self._parse_id_entry(line)
            if entry is None:
                current_vendor = None
                continue
            vendor_id, name = entry
            self.vendors[vendor_id] = name
            current_vendor = vendor_id

    def vendor_name(self, vendor_id: str) -> str | None:
        return self.vendors.get(vendor_id.lower())

    def product_name(self, vendor_id: str, product_id: str) -> str | None:
        return self.products.get((vendor_id.lower(), product_id.lower()))


def _read_optional_text(path: Path) -> str:
    try:
        return path.read_text(encoding="utf-8", errors="replace").strip()
    except OSError:
        return ""


def _parse_hex_id(value: str) -> int | None:
    text = value.strip()
    if text.lower().startswith("0x"):
        text = text[2:]
    if not text:
        return None
    try:
        return int(text, 16)
    except ValueError:
        return None


def _usb_sort_key(busid: str) -> tuple:
    """Natural sort for sysfs USB bus IDs such as 1-2 and 1-2.1."""
    parts = []
    token = ""
    for char in busid:
        if char.isdigit():
            token += char
        else:
            if token:
                parts.append((0, int(token)))
                token = ""
            parts.append((1, char))
    if token:
        parts.append((0, int(token)))
    return tuple(parts)


def discover_usb_devices(
    devices_path: Path | str | None = None,
    usb_ids_path: Path | str | None = None,
) -> list[Device]:
    """Discover USB devices from cached sysfs files, without libusb.

    chwd enumerates libusb devices and builds `bus-port.port` IDs; sysfs exposes
    the same ID as the entry name (for example `3-2` or `1-1.3`) and skips Linux
    root hubs (vendor 1d6b). Missing, empty, or non-hex sysfs ID files skip a
    device rather than guessing.
    """

    base = (
        Path(devices_path)
        if devices_path
        else _env_path("OMARCHY_USB_DEVICES_PATH", DEFAULT_USB_DEVICES_PATH)
    )
    usb_ids = UsbIdsDatabase.load(usb_ids_path)
    try:
        entries = sorted(base.iterdir(), key=lambda path: _usb_sort_key(path.name))
    except OSError:
        return []

    devices: list[Device] = []
    for entry in entries:
        if not entry.is_dir():
            continue
        vendor_raw = _read_optional_text(entry / "idVendor")
        product_raw = _read_optional_text(entry / "idProduct")
        class_raw = _read_optional_text(entry / "bDeviceClass")
        vendor_value = _parse_hex_id(vendor_raw)
        product_value = _parse_hex_id(product_raw)
        class_value = _parse_hex_id(class_raw)
        if vendor_value is None or product_value is None or class_value is None:
            continue
        if vendor_value == 0x1D6B:
            continue
        vendor_id = _format_id(vendor_value, 4)
        device_id = _format_id(product_value, 4)
        class_id = _format_id(class_value, 2)
        vendor_name = usb_ids.vendor_name(vendor_id)
        if vendor_name is None:
            vendor_name = _read_optional_text(entry / "manufacturer")
        device_name = usb_ids.product_name(vendor_id, device_id)
        if device_name is None:
            device_name = _read_optional_text(entry / "product")
        devices.append(
            Device(
                class_name="",
                device_name=device_name,
                vendor_name=vendor_name,
                class_id=class_id,
                device_id=device_id,
                vendor_id=vendor_id,
                sysfs_busid=entry.name,
                sysfs_id="",
            )
        )
    return devices
