# Copyright (C) 2023-2026 Vladislav Nepogodin
# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
# SPDX-License-Identifier: GPL-3.0-only
#
# This file is a port of CachyOS chwd src/data.rs (and src/misc.rs helpers)
# at revision 5ef1c2a6f11b5055dac84dab40a71de91e8c1c86.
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

"""Profile database, matching, priority selection and conflict resolution.

This is the port of chwd data.rs: profile loading from directory trees,
sysfs/libpci replacement device data, the profile match filters, priority
sorting, and driver_conflict_group resolution used by autoconfigure.
"""

from __future__ import annotations

import logging
import os
import re
from dataclasses import dataclass, field
from pathlib import Path

from . import hwd_misc
from .device import Device, discover_pci_devices, discover_usb_devices
from .profile import (
    Profile,
    ProfileError,
    get_invalid_profiles,
    parse_profiles,
    remove_profile_from_file,
    upsert_profile_to_file,
    write_profile_to_file,
)

logger = logging.getLogger("chwd_profile_engine.data")

ENGINE_DIR = Path(__file__).resolve().parent
DEFAULT_PROFILES_ROOT = ENGINE_DIR / "profiles"
DEFAULT_IDS_DIR = ENGINE_DIR / "ids"
DEFAULT_STATE_ROOT = Path("/var/lib/omarchy/chwd-profile-engine")


def resolve_profile_roots(
    profiles_root: str | Path | None,
) -> tuple[Path, Path | None]:
    """Resolve the PCI/USB profile roots from a profile database path.

    The default layout is `<root>/pci/<category>/profiles.toml` and
    `<root>/usb/<category>/profiles.toml`. A legacy/custom root containing
    categories directly (as chwd's `/var/lib/chwd/db/pci`) or a single TOML
    file is treated as PCI-only, keeping the earlier port's test seam working.
    """

    root = Path(profiles_root) if profiles_root else DEFAULT_PROFILES_ROOT
    if root.is_file():
        return root, None
    pci_root = root / "pci"
    usb_root = root / "usb"
    if pci_root.is_dir() or usb_root.is_dir():
        return pci_root, (usb_root if usb_root.is_dir() else None)
    return root, None


class EngineError(Exception):
    """Raised for runtime engine failures (unknown profile, invalid match, ...)."""


class NoMatchingDeviceError(EngineError):
    """Profile exists in the database but matches no current device."""


def _iter_profile_files(conf_path: Path) -> list[Path]:
    if conf_path.is_file():
        return [conf_path]
    if not conf_path.is_dir():
        return []
    files: list[Path] = []
    direct = conf_path / "profiles.toml"
    if direct.is_file():
        files.append(direct)
    for entry in sorted(conf_path.iterdir(), key=lambda path: path.name):
        if not entry.is_dir():
            continue
        candidate = entry / "profiles.toml"
        if candidate.is_file():
            files.append(candidate)
    return files


def fill_profiles(
    configs: list[Profile],
    invalid_profiles: list[str],
    conf_path: str | Path,
    is_ai_sdk: bool = False,
    ids_dir: str | Path | None = None,
) -> None:
    """Port of chwd fill_profiles."""

    for config_file in _iter_profile_files(Path(conf_path)):
        try:
            profiles = parse_profiles(config_file, ids_dir=ids_dir)
        except ProfileError as exc:
            raise EngineError(str(exc)) from exc
        for profile in profiles:
            if not profile.packages:
                continue
            if not is_ai_sdk and profile.is_ai_sdk:
                continue
            if is_ai_sdk and not profile.is_ai_sdk:
                continue
            configs.append(profile)
        try:
            invalid_profiles.extend(get_invalid_profiles(config_file, ids_dir=ids_dir))
        except ProfileError:
            pass
    configs.sort(key=lambda profile: profile.priority, reverse=True)


class Data:
    """Port of chwd data::Data."""

    def __init__(
        self,
        profiles_root: str | Path | None = None,
        installed_root: str | Path | None = None,
        is_ai_sdk: bool = False,
        devices: list[Device] | None = None,
        pci_devices_path: str | Path | None = None,
        pci_ids_path: str | Path | None = None,
        ids_dir: str | Path | None = None,
        usb_devices_path: str | Path | None = None,
        usb_ids_path: str | Path | None = None,
        state_root: str | Path | None = None,
        pci_devices: list[Device] | None = None,
        usb_devices: list[Device] | None = None,
    ) -> None:
        self.profiles_root = Path(profiles_root) if profiles_root else DEFAULT_PROFILES_ROOT
        self.ids_dir = Path(ids_dir) if ids_dir else DEFAULT_IDS_DIR
        self.pci_profiles_root, self.usb_profiles_root = resolve_profile_roots(
            self.profiles_root
        )
        if not self.pci_profiles_root.exists():
            raise EngineError(
                f"profile directory '{self.pci_profiles_root}' does not exist"
            )
        state = state_root
        legacy_installed = installed_root
        if not state and not legacy_installed:
            state = os.environ.get("OMARCHY_PROFILE_STATE_ROOT")
            if not state:
                legacy_installed = os.environ.get("OMARCHY_PROFILE_INSTALLED_ROOT")
        if state:
            self.state_root = Path(state)
            self.installed_root = Path(installed_root) if installed_root else self.state_root
            legacy_installed = None
        elif legacy_installed:
            legacy_path = Path(legacy_installed)
            # A chwd-style installed tree carries categories directly. If the
            # path instead has local/pci (the state-root layout), treat it as a
            # state root so both CLI spellings remain compatible.
            if (legacy_path / "local").is_dir() or (legacy_path / "pci").is_dir():
                self.state_root = legacy_path
                self.installed_root = legacy_path
                legacy_installed = None
            else:
                self.state_root = legacy_path
                self.installed_root = legacy_path
        else:
            self.state_root = DEFAULT_STATE_ROOT
            self.installed_root = self.state_root
        if legacy_installed:
            self.installed_pci_root = Path(legacy_installed)
            usb_root = Path(legacy_installed) / "usb"
            self.installed_usb_root = usb_root if usb_root.is_dir() else None
        else:
            self.installed_pci_root = self.state_root / "local" / "pci"
            self.installed_usb_root = self.state_root / "local" / "usb"
        self.sync_package_manager_database = True
        self.is_ai_sdk_target = is_ai_sdk
        if pci_devices is not None:
            self.pci_devices = list(pci_devices)
        elif devices is not None:
            self.pci_devices = list(devices)
        else:
            self.pci_devices = discover_pci_devices(pci_devices_path, pci_ids_path)
        if usb_devices is not None:
            self.usb_devices = list(usb_devices)
        else:
            self.usb_devices = discover_usb_devices(usb_devices_path, usb_ids_path)
        self.installed_pci_profiles: list[Profile] = []
        self.installed_usb_profiles: list[Profile] = []
        self.all_pci_profiles: list[Profile] = []
        self.all_usb_profiles: list[Profile] = []
        self.invalid_profiles: list[str] = []
        self.update_profiles_data()

    def installed_profiles(self) -> list[Profile]:
        return list(self.installed_pci_profiles) + list(self.installed_usb_profiles)

    def all_profiles(self) -> list[Profile]:
        return list(self.all_pci_profiles) + list(self.all_usb_profiles)

    def update_installed_profile_data(self) -> None:
        for device in self.pci_devices:
            device.installed_profiles.clear()
        for device in self.usb_devices:
            device.installed_profiles.clear()
        self.installed_pci_profiles.clear()
        self.installed_usb_profiles.clear()
        fill_profiles(
            self.installed_pci_profiles,
            self.invalid_profiles,
            self.installed_pci_root,
            self.is_ai_sdk_target,
            ids_dir=self.ids_dir,
        )
        if self.installed_usb_root is not None:
            fill_profiles(
                self.installed_usb_profiles,
                self.invalid_profiles,
                self.installed_usb_root,
                self.is_ai_sdk_target,
                ids_dir=self.ids_dir,
            )
        set_matching_profiles(
            self.pci_devices, self.installed_pci_profiles, set_as_installed=True
        )
        set_matching_profiles(
            self.usb_devices, self.installed_usb_profiles, set_as_installed=True
        )

    def update_profiles_data(self) -> None:
        for device in self.pci_devices:
            device.available_profiles.clear()
        for device in self.usb_devices:
            device.available_profiles.clear()
        self.all_pci_profiles.clear()
        self.all_usb_profiles.clear()
        fill_profiles(
            self.all_pci_profiles,
            self.invalid_profiles,
            self.pci_profiles_root,
            self.is_ai_sdk_target,
            ids_dir=self.ids_dir,
        )
        if self.usb_profiles_root is not None:
            fill_profiles(
                self.all_usb_profiles,
                self.invalid_profiles,
                self.usb_profiles_root,
                self.is_ai_sdk_target,
                ids_dir=self.ids_dir,
            )
        set_matching_profiles(self.pci_devices, self.all_pci_profiles, False)
        set_matching_profiles(self.usb_devices, self.all_usb_profiles, False)
        self.update_installed_profile_data()

    def state_file_for_profile(self, profile: Profile, bus: str | None = None) -> Path:
        """Return the installed-profile database path for a profile."""

        normalized = profile.prof_path.replace("\\", "/")
        if bus is None:
            bus = "usb" if "/usb/" in normalized or normalized.startswith("usb/") else "pci"
        category = Path(profile.prof_path).parent.name if profile.prof_path else "default"
        if not category or category in (".", "/"):
            category = "default"
        if bus == "usb":
            base = (
                self.installed_usb_root
                if self.installed_usb_root is not None
                else self.state_root / "local" / "usb"
            )
        else:
            base = self.installed_pci_root
        return base / category / "profiles.toml"

    def install_profile_record(self, profile: Profile, overwrite: bool = False) -> bool:
        state_file = self.state_file_for_profile(profile)
        try:
            state_file.parent.mkdir(parents=True, exist_ok=True)
        except OSError:
            return False
        if overwrite:
            return upsert_profile_to_file(state_file, profile, ids_dir=self.ids_dir)
        return write_profile_to_file(state_file, profile, ids_dir=self.ids_dir)

    def remove_profile_record(self, profile: Profile) -> bool:
        state_file = (
            Path(profile.prof_path)
            if profile.prof_path
            else self.state_file_for_profile(profile)
        )
        return remove_profile_from_file(state_file, profile.name, ids_dir=self.ids_dir)


def get_all_devices_from_gc_versions(
    devices: list[Device],
    hwd_gc_versions: list[tuple[str, str]],
    profile_gc_versions: list[str],
) -> list[int]:
    found_indices: list[int] = []
    for sysfs_busid, gc_version in hwd_gc_versions:
        if gc_version not in profile_gc_versions:
            continue
        for index, device in enumerate(devices):
            if device.sysfs_busid == sysfs_busid:
                found_indices.append(index)
                break
    return found_indices


def matches_cpu_filter(profile: Profile, cpu_info: hwd_misc.CpuInfo) -> bool:
    if profile.cpu_family is not None and cpu_info.family != profile.cpu_family:
        return False
    if profile.cpu_models is not None and cpu_info.model not in profile.cpu_models:
        return False
    return True


def _compile_pattern(pattern: str | None, field_name: str):
    if pattern is None:
        return None
    try:
        return re.compile(pattern)
    except re.error as exc:
        raise EngineError(
            f"failed to compile profile {field_name} '{pattern}': {exc}"
        ) from exc


def _device_id_in_ranges(
    ranges: list[tuple[int, int]], device_id: str
) -> bool:
    if not ranges:
        return False
    try:
        value = int(device_id, 16)
    except ValueError:
        return False
    return any(low <= value <= high for low, high in ranges)


def get_all_devices_of_profile(devices: list[Device], profile: Profile) -> list[int]:
    """Port of chwd get_all_devices_of_profile (matching semantics)."""

    dev_name_re = _compile_pattern(profile.device_name_pattern, "device_name_pattern")
    product_name_re = _compile_pattern(
        profile.hwd_product_name_pattern, "hwd_product_name_pattern"
    )
    board_name_re = _compile_pattern(profile.board_name_pattern, "board_name_pattern")
    vendor_device_pairs = None
    if profile.vendor_device_pairs is not None:
        vendor_device_pairs = {
            (vendor.lower(), device.lower())
            for vendor, device in profile.vendor_device_pairs
        }

    if product_name_re is not None:
        product_name = hwd_misc.get_dmi_value("product_name")
        if product_name is None or product_name_re.search(product_name) is None:
            return []

    if board_name_re is not None:
        board_name = hwd_misc.get_dmi_value("board_name")
        if board_name is None or board_name_re.search(board_name) is None:
            return []

    if profile.cpu_family is not None:
        cpu_info = hwd_misc.get_cpu_info()
        if cpu_info is None or not matches_cpu_filter(profile, cpu_info):
            return []

    if profile.cpu_hybrid is not None:
        if profile.cpu_hybrid != hwd_misc.is_hybrid_cpu():
            return []

    if profile.gc_versions is not None:
        hwd_gc_versions = hwd_misc.get_gc_versions()
        if hwd_gc_versions is None:
            return []
        return get_all_devices_from_gc_versions(
            devices, hwd_gc_versions, profile.gc_versions
        )

    if profile.chassis_types is not None:
        chassis_type = hwd_misc.get_dmi_value("chassis_type")
        if chassis_type is None or chassis_type not in profile.chassis_types:
            return []

    if profile.environment_types is not None:
        environment_type = hwd_misc.get_environment_type()
        if environment_type not in profile.environment_types:
            return []

    found_indices: list[int] = []
    for hwd_id in profile.hwd_ids:
        found_device = False
        for device_index, device in enumerate(devices):
            device_class = device.class_id.lower()
            device_vendor = device.vendor_id.lower()
            device_id = device.device_id.lower()

            def listed(values: list[str], target: str) -> bool:
                return any(value == "*" or value.lower() == target for value in values)

            if not listed(hwd_id.class_ids, device_class):
                continue
            if any(
                value.lower() == device_class
                for value in hwd_id.blacklisted_class_ids
            ):
                continue
            if not listed(hwd_id.vendor_ids, device_vendor):
                continue
            if any(
                value.lower() == device_vendor
                for value in hwd_id.blacklisted_vendor_ids
            ):
                continue
            if dev_name_re is not None:
                if dev_name_re.search(device.device_name) is None:
                    continue
            elif not listed(
                hwd_id.device_ids, device_id
            ) and not _device_id_in_ranges(hwd_id.device_id_ranges, device_id):
                continue
            if (
                vendor_device_pairs is not None
                and (device_vendor, device_id) not in vendor_device_pairs
            ):
                continue
            if any(
                value.lower() == device_id
                for value in hwd_id.blacklisted_device_ids
            ):
                continue
            found_device = True
            found_indices.append(device_index)

        if not found_device:
            found_indices.clear()
            return found_indices

    return found_indices


def add_profile_sorted(profiles: list[Profile], new_profile: Profile) -> None:
    if any(existing.name == new_profile.name for existing in profiles):
        return
    profiles.append(new_profile)
    profiles.sort(key=lambda profile: profile.priority, reverse=True)


def set_matching_profile(
    profile: Profile, devices: list[Device], set_as_installed: bool
) -> None:
    found_indices = get_all_devices_of_profile(devices, profile)
    for found_index in found_indices:
        device = devices[found_index]
        target = device.installed_profiles if set_as_installed else device.available_profiles
        add_profile_sorted(target, profile)


def set_matching_profiles(
    devices: list[Device], profiles: list[Profile], set_as_installed: bool
) -> None:
    for profile in profiles:
        set_matching_profile(profile, devices, set_as_installed)


@dataclass
class ConflictResolution:
    """Port of chwd data::ConflictResolution."""

    device_profile_map: list[tuple[str, str]] = field(default_factory=list)
    skipped_devices: list[str] = field(default_factory=list)
    warnings: list[str] = field(default_factory=list)


def _group_by_conflict(devices: list[Device]) -> dict[str, list[int]]:
    groups: dict[str, list[int]] = {}
    for index, device in enumerate(devices):
        if not device.available_profiles:
            continue
        group = device.available_profiles[0].driver_conflict_group
        if group:
            groups.setdefault(group, []).append(index)
    return groups


def _find_common_profile(
    devices: list[Device], indices: list[int], group_name: str
) -> str | None:
    first = devices[indices[0]]
    for candidate in first.available_profiles:
        if candidate.driver_conflict_group != group_name:
            continue
        all_match = all(
            any(p.name == candidate.name for p in devices[idx].available_profiles)
            for idx in indices[1:]
        )
        if all_match:
            return candidate.name
    return None


def _resolve_incompatible(
    result: ConflictResolution,
    devices: list[Device],
    indices: list[int],
    group_name: str,
) -> None:
    primary_idx = max(
        indices,
        key=lambda idx: devices[idx].available_profiles[0].priority
        if devices[idx].available_profiles
        else 0,
    )
    primary = devices[primary_idx]
    primary_profile = primary.available_profiles[0]
    result.device_profile_map.append((primary.sysfs_busid, primary_profile.name))
    for idx in indices:
        if idx == primary_idx:
            continue
        secondary = devices[idx]
        secondary_profile = secondary.available_profiles[0]
        result.skipped_devices.append(secondary.sysfs_busid)
        result.warnings.append(
            f"Skipping {secondary.device_info()} ({secondary.sysfs_busid}): "
            f"no single '{group_name}' driver covers both this device and "
            f"{primary.device_info()} ({primary.sysfs_busid}). "
            f"Primary uses '{primary_profile.name}', secondary requires "
            f"'{secondary_profile.name}'."
        )


def resolve_conflict_groups(devices: list[Device]) -> ConflictResolution:
    """Port of chwd resolve_conflict_groups."""

    result = ConflictResolution()
    groups = _group_by_conflict(devices)
    for group_name, indices in groups.items():
        if len(indices) == 1:
            device = devices[indices[0]]
            result.device_profile_map.append(
                (device.sysfs_busid, device.available_profiles[0].name)
            )
            continue
        common = _find_common_profile(devices, indices, group_name)
        if common is not None:
            for idx in indices:
                result.device_profile_map.append(
                    (devices[idx].sysfs_busid, common)
                )
        else:
            _resolve_incompatible(result, devices, indices, group_name)
    return result


def find_profile(profile_name: str, profiles: list[Profile]) -> Profile | None:
    for profile in profiles:
        if profile.name == profile_name:
            return profile
    return None


def get_available_profile(data: Data, profile_name: str) -> Profile | None:
    for device in data.pci_devices + data.usb_devices:
        for profile in device.available_profiles:
            if profile.name == profile_name:
                return profile
    return None


def get_db_profile(data: Data, profile_name: str) -> Profile | None:
    return find_profile(profile_name, data.all_profiles())


def get_installed_profile(data: Data, profile_name: str) -> Profile | None:
    return find_profile(profile_name, data.installed_profiles())


def get_working_profile(data: Data, profile_name: str) -> Profile:
    profile = get_available_profile(data, profile_name)
    if profile is not None:
        return profile
    if get_db_profile(data, profile_name) is not None:
        raise NoMatchingDeviceError(
            f"profile '{profile_name}' matches no device on this machine"
        )
    raise EngineError(f"profile '{profile_name}' does not exist")


def class_matches(device_class: str, class_filter: str | None) -> bool:
    """Match a device class ID against chwd's class filter.

    chwd compares one exact 4-digit class ID or `any`. Omarchy hardware
    integration also accepts comma-separated IDs and prefixes (`03` for all
    display controllers, or `0300,0302,0380`); an exact 4-digit ID behaves
    identically to chwd.
    """

    if not class_filter or class_filter.lower() == "any":
        return True
    device_class = device_class.lower()
    for token in class_filter.split(","):
        token = token.strip().lower().rstrip("*")
        if not token or token == "any":
            return True
        if device_class.startswith(token):
            return True
    return False


def _split_filter_values(value: str | list[str] | None) -> list[str]:
    if value is None:
        return []
    if isinstance(value, str):
        raw = value.replace(",", " ").split()
    else:
        raw = []
        for item in value:
            raw.extend(str(item).replace(",", " ").split())
    return [token.lower().rstrip("*").removeprefix("0x") for token in raw if token]


def vendor_matches(device_vendor: str, vendors: str | list[str] | None) -> bool:
    wanted = _split_filter_values(vendors)
    if not wanted:
        return True
    if "*" in wanted:
        return True
    return device_vendor.lower().removeprefix("0x") in wanted


def prepare_autoconfigure(
    data: Data,
    class_id: str = "any",
    installed_profiles: list[Profile] | None = None,
    force: bool = False,
    vendors: str | list[str] | None = None,
) -> list[str]:
    """Port of chwd main.rs prepare_autoconfigure.

    `vendors` is an Omarchy extension used by hardware leaves to select one
    vendor's display profiles without writing shell-side matching logic.
    """

    if installed_profiles is None:
        installed_profiles = data.installed_profiles()

    profiles_with_priority: list[tuple[int, str]] = []
    pci_devices = [
        device for device in data.pci_devices if vendor_matches(device.vendor_id, vendors)
    ]
    usb_devices = [
        device for device in data.usb_devices if vendor_matches(device.vendor_id, vendors)
    ]
    all_devices = list(pci_devices) + list(usb_devices)
    resolution = resolve_conflict_groups(pci_devices)
    resolved_map = dict(resolution.device_profile_map)
    skipped_busids = set(resolution.skipped_devices)

    found_device = False
    for device in all_devices:
        if not class_matches(device.class_id, class_id):
            continue
        found_device = True
        if not device.available_profiles:
            if class_id.lower() != "any":
                logger.warning("No config found for device: %s", device.device_info())
            continue
        profile = device.available_profiles[0]
        if device.sysfs_busid in skipped_busids:
            logger.warning(
                "Skipping device %s. incompatible driver conflict group",
                device.device_info(),
            )
            continue
        effective_name = resolved_map.get(device.sysfs_busid, profile.name)
        effective_profile = next(
            (p for p in device.available_profiles if p.name == effective_name),
            profile,
        )
        skip = not force and any(
            installed.name == effective_profile.name for installed in installed_profiles
        )
        if skip:
            logger.info(
                "Skipping already installed profile '%s' for device: %s",
                effective_profile.name,
                device.device_info(),
            )
        elif effective_profile.name != profile.name:
            logger.info(
                "Using profile '%s' (conflict group resolution) for device: %s "
                "(per-device best was '%s')",
                effective_profile.name,
                device.device_info(),
                profile.name,
            )
        else:
            logger.info(
                "Using profile '%s' for device: %s",
                effective_profile.name,
                device.device_info(),
            )
        if not any(name == effective_profile.name for _, name in profiles_with_priority):
            if not skip:
                profiles_with_priority.append(
                    (effective_profile.priority, effective_profile.name)
                )

    for warning in resolution.warnings:
        logger.warning("%s", warning)

    profiles_with_priority.sort(key=lambda item: item[0], reverse=True)
    profiles_name = [name for _, name in profiles_with_priority]
    if not found_device:
        logger.warning("No device of class '%s' found!", class_id)
    return profiles_name


def select_autoconfigure_profiles(
    data: Data,
    class_id: str = "any",
    installed_profiles: list[Profile] | None = None,
    force: bool = False,
    vendors: str | list[str] | None = None,
) -> list[Profile]:
    names = prepare_autoconfigure(
        data,
        class_id=class_id,
        installed_profiles=installed_profiles,
        force=force,
        vendors=vendors,
    )
    profiles = data.all_profiles()
    selected: list[Profile] = []
    for name in names:
        profile = find_profile(name, profiles)
        if profile is not None:
            selected.append(profile)
    return selected
