# Copyright (C) 2023-2026 Vladislav Nepogodin
# Copyright (C) 2023-2026 CachyOS contributors
# Copyright (C) 2026 Chronara Group
# SPDX-License-Identifier: GPL-3.0-only
#
# This file ports the transaction/status flow from CachyOS chwd src/main.rs and
# src/misc.rs at revision 5ef1c2a6f11b5055dac84dab40a71de91e8c1c86.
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

"""Install/remove transactions with installed-profile database persistence."""

from __future__ import annotations

import json
import os
import sys
from enum import Enum
from pathlib import Path

from . import console_writer
from .data import Data, get_installed_profile
from .profile import Profile
from .script import (
    PackageBackend,
    PacmanBackend,
    TransactionOptions,
    normalize_pmroot,
    run_transaction,
)


class Status(Enum):
    """Port of chwd misc::Status."""

    SUCCESS = "success"
    ERROR_NOT_INSTALLED = "not-installed"
    ERROR_ALREADY_INSTALLED = "already-installed"
    ERROR_NO_MATCH_LOCAL_CONFIG = "no-match-local-config"
    ERROR_SCRIPT_FAILED = "script-failed"
    ERROR_SET_DATABASE = "failed-set-db"


class Action(Enum):
    INSTALL = "install"
    REMOVE = "remove"


RECORD_JOURNAL_ENV = "OMARCHY_PROFILE_RECORD_JOURNAL"


def _append_record_journal(
    journal_path: str | Path, state_file: Path, previous: str | None
) -> None:
    try:
        with Path(journal_path).open("a", encoding="utf-8") as handle:
            handle.write(
                json.dumps(
                    {"path": str(state_file), "previous": previous},
                    sort_keys=True,
                )
                + "\n"
            )
    except OSError as exc:
        print(
            f"Warning: could not write profile record journal: {exc}",
            file=sys.stderr,
        )


def rollback_record_journal(journal_path: str | Path) -> int:
    """Undo installed-profile records written during a deferred hardware pass.

    omarchy-pkg-add returns success when OMARCHY_PKG_DEFER queues packages, so
    a profile record can be written before the deferred flush actually
    installs anything. When that flush fails, restoring each recorded file to
    its state before the pass removes the premature record (and preserves any
    previously installed profile record), so retry and autoconfigure do not
    treat the failed profile as installed.
    """

    path = Path(journal_path)
    if not path.exists():
        return 0
    try:
        raw_lines = path.read_text(encoding="utf-8").splitlines()
    except OSError as exc:
        print(
            f"Warning: could not read profile record journal: {exc}",
            file=sys.stderr,
        )
        return 1
    entries: list[dict[str, object]] = []
    for line in raw_lines:
        if not line.strip():
            continue
        try:
            entry = json.loads(line)
        except json.JSONDecodeError as exc:
            print(
                f"Warning: ignoring malformed profile record journal entry: {exc}",
                file=sys.stderr,
            )
            continue
        if isinstance(entry, dict) and isinstance(entry.get("path"), str):
            entries.append(entry)
    failures = 0
    for entry in reversed(entries):
        target = Path(str(entry["path"]))
        previous = entry.get("previous")
        try:
            if previous is None:
                target.unlink(missing_ok=True)
            else:
                target.parent.mkdir(parents=True, exist_ok=True)
                target.write_text(str(previous), encoding="utf-8")
        except OSError as exc:
            failures += 1
            print(
                f"Warning: could not roll back profile record {target}: {exc}",
                file=sys.stderr,
            )
    try:
        path.write_text("", encoding="utf-8")
    except OSError:
        pass
    return failures


def print_status_error(status: Status, profile_name: str) -> None:
    """Print chwd's per-status message."""

    if status == Status.ERROR_NOT_INSTALLED:
        print(f"Error: profile '{profile_name}' is not installed!", file=sys.stderr)
    elif status == Status.ERROR_ALREADY_INSTALLED:
        print(
            f"Warning: a version of profile '{profile_name}' is already installed!\n"
            "Use -f/--force to force installation...",
            file=sys.stderr,
        )
    elif status == Status.ERROR_NO_MATCH_LOCAL_CONFIG:
        print(
            "Error: passed profile does not match with installed profile!",
            file=sys.stderr,
        )
    elif status == Status.ERROR_SCRIPT_FAILED:
        print("Error: script failed!", file=sys.stderr)
    elif status == Status.ERROR_SET_DATABASE:
        print("Error: failed to set database!", file=sys.stderr)


def _make_backend(
    options: TransactionOptions,
) -> PackageBackend | PacmanBackend:
    if options.backend == "pacman" or normalize_pmroot(options.pmroot) != "/":
        return PacmanBackend(options)
    return PackageBackend(options)


def perform_transaction(
    data: Data,
    options: TransactionOptions,
    profile: Profile,
    action: Action,
    force: bool = False,
    strict_installed: bool = True,
    backend: PackageBackend | PacmanBackend | None = None,
) -> Status:
    """Port of chwd main.rs perform_transaction / perform_transaction_type.

    `strict_installed` is the chwd-compatible default: installing a recorded
    profile without --force fails with ERROR_ALREADY_INSTALLED, and --force
    removes it before reinstalling. Omarchy's hardware `apply` mode passes
    strict_installed=False so rerunning hardware setup re-applies the profile
    idempotently and updates its installed record without uninstalling.
    """

    if backend is None:
        backend = _make_backend(options)
    installed_profile = get_installed_profile(data, profile.name)
    status = Status.SUCCESS

    if action == Action.REMOVE or (installed_profile is not None and force):
        if installed_profile is None:
            status = Status.ERROR_NOT_INSTALLED
        else:
            console_writer.print_message("remove_start", installed_profile.name)
            status = _remove_profile(data, options, installed_profile, backend)
            if status == Status.SUCCESS:
                console_writer.print_message("remove_end", installed_profile.name)

    if status == Status.SUCCESS and action == Action.INSTALL:
        if strict_installed and installed_profile is not None and not force:
            status = Status.ERROR_ALREADY_INSTALLED
        else:
            console_writer.print_message("install_start", profile.name)
            status = _install_profile(
                data,
                options,
                profile,
                backend,
                overwrite=not strict_installed,
            )
            if status == Status.SUCCESS:
                console_writer.print_message("install_end", profile.name)
                # Only one database sync is required per chwd invocation.
                data.sync_package_manager_database = False

    data.update_installed_profile_data()
    return status


def _install_profile(
    data: Data,
    options: TransactionOptions,
    profile: Profile,
    backend: PackageBackend | PacmanBackend,
    overwrite: bool,
) -> Status:
    if not run_transaction(
        profile,
        "install",
        options,
        backend=backend,
        sync=data.sync_package_manager_database,
    ):
        return Status.ERROR_SCRIPT_FAILED
    journal_path = (
        None
        if normalize_pmroot(options.pmroot) != "/"
        else os.environ.get(RECORD_JOURNAL_ENV)
    )
    state_file = data.state_file_for_profile(profile)
    previous: str | None = None
    if journal_path and state_file.exists():
        try:
            previous = state_file.read_text(encoding="utf-8")
        except OSError:
            previous = None
    if not data.install_profile_record(profile, overwrite=overwrite):
        return Status.ERROR_SET_DATABASE
    if journal_path:
        _append_record_journal(journal_path, state_file, previous)
    return Status.SUCCESS


def _remove_profile(
    data: Data,
    options: TransactionOptions,
    profile: Profile,
    backend: PackageBackend | PacmanBackend,
) -> Status:
    if not run_transaction(profile, "remove", options, backend=backend):
        return Status.ERROR_SCRIPT_FAILED
    if not data.remove_profile_record(profile):
        return Status.ERROR_SET_DATABASE
    return Status.SUCCESS
