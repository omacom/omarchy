# Copyright (C) 2023-2026 Vladislav Nepogodin
# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
# SPDX-License-Identifier: GPL-3.0-only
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
import logging
import re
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
    device_id_ranges: list[tuple[int, int]] = field(default_factory=list)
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
    vendor_device_pairs: list[tuple[str, str]] | None = None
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


_DEVICE_ID_RANGE_RE = re.compile(
    r"^(?:0x)?([0-9a-fA-F]{1,4})-(?:0x)?([0-9a-fA-F]{1,4})$"
)


def _parse_device_id_ranges(value: str) -> list[tuple[int, int]]:
    """Parse Omarchy's inclusive hex device-ID range extension.

    chwd's NVIDIA profiles rely on fixed device-ID lists, which can lag
    hwdata and omit real cards from a generation (for example Pascal mobile
    IDs missing from nvidia-580.ids, or Kepler IDs missing from nouveau.ids).
    This optional field accepts whitespace/comma-separated inclusive
    `<low>-<high>` ranges so a profile can also match an ID range without
    changing chwd's list semantics.
    """

    ranges: list[tuple[int, int]] = []
    for token in value.replace(",", " ").split():
        match = _DEVICE_ID_RANGE_RE.fullmatch(token)
        if match is None:
            raise ProfileError(
                f"invalid device_id_ranges entry '{token}' "
                "(expected <low>-<high> hex device IDs)"
            )
        low = int(match.group(1), 16)
        high = int(match.group(2), 16)
        if low > high:
            raise ProfileError(
                f"invalid device_id_ranges entry '{token}' "
                "(low bound is greater than high bound)"
            )
        ranges.append((low, high))
    return ranges


def _parse_vendor_device_pairs(
    node: dict[str, Any], ids_dir: str | Path | None = None
) -> list[tuple[str, str]] | None:
    """Parse Omarchy's vendor:device pair extension.

    chwd matches vendor_ids and device_ids as independent sets, which lets a
    product ID from one vendor match a different vendor's USB device (for
    example a Realtek 0bda:0129 card reader matching Synaptics' 0129 product).
    This optional field lists explicit vendor:device pairs (inline or through
    a `>file` ID reference) that a device must belong to; profiles without it
    keep chwd's exact matching behavior.
    """

    value = node.get("vendor_device_pairs")
    if not isinstance(value, str):
        return None
    if value.startswith(">"):
        tokens = parse_ids_file(value[1:], ids_dir).split()
    else:
        tokens = value.split()
    pairs: list[tuple[str, str]] = []
    for token in tokens:
        parts = token.replace("/", ":").split(":")
        if len(parts) != 2 or not parts[0] or not parts[1]:
            raise ProfileError(
                f"invalid vendor_device_pairs entry '{token}' (expected vendor:device)"
            )
        pairs.append((parts[0].lower(), parts[1].lower()))
    return pairs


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
        vendor_device_pairs=_parse_vendor_device_pairs(node, ids_dir),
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
    last.device_id_ranges = _parse_device_id_ranges(
        _as_str(node, "device_id_ranges")
    )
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

# ---------------------------------------------------------------------------
# Installed-profile database serialization, ported from chwd profile.rs
# (`profile_into_toml`, `replace_escaping_toml`, `write_profile_to_file`,
# `remove_profile_from_file`).  chwd serializes the parsed profile into a TOML
# table with sorted keys; the port reproduces that layout closely enough to
# round-trip its fixtures byte-for-byte.
# ---------------------------------------------------------------------------

_logger = logging.getLogger("chwd_profile_engine.profile")


def _toml_escape_basic(value: str) -> str:
    escaped = value.replace("\\", "\\\\").replace('"', '\\"')
    escaped = escaped.replace("\b", "\\b").replace("\t", "\\t")
    escaped = escaped.replace("\n", "\\n").replace("\f", "\\f")
    escaped = escaped.replace("\r", "\\r")
    return escaped


def _toml_string(value: str) -> str:
    if "\n" in value:
        # Rust toml emits multiline basic strings as `"""\n<value>"""`,
        # with the first newline trimmed by TOML parsers. Escape backslashes
        # and a run of three quotes so the value round-trips.
        body = value.replace("\\", "\\\\").replace('"""', '\\"\\"\\"')
        return '"""\n' + body + '"""'
    if "\\" in value and "'" not in value and all(ord(ch) >= 0x20 for ch in value):
        # Rust toml picks a literal string when the value holds a backslash
        # (all chwd regex patterns do) and no single quote.
        return "'" + value + "'"
    return '"' + _toml_escape_basic(value) + '"'


def _toml_key(key: str) -> str:
    parts = key.split(".")
    if parts and all(part and all(ch.isalnum() or ch in "_-" for ch in part) for part in parts):
        return key
    return '"' + _toml_escape_basic(key) + '"'


def _toml_value(value: Any) -> str:
    if isinstance(value, bool):
        return "true" if value else "false"
    if isinstance(value, int):
        return str(value)
    if isinstance(value, str):
        return _toml_string(value)
    raise ProfileError(f"unsupported TOML value type for profile database: {type(value)!r}")


def _toml_dumps(profiles: dict[str, Any]) -> str:
    blocks: list[str] = []

    def emit(path_parts: list[str], table: dict[str, Any]) -> None:
        scalar_items = sorted(
            (key, value) for key, value in table.items() if not isinstance(value, dict)
        )
        child_items = sorted(
            (key, value) for key, value in table.items() if isinstance(value, dict)
        )
        if path_parts and (scalar_items or not child_items):
            header = ".".join(_toml_key(part) for part in path_parts)
            lines = [f"[{header}]"]
            for key, value in scalar_items:
                lines.append(f"{_toml_key(key)} = {_toml_value(value)}")
            blocks.append("\n".join(lines))
        for key, child in child_items:
            emit([*path_parts, key], child)

    emit([], profiles)
    return "\n\n".join(blocks) + ("\n" if blocks else "")


def profile_into_toml(profile: Profile) -> dict[str, Any]:
    """Port of chwd profile_into_toml: the durable installed-profile shape."""

    table: dict[str, Any] = {
        "ai_sdk": profile.is_ai_sdk,
        "desc": profile.desc,
        "packages": profile.packages,
        "priority": profile.priority,
    }
    if profile.post_install:
        table["post_install"] = profile.post_install
    if profile.post_remove:
        table["post_remove"] = profile.post_remove
    if profile.pre_install:
        table["pre_install"] = profile.pre_install
    if profile.pre_remove:
        table["pre_remove"] = profile.pre_remove
    if profile.conditional_packages:
        table["conditional_packages"] = profile.conditional_packages
    if profile.device_name_pattern is not None:
        table["device_name_pattern"] = profile.device_name_pattern
    if profile.hwd_product_name_pattern is not None:
        table["hwd_product_name_pattern"] = profile.hwd_product_name_pattern
    if profile.board_name_pattern is not None:
        table["board_name_pattern"] = profile.board_name_pattern
    if profile.gc_versions is not None:
        table["gc_versions"] = " ".join(profile.gc_versions)
    if profile.cpu_family is not None:
        table["cpu_family"] = profile.cpu_family
    if profile.cpu_models is not None:
        table["cpu_models"] = " ".join(profile.cpu_models)
    if profile.cpu_hybrid is not None:
        table["cpu_hybrid"] = profile.cpu_hybrid
    if profile.chassis_types is not None:
        table["chassis_types"] = " ".join(profile.chassis_types)
    if profile.environment_types is not None:
        table["environment_types"] = " ".join(profile.environment_types)
    if profile.driver_conflict_group is not None:
        table["driver_conflict_group"] = profile.driver_conflict_group
    if profile.vendor_device_pairs is not None:
        table["vendor_device_pairs"] = " ".join(
            f"{vendor}:{device}" for vendor, device in profile.vendor_device_pairs
        )

    last_hwd_id = profile.hwd_ids[-1] if profile.hwd_ids else HardwareID()
    table["device_ids"] = " ".join(last_hwd_id.device_ids)
    if last_hwd_id.device_id_ranges:
        table["device_id_ranges"] = " ".join(
            f"{low:04x}-{high:04x}"
            for low, high in last_hwd_id.device_id_ranges
        )
    table["vendor_ids"] = " ".join(last_hwd_id.vendor_ids)
    table["class_ids"] = " ".join(last_hwd_id.class_ids)
    return table


def write_profile_to_file(
    file_path: str | Path,
    profile: Profile,
    ids_dir: str | Path | None = None,
) -> bool:
    """Port of chwd write_profile_to_file (refuses to overwrite a name)."""

    path = Path(file_path)
    existing_profiles: list[Profile] = []
    if path.exists():
        try:
            existing_profiles = parse_profiles(path, ids_dir=ids_dir)
        except ProfileError as exc:
            raise ProfileError(f"failed to parse profiles '{path}': {exc}") from exc
        if any(item.name == profile.name for item in existing_profiles):
            return False
        table = _read_toml_table(path)
    else:
        table = {}

    table = copy.deepcopy(table)
    table[profile.name] = profile_into_toml(profile)
    try:
        path.write_text(_toml_dumps(table), encoding="utf-8")
    except OSError:
        return False
    return True


def upsert_profile_to_file(
    file_path: str | Path,
    profile: Profile,
    ids_dir: str | Path | None = None,
) -> bool:
    """Replace or add a profile in the installed database (Omarchy apply mode).

    Existing profiles are re-serialized from their parsed form without
    synthetic parent tables (an artifact of dotted table names), so repeated
    apply runs never duplicate a `[parent.child]` table.
    """

    path = Path(file_path)
    document: dict[str, dict[str, Any]] = {}
    if path.exists():
        try:
            existing = parse_profiles(path, ids_dir=ids_dir)
        except ProfileError:
            existing = []
        for item in existing:
            if item.name == profile.name or not item.packages:
                continue
            document[item.name] = profile_into_toml(item)
    document[profile.name] = profile_into_toml(profile)
    try:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(_toml_dumps(document), encoding="utf-8")
    except OSError:
        return False
    return True


def remove_profile_from_file(
    file_path: str | Path,
    profile_name: str,
    ids_dir: str | Path | None = None,
) -> bool:
    """Port of chwd remove_profile_from_file."""

    path = Path(file_path)
    if not path.exists():
        return False
    try:
        profiles = parse_profiles(path, ids_dir=ids_dir)
    except ProfileError as exc:
        raise ProfileError(f"failed to parse profiles '{path}': {exc}") from exc
    found_index = next(
        (index for index, item in enumerate(profiles) if item.name == profile_name),
        None,
    )
    if found_index is None:
        _logger.error("Profile '%s' was not found", profile_name)
        return False
    profiles.pop(found_index)
    document: dict[str, dict[str, Any]] = {}
    for item in profiles:
        document[item.name] = profile_into_toml(item)
    try:
        path.write_text(_toml_dumps(document), encoding="utf-8")
    except OSError:
        return False
    return True
