# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
# SPDX-License-Identifier: GPL-3.0-only
#
# This file is a port of CachyOS chwd scripts/chwd (the Lua transaction
# helper) at revision 5ef1c2a6f11b5055dac84dab40a71de91e8c1c86, adapted to
# call Omarchy's package helper commands.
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

"""Transaction and hook port of chwd scripts/chwd.

Hook order, conditional package concatenation, multilib filtering, the
mesa/lib32-mesa removal exclusion and the install-failure pre_remove hook are
ported from the Lua helper. Package calls go through Omarchy's
omarchy-pkg-add / omarchy-pkg-drop / omarchy-pkg-present helpers so queued
hardware installs still batch through the existing deferred package queue.
"""

from __future__ import annotations

import logging
import os
import re
import shutil
import subprocess
from dataclasses import dataclass
from pathlib import Path

from .profile import Profile

logger = logging.getLogger("chwd_profile_engine.script")

DEFAULT_PACMAN_CONF = "/etc/pacman.conf"
HOOK_NAMES = (
    "pre_install",
    "post_install",
    "pre_remove",
    "post_remove",
    "conditional_packages",
)
REMOVE_EXCLUSIONS = {"mesa", "lib32-mesa"}


@dataclass
class TransactionOptions:
    ids_dir: Path
    pacman_conf: Path = Path(DEFAULT_PACMAN_CONF)
    hook_root: str = ""
    pkg_add_command: str = "omarchy-pkg-add"
    pkg_remove_command: str = "omarchy-pkg-drop"
    pkg_present_command: str = "omarchy-pkg-present"
    backend: str = "omarchy"
    pmcachedir: str = "/var/cache/pacman/pkg"
    pmroot: str = "/"
    pacman_command: str = "pacman"
    omit_lib32: bool = False


def split_packages(text: str | None) -> list[str]:
    if not text:
        return []
    return text.split()


def multilib_enabled(pacman_conf: str | Path) -> bool:
    """Port of chwd scripts/chwd check_on_multilib."""

    try:
        with Path(pacman_conf).open(encoding="utf-8", errors="replace") as handle:
            for line in handle:
                if line.rstrip("\n").startswith("[multilib]"):
                    return True
    except OSError as exc:
        logger.warning("could not read %s: %s", pacman_conf, exc)
    return False


def offline_repo_only(pacman_conf: str | Path) -> bool:
    """Return True when pacman.conf configures only the ISO [offline] repo."""

    repos: set[str] = set()
    try:
        with Path(pacman_conf).open(encoding="utf-8", errors="replace") as handle:
            for raw_line in handle:
                line = raw_line.strip()
                if not line or line.startswith("#"):
                    continue
                if line.startswith("[") and line.endswith("]"):
                    section = line[1:-1].strip()
                    if section and section != "options":
                        repos.add(section)
    except OSError:
        return False
    return repos == {"offline"}


def offline_available_packages(options: TransactionOptions) -> set[str] | None:
    """Return package names resolvable in an [offline]-only pacman repo."""

    if not offline_repo_only(options.pacman_conf):
        return None
    command = [
        options.pacman_command,
        "--config",
        str(options.pacman_conf),
        "-r",
        normalize_pmroot(options.pmroot),
        "-Ssq",
    ]
    try:
        result = subprocess.run(
            command,
            check=False,
            capture_output=True,
            text=True,
            env=_pacman_env(),
        )
    except OSError:
        return None
    if result.returncode != 0:
        return None
    return {line.strip() for line in result.stdout.splitlines() if line.strip()}


def filter_offline_unavailable(
    packages: list[str],
    available: set[str] | None,
    backend: PackageBackend | PacmanBackend | None = None,
) -> list[str]:
    """Skip packages absent from an [offline]-only ISO mirror unless installed."""

    if available is None:
        return list(packages)
    filtered: list[str] = []
    for package in packages:
        if package in available:
            filtered.append(package)
        elif backend is not None and backend.is_installed(package):
            filtered.append(package)
    return filtered


def filter_base_lib32(packages: list[str], multilib: bool) -> list[str]:
    """Port of chwd's `packages:gsub("%s?(lib32-[A-Za-z0-9-]+)", "")`.

    chwd only applied this to the base `packages` field, which left conditional
    `lib32-*` packages (for example AMD's `lib32-opencl-mesa`) in the plan on
    systems without `[multilib]` and made package installation fail. Omarchy
    applies the same filter to conditional packages as well so every profile
    stays installable without multilib.
    """

    if multilib:
        return list(packages)
    return [
        package
        for package in packages
        if not re.match(r"^lib32-[A-Za-z0-9-]+$", package)
    ]


def normalize_pmroot(pmroot: str | None) -> str:
    """Return a stable target-root string (`/` for the host root)."""

    if not pmroot:
        return "/"
    normalized = pmroot.rstrip("/")
    return normalized or "/"


def _pacman_env() -> dict[str, str]:
    """Force English pacman output for field parsing regardless of LANG."""

    env = os.environ.copy()
    env["LC_ALL"] = "C"
    return env


def parse_required_by(output: str) -> set[str]:
    """Parse pacman -Qi's `Required By` field (English output)."""

    for line in output.splitlines():
        match = re.match(r"^Required By\s*:\s*(.*)$", line)
        if match:
            value = match.group(1).strip()
            if not value or value == "None":
                return set()
            return set(value.split())
    return set()


def filter_required_packages(package_infos: dict[str, str]) -> list[str]:
    """Drop packages still required by anything outside the removal set.

    Raw chwd removal uses `pacman -Rdd`, which ignores dependencies and would
    strip base firmware such as `linux-firmware-amdgpu` (required by
    `linux-firmware`). Only packages whose whole reverse-dependency chain is
    removable are kept in the -Rdd transaction.
    """

    removable = set(package_infos)
    changed = True
    while changed:
        changed = False
        for package in list(removable):
            required_by = parse_required_by(package_infos[package])
            if not required_by.issubset(removable):
                removable.remove(package)
                changed = True
    return [package for package in package_infos if package in removable]


def filter_lib32(packages: list[str]) -> list[str]:
    """Drop all lib32-* packages (Omarchy hardware-mode policy).

    Omarchy installs NVIDIA's 32-bit userspace through
    omarchy-install-gaming-gpu-lib32 when a game launcher asks for it.  The
    hardware NVIDIA leaf opts into this filter so applying the ported chwd
    profile does not regress that Omarchy convention; chwd's own multilib
    filtering (filter_base_lib32 above) remains the default.
    """

    return [
        package
        for package in packages
        if not re.match(r"^lib32-[A-Za-z0-9-]+$", package)
    ]


class PackageBackend:
    """Omarchy package-helper backend for chwd transactions."""

    def __init__(self, options: TransactionOptions) -> None:
        self.options = options

    def install(self, packages: list[str], sync: bool = False) -> bool:
        del sync
        if not packages:
            return True
        result = subprocess.run(
            [self.options.pkg_add_command, *packages],
            check=False,
        )
        return result.returncode == 0

    def is_installed(self, package: str) -> bool:
        result = subprocess.run(
            [self.options.pkg_present_command, package],
            check=False,
            stdout=subprocess.DEVNULL,
            stderr=subprocess.DEVNULL,
        )
        return result.returncode == 0

    def remove(self, packages: list[str]) -> bool:
        installed: list[str] = []
        for package in packages:
            if package in REMOVE_EXCLUSIONS:
                continue
            if self.is_installed(package):
                installed.append(package)
        if not installed:
            print("Nothing to remove...")
            return True
        package_infos: dict[str, str] = {}
        for package in installed:
            try:
                result = subprocess.run(
                    ["pacman", "-Qi", package],
                    check=False,
                    capture_output=True,
                    text=True,
                    env=_pacman_env(),
                )
            except OSError:
                package_infos[package] = ""
                continue
            package_infos[package] = (
                result.stdout if result.returncode == 0 else ""
            )
        selected = filter_required_packages(package_infos)
        if not selected:
            print("Nothing to remove...")
            return True
        result = subprocess.run(
            [self.options.pkg_remove_command, *selected],
            check=False,
        )
        return result.returncode == 0


class PacmanBackend:
    """Port of the raw pacman calls in chwd scripts/chwd (Lua).

    The command shape matches the Lua helper:
      pacman --noconfirm --cachedir <dir> -r <root> --config <conf> \
        --needed (-Sy|-S) <packages>
      pacman --noconfirm --cachedir <dir> -r <root> --config <conf> -Qi <package>
      pacman --noconfirm --cachedir <dir> -r <root> --config <conf> -Rdd <packages>
    Presence checks and removal use the same root/config/cachedir options so
    --pmroot/--pmconfig target trees are queried and removed correctly.
    """

    def __init__(self, options: TransactionOptions) -> None:
        self.options = options

    def _base_command(self) -> list[str]:
        return [
            self.options.pacman_command,
            "--noconfirm",
            "--cachedir",
            self.options.pmcachedir,
            "-r",
            self.options.pmroot,
            "--config",
            str(self.options.pacman_conf),
        ]

    def install(self, packages: list[str], sync: bool = False) -> bool:
        if not packages:
            return True
        command = [
            *self._base_command(),
            "--needed",
            "-Sy" if sync else "-S",
            *packages,
        ]
        result = subprocess.run(command, check=False, env=_pacman_env())
        return result.returncode == 0

    def _query_info(self, package: str) -> str | None:
        result = subprocess.run(
            [*self._base_command(), "-Qi", package],
            check=False,
            capture_output=True,
            text=True,
            env=_pacman_env(),
        )
        if result.returncode != 0:
            return None
        return result.stdout

    def _query_installed_info(self, package: str) -> str | None:
        output = self._query_info(package)
        if output is None:
            return None
        for line in output.splitlines():
            match = re.match(r"^(?:Name|Nom)\s*:\s*(\S+)\s*$", line)
            if match:
                return output if match.group(1) == package else None
        return None

    def is_installed(self, package: str) -> bool:
        return self._query_installed_info(package) is not None

    def remove(self, packages: list[str]) -> bool:
        package_infos: dict[str, str] = {}
        for package in packages:
            if package in REMOVE_EXCLUSIONS:
                continue
            output = self._query_installed_info(package)
            if output is not None:
                package_infos[package] = output
        selected = filter_required_packages(package_infos)
        if not selected:
            print("Nothing to remove...")
            return True
        command = [*self._base_command(), "-Rdd", *selected]
        result = subprocess.run(command, check=False, env=_pacman_env())
        return result.returncode == 0


def build_hook_env(options: TransactionOptions) -> dict[str, str]:
    env = os.environ.copy()
    target_root = normalize_pmroot(options.pmroot)
    env["OMARCHY_PROFILE_IDS_DIR"] = str(options.ids_dir)
    env["OMARCHY_PROFILE_ROOT"] = options.hook_root
    env["OMARCHY_PACMAN_CONF"] = str(options.pacman_conf)
    env["OMARCHY_PROFILE_PACMAN_ROOT"] = target_root
    env["OMARCHY_PROFILE_PACMAN_CONF"] = str(options.pacman_conf)
    env["OMARCHY_PROFILE_PMCACHEDIR"] = options.pmcachedir
    if target_root != "/":
        # Host deferred queues and image markers must never intercept target
        # root operations.
        env.pop("OMARCHY_PKG_QUEUE_FILE", None)
        env.pop("OMARCHY_SERVICE_QUEUE_FILE", None)
        env.pop("OMARCHY_IMAGE_BOOT_REBUILD", None)
        env["OMARCHY_BOOT_LIMINE_DROPINS"] = (
            f"{target_root}/etc/limine-entry-tool.d"
        )
        env["OMARCHY_BOOT_CMDLINE_DIR"] = f"{target_root}/etc/cmdline.d"
        env["OMARCHY_BOOT_STORE"] = f"{target_root}/var/lib/omarchy/boot"
        env["OMARCHY_LIMINE_GATE"] = (
            f"{target_root}/var/lib/omarchy/limine.enabled"
        )
        env["OMARCHY_BOOT_SYSTEMD_MARKER"] = (
            f"{target_root}/usr/lib/snapper/plugins/20-omarchy-boot"
        )
        target_modules = f"{target_root}/usr/lib/modules"
        if os.path.isdir(target_modules) or "OMARCHY_KERNEL_MODULES_DIR" not in env:
            env["OMARCHY_KERNEL_MODULES_DIR"] = target_modules
    return env


def hook_shell() -> str:
    """Shell used for profile hooks.

    chwd's Lua helper runs hooks through `/bin/sh`, which is bash on Arch and
    CachyOS. The ported profile hooks keep chwd's bash syntax (arrays, `[[ ]]`,
    `=~`, `+=`); preferring bash when available keeps them working on systems
    whose `/bin/sh` is dash, while matching Omarchy's native behavior.
    """

    override = os.environ.get("OMARCHY_PROFILE_SHELL")
    if override:
        return override
    return shutil.which("bash") or "/bin/sh"


def run_hook(
    profile: Profile,
    hook_name: str,
    env: dict[str, str],
) -> str:
    """Port of chwd exec_hook (io.popen(hook, "r"))."""

    if hook_name not in HOOK_NAMES:
        print(f"WARNING: An unknown hook is being called: {hook_name}")
        return ""
    hook = getattr(profile, hook_name, "")
    if not hook:
        return ""
    hook_env = dict(env)
    # Omarchy extension: lets inherited child-profile hooks know which
    # profile is running without duplicating the parent hook body.
    hook_env["OMARCHY_PROFILE_NAME"] = profile.name
    try:
        result = subprocess.run(
            [hook_shell(), "-c", hook],
            env=hook_env,
            stdout=subprocess.PIPE,
            text=True,
            check=False,
        )
    except OSError as exc:
        print(
            f"ERROR: Unknown shell invocation error for {hook_name} hook: {exc}"
        )
        return ""
    if result.returncode != 0:
        print(
            f"ERROR: Error occurred while executing {hook_name} hook: "
            f"{result.returncode}"
        )
    return result.stdout


def compute_packages(
    profile: Profile, options: TransactionOptions
) -> tuple[list[str], list[str], list[str]]:
    """Run conditional_packages and return (base, conditional, combined)."""

    multilib = multilib_enabled(options.pacman_conf)
    base = filter_base_lib32(split_packages(profile.packages), multilib)
    env = build_hook_env(options)
    conditional_output = run_hook(profile, "conditional_packages", env)
    conditional = filter_base_lib32(
        split_packages(conditional_output), multilib
    )
    if options.omit_lib32:
        base = filter_lib32(base)
        conditional = filter_lib32(conditional)
    available = offline_available_packages(options)
    if available is not None:
        backend = (
            PacmanBackend(options)
            if options.backend == "pacman" or normalize_pmroot(options.pmroot) != "/"
            else PackageBackend(options)
        )
        base = filter_offline_unavailable(base, available, backend)
        conditional = filter_offline_unavailable(conditional, available, backend)
    combined = base + conditional
    return base, conditional, combined


def plan_profile(profile: Profile, options: TransactionOptions) -> dict[str, object]:
    base, conditional, combined = compute_packages(profile, options)
    return {
        "name": profile.name,
        "desc": profile.desc,
        "priority": profile.priority,
        "packages": combined,
        "base_packages": base,
        "conditional_packages": conditional,
        "driver_conflict_group": profile.driver_conflict_group,
        "is_ai_sdk": profile.is_ai_sdk,
    }


def run_transaction(
    profile: Profile,
    action: str,
    options: TransactionOptions,
    backend: PackageBackend | PacmanBackend | None = None,
    sync: bool = False,
) -> bool:
    """Port of chwd scripts/chwd install/remove transaction flow."""

    if action not in ("install", "remove"):
        raise ValueError(f"unsupported transaction action: {action}")
    if backend is None:
        use_pacman = (
            options.backend == "pacman"
            or normalize_pmroot(options.pmroot) != "/"
        )
        backend = (
            PacmanBackend(options) if use_pacman else PackageBackend(options)
        )
    env = build_hook_env(options)
    multilib = multilib_enabled(options.pacman_conf)
    base = filter_base_lib32(split_packages(profile.packages), multilib)
    if options.omit_lib32:
        base = filter_lib32(base)

    if action == "install":
        run_hook(profile, "pre_install", env)
        conditional_output = run_hook(profile, "conditional_packages", env)
        conditional = filter_base_lib32(
            split_packages(conditional_output), multilib
        )
        if options.omit_lib32:
            conditional = filter_lib32(conditional)
        available = offline_available_packages(options)
        if available is not None:
            base = filter_offline_unavailable(base, available, backend)
            conditional = filter_offline_unavailable(
                conditional, available, backend
            )
        packages = base + conditional
        if not backend.install(packages, sync=sync):
            # Ported from scripts/chwd: a failed pacman install triggers
            # pre_remove before dying.
            run_hook(profile, "pre_remove", env)
            print("ERROR: Pacman command was failed!")
            return False
        post_env = dict(env)
        post_env["OMARCHY_PROFILE_SELECTED_PACKAGES"] = " ".join(packages)
        run_hook(profile, "post_install", post_env)
        return True

    run_hook(profile, "pre_remove", env)
    conditional_output = run_hook(profile, "conditional_packages", env)
    conditional = filter_base_lib32(
        split_packages(conditional_output), multilib
    )
    if options.omit_lib32:
        conditional = filter_lib32(conditional)
    packages = base + conditional
    if not backend.remove(packages):
        print("ERROR: Pacman command was failed!")
        return False
    run_hook(profile, "post_remove", env)
    return True
