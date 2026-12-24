# Copyright (C) 2023-2026 Vladislav Nepogodin
# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
# SPDX-License-Identifier: GPL-3.0-only
#
# This package is a port of the CachyOS chwd profile engine at revision
# 5ef1c2a6f11b5055dac84dab40a71de91e8c1c86 into Omarchy.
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
# text is in LICENSE-GPL-3.0 at the repository root. See NOTICE.md and
# DESIGN-PORT.md.

"""Omarchy port of the CachyOS chwd profile-driven hardware engine."""

from .device import (
    Device,
    PciIdsDatabase,
    UsbIdsDatabase,
    discover_pci_devices,
    discover_usb_devices,
)
from .profile import (
    HardwareID,
    Profile,
    parse_profiles,
    remove_profile_from_file,
    upsert_profile_to_file,
    write_profile_to_file,
)
from .data import (
    ConflictResolution,
    Data,
    EngineError,
    NoMatchingDeviceError,
    class_matches,
    get_all_devices_of_profile,
    prepare_autoconfigure,
    resolve_conflict_groups,
    select_autoconfigure_profiles,
    vendor_matches,
)
from .transactions import Action, Status, perform_transaction

__all__ = [
    "Action",
    "ConflictResolution",
    "Data",
    "Device",
    "EngineError",
    "HardwareID",
    "NoMatchingDeviceError",
    "PciIdsDatabase",
    "Profile",
    "Status",
    "UsbIdsDatabase",
    "class_matches",
    "discover_pci_devices",
    "discover_usb_devices",
    "get_all_devices_of_profile",
    "parse_profiles",
    "perform_transaction",
    "prepare_autoconfigure",
    "remove_profile_from_file",
    "resolve_conflict_groups",
    "select_autoconfigure_profiles",
    "upsert_profile_to_file",
    "vendor_matches",
    "write_profile_to_file",
]
