# Copyright (C) 2023-2026 Vladislav Nepogodin
# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
#
# This file is a port of CachyOS chwd src/profile.rs at revision
# 5ef1c2a6f11b5055dac84dab40a71de91e8c1c86.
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
# DESIGN-PORT.md for the component mapping and Omarchy adaptations.

"""Portable chwd profile schema and parser, ported from chwd src/profile.rs."""

from __future__ import annotations

import copy
import tomllib
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any


class ProfileError(Exception):
    """Raised when a profile file cannot be read or is structurally invalid."""


@dataclass
class HardwareID:
    """One associated ID group, mirroring chwd profile::HardwareID."""

    class_ids: list[str] = field(default_factory=list)
    vendor_ids: list[str] = field(default_factory=list)
    device_ids: list[str] = field(default_factory=list)
    blacklisted_class_ids: list[str] = field(default_factory=list)
    blacklisted_vendor_ids: list[str] = field(default_factory=list)
    blacklisted_device_ids: list[str] = field(default_factory=list)


@dataclass
class Profile:
    """A hardware profile, mirroring chwd profile::Profile."""

    is_ai_sdk: bool = False
    prof_path: str = ""
    name: str = ""
    desc: str = ""
    priority: int = 0
    packages: str = ""
    post_install: str = ""
    post_remove: str = ""
    pre_install: str = ""
    pre_remove: str = ""
    conditional_packages: str = ""
    device_name_pattern: str | None = None
    board_name_pattern: str | None = None
    hwd_product_name_pattern: str | None = None
    gc_versions: list[str] | None = None
    cpu_family: str | None = None
    cpu_models: list[str] | None = None
    cpu_hybrid: bool | None = None
    chassis_types: list[str] | None = None
    environment_types: list[str] | None = None
    driver_conflict_group: str | None = None
    hwd_ids: list[HardwareID] = field(default_factory=lambda: [HardwareID()])


def _as_str(node: dict[str, Any], key: str, default: str = "") -> str:
    value = node.get(key)
    return value if isinstance(value, str) else default


def _as_optional_str(node: dict[str, Any], key: str) -> str | None:
    value = node.get(key)
    return value if isinstance(value, str) else None


def _as_int(node: dict[str, Any], key: str, default: int = 0) -> int:
    value = node.get(key)
    if isinstance(value, bool) or not isinstance(value, int):
        return default
    return int(value)


def _as_bool(node: dict[str, Any], key: str) -> bool:
    value = node.get(key)
    return value if isinstance(value, bool) else False


def _as_optional_bool(node: dict[str, Any], key: str) -> bool | None:
    value = node.get(key)
    return value if isinstance(value, bool) else None


def _parse_whitespace_list(node: dict[str, Any], key: str) -> list[str] | None:
    value = node.get(key)
    if not isinstance(value, str):
        return None
    return value.split()


def _split_ids(value: str) -> list[str]:
    return [part for part in value.split(" ") if part]


def resolve_ids_path(path: str, ids_dir: str | Path | None) -> Path:
    """Resolve a chwd `>file` device ID reference in Omarchy's layout.

    chwd hardcodes /var/lib/chwd/ids/; the port keeps absolute references
    valid and additionally resolves bare names or /var/lib/chwd/ids/ references
    against the configured ported IDs directory.
    """

    if ids_dir is not None:
        if path.startswith("/var/lib/chwd/ids/"):
            return Path(ids_dir) / Path(path).name
        candidate = Path(path)
        if not candidate.is_absolute():
            return Path(ids_dir) / candidate
    return Path(path)


def parse_ids_file(
    file_path: str, ids_dir: str | Path | None = None
) -> str:
    resolved = resolve_ids_path(file_path, ids_dir)
    try:
        content = resolved.read_text(encoding="utf-8")
    except OSError as exc:
        raise ProfileError(f"failed to read ids file '{resolved}': {exc}") from exc
    lines = []
    for raw_line in content.splitlines():
        line = raw_line.strip()
        if not line or line.startswith("#"):
            continue
        lines.append(line)
    return " ".join(" ".join(lines).split())


def _merge_table_left(lhs: dict[str, Any], rhs: dict[str, Any]) -> None:
    """Port of chwd merge_table_left: parent keys fill child gaps."""

    for key, value in rhs.items():
        if key not in lhs:
            lhs[key] = copy.deepcopy(value)


def _parse_profile(
    node: dict[str, Any],
    profile_name: str,
    ids_dir: str | Path | None = None,
) -> Profile:
    profile = Profile(
        is_ai_sdk=_as_bool(node, "ai_sdk"),
        name=profile_name,
        desc=_as_str(node, "desc"),
        priority=_as_int(node, "priority"),
        packages=_as_str(node, "packages"),
        post_install=_as_str(node, "post_install"),
        post_remove=_as_str(node, "post_remove"),
        pre_install=_as_str(node, "pre_install"),
        pre_remove=_as_str(node, "pre_remove"),
        conditional_packages=_as_str(node, "conditional_packages"),
        device_name_pattern=_as_optional_str(node, "device_name_pattern"),
        board_name_pattern=_as_optional_str(node, "board_name_pattern"),
        hwd_product_name_pattern=_as_optional_str(node, "hwd_product_name_pattern"),
        gc_versions=_parse_whitespace_list(node, "gc_versions"),
        cpu_family=_as_optional_str(node, "cpu_family"),
        cpu_models=_parse_whitespace_list(node, "cpu_models"),
        cpu_hybrid=_as_optional_bool(node, "cpu_hybrid"),
        chassis_types=_parse_whitespace_list(node, "chassis_types"),
        environment_types=_parse_whitespace_list(node, "environment_types"),
        driver_conflict_group=_as_optional_str(node, "driver_conflict_group"),
    )

    if profile.cpu_models is not None and profile.cpu_family is None:
        raise ProfileError(
            f"profile '{profile_name}' specifies cpu_models without cpu_family"
        )

    conf_devids = _as_str(node, "device_ids")
    conf_vendorids = _as_str(node, "vendor_ids")
    conf_classids = _as_str(node, "class_ids")

    if conf_devids.startswith(">"):
        devids_val = parse_ids_file(conf_devids[1:], ids_dir)
    else:
        devids_val = conf_devids

    if profile.hwd_ids[-1].device_ids:
        profile.hwd_ids.append(HardwareID())
    profile.hwd_ids[-1].device_ids = _split_ids(devids_val)

    if profile.hwd_ids[-1].class_ids:
        profile.hwd_ids.append(HardwareID())
    profile.hwd_ids[-1].class_ids = conf_classids.split() if conf_classids else []

    if conf_vendorids:
        if profile.hwd_ids[-1].vendor_ids:
            profile.hwd_ids.append(HardwareID())
        profile.hwd_ids[-1].vendor_ids = conf_vendorids.split()

    # chwd profile::HardwareID defines blacklist fields but its Rust parser
    # leaves them empty. The port parses the documented keys so portable
    # profiles can express blacklists as the schema/task requires.
    last = profile.hwd_ids[-1]
    last.blacklisted_class_ids = _as_str(node, "blacklisted_class_ids").split()
    last.blacklisted_vendor_ids = _as_str(node, "blacklisted_vendor_ids").split()
    last.blacklisted_device_ids = _as_str(node, "blacklisted_device_ids").split()

    for hwd_id in profile.hwd_ids:
        if not hwd_id.class_ids:
            hwd_id.class_ids = ["*"]
        if not hwd_id.vendor_ids:
            hwd_id.vendor_ids = ["*"]
        if not hwd_id.device_ids:
            hwd_id.device_ids = ["*"]

    return profile


def _read_toml_table(file_path: str | Path) -> dict[str, Any]:
    try:
        content = Path(file_path).read_text(encoding="utf-8")
    except OSError as exc:
        raise ProfileError(f"failed to read profile file '{file_path}': {exc}") from exc
    try:
        parsed = tomllib.loads(content)
    except tomllib.TOMLDecodeError as exc:
        raise ProfileError(f"failed to parse profile file '{file_path}': {exc}") from exc
    if not isinstance(parsed, dict):
        raise ProfileError(f"profile file '{file_path}' did not parse to a table")
    return parsed


def parse_profiles(
    file_path: str | Path, ids_dir: str | Path | None = None
) -> list[Profile]:
    """Port of chwd parse_profiles.

    Top-level tables and their direct child tables are returned as
    `parent` / `parent.child` profiles; child keys inherit missing keys from
    the parent table, matching chwd's merge_table_left behavior. Invalid
    profiles are skipped, as in chwd.
    """

    table = _read_toml_table(file_path)
    profiles: list[Profile] = []
    for key, value in table.items():
        if not isinstance(value, dict):
            raise ProfileError("the value is not table!")
        try:
            toplevel_profile = _parse_profile(value, key, ids_dir)
        except ProfileError:
            continue

        for nested_key, nested_value in value.items():
            if not isinstance(nested_value, dict):
                continue
            nested_name = f"{key}.{nested_key}"
            nested_table = copy.deepcopy(nested_value)
            _merge_table_left(nested_table, value)
            try:
                nested_profile = _parse_profile(nested_table, nested_name, ids_dir)
            except ProfileError:
                continue
            nested_profile.prof_path = str(file_path)
            profiles.append(nested_profile)

        toplevel_profile.prof_path = str(file_path)
        profiles.append(toplevel_profile)
    return profiles


def get_invalid_profiles(
    file_path: str | Path, ids_dir: str | Path | None = None
) -> list[str]:
    """Port of chwd get_invalid_profiles."""

    table = _read_toml_table(file_path)
    invalid: list[str] = []
    for key, value in table.items():
        if not isinstance(value, dict):
            raise ProfileError("the value is not table!")
        try:
            _parse_profile(value, key, ids_dir)
        except ProfileError:
            invalid.append(key)
            continue

        for nested_key, nested_value in value.items():
            if not isinstance(nested_value, dict):
                continue
            nested_name = f"{key}.{nested_key}"
            nested_table = copy.deepcopy(nested_value)
            _merge_table_left(nested_table, value)
            try:
                _parse_profile(nested_table, nested_name, ids_dir)
            except ProfileError:
                invalid.append(nested_name)
    return invalid


def parse_profiles_merged(
    file_path: str | Path, ids_dir: str | Path | None = None
) -> list[Profile]:
    """Port of chwd parse_profiles_merged (parents are not returned)."""

    table = _read_toml_table(file_path)
    profiles: list[Profile] = []
    for key, value in table.items():
        if not isinstance(value, dict):
            raise ProfileError("the value is not table!")
        try:
            toplevel_profile = _parse_profile(value, key, ids_dir)
        except ProfileError:
            continue

        if not value:
            toplevel_profile.prof_path = str(file_path)
            profiles.append(toplevel_profile)
            continue

        for nested_key, nested_value in value.items():
            if not isinstance(nested_value, dict):
                continue
            nested_name = f"{key}.{nested_key}"
            nested_table = copy.deepcopy(nested_value)
            _merge_table_left(nested_table, value)
            try:
                nested_profile = _parse_profile(nested_table, nested_name, ids_dir)
            except ProfileError:
                continue
            nested_profile.prof_path = str(file_path)
            profiles.append(nested_profile)
    return profiles
