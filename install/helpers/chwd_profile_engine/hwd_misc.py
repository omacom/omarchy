# Copyright (C) 2023-2026 Vladislav Nepogodin
# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
# SPDX-License-Identifier: GPL-3.0-only
#
# This file is a port of CachyOS chwd src/hwd_misc.rs at revision
# 5ef1c2a6f11b5055dac84dab40a71de91e8c1c86, plus the sysfs/DMI readers that
# replace chwd's libpci/lspci device metadata in the Omarchy port.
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

"""Hardware metadata helpers ported from chwd hwd_misc.rs.

Omarchy reads cached sysfs/DMI/procfs files rather than lspci/libpci, so the
paths are injectable with the same OMARCHY_* test seams used by Omarchy's
hardware commands.
"""

from __future__ import annotations

import glob
import os
import subprocess
from dataclasses import dataclass
from pathlib import Path


DEFAULT_PROC_CPUINFO = "/proc/cpuinfo"
DEFAULT_CPU_ATOM_CPUS = "/sys/devices/cpu_atom/cpus"
DEFAULT_DMI_PATH = "/sys/devices/virtual/dmi/id"
DEFAULT_AMDGPU_DRIVERS_PATH = "/sys/bus/pci/drivers/amdgpu"


@dataclass
class CpuInfo:
    vendor: str
    family: str
    model: str


def _env_path(name: str, default: str) -> Path:
    value = os.environ.get(name)
    return Path(value) if value else Path(default)


def parse_cpu_info(content: str) -> CpuInfo | None:
    """Port of chwd parse_cpu_info."""

    vendor = None
    family = None
    model = None
    for line in content.splitlines():
        if ":" not in line:
            continue
        key, value = line.split(":", 1)
        key = key.strip()
        value = value.strip()
        if key == "vendor_id" and vendor is None:
            vendor = value
        elif key == "cpu family" and family is None:
            family = value
        elif key == "model" and model is None:
            model = value
        if vendor is not None and family is not None and model is not None:
            break
    if vendor is None or family is None or model is None:
        return None
    return CpuInfo(vendor=vendor, family=family, model=model)


def get_cpu_info(cpuinfo_path: Path | str | None = None) -> CpuInfo | None:
    path = Path(cpuinfo_path) if cpuinfo_path else _env_path(
        "OMARCHY_PROC_CPUINFO", DEFAULT_PROC_CPUINFO
    )
    try:
        content = path.read_text(encoding="utf-8", errors="replace")
    except OSError:
        return None
    return parse_cpu_info(content)


def is_hybrid_cpu(cpus_path: Path | str | None = None) -> bool:
    """Port of chwd is_hybrid_cpu: /sys/devices/cpu_atom/cpus has a CPU number."""

    path = Path(cpus_path) if cpus_path else _env_path(
        "OMARCHY_CPU_ATOM_CPUS", DEFAULT_CPU_ATOM_CPUS
    )
    try:
        content = path.read_text(encoding="utf-8", errors="replace")
    except OSError:
        return False
    return any(char.isdigit() and char.isascii() for char in content)


def get_sysfs_busid_from_amdgpu_path(amdgpu_path: str) -> str:
    """Port of chwd get_sysfs_busid_from_amdgpu_path."""

    parts = amdgpu_path.split("/")
    return parts[6] if len(parts) > 6 else ""


def get_gc_versions() -> list[tuple[str, str]] | None:
    """Port of chwd get_gc_versions for amdgpu GC IP discovery sysfs files."""

    base = _env_path("OMARCHY_AMDGPU_DRIVERS_PATH", DEFAULT_AMDGPU_DRIVERS_PATH)
    versions: list[tuple[str, str]] = []
    pattern = str(base / "*" / "ip_discovery" / "die" / "*" / "GC" / "*")
    for match in sorted(glob.glob(pattern)):
        candidate = Path(match)
        if not candidate.is_dir():
            continue
        try:
            rel = candidate.relative_to(base)
        except ValueError:
            continue
        if not rel.parts:
            continue
        busid = rel.parts[0]
        try:
            major = (candidate / "major").read_text(encoding="utf-8").strip()
            minor = (candidate / "minor").read_text(encoding="utf-8").strip()
            revision = (candidate / "revision").read_text(encoding="utf-8").strip()
        except OSError:
            continue
        versions.append((busid, f"{major}.{minor}.{revision}"))
    return versions or None


def get_dmi_value(name: str, dmi_path: Path | str | None = None) -> str | None:
    base = Path(dmi_path) if dmi_path else _env_path(
        "OMARCHY_DMI_PATH", DEFAULT_DMI_PATH
    )
    try:
        return (base / name).read_text(encoding="utf-8").strip()
    except OSError:
        return None


def get_environment_type() -> str:
    """chwd runs `systemd-detect-virt --vm`; Omarchy keeps the same source."""

    override = os.environ.get("OMARCHY_ENVIRONMENT_TYPE")
    if override is not None:
        return override
    try:
        result = subprocess.run(
            ["systemd-detect-virt", "--vm"],
            check=False,
            capture_output=True,
            text=True,
        )
    except OSError:
        return ""
    return result.stdout.strip()
