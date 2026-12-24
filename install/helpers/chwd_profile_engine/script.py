# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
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


def filter_base_lib32(packages: list[str], multilib: bool) -> list[str]:
    """Port of chwd's `packages:gsub("%s?(lib32-[A-Za-z0-9-]+)", "")`.

    chwd applies this to the profile's base `packages` field before running
    conditional_packages, so conditional lib32-* packages are not filtered;
    the port keeps that ordering for fidelity.
    """

    if multilib:
        return list(packages)
    return [
        package
        for package in packages
        if not re.match(r"^lib32-[A-Za-z0-9-]+$", package)
    ]


class PackageBackend:
    """Omarchy package-helper backend for chwd transactions."""

    def __init__(self, options: TransactionOptions) -> None:
        self.options = options

    def install(self, packages: list[str]) -> bool:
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
        selected: list[str] = []
        for package in packages:
            if package in REMOVE_EXCLUSIONS:
                continue
            if self.is_installed(package):
                selected.append(package)
        if not selected:
            print("Nothing to remove...")
            return True
        result = subprocess.run(
            [self.options.pkg_remove_command, *selected],
            check=False,
        )
        return result.returncode == 0


def build_hook_env(options: TransactionOptions) -> dict[str, str]:
    env = os.environ.copy()
    env["OMARCHY_PROFILE_IDS_DIR"] = str(options.ids_dir)
    env["OMARCHY_PROFILE_ROOT"] = options.hook_root
    return env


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
    try:
        result = subprocess.run(
            ["/bin/sh", "-c", hook],
            env=env,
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

    base = filter_base_lib32(
        split_packages(profile.packages),
        multilib_enabled(options.pacman_conf),
    )
    env = build_hook_env(options)
    conditional_output = run_hook(profile, "conditional_packages", env)
    conditional = split_packages(conditional_output)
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
    }


def run_transaction(
    profile: Profile,
    action: str,
    options: TransactionOptions,
    backend: PackageBackend | None = None,
) -> bool:
    """Port of chwd scripts/chwd install/remove transaction flow."""

    if action not in ("install", "remove"):
        raise ValueError(f"unsupported transaction action: {action}")
    if backend is None:
        backend = PackageBackend(options)
    env = build_hook_env(options)
    base = filter_base_lib32(
        split_packages(profile.packages),
        multilib_enabled(options.pacman_conf),
    )

    if action == "install":
        run_hook(profile, "pre_install", env)
        conditional_output = run_hook(profile, "conditional_packages", env)
        packages = base + split_packages(conditional_output)
        if not backend.install(packages):
            # Ported from scripts/chwd: a failed pacman install triggers
            # pre_remove before dying.
            run_hook(profile, "pre_remove", env)
            print("ERROR: Pacman command was failed!")
            return False
        run_hook(profile, "post_install", env)
        return True

    run_hook(profile, "pre_remove", env)
    conditional_output = run_hook(profile, "conditional_packages", env)
    packages = base + split_packages(conditional_output)
    if not backend.remove(packages):
        print("ERROR: Pacman command was failed!")
        return False
    run_hook(profile, "post_remove", env)
    return True
