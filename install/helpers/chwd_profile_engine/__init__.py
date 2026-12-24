# Copyright (C) 2023-2026 Vladislav Nepogodin
# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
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

from .device import Device, PciIdsDatabase, discover_pci_devices
from .profile import HardwareID, Profile, parse_profiles
from .data import (
    ConflictResolution,
    Data,
    EngineError,
    NoMatchingDeviceError,
    get_all_devices_of_profile,
    prepare_autoconfigure,
    resolve_conflict_groups,
    select_autoconfigure_profiles,
)

__all__ = [
    "ConflictResolution",
    "Data",
    "Device",
    "EngineError",
    "HardwareID",
    "NoMatchingDeviceError",
    "PciIdsDatabase",
    "Profile",
    "discover_pci_devices",
    "get_all_devices_of_profile",
    "parse_profiles",
    "prepare_autoconfigure",
    "resolve_conflict_groups",
    "select_autoconfigure_profiles",
]
