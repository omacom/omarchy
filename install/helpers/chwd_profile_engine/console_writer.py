# Copyright (C) 2023-2026 Vladislav Nepogodin
# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
# SPDX-License-Identifier: GPL-3.0-only
#
# This file is a port of CachyOS chwd src/console_writer.rs (listing and
# message output) at revision 5ef1c2a6f11b5055dac84dab40a71de91e8c1c86.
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

"""Text listing/message helpers ported from chwd console_writer.rs and profile_misc.rs."""

from __future__ import annotations

import sys
from typing import TextIO

from .data import Data
from .profile import Profile


def print_profile_details(profile: Profile, stream: TextIO | None = None) -> None:
    """Port of chwd profile_misc::print_profile_details."""

    stream = stream or sys.stdout
    class_ids = " ".join(
        cid for hwd_id in profile.hwd_ids for cid in hwd_id.class_ids
    )
    vendor_ids = " ".join(
        vid for hwd_id in profile.hwd_ids for vid in hwd_id.vendor_ids
    )
    desc = profile.desc or "-"
    rows = [
        ("Name", profile.name),
        ("Desc", desc),
        ("Priority", str(profile.priority)),
        ("ClassIDS", class_ids),
        ("VendorIDS", vendor_ids),
    ]
    width = max(len(label) for label, _ in rows)
    for label, value in rows:
        print(f"{label:<{width}} : {value}", file=stream)
    print(file=stream)


def list_profiles(
    profiles: list[Profile], header: str, stream: TextIO | None = None
) -> None:
    stream = stream or sys.stdout
    print(header, file=stream)
    print(file=stream)
    print(f"{'Name':<36} {'Priority':>8}", file=stream)
    for profile in profiles:
        print(f"{profile.name:<36} {profile.priority:>8}", file=stream)
    print(file=stream)


def print_installed_profiles(
    installed_profiles: list[Profile], stream: TextIO | None = None
) -> None:
    stream = stream or sys.stdout
    if not installed_profiles:
        print("Warning: no installed profile for devices found!", file=stream)
        return
    for profile in installed_profiles:
        print_profile_details(profile, stream)
    print(file=stream)


def print_available_profiles(
    data: Data, detail: bool = False, stream: TextIO | None = None
) -> None:
    """Port of chwd console_writer list_available (+ device_misc detail)."""

    stream = stream or sys.stdout
    if detail:
        pci_has = any(
            device.available_profiles or device.installed_profiles
            for device in data.pci_devices
        )
        usb_has = any(
            device.available_profiles or device.installed_profiles
            for device in data.usb_devices
        )
        if pci_has:
            print_available_profiles_in_detail("PCI", data.pci_devices, stream)
        if usb_has:
            print_available_profiles_in_detail("USB", data.usb_devices, stream)
        if not pci_has and not usb_has:
            print("Warning: no profiles for devices found!", file=stream)
        return

    found = False
    for device in data.pci_devices:
        if not device.available_profiles:
            continue
        found = True
        header = (
            f"{device.sysfs_busid} "
            f"({device.class_id}:{device.vendor_id}:{device.device_id}) "
            f"{device.class_name} {device.vendor_name}:"
        )
        list_profiles(device.available_profiles, header, stream)
    for device in data.usb_devices:
        if not device.available_profiles:
            continue
        found = True
        header = (
            f"{device.sysfs_busid} ({device.vendor_id}:{device.device_id}) "
            f"{device.vendor_name} {device.device_name}:"
        )
        list_profiles(device.available_profiles, header, stream)
    if not found:
        print("Warning: no profiles for devices found!", file=stream)


def print_available_profiles_in_detail(
    bus_type: str, devices: list, stream: TextIO | None = None
) -> None:
    """Port of chwd device_misc::print_available_profiles_in_detail."""

    stream = stream or sys.stdout
    config_found = False
    for device in devices:
        available = device.available_profiles
        installed = device.installed_profiles
        if not available and not installed:
            continue
        config_found = True
        print(
            f"> {bus_type} Device: {device.sysfs_busid} "
            f"({device.class_id}:{device.vendor_id}:{device.device_id})",
            file=stream,
        )
        print(
            f"  {device.class_name} {device.vendor_name} {device.device_name}",
            file=stream,
        )
        print(file=stream)
        if installed:
            print("  > INSTALLED:", file=stream)
            print(file=stream)
            for profile in installed:
                print_profile_details(profile, stream)
            print(file=stream)
        if available:
            print("  > AVAILABLE:", file=stream)
            print(file=stream)
            for profile in available:
                print_profile_details(profile, stream)
            print(file=stream)
    if not config_found:
        print("Warning: no profiles for devices found!", file=stream)


def print_message(kind: str, name: str) -> None:
    """Port of chwd console_writer::print_message."""

    if kind == "install_start":
        print(f"> Installing {name} ...")
    elif kind == "install_end":
        print(f"> Successfully installed {name}")
    elif kind == "remove_start":
        print(f"> Removing {name} ...")
    elif kind == "remove_end":
        print(f"> Successfully removed {name}")


def print_invalid_profiles(invalid_profiles: list[str]) -> None:
    for invalid in invalid_profiles:
        print(f"Warning: profile '{invalid}' is invalid!")


def handle_listings(
    data: Data,
    *,
    list_all: bool = False,
    list_installed: bool = False,
    list_available: bool = False,
    detail: bool = False,
) -> None:
    """Port of chwd console_writer::handle_arguments_listing."""

    print_invalid_profiles(data.invalid_profiles)
    if list_all:
        if not data.all_pci_profiles:
            print("Warning: No PCI profiles found!")
        else:
            list_profiles(data.all_pci_profiles, "All PCI profiles:")
        if not data.all_usb_profiles:
            print("Warning: No USB profiles found!")
        else:
            list_profiles(data.all_usb_profiles, "All USB profiles:")
    if list_installed:
        installed = data.installed_profiles()
        if detail:
            print_installed_profiles(installed)
        elif installed:
            list_profiles(installed, "Installed profiles:")
        else:
            print("Warning: No installed profiles!")
    if list_available:
        print_available_profiles(data, detail=detail)
